import std.stdio : File, writeln;
import std.array : split;
import std.conv : to;
import std.exception : enforce;

void main() {
    string[] order;
    int[string] best;

    auto input = File("input.txt", "r");
    foreach (line; input.byLineCopy()) {
        auto parts = line.split();
        if (parts.length == 0) continue;
        enforce(parts.length == 2,
                "name and result are expected");

        string name = parts[0];
        string mark = parts[1];
        if (name !in best) {
            order ~= name;
            best[name] = -1;
        }

        if (mark == "X") continue;
        int cm = to!int(mark);
        enforce(cm >= 0, "length less than 0");
        if (cm > best[name])
            best[name] = cm;
    }

    auto report = File("report.txt", "w");
    foreach (name; order) {
        if (best[name] == -1)
            report.writeln(name, " -");
        else
            report.writeln(name, " ", best[name]);
    }
    report.close();
    writeln("report saved to report.txt");
}
