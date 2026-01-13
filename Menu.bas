B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Activity
Version=12.8
@EndOfDesignText@
#Region  Activity Attributes 
	#FullScreen: False
	#IncludeTitle: False
#End Region

Sub Process_Globals
	'These global variables will be declared once when the application starts.
	'These variables can be accessed from all modules.
	

End Sub

Sub Globals
	'These global variables will be redeclared each time the activity is created.
	'These variables can only be accessed from this module.

	Private ScrollView1 As ScrollView
	Private Panel1 As Panel
	Private btnCC As Button
	Private btnMcdo As Button
	Private btnOGR As Button
	Private btnPLP As Button
	Private btnSMP As Button
	Private btnVAF As Button
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("ScrollView")
	ScrollView1.Panel.LoadLayout("layPage2")
	ScrollView1.Panel.Height = Panel1.Height
	

	
	
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub


Private Sub btnVAF_Click
	StartActivity(VillaAlfredo)
End Sub

Private Sub btnSMP_Click
	StartActivity(SmPampanga)
End Sub

Private Sub btnPLP_Click
	StartActivity(PaseoLasPalmas)
End Sub

Private Sub btnOGR_Click
	StartActivity(OrchidGarden)
End Sub

Private Sub btnMcdo_Click
	StartActivity(Mcdo)
End Sub

Private Sub btnCC_Click
	StartActivity(CasaCabalen)
End Sub