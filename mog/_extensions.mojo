import mist
from mist.transform.ansi import printable_rune_width
from std.sys.defines import get_defined_int

comptime buffer_size = get_defined_int["MOG_BUFFER_SIZE", 1024]()
"""Default buffer size to use when creating new strings. This is used to avoid excessive reallocations."""
comptime small_buffer_size = get_defined_int["MOG_BUFFER_SIZE", 128]()
"""A smaller buffer size to use when creating new strings. This is used for small strings to avoid wasting memory."""
comptime whitespace = " "
"""A single space character used for padding and alignment."""
comptime newline = "\n"
"""A single newline character used for line breaks."""


def get_lines[origin: ImmOrigin, //](text: StringSpan[origin]) -> Tuple[List[StringSpan[origin].Immutable], UInt]:
    """Split a string into lines.

    Args:
        text: The string to split.

    Returns:
        A tuple containing the lines and the width of the widest line.
    """
    var lines = text.split(newline)
    var widest_line: UInt = 0
    for line in lines:
        var width = printable_rune_width(line)
        if width > widest_line:
            widest_line = width

    return lines^, widest_line


def get_widest_line[origin: ImmOrigin, //](text: StringSpan[origin]) -> UInt:
    """Split a string into lines.

    Args:
        text: The string to split.

    Returns:
        The width of the widest line.
    """
    if text.byte_length() == 0:
        return 0

    var widest: UInt = 0
    for line in text.splitlines():
        var width = printable_rune_width(line)
        if width > widest:
            widest = width

    return widest


def get_widest_line[origin: ImmOrigin, //](lines: List[StringSpan[origin]]) -> UInt:
    """Get the width of the widest line.

    Args:
        lines: The lines to get the width from.

    Returns:
        The width of the widest line.
    """
    if len(lines) == 0:
        return 0

    var widest: UInt = 0
    for line in lines:
        var width = printable_rune_width(line)
        if width > widest:
            widest = width

    return widest


def pad[origin: ImmOrigin, //](text: StringSpan[origin], n: Int, style: mist.Style) -> String:
    """Pad text with spaces.

    Args:
        text: The text to pad.
        n: The number of spaces to pad with.
        style: The style to use for the spaces.

    Returns:
        The padded text.
    """
    if n == 0:
        return String(text)

    var spaces = style.render(whitespace * abs(n))
    var result = String(capacity_bytes=Int(Float64(text.byte_length()) * 1.5))
    var lines = text.splitlines()
    for i in range(len(lines)):
        if n > 0:
            result.write(lines[i], spaces)
        else:
            result.write(spaces, lines[i])

        if i != len(lines) - 1:
            result.write(newline)

    return result^


@always_inline
def pad_left[origin: ImmOrigin, //](text: StringSpan[origin], n: Int, style: mist.Style) -> String:
    """Pad text with spaces to the left.

    Args:
        text: The text to pad.
        n: The number of spaces to pad with.
        style: The style to use for the spaces.

    Returns:
        The padded text.
    """
    return pad(text, -n, style)


@always_inline
def pad_right[origin: ImmOrigin, //](text: StringSpan[origin], n: Int, style: mist.Style) -> String:
    """Pad text with spaces to the right.

    Args:
        text: The text to pad.
        n: The number of spaces to pad with.
        style: The style to use for the spaces.

    Returns:
        The padded text.
    """
    return pad(text, n, style)
