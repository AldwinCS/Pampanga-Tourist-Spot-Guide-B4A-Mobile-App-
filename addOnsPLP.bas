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
	Private cbFunRanch As CheckBox
	Private cbGym As CheckBox
	Private cbJumpYard As CheckBox
	Private cbLazerMaxx As CheckBox
	Private cbSnacks As CheckBox
	Private cbSocks As CheckBox
	Private etUpdatedPrice As EditText
	Private lPax As Label
	
	Dim paxValue = 1 As Int
	Dim addOnPrice As Int = 0
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layAddOnsPLP")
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

Private Sub cbSocks_CheckedChange(Checked As Boolean)
	If cbSocks.Checked Then
		addOnPrice = addOnPrice + 180
	Else
		addOnPrice = addOnPrice - 180
	End If
	UpdatePrice
End Sub

Private Sub cbSnacks_CheckedChange(Checked As Boolean)
	If cbSnacks.Checked Then
		addOnPrice = addOnPrice + 150
	Else
		addOnPrice = addOnPrice - 150
	End If
	UpdatePrice
End Sub

Private Sub cbLazerMaxx_CheckedChange(Checked As Boolean)
	If cbLazerMaxx.Checked Then
		addOnPrice = addOnPrice + 250
	Else
		addOnPrice = addOnPrice - 250
	End If
	UpdatePrice
End Sub

Private Sub cbJumpYard_CheckedChange(Checked As Boolean)
	If cbJumpYard.Checked Then
		addOnPrice = addOnPrice + 150
	Else
		addOnPrice = addOnPrice - 150
	End If
	UpdatePrice
End Sub

Private Sub cbGym_CheckedChange(Checked As Boolean)
	If cbGym.Checked Then
		addOnPrice = addOnPrice + 300
	Else
		addOnPrice = addOnPrice - 300
	End If
	UpdatePrice
End Sub

Private Sub cbFunRanch_CheckedChange(Checked As Boolean)
	If cbFunRanch.Checked Then
		addOnPrice = addOnPrice + 190
	Else
		addOnPrice = addOnPrice - 190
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
	If cbJumpYard.Checked = False And cbFunRanch.Checked = False And cbLazerMaxx.Checked = False And cbSocks.Checked = False And cbSnacks.Checked = False And cbGym.Checked = False Then
		MsgboxAsync("Choose some AddOns", "ERROR")
	Else
		Msgbox2Async("Proceed to Checkout?", "NOTICE", "Yes", "", "No", Null, False)
		Wait For Msgbox_Result (Result As Int)
		If Result = DialogResponse.POSITIVE Then
			Main.PackageType = "SM Pampanga, Package B"
			Main.PackagePrice = etUpdatedPrice.Text
			cbJumpYard.Checked = False
			cbFunRanch.Checked = False
			cbLazerMaxx.Checked = False
			cbSocks.Checked = False
			cbSnacks.Checked = False
			cbGym.Checked = False
			addOnPrice = 0
			etUpdatedPrice.Text = ""
			lPax.Text = ""
			StartActivity(Checkout)
			Activity.Finish
		End If
	End If
End Sub