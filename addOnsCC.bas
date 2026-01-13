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
	Private cbBagoong As CheckBox
	Private cbBeef As CheckBox
	Private cbBeringhe As CheckBox
	Private cbDinuguan As CheckBox
	Private cbPorkSisig As CheckBox
	Private cbTalangka As CheckBox
	Private etUpdatedPrice As EditText
	Private lPax As Label
	
	Dim paxValue = 1 As Int
	Dim addOnPrice As Int = 0
	
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layAddOnsCC")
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

Private Sub cbTalangka_CheckedChange(Checked As Boolean)
	If cbTalangka.Checked Then
		addOnPrice = addOnPrice + 315
	Else
		addOnPrice = addOnPrice - 315
	End If
	UpdatePrice
End Sub

Private Sub cbPorkSisig_CheckedChange(Checked As Boolean)
	If cbPorkSisig.Checked Then
		addOnPrice = addOnPrice + 300
	Else
		addOnPrice = addOnPrice - 300
	End If
	UpdatePrice
End Sub

Private Sub cbDinuguan_CheckedChange(Checked As Boolean)
	If cbDinuguan.Checked Then
		addOnPrice = addOnPrice + 280
	Else
		addOnPrice = addOnPrice - 280
	End If
	UpdatePrice
End Sub

Private Sub cbBeringhe_CheckedChange(Checked As Boolean)
	If cbBeringhe.Checked Then
		addOnPrice = addOnPrice + 960
	Else
		addOnPrice = addOnPrice - 960
	End If
	UpdatePrice
End Sub

Private Sub cbBeef_CheckedChange(Checked As Boolean)
	If cbBeef.Checked Then
		addOnPrice = addOnPrice + 370
	Else
		addOnPrice = addOnPrice - 370
	End If
	UpdatePrice
End Sub

Private Sub cbBagoong_CheckedChange(Checked As Boolean)
	If cbBagoong.Checked Then
		addOnPrice = addOnPrice + 580
	Else
		addOnPrice = addOnPrice - 580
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
	If cbBeef.Checked = False And cbDinuguan.Checked = False And cbPorkSisig.Checked = False And cbTalangka.Checked = False And cbBeringhe.Checked = False And cbBagoong.Checked = False Then
		MsgboxAsync("Choose some AddOns", "ERROR")
	Else
		Msgbox2Async("Proceed to Checkout?", "NOTICE", "Yes", "", "No", Null, False)
		Wait For Msgbox_Result (Result As Int)
		If Result = DialogResponse.POSITIVE Then
			Main.PackageType = "SM Pampanga, Package B"
			Main.PackagePrice = etUpdatedPrice.Text
			cbBeef.Checked = False
			cbDinuguan.Checked = False
			cbPorkSisig.Checked = False
			cbTalangka.Checked = False
			cbBeringhe.Checked = False
			cbBagoong.Checked = False
			addOnPrice = 0
			etUpdatedPrice.Text = ""
			lPax.Text = ""
			StartActivity(Checkout)
			Activity.Finish
		End If
	End If
End Sub