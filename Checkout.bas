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

	Private btnReturn As Button
	Private etCodeCO As EditText
	Private etDateCO As EditText
	Private etDiscountedPriceCO As EditText
	Private etNameCO As EditText
	Private etPaymentCO As EditText
	Private lPackageCO As Label
	Private lPackagePrice As Label
	Private btnVerify As Button
	Private btnConfirm As Button
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Do not forget to load the layout file created with the visual designer.
	Activity.LoadLayout("layCheckout")
	lPackageCO.Text = Main.PackageType
	lPackagePrice.Text =  "₱" & Main.PackagePrice
End Sub

Sub Activity_Resume
End Sub

Sub Activity_Pause (UserClosed As Boolean)
End Sub

Private Sub btnReturn_Click
	Msgbox2Async("Would you like to return?", "RETURN?", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		ClearFields
		Activity.Finish
	End If
End Sub


Private Sub btnVerify_Click
	If etCodeCO.Text = "FTksf2" Then
		Dim packagePriceText As String = lPackagePrice.Text.Replace("₱", "").Replace(",", "").Trim
		Dim packagePriceNumeric As Int = packagePriceText
		Dim discountedPrice As Double = 0.90 * packagePriceNumeric
		etDiscountedPriceCO.Text = "₱" & NumberFormat(discountedPrice, 1, 2)
	Else If etCodeCO.Text = "" Then
		ToastMessageShow("Enter a voucher code.", True)
	Else
		etDiscountedPriceCO.Text = ""
		etCodeCO.Text = ""
		ToastMessageShow("This voucher code cannot be found.", True)
	End If
End Sub

Private Sub btnConfirm_Click
	Msgbox2Async("Confirm Transaction?", "CONFIRM?", "Yes", "", "No", Null, False)
	Wait For Msgbox_Result (Result As Int)
	If Result = DialogResponse.POSITIVE Then
		If etPaymentCO.Text = "" Or etNameCO.Text = "" Or etDateCO.Text = "" Then
			MsgboxAsync("Please Enter your Details", "ERROR")
			Return
		End If
        
		' Parse payment amount as an integer
		Dim paymentAmount As Int = etPaymentCO.Text
		' Remove currency symbol and commas, then parse package price as an integer
		Dim packagePriceText As String = lPackagePrice.Text.Replace("₱", "").Replace(",", "").Trim
		Dim packagePriceNumeric As Int = packagePriceText
		Dim finalPrice As Int
        
		If etDiscountedPriceCO.Text <> "" Then
			' Remove currency symbol and commas, then parse discounted price as an integer
			finalPrice = etDiscountedPriceCO.Text.Replace("₱", "").Replace(",", "").Trim
		Else
			finalPrice = packagePriceNumeric
		End If
        
		If paymentAmount < finalPrice Then
			MsgboxAsync("Insufficient Payment", "ERROR")
		Else
			Main.changeOD = paymentAmount - finalPrice
			Main.priceOD = finalPrice
			Main.nameOD = etNameCO.Text
			Main.paymentOD = paymentAmount
			Main.dateOD = etDateCO.Text
			Main.packageOD = lPackageCO.Text
            
			ClearFields
            
			StartActivity(OrderConfirmation)
			Activity.Finish
		End If
	End If
End Sub

Private Sub ClearFields
    etNameCO.Text = ""
    etPaymentCO.Text = ""
    etDateCO.Text = ""
    etCodeCO.Text = ""
    etDiscountedPriceCO.Text = ""
End Sub

