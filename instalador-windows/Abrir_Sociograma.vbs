' Lanzador del Sociograma CEIP Alcazar y Serrano
' Abre la app en su propia ventana con Chrome o Edge; si no los encuentra, con el navegador predeterminado.
Option Explicit
Dim sh, fso, dir, html, url, cands, c, br, i
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
html = dir & "\Sociograma_CEIP_v2.html"
If Not fso.FileExists(html) Then
  MsgBox "No encuentro el archivo de la aplicacion:" & vbCrLf & html & vbCrLf & vbCrLf & "Vuelve a ejecutar Instalar.bat.", vbExclamation, "Sociograma"
  WScript.Quit 1
End If
url = "file:///" & Replace(Replace(html, "\", "/"), " ", "%20")
br = ""
On Error Resume Next
c = sh.RegRead("HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe\")
If c <> "" And fso.FileExists(c) Then br = c
If br = "" Then
  c = sh.RegRead("HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe\")
  If c <> "" And fso.FileExists(c) Then br = c
End If
If br = "" Then
  c = sh.RegRead("HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe\")
  If c <> "" And fso.FileExists(c) Then br = c
End If
On Error GoTo 0
If br = "" Then
  cands = Array( _
    sh.ExpandEnvironmentStrings("%ProgramFiles%") & "\Google\Chrome\Application\chrome.exe", _
    sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%") & "\Google\Chrome\Application\chrome.exe", _
    sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Google\Chrome\Application\chrome.exe", _
    sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%") & "\Microsoft\Edge\Application\msedge.exe", _
    sh.ExpandEnvironmentStrings("%ProgramFiles%") & "\Microsoft\Edge\Application\msedge.exe")
  For i = 0 To UBound(cands)
    If fso.FileExists(cands(i)) Then br = cands(i) : Exit For
  Next
End If
If br <> "" Then
  sh.Run """" & br & """ --app=""" & url & """", 1, False
Else
  sh.Run """" & html & """", 1, False
End If
