Dim PASSWORD
PASSWORD = "YOUR_PASSWORD"

Set WshShell = WScript.CreateObject("WScript.Shell")

' Start Cisco Secure Client
WshShell.Run """C:\Program Files (x86)\Cisco\Cisco Secure Client\UI\csc_ui.exe"""
WScript.Sleep 1500

' Activate the Cisco window
WshShell.AppActivate "Cisco Secure Client"
WScript.Sleep 800

' Navigate to password field
WshShell.SendKeys "{TAB}"
WshShell.SendKeys "{TAB}"
WshShell.SendKeys "{ENTER}"
WScript.Sleep 1200

' Enter password and press Enter
WshShell.SendKeys PASSWORD
WshShell.SendKeys "{ENTER}"

' Wait for the Terms of Use / Acceptance popup to appear
WScript.Sleep 800

' Accept the usage conditions by pressing Enter
WshShell.SendKeys "{ENTER}"

' Optional: additional wait if needed
' WScript.Sleep 500
' WshShell.SendKeys "{ENTER}"

' Function to copy password to clipboard
Function ClipBoard(input)
    If IsNull(input) Then
        ClipBoard = CreateObject("HTMLFile").parentWindow.clipboardData.getData("Text")
        If IsNull(ClipBoard) Then ClipBoard = ""
    Else
        CreateObject("WScript.Shell").Run _
          "mshta.exe javascript:eval(""document.parentWindow.clipboardData.setData('text','" _
          & Replace(Replace(Replace(input, "'", "\\u0027"), """","\\u0022"),Chr(13),"\\r\\n") & "');window.close()"")", _
          0,True
    End If
End Function

' Copy password to clipboard
ClipBoard(PASSWORD)
