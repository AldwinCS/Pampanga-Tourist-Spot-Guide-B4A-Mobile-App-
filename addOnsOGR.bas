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
	Private cbAdd1Day As CheckBox
	Private cbAux As CheckBox
	Private cbBB As CheckBox
	Private cbNene As CheckBox
	Private cbPremiumVilla As CheckBox
	Private cbTuscan As CheckBox
	Private etUpdatedPrice As EditText
	Private lPax As Label
	
	Dim paxValue = 1 As Int
	Dim addOnPrice As Int = 0
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layAddOnsOGR")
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

Private Sub cbTuscan_CheckedChange(Checked As Boolean)
	If cbTuscan.Checked Then
		addOnPrice = addOnPrice + 400
	Else
		addOnPrice = addOnPrice - 400
	End If
	UpdatePrice
End Sub

Private Sub cbPremiumVilla_CheckedChange(Checked As Boolean)
	If cbPremiumVilla.Checked Then
		addOnPrice = addOnPrice + 900
	Else
		addOnPrice = addOnPrice - 900
	End If
	UpdatePrice
End Sub

Private Sub cbNene_CheckedChange(Checked As Boolean)
	If cbNene.Checked Then
		addOnPrice = addOnPrice + 1500
	Else
		addOnPrice = addOnPrice - 1500
	End If
	UpdatePrice
End Sub

Private Sub cbBB_CheckedChange(Checked As Boolean)
	If cbBB.Checked Then
		addOnPrice = addOnPrice + 250
	Else
		addOnPrice = addOnPrice - 250
	End If
	UpdatePrice
End Sub

Private Sub cbAux_CheckedChange(Checked As Boolean)
	If cbAux.Checked Then
		addOnPrice = addOnPrice + 790
	Else
		addOnPrice = addOnPrice - 790
	End If
	UpdatePrice
End Sub

Private Sub cbAdd1Day_CheckedChange(Checked As Boolean)
	If cbAdd1Day.Checked Then
		addOnPrice = addOnPrice + 1000
	Else
		addOnPrice = addOnPrice - 1000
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
	If cbPremiumVilla.Checked = False And cbNene.Checked = False And cbAux.Checked = False And cbAdd1Day.Checked = False And cbBB.Checked = False And cbTuscan.Checked = False Then
		MsgboxAsync("Choose some AddOns", "ERROR")
	Else
		Msgbox2Async("Proceed to Checkout?", "NOTICE", "Yes", "", "No", Null, False)
		Wait For Msgbox_Result (Result As Int)
		If Result = DialogResponse.POSITIVE Then
			Main.PackageType = "SM Pampanga, Package B"
			Main.PackagePrice = etUpdatedPrice.Text
			cbPremiumVilla.Checked = False
			cbNene.Checked = False
			cbAux.Checked = False
			cbAdd1Day.Checked = False
			cbBB.Checked = False
			cbTuscan.Checked = False
			addOnPrice = 0
			etUpdatedPrice.Text = ""
			lPax.Text = ""
			StartActivity(Checkout)
			Activity.Finish
		End If
	End If
End Sub