/// renameXeink.d
/// Converts a directory of epub files with Volume ##'s to xeink friendly listings
import std.stdio;
import std.file;
import std.string;

int main()
{
    auto volNum = "00"; /// as most light novels never reach triple digits
    auto marker = "- Volume ";

    foreach (name; stdin.byLine)
    {
        auto i = indexOf(name,marker);  /// find the marker
        if (i < 0)                      /// if not present continue to loop
            continue;

        i += marker.length;
        /// NOTE! `name` is immutable so `.idup` is required to copy to a mutible string variable
        volNum = name[i..i+volNum.length].idup;  /// current volume number

        auto nxSpc = i + volNum.length;          /// location of next space
        auto tail = name[nxSpc..$];              /// one space follows the number always
        auto newName = volNum ~ " - " ~ name[0..i-1-marker.length] ~ tail; /// concatenate

        writefln("%s -> %s", name, newName);
        rename(name, newName);
    }
    return 0;
}

__EOF__

ls: /// example output of `ls *.epub` before execution
Agents of the Four Seasons - Volume 01 [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 02 [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 03 [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 04 [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 05 [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 06 [Yen Press][Stick].epub
    
stdout: /// example output of the pipe sequence `ls *.epub | renameXeink`
Agents of the Four Seasons - Volume 01 [Yen Press][Kobo].epub -> 01 - Agents of the Four Seasons [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 02 [Yen Press][Kobo].epub -> 02 - Agents of the Four Seasons [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 03 [Yen Press][Kobo].epub -> 03 - Agents of the Four Seasons [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 04 [Yen Press][Kobo].epub -> 04 - Agents of the Four Seasons [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 05 [Yen Press][Kobo].epub -> 05 - Agents of the Four Seasons [Yen Press][Kobo].epub
Agents of the Four Seasons - Volume 06 [Yen Press][Stick].epub -> 06 - Agents of the Four Seasons [Yen Press][Stick].epub

ls: // output of `ls *.epub` after execution:
01 - Agents of the Four Seasons [Yen Press][Kobo].epub
02 - Agents of the Four Seasons [Yen Press][Kobo].epub
03 - Agents of the Four Seasons [Yen Press][Kobo].epub
04 - Agents of the Four Seasons [Yen Press][Kobo].epub
05 - Agents of the Four Seasons [Yen Press][Kobo].epub
06 - Agents of the Four Seasons [Yen Press][Stick].epub

iterating:
// vim cmds used to iterate on this:
r!ls *.epub|rdmd renameXeink.d (or %)
r!ls *.epub
!cat %

// using tmux to allow for buffer copying with <LEADER>+[ and V,y line selection
