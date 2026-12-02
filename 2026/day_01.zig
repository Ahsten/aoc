const std = @import("std");
const input = @embedFile("./input/day01.txt");

const NumberEntry = struct { value: i32, count: i32 };

fn sortNumbers(ascending: bool, a: NumberEntry, b: NumberEntry) bool {
    if (ascending) {
        return a.count < b.count;
    }
    return a.count > b.count;
}

pub fn main(init: std.process.Init) !void {
    var tokens = std.mem.tokenizeScalar(u8, input, '\n');

    var map = std.AutoHashMap(i32, i32).init(init.arena.allocator());
    while (tokens.next()) |token| {
        const number = try std.fmt.parseInt(i32, token, 10);

        const entry = try map.getOrPut(number);
        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
    }

    var list: std.ArrayList(NumberEntry) = .empty;
    var iterator = map.iterator();
    while (iterator.next()) |entry| {
        try list.append(init.arena.allocator(), .{ .value = entry.key_ptr.*, .count = entry.value_ptr.* });
    }

    std.mem.sort(NumberEntry, list.items, false, sortNumbers);

    const solution: i64 = @as(i64, list.items[0].value * list.items[1].value * list.items[2].value);
    std.debug.print("Result: {d}\n", .{solution});
}
