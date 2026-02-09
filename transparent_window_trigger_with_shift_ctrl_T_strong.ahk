; Ctrl+Shift+T
^+t::
{
    TransDegree := WinGetTransparent("A")

    if (TransDegree = "")
        WinSetTransparent(128, "A")
    else if (TransDegree = 128)
        WinSetTransparent(92, "A")
    else if (TransDegree = 92)
        WinSetTransparent(64, "A")
    else if (TransDegree = 64)
        WinSetTransparent("Off", "A")
}

; -------------------------
; FUNCTIONS
; -------------------------

BorderlessWindow(WinTitle := "")
{
    if (WinTitle = "")
        WinTitle := WinGetTitle("A")

    if WinExist(WinTitle)
    {
        WinSetStyle("-0xC00000", WinTitle) ; hide title bar
        WinSetStyle("-0x800000", WinTitle) ; hide thin-line border
        WinSetStyle("-0x400000", WinTitle) ; hide dialog frame
        WinSetStyle("-0x40000",  WinTitle) ; hide thickframe/sizebox
    }
}

TitleBar(WinTitle := "")
{
    if (WinTitle = "")
        WinTitle := WinGetTitle("A")

    if WinExist(WinTitle)
        WinSetStyle("^0xC00000", WinTitle) ; toggle title bar
}