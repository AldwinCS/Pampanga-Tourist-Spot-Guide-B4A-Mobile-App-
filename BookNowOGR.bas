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

	Private btnPackage1 As Button
	Private btnPackage2 As Button
	Private btnReturn As Button
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layOGRbn")
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub


Private Sub btnReturn_Click
	Msgbox2Async("Would you like to return to the homepage?", "CANCEL?", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		StartActivity(Menu)
		Activity.Finish
	End If
End Sub

Private Sub btnPackage2_Click
	Msgbox2Async("Would you like to upgrade your package with any add-ons?", "NOTICE", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		Main.PackageType = "Orchid Gardens Resort, Package B"
		Main.PackagePrice = 1399  
		StartActivity(addOnsOGR)
	Else
		Main.PackageType = "Orchid Gardens Resort, Package B"
		Main.PackagePrice = 1399
		StartActivity(Checkout)
	End If
End Sub

Private Sub btnPackage1_Click
	Msgbox2Async("Would you like to upgrade your package with any add-ons?", "NOTICE", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		Main.PackageType = "Orchid Gardens Resort, Package A"
		Main.PackagePrice = 599 
		StartActivity(addOnsOGR)
	Else
		Main.PackageType = "Orchid Gardens Resort, Package A"
		Main.PackagePrice = 599
		StartActivity(Checkout)
	End If
End Sub