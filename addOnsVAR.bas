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
	Private cb1Night As CheckBox
	Private cbAddtionalPax As CheckBox
	Private cbLargeVilla As CheckBox
	Private cbPhoto As CheckBox
	Private cbPremiumVilla As CheckBox
	Private cbSiken As CheckBox
	Private etUpdatedPrice As EditText
	
	Dim paxValue = 1 As Int
	Dim addOnPrice As Int = 0
	Private lPax As Label
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layAddOnsVAR")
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

Private Sub cbSiken_CheckedChange(Checked As Boolean)
	If cbSiken.Checked Then
		addOnPrice = addOnPrice + 650
	Else
		addOnPrice = addOnPrice - 650
	End If
	UpdatePrice
End Sub

Private Sub cbPremiumVilla_CheckedChange(Checked As Boolean)
	If cbPremiumVilla.Checked Then
		addOnPrice = addOnPrice + 2500
	Else
		addOnPrice = addOnPrice - 2500
	End If
	UpdatePrice
End Sub

Private Sub cbPhoto_CheckedChange(Checked As Boolean)
	If cbPhoto.Checked Then
		addOnPrice = addOnPrice + 450
	Else
		addOnPrice = addOnPrice - 450
	End If
	UpdatePrice
End Sub

Private Sub cbLargeVilla_CheckedChange(Checked As Boolean)
	If cbLargeVilla.Checked Then
		addOnPrice = addOnPrice + 1500
	Else
		addOnPrice = addOnPrice - 1500
	End If
	UpdatePrice
End Sub

Private Sub cbAddtionalPax_CheckedChange(Checked As Boolean)
	If cbAddtionalPax.Checked Then
		addOnPrice = addOnPrice + 300
	Else
		addOnPrice = addOnPrice - 300
	End If
	UpdatePrice
End Sub

Private Sub cb1Night_CheckedChange(Checked As Boolean)
	If cb1Night.Checked Then
		addOnPrice = addOnPrice + 500
	Else
		addOnPrice = addOnPrice - 500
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
	If cbSiken.Checked = False And cbAddtionalPax.Checked = False And cb1Night.Checked = False And cbLargeVilla.Checked = False And cbPremiumVilla.Checked = False And cb1Night.Checked = False Then
		MsgboxAsync("Choose some AddOns", "ERROR")
	Else
		Msgbox2Async("Proceed to Checkout?", "NOTICE", "Yes", "", "No", Null, False)
		Wait For Msgbox_Result (Result As Int)
		If Result = DialogResponse.POSITIVE Then
			Main.PackageType = "SM Pampanga, Package B"
			Main.PackagePrice = etUpdatedPrice.Text
			cbAddtionalPax.Checked = False
			cb1Night.Checked = False
			cbLargeVilla.Checked = False
			cbPremiumVilla.Checked = False
			cbPhoto.Checked = False
			cbSiken.Checked = False
			addOnPrice = 0
			etUpdatedPrice.Text = ""
			lPax.Text = ""
			StartActivity(Checkout)
			Activity.Finish
		End If
	End If
End Sub