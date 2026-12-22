import mist
from std import testing
from std.testing import TestSuite
from mog._extensions import get_lines, get_widest_line, pad_left, pad_right
from harness import run_suite


comptime ascii_style = mist.Style(mist.Profile.ascii)
comptime white_space_style = mist.Style(mist.Profile.ansi).background(15)


def test_pad_left() raises:
    testing.assert_equal(pad_left("hello", 10, ascii_style), "          hello")
    testing.assert_equal(
        pad_left("hello", 10, white_space_style),
        "\x1b[107m          \x1b[0mhello",
    )
    testing.assert_equal(pad_left("\n\n\n\n\n", 3, ascii_style), "   \n   \n   \n   \n   ")


def test_pad_right() raises:
    testing.assert_equal(pad_right("hello", 10, ascii_style), "hello          ")
    testing.assert_equal(
        pad_right("hello", 10, white_space_style),
        "hello\x1b[107m          \x1b[0m",
    )
    testing.assert_equal(pad_right("\n\n\n\n\n", 3, ascii_style), "   \n   \n   \n   \n   ")


def test_get_lines() raises:
    var result = get_lines("hello\nworld")
    var lines = result[0].copy()
    var widest_line = result[1]
    testing.assert_equal(len(lines), 2)
    testing.assert_equal(lines, ["hello", "world"])
    testing.assert_equal(widest_line, 5)


def test_get_lines_empty_string() raises:
    var result = get_lines("")
    var lines = result[0].copy()
    var widest_line = result[1]
    testing.assert_equal(len(lines), 1)
    testing.assert_equal(lines, [""])
    testing.assert_equal(widest_line, 0)


# def test_get_lines_view() raises:
#     lines, widest_line = get_lines_view("hello\nworld")
#     testing.assert_equal(String(lines[0]), "hello")
#     testing.assert_equal(String(lines[1]), "world")
#     testing.assert_equal(widest_line, 5)


# def test_get_lines_view_trailing_newlines() raises:
#     lines, widest_line = get_lines_view("hello\nworld\n\n\n\n\n")
#     testing.assert_equal(len(lines), 6)
#     testing.assert_equal(String(lines[0]), "hello")
#     testing.assert_equal(String(lines[1]), "world")
#     testing.assert_equal(widest_line, 5)


# def test_get_lines_view_empty_string() raises:
#     lines, widest_line = get_lines_view("")
#     testing.assert_equal(len(lines), 0)
#     testing.assert_equal(String(lines[0]), "")
#     testing.assert_equal(widest_line, 0)


def test_get_widest_line() raises:
    var widest_line = get_widest_line("hello\nworld!")
    testing.assert_equal(widest_line, 6)

    widest_line = get_widest_line("\n\n\n\n")
    testing.assert_equal(widest_line, 0)


def main() raises -> None:
    run_suite(TestSuite.discover_tests[__functions_in_module()]())
