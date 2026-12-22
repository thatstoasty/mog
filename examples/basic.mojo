import mog
from mog import Padding, Emphasis


def main():
    var style = (
        mog.Style(
            width=22,
            foreground=mog.Color(0xFAFAFA),
            background=mog.Color(0x7D56F4),
        )
        .bold()
        .padding(top=2, left=4)
    )

    print(style.render("Hello, Mojo"))
