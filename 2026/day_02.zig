const std = @import("std");
const file = @embedFile("input/day02.txt");

pub fn main() !void {
    const result = part1(file);
    std.debug.print("Part1 Result: {d}\n", .{result});
    const result2 = part2(file);
    std.debug.print("Part2 Result: {d}\n", .{result2});
}

pub fn part1(input: [:0]const u8) u64 {
    var current: Color = Color.red;
    var next: Color = undefined;
    var total_steps: u64 = 0;

    for (input) |char| {
        if (char == '\n') break;
        next = Color.fromChar(char);
        var distance: u8 = 0;
        const next_pos: u8 = @backingInt(next);
        const cur_pos: u8 = @backingInt(current);

        if (next_pos > cur_pos) {
            distance = next_pos - cur_pos;
            total_steps += distance;
            current = next;
        } else {
            distance = ((6 - cur_pos) + next_pos);
            total_steps += distance;
            current = next;
        }
    }

    return total_steps;
}

fn part2(input: [:0]const u8) u64 {
    return (((input.len - 1) * 6) - 5);
}

fn sortInput(a: u8, b: u8) bool {
    const lhs = 6 - @backingInt(Color.fromChar(a));
    const rhs = 6 - @backingInt(Color.fromChar(b));

    return std.mem.lessThan(u8, lhs, rhs);
}

const Color = enum(u8) {
    red,
    orange,
    yellow,
    green,
    blue,
    violet,

    fn fromChar(character: u8) Color {
        return switch (character) {
            'r' => .red,
            'o' => .orange,
            'y' => .yellow,
            'g' => .green,
            'b' => .blue,
            'v' => .violet,
            else => unreachable,
        };
    }
};

test "part 1" {
    const input = "obbvb";
    const result = part1(input);
    try std.testing.expectEqual(16, result);
}
