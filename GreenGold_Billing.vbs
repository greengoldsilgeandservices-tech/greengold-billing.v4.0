Dim objShell, strPath, strFile
Set objShell = CreateObject("WScript.Shell")
strPath = Replace(WScript.ScriptFullName, WScript.ScriptName, "")
strFile = strPath & "GreenGoldBilling.html"

' Try Edge first, then Chrome
On Error Resume Next
objShell.Run "msedge.exe --app=""file:///" & strFile & """ --window-size=1280,800", 1, False
If Err.Number <> 0 Then
    Err.Clear
    objShell.Run "chrome.exe --app=""file:///" & strFile & """ --window-size=1280,800", 1, False
End If
If Err.Number <> 0 Then
    objShell.Run "explorer.exe """ & strFile & """", 1, False
End If
