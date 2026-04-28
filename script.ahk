#NoEnv
#include UDF.ahk
#CommentFlag //
Global key
Global VucNickname
Global VucDolzhnost

Global Server = "http://testapi/"

Global WinWidth := 300
Global WinHeight := 300
Global XPos := (A_ScreenWidth - WinWidth) / 2
Global YPos := (A_ScreenHeight - WinHeight) / 2
RegRead, GamePathAmazing, HKEY_CURRENT_USER, SOFTWARE\Amazing\vcn\Online\Settings, GamePath
CustomColor3 := "EEAA99"

global ChatLogTxt := GamePathAmazing . "Amazing Online\PC\amazing\chatlog.txt"
CheckAndReadKey()
global isOpen := false

Numpad7::
	if(!isOpen){
		isOpen := true
		Gui, Destroy
		MainGui(XPos, YPos, WinWidth, WinHeight)
		SendChat("/me открыл КПК")
		sleep, 1000
		SendChat("/me авторизовался как " . VucDolzhnost . " ВУЦ")
		sleep, 1000
		SendChat("/me начал вводить корректировки")
	}
	else{
		isOpen := false
		Gui, Destroy
		SendChat("/me деавторизовался")
		sleep, 1000
		SendChat("/me закрыл КПК")
	}
return

//Проверим

Поиск:
    Gui, Destroy
	FindGui(XPos, YPos, WinWidth, WinHeight)
return


StartSearch:
Gui, Submit, NoHide
playerName := GetPlayerNameByID(SearchInput)
	if(!playerName)
		ErrorGui("Ошибка","Не удалось найти такого игрока")
	else{
		SendChat("/me начал искать в реестре КМБ военнослужающего с жетоном " . SearchInput)
		ErrorGui("", GoogleSheetFind(playerName))
		
	}
return

StartAdd:
Gui, Submit, NoHide
playerName := GetPlayerNameByID(AddInput)
	if(!playerName)
		ErrorGui("Ошибка","Не удалось найти такого игрока")
	else
		AskAddGui(playerName)
return

StartAddAttet:
Gui, Submit, NoHide
playerName := GetPlayerNameByID(AddAttetInput)
	if(!playerName)
		ErrorGui("Ошибка","Не удалось найти такого игрока")
	else
		AskAddAttetGui(playerName)
return

GoogleSheet:
Gui, Submit, NoHide
	resp := GoogleSheetAdd(AskAddInput, Opt1, Opt2, Opt3, Opt4)
	if(resp == "true")
		ErrorGui("Успешно", AskAddInput . " внесен в таблицу")
	else
		ErrorGui("Ошибка", AskAddInput . " не внесен в таблицу")
return
GoogleSheetAttet:
Gui, Submit, NoHide
	resp := GoogleSheetAddAttet(AskAddAttetInput, OptAttet1)
	if(resp == "true")
		ErrorGui("Успешно", AskAddAttetInput . " внесен в таблицу")
	else
		ErrorGui("Ошибка", AskAddAttetInput . " не внесен в таблицу")
return

GuiClose:
Gui, Destroy
isOpen := false
SendChat("/me деавторизовался")
sleep, 1000
SendChat("/me закрыл КПК")
return

ReturnMain:
Gui, Destroy
MainGui(XPos, YPos, WinWidth, WinHeight)
return

Переаттестация:
	Gui, Destroy
	AddAttetGui(XPos, YPos, WinWidth, WinHeight)

return

Добавить:
	Gui, Destroy
	AddGui(XPos, YPos, WinWidth, WinHeight)
return

ErrorGui(Title ,Desc){
	Gui, Destroy
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    Gui, Color, Black
    WinSet, TransColor, EEAA99 220
	Gui, Font, s12
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
	GUI, ADD, TEXT, x30 y50 w240 h40 Center, %Title%
	GUI, ADD, TEXT, x30 y70 w240 Center, %Desc%
	Gui, Font, cBlack
    Gui, Add, Button, gReturnMain x100 y210 w100 h40, ОК
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}


