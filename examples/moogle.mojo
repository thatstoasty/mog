
import mog


def render_pixels(style: mog.Style, width: Int) -> String:
    return style.render("  " * width)


comptime newline = ord("\n")
comptime NAME = """          .         .                                             
         ,8.       ,8.           ,o888888o.         ,o888888o.    
        ,888.     ,888.       . 8888     `88.      8888     `88.  
       .`8888.   .`8888.     ,8 8888       `8b  ,8 8888       `8. 
      ,8.`8888. ,8.`8888.    88 8888        `8b 88 8888           
     ,8'8.`8888,8^8.`8888.   88 8888         88 88 8888           
    ,8' `8.`8888' `8.`8888.  88 8888         88 88 8888           
   ,8'   `8.`88'   `8.`8888. 88 8888        ,8P 88 8888   8888888 
  ,8'     `8.`'     `8.`8888.`8 8888       ,8P  `8 8888       .8' 
 ,8'       `8        `8.`8888.` 8888     ,88'      8888     ,88'  
,8'         `         `8.`8888.  `8888888P'         `8888888P'    """


def main():
    pass
    # # Colors
    # var BACKGROUND = mog.Style()
    # var BODY = mog.Style().background(mog.Color(0xFFFFFF))
    # var BORDER = mog.Style().background(mog.Color(0x000000))
    # var SHADOW = mog.Style().background(mog.Color(0xB5C1C7))
    # var WING = mog.Style().background(mog.Color(0xDE81AF))

    # # 16x22 grid
    # var grid_width = 16
    # var grid_height = 22
    # var builder = String()

    # # line by line painting
    # # 1
    # builder.write(render_pixels(BACKGROUND, 6), render_pixels(BORDER, 1), render_pixels(BACKGROUND, 9), newline)

    # # 2
    # builder.write(render_pixels(BACKGROUND, 5), render_pixels(BORDER, 1), render_pixels(WING, 1), render_pixels(BORDER, 1), render_pixels(BACKGROUND, 8), newline)

    # # 3
    # builder.write(render_pixels(BACKGROUND, 6), render_pixels(BORDER, 1), render_pixels(BACKGROUND, 1), render_pixels(BORDER, 1), render_pixels(BACKGROUND, 7), newline)

    # # 4
    # builder.write(render_pixels(BACKGROUND, 3), render_pixels(BORDER, 2), render_pixels(BACKGROUND, 3), render_pixels(BORDER, 1), render_pixels(BACKGROUND, 2), render_pixels(BORDER, 2), render_pixels(BACKGROUND, 3), newline)

    # # 5
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 2))
    # builder.write(render_pixels(BORDER, 6))
    # builder.write(render_pixels(SHADOW, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 6
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 4))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 7
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 2))
    # builder.write(render_pixels(BODY, 6))
    # builder.write(render_pixels(SHADOW, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 8
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 8))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 9
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 8))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 10
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 8))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 11
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 2))
    # builder.write(render_pixels(BODY, 4))
    # builder.write(render_pixels(BORDER, 2))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 12
    # builder.write(render_pixels(BORDER, 3))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 1))
    # builder.write(render_pixels(BORDER, 2))
    # builder.write(render_pixels(BODY, 2))
    # builder.write(render_pixels(BORDER, 2))
    # builder.write(render_pixels(BODY, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 3))
    # builder.write(newline)

    # # 13
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BODY, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BODY, 2))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(newline)

    # # 14
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 3))
    # builder.write(render_pixels(WING, 2))
    # builder.write(render_pixels(BODY, 3))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(newline)

    # # 15
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 2))
    # builder.write(render_pixels(WING, 2))
    # builder.write(render_pixels(BODY, 2))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 2))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(newline)

    # # 15
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BODY, 10))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(WING, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(newline)

    # # 15
    # builder.write(render_pixels(BACKGROUND, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 10))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 1))
    # builder.write(newline)

    # # 16
    # builder.write(render_pixels(BACKGROUND, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BODY, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 8))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 1))
    # builder.write(newline)

    # # 17
    # builder.write(render_pixels(BACKGROUND, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BODY, 8))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 1))
    # builder.write(newline)

    # # 18
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 2))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BODY, 1))
    # builder.write(render_pixels(SHADOW, 4))
    # builder.write(render_pixels(BODY, 1))
    # builder.write(render_pixels(SHADOW, 1))
    # builder.write(render_pixels(BORDER, 2))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # 19
    # builder.write(render_pixels(BACKGROUND, 3))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BODY, 3))
    # builder.write(render_pixels(SHADOW, 2))
    # builder.write(render_pixels(BODY, 3))
    # builder.write(render_pixels(BORDER, 1))
    # builder.write(render_pixels(BACKGROUND, 3))
    # builder.write(newline)

    # # 20
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(render_pixels(BORDER, 12))
    # builder.write(render_pixels(BACKGROUND, 2))
    # builder.write(newline)

    # # Name
    # var border_style = mog.Style().padding(2, 4)
    # var name_style = mog.Style().foreground(mog.Color(0xF25D94)).padding_left(2)
    # var content = mog.join_horizontal(
    #     mog.center,
    #     builder,
    #     name_style.render(NAME)
    # )

    # print(border_style.render(content))
