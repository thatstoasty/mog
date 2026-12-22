"""A module for joining text blocks in the terminal."""
from std import math

from mist.transform.ansi import printable_rune_width
from mog._extensions import get_widest_line, buffer_size, newline, whitespace
from mog._properties import Axis
from mog.position import Position


def _merge_lines[origin: ImmOrigin, //](
    blocks: List[List[StringSpan[origin]]],
    max_widths: List[UInt],
    max_height: Int,
    pos: Position,
) -> String:
    """Merge a block (List of List of lines) of lines into a single String.

    Parameters:
        origin: The origin of the text the lines are borrowed from.

    Args:
        blocks: The blocks of lines to merge.
        max_widths: The maximum widths of each block.
        max_height: The maximum height across all blocks.
        pos: The position to align shorter blocks along the vertical axis.

    Returns:
        The merged string.
    """
    var result = String(capacity_bytes=buffer_size)
    for i in range(max_height):
        for j in range(len(blocks)):
            var block_height = len(blocks[j])
            var offset = Int(Float64(max_height - block_height) * pos.value)
            var line_idx = i - offset
            if line_idx < 0 or line_idx >= block_height:
                result.write(whitespace * Int(max_widths[j]))
            else:
                ref line = blocks[j][line_idx]
                result.write(line)
                result.write(whitespace * Int(max_widths[j] - printable_rune_width(line)))

        if i < max_height - 1:
            result.write(newline)

    return result^


def join_horizontal(pos: Position, var *strs: String) -> String:
    """Utility function for horizontally joining two
    potentially multi-lined strings along a vertical axis. The first argument is
    the position, with 0 being all the way at the top and 1 being all the way
    at the bottom.

    If you just want to align to the left, right or center you may as well just
    use the helper constants Top, Center, and Bottom.

    #### Examples:
    ```mojo
    import mog
    from mog import Position

    def main():
        var block_b = "...\\n...\\n..."
        var block_a = "...\\n...\\n...\\n...\\n..."

        # Join 20% from the top
        var text = mog.join_horizontal(0.2, block_a, block_b)

        # Join on the top edge
        text = mog.join_horizontal(Position.top, block_a, block_b)
    ```

    Args:
        pos: The position to join the strings.
        strs: The strings to join.

    Returns:
        The joined string.
    """
    var str_count = len(strs)
    if str_count == 0:
        return ""
    elif str_count == 1:
        return String(strs[0])

    # Spans over a variadic's elements are invalidated when the loop that takes them ends, so
    # the lines cannot borrow from the arguments. Own the text and share the `List` overload.
    var owned = List[String](capacity=str_count)

    def transfer(idx: Int, var elt: String) {mut owned}:
        owned.append(elt^)

    strs^.consume_elements(transfer)
    return join_horizontal(pos, owned)


def join_horizontal(pos: Position, strs: List[String]) -> String:
    """Utility function for horizontally joining two
    potentially multi-lined strings along a vertical axis. The first argument is
    the position, with 0 being all the way at the top and 1 being all the way
    at the bottom.

    If you just want to align to the left, right or center you may as well just
    use the helper constants Top, Center, and Bottom.

    #### Examples:
    ```mojo
    import mog
    from mog import Position

    def main():
        var block_b = "...\\n...\\n..."
        var block_a = "...\\n...\\n...\\n...\\n..."

        # Join 20% from the top
        var text = mog.join_horizontal(0.2, [block_a, block_b])

        # Join on the top edge
        text = mog.join_horizontal(Position.top, [block_a, block_b])
    ```

    Args:
        pos: The position to join the strings.
        strs: The strings to join.

    Returns:
        The joined string.
    """
    var str_count = len(strs)
    if str_count== 0:
        return ""
    elif str_count == 1:
        return strs[0]

    # One span per string, taken up front. Splitting a list element directly borrows
    # an interior reference that is invalidated on the next iteration, so the lines
    # could not outlive the loop that produced them.
    var whole = [StringSpan(s) for s in strs]

    # Lines are slices of `whole`, which borrows from `strs`, rather than owned
    # copies. Taking the element type from `split` keeps the origin from having to
    # be named.
    comptime Lines = type_of(whole[0].split(newline))
    var blocks = List[Lines](capacity=str_count)

    # Max line widths for the above text blocks
    var max_widths = List[UInt](capacity=str_count)
    var max_height = 0

    # Break text blocks into lines and get max widths for each text block
    for i in range(str_count):
        var lines = whole[i].split(newline)
        var widest = get_widest_line(lines)
        var line_length = len(lines)
        blocks.append(lines^)
        max_widths.append(widest)
        if line_length > max_height:
            max_height = line_length

    return _merge_lines(blocks, max_widths, max_height, pos)