AskAddGui(Nickname){

	Gui, Destroy
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    Gui, Color, Black
    WinSet, TransColor, EEAA99 220
	Gui, Font, s7
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
	GUI, ADD, TEXT, x30 y50 w240 h40 Center, Добавление КМБ
	Gui, Font, s8 W700
	Gui, Font, cGreen
	GUI, ADD, TEXT, x50 y70 w200 h40 Center, %Nickname%
	GUI, ADD, EDIT, vAskAddInput ReadOnly x0 y0 w1 h1, %Nickname%
	Gui, Font, cWhite
	Gui, Add, Text, x30 y110 w70 Center, Лекция
	Gui, Add, Text, x110 y110 w70 Center, Экскурсия
	Gui, Add, Text, x190 y110 w70 Center, Присяга
	Gui, Add, ComboBox, vOpt1 x30 y130 w70 Choose1 ReadOnly, Прошел|Не прошел
	Gui, Add, ComboBox, vOpt2 x110 y130 w70 Choose1, Прошел|Не прошел
	Gui, Add, ComboBox, vOpt3 x190 y130 w70 Choose1, Сдал|Не сдал
	Gui, Add, Text, x110 y155 w70 Center, КМБ
	Gui, Add, ComboBox, vOpt4 x110 y170 w70 Choose1, Сдал|Не сдал
	Gui, Font, cBlack
    Gui, Add, Button, gGoogleSheet x150 y230 w100 h40, Добавить
    Gui, Add, Button, gReturnMain x45 y230 w100 h40, Отменить
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}

MainGui(Xpos, YPos, WinWidth, WinHeight){
	isOpen := true
	Gui, Destroy
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    WinSet, TransColor, EEAA99 220
	Gui, Font, s7
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
    Gui, Add, Text, x10 y20 w280 Center, Добро пожаловать, %VucNickname%!
    Gui, Add, Text, x10 y40 w280 Center, Ваша должность - %VucDolzhnost%
	
    Gui, Color, Black
    Gui, Add, Button, gПоиск x45 y70 w100 h40, Поиск КМБ
    Gui, Add, Button, gДобавить x155 y70 w100 h40, Добавить КМБ
    Gui, Add, Button, gПереаттестация x45 y120 w100 h40, Переаттестация
    Gui, Add, Button, gДобавить x155 y120 w100 h40, Рация
    Gui, Add, Button, gGuiClose x100 y190 w100 h40, Закрыть
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}

FindGui(Xpos, YPos, WinWidth, WinHeight){
	
	Gui, Destroy
	
//Send {F8 down}  
//Sleep 210  
//Send {F8 up}
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    Gui, Color, Black
    WinSet, TransColor, EEAA99 220
	Gui, Font, s7
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
	GUI, ADD, TEXT, x100 y50 w100 h40, Введите жетон
	Gui, Font, cBlack
    Gui, Add, Edit, vSearchInput x100 y70 w100 h20
    Gui, Add, Button, gStartSearch x100 y110 w100 h40, Искать
    Gui, Add, Button, gReturnMain x100 y170 w100 h40, Назад
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}
AddGui(Xpos, YPos, WinWidth, WinHeight){
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    Gui, Color, Black
    WinSet, TransColor, EEAA99 220
	Gui, Font, s7
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
	GUI, ADD, TEXT, x100 y50 w100 h40, Введите жетон
	Gui, Font, cBlack
    Gui, Add, Edit, vAddInput x100 y70 w100 h20
    Gui, Add, Button, gStartAdd x100 y110 w100 h40, Добавить
    Gui, Add, Button, gReturnMain x100 y170 w100 h40, Назад
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}
KeyAdd:
	Gui, Submit, NoHide
    IniWrite, %KeyInput%, settings.ini, Auth, key
	Reload
return

AddAttetGui(Xpos, YPos, WinWidth, WinHeight){
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    Gui, Color, Black
    WinSet, TransColor, EEAA99 220
	Gui, Font, s7
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
	GUI, ADD, TEXT, x100 y50 w100 h40, Введите жетон
	Gui, Font, cBlack
    Gui, Add, Edit, vAddAttetInput x100 y70 w100 h20
    Gui, Add, Button, gStartAddAttet x100 y110 w100 h40, Добавить
    Gui, Add, Button, gReturnMain x100 y170 w100 h40, Назад
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}

