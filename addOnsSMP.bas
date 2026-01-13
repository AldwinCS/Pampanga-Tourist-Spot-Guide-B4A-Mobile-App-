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
	Private cb1Week As CheckBox
	Private cb3D2N As CheckBox
	Private cb4D3B As CheckBox
	Private cbCinemaTicket As CheckBox
	Private cbDinner As CheckBox
	Private cbSkyranchRides As CheckBox
	Private lPax As Label
	
	Private etUpdatedPrice As EditText

	' Additional variables for add-ons prices
	Dim paxValue = 1 As Int
	Dim addOnPrice As Int = 0
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer. For example:
	'Activity.LoadLayout("Layout1")
	Activity.LoadLayout("layAddOnsSMP")
	lPax.Text = paxValue
	UpdatePrice
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub

Private Sub cbSkyranchRides_CheckedChange(Checked As Boolean)
	If cbSkyranchRides.Checked Then
		addOnPrice = addOnPrice + 450
	Else
		addOnPrice = addOnPrice - 450
	End If
	UpdatePrice
End Sub

Private Sub cbDinner_CheckedChange(Checked As Boolean)
	If cbDinner.Checked Then
		addOnPrice = addOnPrice + 899
	Else
		addOnPrice = addOnPrice - 899
	End If
	UpdatePrice
End Sub

Private Sub cbCinemaTicket_CheckedChange(Checked As Boolean)
	If cbCinemaTicket.Checked Then
		addOnPrice = addOnPrice + 300
	Else
		addOnPrice = addOnPrice - 300
	End If
	UpdatePrice
End Sub

Private Sub cb4D3B_CheckedChange(Checked As Boolean)
	If cb4D3B.Checked Then
		addOnPrice = addOnPrice + 1800
	Else
		addOnPrice = addOnPrice - 1800
	End If
	UpdatePrice
End Sub

Private Sub cb3D2N_CheckedChange(Checked As Boolean)
	If cb3D2N.Checked Then
		addOnPrice = addOnPrice + 1000
	Else
		addOnPrice = addOnPrice - 1000
	End If
	UpdatePrice
End Sub

Private Sub cb1Week_CheckedChange(Checked As Boolean)
	If cb1Week.Checked Then
		addOnPrice = addOnPrice + 3500
	Else
		addOnPrice = addOnPrice - 3500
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

Private Sub UpdatePrice
	Dim updatedPrice As Int
	updatedPrice = paxValue * Main.PackagePrice + addOnPrice
	etUpdatedPrice.Text = updatedPrice
End Sub

Private Sub btnCheckout_Click
	If cbCinemaTicket.Checked = False And cbDinner.Checked = False And cbSkyranchRides.Checked = False And cb4D3B.Checked = False And cb3D2N.Checked = False And cb1Week.Checked = False Then 
		MsgboxAsync("Choose some AddOns", "ERROR")
		Else
	Msgbox2Async("Proceed to Checkout?", "NOTICE", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		Main.PackageType = "SM Pampanga, Package B"
			Main.PackagePrice = etUpdatedPrice.Text
			cbSkyranchRides.Checked = False
			cbDinner.Checked = False
			cb4D3B.Checked = False
			cb3D2N.Checked = False
			cb1Week.Checked = False
			cbCinemaTicket.Checked = False
			addOnPrice = 0
			etUpdatedPrice.Text = ""
			lPax.Text = ""
		StartActivity(Checkout)
			Activity.Finish
		End If
	End If
End Sub