def _merge_blocks_vertically[origin: ImmOrigin, //](
    blocks: List[List[StringSpan[origin]]], max_width: UInt, pos: Position
) -> String:
    """Merge a block (List of List of lines) of lines into a single String.

    Parameters:
        origin: The origin of the text the lines are borrowed from.

    Args:
        blocks: The blocks of lines to merge.
        max_width: The maximum width of the lines.
        pos: The position to align the text.

    Returns:
        The merged string.
    """
    var result = String(capacity_bytes=buffer_size)
    for i in range(len(blocks)):
        for j in range(len(blocks[i])):
            # blocks[i][j] is equivalent to a line
            var w = max_width - printable_rune_width(blocks[i][j])

            if pos == Position.left:
                result.write(blocks[i][j], whitespace * Int(w))
            elif pos == Position.right:
                result.write(whitespace * Int(w), blocks[i][j])
            else:
                if w < 1:
                    result.write(blocks[i][j])
                else:
                    var split = UInt(Int(Float64(w) * pos.value))
                    var right = w - split
                    var left = w - right

                    result.write(whitespace * Int(left), blocks[i][j], whitespace * Int(right))

            if not (i == len(blocks) - 1 and j == len(blocks[i]) - 1):
                result.write("\n")

    return result^


def join_vertical(pos: Position, var *strs: String) -> String:
    """Utility function for vertically joining two potentially
    multi-lined strings along a horizontal axis. The first argument is the
    position, with 0 being all the way to the left and 1 being all the way to
    the right.

    If you just want to align to the left, right or center you may as well just
    use the helper constants `Position.left`, `Position.center`, and `Position.right`.

    #### Examples:
    ```mojo
    import mog
    from mog import Position

    def main():
        var block_b = "...\\n...\\n..."
        var block_a = "...\\n...\\n...\\n...\\n..."

        # Join 20% from the top
        var text = mog.join_vertical(0.2, block_a, block_b)

        # Join on the right edge
        text = mog.join_vertical(Position.right, block_a, block_b)
    ```

    Args:
        pos: The position to join the strings.
        strs: The strings to join.

    Returns:
        The joined string.
    """
    var str_count = len(strs)
    if str_count == 0:
        return ""
    elif str_count == 1:
        return String(strs[0])

    # Spans over a variadic's elements are invalidated when the loop that takes them ends, so
    # the lines cannot borrow from the arguments. Own the text and share the `List` overload.
    var owned = List[String](capacity=str_count)

    def transfer(idx: Int, var elt: String) {mut owned}:
        owned.append(elt^)

    strs^.consume_elements(transfer)
    return join_vertical(pos, owned)


def join_vertical(pos: Position, strs: List[String]) -> String:
    """Utility function for vertically joining two potentially
    multi-lined strings along a horizontal axis. The first argument is the
    position, with 0 being all the way to the left and 1 being all the way to
    the right.

    If you just want to align to the left, right or center you may as well just
    use the helper constants `Position.left`, `Position.center`, and `Position.right`.

    #### Examples:
    ```mojo
    import mog
    from mog import Position

    def main():
        var block_b = "...\\n...\\n..."
        var block_a = "...\\n...\\n...\\n...\\n..."

        # Join 20% from the top
        var text = mog.join_vertical(0.2, [block_a, block_b])

        # Join on the right edge
        text = mog.join_vertical(Position.right, [block_a, block_b])
    ```

    Args:
        pos: The position to join the strings.
        strs: The strings to join.

    Returns:
        The joined string.
    """
    var str_count = len(strs)
    if str_count== 0:
        return ""
    elif str_count == 1:
        return strs[0]

    # One span per string, taken up front; see `join_horizontal` for why the split
    # cannot borrow from the list's elements directly.
    var whole = [StringSpan(s) for s in strs]

    # Lines are slices of `whole` rather than owned copies.
    comptime Lines = type_of(whole[0].split(newline))
    var blocks = List[Lines](capacity=str_count)

    # Max line widths for the above text blocks
    var max_width: UInt = 0
    for i in range(str_count):
        var lines = whole[i].split(newline)
        var widest = get_widest_line(lines)
        blocks.append(lines^)
        if widest > max_width:
            max_width = widest

    return _merge_blocks_vertically(blocks, max_width, pos)


def join[axis: Axis](pos: Position, strs: List[String]) -> String:
    """Joins strings along the given axis, as `join_horizontal` or `join_vertical`.

    Parameters:
        axis: The axis to join the strings along.

    Args:
        pos: The position to align the blocks along the other axis.
        strs: The strings to join.

    Returns:
        The joined string.
    """
    comptime match axis:
        case .horizontal:
            return join_horizontal(pos, strs)
        case .vertical:
            return join_vertical(pos, strs)


def join[axis: Axis](pos: Position, var *strs: String) -> String:
    """Joins strings along the given axis, as `join_horizontal` or `join_vertical`.

    Parameters:
        axis: The axis to join the strings along.

    Args:
        pos: The position to align the blocks along the other axis.
        strs: The strings to join.

    Returns:
        The joined string.
    """
    comptime match axis:
        case .horizontal:
            return join_horizontal(pos, *strs^)
        case .vertical:
            return join_vertical(pos, *strs^)
