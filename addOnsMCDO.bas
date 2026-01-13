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

	Private btnCheckout As Button
	Private btnMinus As Button
	Private btnPlus As Button
	Private btnReturn As Button
	Private cbAdd1Days As CheckBox
	Private cbAdd2Days As CheckBox
	Private cbBundle As CheckBox
	Private cbKalesa As CheckBox
	Private cbMontrose As CheckBox
	Private cbStancliks As CheckBox
	Private etUpdatedPrice As EditText
	Private lPax As Label
	
	Dim paxValue = 1 As Int
	Dim addOnPrice As Int = 0
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layAddOnsMCDO")
	lPax.Text = paxValue
	UpdatePrice
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub

Private Sub UpdatePrice
	Dim updatedPrice As Int
	updatedPrice = paxValue * Main.PackagePrice + addOnPrice
	etUpdatedPrice.Text = updatedPrice
End Sub

Private Sub cbStancliks_CheckedChange(Checked As Boolean)
	If cbStancliks.Checked Then
		addOnPrice = addOnPrice + 250
	Else
		addOnPrice = addOnPrice - 250
	End If
	UpdatePrice
End Sub

Private Sub cbMontrose_CheckedChange(Checked As Boolean)
	If cbMontrose.Checked Then
		addOnPrice = addOnPrice + 1500
	Else
		addOnPrice = addOnPrice - 1500
	End If
	UpdatePrice
End Sub

Private Sub cbKalesa_CheckedChange(Checked As Boolean)
	If cbKalesa.Checked Then
		addOnPrice = addOnPrice + 450
	Else
		addOnPrice = addOnPrice - 450
	End If
	UpdatePrice
End Sub

Private Sub cbBundle_CheckedChange(Checked As Boolean)
	If cbBundle.Checked Then
		addOnPrice = addOnPrice + 980
	Else
		addOnPrice = addOnPrice - 980
	End If
	UpdatePrice
End Sub

Private Sub cbAdd2Days_CheckedChange(Checked As Boolean)
	If cbAdd2Days.Checked Then
		addOnPrice = addOnPrice + 780
	Else
		addOnPrice = addOnPrice - 780
	End If
	UpdatePrice
End Sub

Private Sub cbAdd1Days_CheckedChange(Checked As Boolean)
	If cbAdd1Days.Checked Then
		addOnPrice = addOnPrice + 400
	Else
		addOnPrice = addOnPrice - 400
	End If
	UpdatePrice
End Sub

Private Sub btnReturn_Click
	Msgbox2Async("Would you like to return?", "RETURN?", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		Activity.Finish
	End If
End Sub

Private Sub btnPlus_Click
	paxValue = paxValue + 1
	lPax.Text = paxValue
	UpdatePrice
End Sub

Private Sub btnMinus_Click
	If paxValue > 1 Then
		paxValue = paxValue - 1
		lPax.Text = paxValue
		UpdatePrice
	End If
End Sub

Private Sub btnCheckout_Click
	If cbBundle.Checked = False And cbStancliks.Checked = False And cbKalesa.Checked = False And cbMontrose.Checked = False And cbAdd1Days.Checked = False And cbAdd2Days.Checked = False Then
		MsgboxAsync("Choose some AddOns", "ERROR")
	Else
		Msgbox2Async("Proceed to Checkout?", "NOTICE", "Yes", "", "No", Null, False)
		Wait For Msgbox_Result (Result As Int)
		If Result = DialogResponse.POSITIVE Then
			Main.PackageType = "SM Pampanga, Package B"
			Main.PackagePrice = etUpdatedPrice.Text
			cbBundle.Checked = False
			cbStancliks.Checked = False
			cbKalesa.Checked = False
			cbMontrose.Checked = False
			cbAdd1Days.Checked = False
			cbAdd2Days.Checked = False
			addOnPrice = 0
			etUpdatedPrice.Text = ""
			lPax.Text = ""
			StartActivity(Checkout)
		 	Activity.Finish
		End If
	End If
End Sub