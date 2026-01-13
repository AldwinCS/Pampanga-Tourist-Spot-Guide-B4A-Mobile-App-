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

	
	Private btnDone As Button
	Private lChangeF As Label
	Private lDateF As Label
	Private lNameF As Label
	Private lPackageF As Label
	Private lPaymentF As Label
	Private lPDisplay As Label
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layOrderDetails")
	 lDateF.Text = Main.dateOD
 	 lNameF.Text = Main.nameOD 
	 lPackageF.Text = Main.packageOD
	 lPaymentF.Text = "₱" & Main.PaymentOD 
	lPDisplay.Text = "₱" & Main.priceOD
	lChangeF.Text = "₱" & Main.changeOD 
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub


Private Sub btnDone_Click
	Msgbox2Async("Return to Homepage?", "NOTICE", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		Main.dateOD = ""
		Main.changeOD = ""
		Main.nameOD = ""
		Main.packageOD = ""
		Main.priceOD = 0
		Main.PackagePrice = 0
		Main.PackageType = ""
		Main.paymentOD = ""
		Main.CalDiscountedPrice = 0
		
		StartActivity(Menu)
		Activity.Finish
	End If
End Sub