AskAddAttetGui(Nickname){

	Gui, Destroy
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    Gui, Color, Black
    WinSet, TransColor, EEAA99 220
	Gui, Font, s7
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
	GUI, ADD, TEXT, x30 y50 w240 h40 Center, Добавление Переаттестации
	Gui, Font, s8 W700
	Gui, Font, cGreen
	GUI, ADD, TEXT, x50 y70 w200 h40 Center, %Nickname%
	GUI, ADD, EDIT, vAskAddAttetInput ReadOnly x0 y0 w1 h1, %Nickname%
	Gui, Font, cWhite
	Gui, Add, ComboBox, vOptAttet1 x100 y100 w90 Choose1, Сдал|Не сдал 1/3|Не сдал 2/3|Не сдал 3/3
	Gui, Font, cBlack
    Gui, Add, Button, gGoogleSheetAttet x150 y140 w100 h40, Добавить
    Gui, Add, Button, gReturnMain x45 y140 w100 h40, Отменить
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}

KeyGui(){ 
	Gui +LastFound +AlwaysOnTop -Caption +ToolWindow 
    Gui, Color, Black
    WinSet, TransColor, EEAA99 220
	Gui, Font, s7
	Gui, Font, cWhite
	Gui, Font, w%Скорость1%0
	GUI, ADD, TEXT, x100 y50 w100 h40, Введите ключ
	Gui, Font, cBlack
    Gui, Add, Edit, vKeyInput x100 y70 w100 h20
    Gui, Add, Button, gKeyAdd x100 y110 w100 h40, Добавить
    Gui, Add, Button, gGuiClose x100 y170 w100 h40, Закрыть
    Gui, Show, x%XPos% y%YPos% w%WinWidth% h%WinHeight%
}
GetPlayerNameByID(ID) {
	SendChat("/id " . ID)
	sleep, 400
    FileReadCount := 0

    Loop, read, %ChatLogTxt%
        FileReadCount++

    Loop, %FileReadCount%
    {
        idx := FileReadCount - A_Index + 1
        FileReadLine, line, %ChatLogTxt%, %idx%
        if (InStr(line, "Игроки онлайн:")) {
            targetLineIndex := idx + 2
            FileReadLine, line_find, %ChatLogTxt%, %targetLineIndex%

            playerName := ""
            playerID := ""
            temp := line_find

            pos1 := InStr(temp, "]")
            if (pos1 > 0)
            {
                temp := SubStr(temp, pos1 + 1) 
            }
            else
            {
                
                continue
            }


            pos2 := InStr(temp, "[")
            pos3 := InStr(temp, "]")
            if (pos2 > 0 && pos3 > pos2)
            {

                playerID := SubStr(temp, pos2 + 1, pos3 - pos2 - 1)

                playerName := Trim(SubStr(temp, 1, pos2 - 1))
                playerName := Trim(SubStr(temp, 1, InStr(playerName, "{")))
                if (playerID == ID)
                {

                    return playerName
                }
            } else {
                
            }
            break
        }
    }

    return ""
}

ServerSend(Url){
	Http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
	Http.Open("GET", Url, false)
	Http.Send()

	Response := Http.ResponseText
	
	return Response
}

GoogleSheetAddAttet(nickname, opt1){

	Url := Server . "attet.php?key=" . key . "&nickname=" . nickname . "&opt1=" . opt1
	
	return ServerSend(Url)
}
GoogleSheetAdd(nickname, opt1, opt2, opt3, opt4){

	Url := Server . "index.php?key=" . key . "&nickname=" . nickname . "&opt1=" . opt1 . "&opt2=" . opt2 . "&opt3=" . opt3 . "&opt4=" . opt4 
	
	return ServerSend(Url)
}
GoogleSheetFind(nickname){

	Url := Server . "find.php?key=" . key . "&name=" . nickname

	return ServerSend(Url)
}
CheckKey(){

	Url := Server . "check.php?key=" . key
	
	return ServerSend(Url)
}

CheckAndReadKey() {
	IniRead , KeyIni, settings.ini, Auth, key , Default 
    if(!KeyIni)
		KeyGui()
	else
	{
		key := KeyIni
		responseCheck := CheckKey()
		if(responseCheck == "false")
			KeyGui()
		else
		{
			Loop, parse, responseCheck, |, 
			{
				if(A_Index == 1)
					VucNickname := A_LoopField
				else
					VucDolzhnost := A_LoopField
			}
			MainGui(Xpos, YPos, WinWidth, WinHeight)
		}
	}
}
