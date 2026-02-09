^+t::{
	TransDegree := WinGetTransparent("A")
	
	;MsgBox(TransDegree)
	
	if TransDegree=""{
		WinSetTransparent 217, "A"
	}
	
	else if TransDegree=217{
		WinSetTransparent 179, "A"
	}

	else if TransDegree=179{
		WinSetTransparent 128, "A"
	}

	else if TransDegree=128{
		WinSetTransparent "off", "A"
	}

}