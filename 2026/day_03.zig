const std = @import("std");
const input_file = @embedFile("input/day03.txt");

const Tree = struct {
    x: i64,
    y: i64,
};

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const result = try part1(input_file, arena);
    std.debug.print("Number of squares: {d}\n", .{result});
}

fn part1(input: []const u8, arena: std.mem.Allocator) !usize {
    var trees = std.AutoHashMap(Tree, void).init(arena);
    defer trees.deinit();

    var cur_x: isize = 0;
    var cur_y: isize = 0;

    for (input) |char| {
        if (char != '#' and char != '.') {
            if (char == '\n') {
                cur_x = 0;
                cur_y += 1;
            }
            continue;
        }

        if (char == '#') {
            try trees.put(.{ .x = cur_x, .y = cur_y }, {});
        }

        cur_x += 1;
    }

    var lines: std.ArrayList([]const u8) = .empty;

    var width: i64 = 0;
    var height: i64 = 0;
    var lines_itr = std.mem.tokenizeScalar(u8, input, '\n');
    while (lines_itr.next()) |line| {
        try lines.append(arena, line);
        height += 1;
    }
    width = @intCast(lines.items[0].len);

    var tree_itr = trees.keyIterator();
    var squares: usize = 0;

    std.debug.print("Width: {d}\n", .{width});
    std.debug.print("Height: {d}\n", .{height});

    while (tree_itr.next()) |tree| {
        var i: isize = 1;
        while (i <= (width - tree.x) and i <= (height - tree.y)) : (i += 1) {
            const top_right = Tree{ .x = tree.x + i, .y = tree.y };
            const bottom_right = Tree{ .x = tree.x + i, .y = tree.y + i };
            const bottom_left = Tree{ .x = tree.x, .y = tree.y + i };

            if (trees.contains(top_right) and trees.contains(bottom_right) and trees.contains(bottom_left)) {
                squares += 1;
            }
        }
    }

    return squares;
}

test "1 square input" {
    const allocator = std.testing.allocator;
    const input2 =
        \\#####
        \\#####
        \\#####
        \\#####
        \\#####
    ;
    const result = try part1(input2, allocator);
    try std.testing.expectEqual(30, result);
}
