report 60005 "Purchase Register"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'src\Report Layout\purchaseregister.rdl';
    Caption = 'Purchase Register';

    dataset
    {
        //---------------------  PURCHASE INVOICE HEADER  ---------------------

        dataitem("Purch. Inv. Header"; "Purch. Inv. Header")
        {
            RequestFilterFields = "No.", "Posting Date", "Document Date", "Buy-from Vendor No.", "Currency Code";

            column(CompName; CompInfo.Name)
            {

            }

            column(CompAdd; (CompInfo.Address + ',' + CompInfo."Address 2" + ',' + CompInfo.City + '-' + CompInfo."Post Code").Trim())
            {

            }

            column(CompState; CompInfo."State Code")
            {

            }

            column(FromDate; FromDate)
            {

            }

            column(ToDate; ToDate)
            {

            }

            column(LocationCode; LocationCode)
            {

            }

            column(VendorNo; VendorNo)
            {

            }

            column(inv_No; "Purch. Inv. Header"."No.")
            {

            }

            column(Inv_Posting_Date; "Purch. Inv. Header"."Posting Date")
            {

            }

            column(Inv_Month; Inv_Month)
            {

            }

            column(Invoice_No; "Purch. Inv. Header"."No.")
            {

            }

            column(inv_Reference_Invoice_No_; "Purch. Inv. Header"."Reference Invoice No.")
            {

            }

            column(inv_Order_No_; "Purch. Inv. Header"."Order No.")
            {

            }

            column(inv_Bill_of_Entry_No_; "Purch. Inv. Header"."Bill of Entry No.")
            {

            }

            column(inv_Bill_of_Entry_Date; "Purch. Inv. Header"."Bill of Entry Date")
            {

            }

            column(inv_Bill_of_Entry_Value; "Purch. Inv. Header"."Bill of Entry Value")
            {

            }

            column(Location_Code; "Location Code")
            {

            }

            column(Vendor_No; "Purch. Inv. Header"."Buy-from Vendor No.")
            {

            }

            column(Inv_LocationName; Inv_LocationName)
            {

            }

            column(Inv_ExternalDocumentNo; "Purch. Inv. Header"."Vendor Invoice No.")
            {

            }

            column(inv_Buy_from_Vendor_Name; "Purch. Inv. Header"."Buy-from Vendor Name")
            {

            }

            column(inv_Buy_from_City; "Purch. Inv. Header"."Buy-from City")
            {

            }

            column(Inv_VendorState; Vendor."State Code")
            {

            }

            column(Inv_VendorPAN; Vendor."P.A.N. No.")
            {

            }

            column(Inv_GST_Vendor_Type; "Purch. Inv. Header"."GST Vendor Type")
            {

            }

            column(Inv_Vendor_GST_Reg__No_; "Purch. Inv. Header"."Vendor GST Reg. No.")
            {

            }

            column(Inv_VendorCountry; "Purch. Inv. Header"."Buy-from Country/Region Code")
            {

            }

            column(Inv_DueDate; "Purch. Inv. Header"."Due Date")
            {

            }

            column(Inv_Payment_Date; "Purch. Inv. Header"."Payment Date")
            {

            }

            column(InvCurrencyCode; InvCurrencyCode)
            {

            }

            //---------------------  PURCHASE INVOICE LINE  ---------------------

            dataitem("Purch. Inv. Line"; "Purch. Inv. Line")
            {
                RequestFilterFields = "No.", "Buy-from Vendor No.";

                DataItemTableView = sorting("Document No.", "Line No.")
                where(Type = filter(item | "G/L Account" | "charge (item)" | "Fixed Asset"),
                Quantity = filter(<> 0),
                "No." = filter(<> ''));

                DataItemLink = "Document No." = field("No.");

                column(Inv_Line_No_; "Line No.")
                {

                }

                column(Inv_DocumentDate; "Posting Date")
                {

                }

                column(Inv_HSN_SAC_Code; "HSN/SAC Code")
                {

                }

                column(Inv_Quantity; Quantity)
                {

                }

                column(Inv_Unit_of_Measure_Code; "Unit of Measure Code")
                {

                }

                column(Inv_Line_Discount_Amount; "Line Discount Amount")
                {

                }

                column(Inv_Line_Discount; "Purch. Inv. Line"."Line Discount %")
                {

                }

                column(Inv_GRNNo; Inv_GRNNo)
                {

                }

                column(Inv_Type; Type)
                {

                }

                column(Inv_Description; Description)
                {

                }

                column(Inv_TDS_Section_Code; "TDS Section Code")
                {

                }

                column(Inv_InvValueINR; Amount)
                {

                }

                column(Inv_ExchangeRate; Inv_ExchangeRate)
                {

                }

                column(Inv_ITCTaken; Inv_Month)
                {

                }

                column(Inv_2BMonth; Inv_Month)
                {

                }

                column(Inv_2BFY; CopyStr(Year, 1, 4))
                {

                }

                column(Inv_Accounting_Location; "Shortcut Dimension 1 Code")
                {

                }

                column(Inv_UnitCode; "Shortcut Dimension 2 Code")
                {

                }

                column(Inv_GL_AccoutName; Inv_GL_AccoutName)
                {

                }

                column(Inv_GL_AccoutCode; Inv_GL_AccoutCode)
                {

                }

                column(Inv_Voucher_Narration; Inv_Voucher_Narration)
                {

                }

                column(Inv_Item_Category_Code; "Purch. Inv. Line"."Item Category Code")
                {

                }

                column(Inv_ItemCategoryDescription; Inv_ItemCategoryDescription)
                {

                }

                column(Inv_ProductGroupCode; Inv_ProductGroupCode)
                {

                }

                column(Inv_ProductGroupDescription; Inv_ProductGroupDescription)
                {

                }

                column(Inv_GSTBaseAmount; Inv_GSTBaseAmount)
                {

                }

                column(Inv_CGST; Inv_CGST)
                {

                }

                column(Inv_SGST; Inv_SGST)
                {

                }

                column(Inv_IGST; Inv_IGST)
                {

                }

                column(Inv_TDSAmt; Inv_TDSAmt)
                {

                }

                column(Inv_TDSRate; Inv_TDSRate)
                {

                }

                column(Inv_TotalINR; Inv_TotalINR)
                {

                }

                column(Inv_AmountINR; Inv_AmountINR)
                {

                }

                column(Inv_TotalQty; Inv_TotalQty)
                {

                }

                //-------------------------------PURCHASE INVOICE LINE TRIGGERS ----------------------------------

                trigger OnAfterGetRecord() //PIL
                var
                    DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
                begin
                    Clear(Inv_CGST);
                    Clear(Inv_SGST);
                    Clear(Inv_IGST);
                    Clear(Inv_GSTBaseAmount);
                    Clear(Inv_TDSAmt);
                    Clear(Inv_TotalINR);
                    Clear(Inv_GRNNo);
                    Clear(Inv_GL_AccoutCode);
                    Clear(Inv_GL_AccoutName);
                    Clear(Inv_ItemCategoryDescription);

                    //GST Amount

                    CalculateGSTAmounts("Document No.", "Line No.", Amount, Inv_CGST, Inv_SGST, Inv_IGST, Inv_GSTBaseAmount);

                    DetailedGSTLedgerEntry.Reset();
                    DetailedGSTLedgerEntry.SetRange("Document No.", "Purch. Inv. Line"."Document No.");
                    DetailedGSTLedgerEntry.SetRange("Document Line No.", "Purch. Inv. Line"."Line No.");
                    DetailedGSTLedgerEntry.SetFilter("Entry Type", '%1', DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");

                    if DetailedGSTLedgerEntry.Find('-') then
                        repeat
                            // Amount
                            case DetailedGSTLedgerEntry."GST Component Code" of
                                'CGST':
                                    begin
                                        Inv_CGST += DetailedGSTLedgerEntry."GST Amount";
                                        Inv_TotalINR := Abs(DetailedGSTLedgerEntry."GST Base Amount");
                                    end;

                                'SGST':
                                    begin
                                        Inv_SGST += DetailedGSTLedgerEntry."GST Amount";
                                        Inv_TotalINR += Abs(DetailedGSTLedgerEntry."GST Amount");
                                    end;

                                'IGST':
                                    begin
                                        Inv_IGST += DetailedGSTLedgerEntry."GST Amount";
                                        Inv_TotalINR += Abs(DetailedGSTLedgerEntry."GST Amount");
                                    end;
                            end;
                        until DetailedGSTLedgerEntry.Next() = 0;

                    //TDS Amount
                    GetTDSAmount("Purch. Inv. Line".RecordId);
                    begin
                        if Amount <> 0 then
                            Inv_TDSRate := Round((Inv_TDSAmt / Amount) * 100, 0.01);
                    end;

                    // Currency Factor
                    begin
                        Inv_TotalINR := Inv_GSTBaseAmount + Inv_CGST + Inv_SGST + Inv_IGST;
                        Inv_TotalQty += "Purch. Inv. Line".Quantity;
                    end;

                    // GL Account Name and Code
                    if ("Purch. Inv. Line"."Type" = "Purch. Inv. Line"."Type"::"G/L Account") and GLAcc.Get("Purch. Inv. Line"."No.") then begin
                        Inv_GL_AccoutCode := GLAcc."No.";
                        Inv_GL_AccoutName := GLAcc.Name;
                    end;

                    // Item Category Description

                    if (("Purch. Inv. Line"."Item Category Code" <> '') and ItemCategory.Get("Purch. Inv. Line"."Item Category Code")) then
                        Inv_ItemCategoryDescription := ItemCategory.Description
                    else
                        Inv_ItemCategoryDescription := '';

                    //Product Group Description

                    if GenProdPostingGroup.Get("Gen. Prod. Posting Group") then begin
                        Inv_ProductGroupDescription := GenProdPostingGroup.Description;
                        Inv_ProductGroupCode := GenProdPostingGroup.Code;
                    end;

                    //Amount INR  

                    Inv_AmountINR := GetAmountInINR("Purch. Inv. Header"."Currency Code", Amount, "Purch. Inv. Header"."Currency Factor");

                    ValueEntry.SetRange("Document No.", "Purch. Inv. Line"."Document No.");
                    ValueEntry.SetRange("Document Type", ValueEntry."Document Type"::"Purchase Invoice");
                    ValueEntry.SetRange("Item No.", "Purch. Inv. Line"."No.");
                    ValueEntry.SetRange("Document Line No.", "Purch. Inv. Line"."Line No.");

                    //ITEM LEDGER ENTRY

                    if ValueEntry.FindFirst() then begin
                        if ItemLedgerEntry.Get(ValueEntry."Item Ledger Entry No.") then
                            Inv_GRNNo := ItemLedgerEntry."Document No.";
                    end;
                end;
            }

            //-------------------------------PURCHASE INVOICE HEADER TRIGGERS ----------------------------------

            trigger OnPreDataItem() //PIH
            begin
                if (FromDate <> 0D) and (ToDate <> 0D) then
                    "Purch. Inv. Header".SetRange("Posting Date", FromDate, ToDate);

                if LocationCode <> '' then
                    "Purch. Inv. Header".SetRange("Location Code", LocationCode);

                if VendorNo <> '' then
                    "Purch. Inv. Header".SetRange("Buy-from Vendor No.", VendorNo);
            end;

            trigger OnAfterGetRecord() //PIH
            begin
                Clear(Inv_Month);
                Clear(Year);
                Clear(InvCurrencyCode);

                if Vendor.Get("Buy-from Vendor No.") then;

                if LocationRec.Get("Location Code") then
                    Inv_LocationName := LocationRec.Name;

                DetailedGSTLedger.Reset();
                DetailedGSTLedger.SetRange("Document No.", "Purch. Inv. Header"."No.");
                DetailedGSTLedger.SetFilter("Posting Date", '<=%1', "Posting Date");

                if DetailedGSTLedger.FindLast() then begin
                    Inv_Month := Format(Date2DMY(DetailedGSTLedger."Posting Date", 2));
                end;

                //Currency Code
                begin
                    InvCurrencyCode := "Currency Code";
                    if InvCurrencyCode = '' then
                        InvCurrencyCode := 'INR';

                    if "Currency Factor" <> 0 then
                        Inv_ExchangeRate := 1 / "Currency Factor"
                    else
                        Inv_ExchangeRate := 1;
                end;
            end;
        }

        //---------------------  CREDIT MEMO HEADER  ---------------------

        dataitem("Purch. Cr. Memo Hdr.";
        "Purch. Cr. Memo Hdr.")
        {

            RequestFilterFields = "No.", "Posting Date", "Buy-from Vendor No.", "Location Code";

            column(Cr_No; "Purch. Cr. Memo Hdr."."No.")
            {

            }

            column(Cr_Posting_Date; "Purch. Cr. Memo Hdr."."Posting Date")
            {

            }

            column(Cr_Month; Cr_Month)
            {

            }

            column(Cr_Document_Date; "Purch. Cr. Memo Hdr."."Document Date")
            {

            }

            column(Cr_VendorNo; "Purch. Cr. Memo Hdr."."Buy-from Vendor No.")
            {

            }

            column(Cr_ExternalDocNo; "Purch. Cr. Memo Hdr."."Buy-from Vendor No.")
            {

            }

            column(Cr_InvoiceNo; "No.")
            {

            }

            column(Cr_ReferenceInvoiceNo; "Purch. Cr. Memo Hdr."."Reference Invoice No.")
            {

            }

            column(Cr_Bill_of_Entry_No_; "Purch. Cr. Memo Hdr."."Bill of Entry No.")
            {

            }

            column(cr_Bill_of_Entry_Date; "Purch. Cr. Memo Hdr."."Bill of Entry Date")
            {

            }

            column(cr_Bill_of_Entry_Value; "Purch. Cr. Memo Hdr."."Bill of Entry Value")
            {

            }

            column(Cr_Location_Code; "Purch. Cr. Memo Hdr."."Location Code")
            {

            }

            column(Cr_LocationName; Cr_LocationName)
            {

            }

            column(Cr_Buy_from_Vendor_Name; "Purch. Cr. Memo Hdr."."Buy-from Vendor Name")
            {

            }

            column(cr_Buy_from_City; "Purch. Cr. Memo Hdr."."Buy-from City")
            {

            }

            column(Cr_VendorState; "Purch. Cr. Memo Hdr."."Location State Code")
            {

            }

            column(Cr_VendorPAN; CrVendorPANNo)
            {

            }

            column(Cr_GST_Vendor_Type; "Purch. Cr. Memo Hdr."."GST Vendor Type")
            {

            }

            column(Cr_Vendor_GST_Reg__No_; "Purch. Cr. Memo Hdr."."Vendor GST Reg. No.")
            {

            }

            column(Cr_VendorCountry; "Purch. Cr. Memo Hdr."."Buy-from Country/Region Code")
            {

            }

            column(Cr_Order_No_; '')
            {

            }

            column(Cr_Due_Date; "Purch. Cr. Memo Hdr."."Due Date")
            {

            }

            column(Cr_Payment_Date; "Purch. Cr. Memo Hdr."."Payment Date")
            {

            }

            column(CrCurrencyCode; CrCurrencyCode)
            {

            }

            //---------------------  CREDIT MEMO LINE  ---------------------

            dataitem("Purch. Cr. Memo Line";
            "Purch. Cr. Memo Line")
            {
                RequestFilterFields = "No.", "Buy-from Vendor No.";

                DataItemTableView = sorting("Line No.")
                 WHERE(Type = FILTER(Item | "G/L Account" | "Charge (Item)" | "Fixed Asset"),
                 Quantity = filter(<> 0),
                 "No." = filter(<> ''));

                DataItemLink = "Document No." = Field("No.");

                column(Cr_Line_No_; "Purch. Cr. Memo Line"."Line No.")
                {

                }

                column(cr_HSN_SAC_Code; "Purch. Cr. Memo Line"."HSN/SAC Code")
                {

                }

                column(cr_Type; "Purch. Cr. Memo Line".Type)
                {

                }

                column(cr_Description; "Purch. Cr. Memo Line".Description)
                {

                }

                column(cr_Quantity; "Purch. Cr. Memo Line".Quantity)
                {

                }

                column(Cr_TotalQty; cr_TotalQty)
                {

                }

                column(cr_Unit_of_Measure_Code; "Purch. Cr. Memo Line"."Unit of Measure Code")
                {

                }

                column(Cr_InvValueINR; Amount)
                {

                }

                column(Cr_TotalINR; Cr_TotalINR)
                {

                }

                column(Cr_CGST; Cr_CGST)
                {

                }

                column(Cr_SGST; Cr_SGST)
                {

                }

                column(Cr_IGST; Cr_IGST)
                {

                }

                column(Cr_GSTBaseAmount; Cr_GSTBaseAmount)
                {

                }

                column(Cr_TDSAmt; Cr_TDSAmt)
                {

                }

                column(Cr_TDSRate; Cr_TDSRate)
                {

                }

                column(Cr_ExchangeRate; Cr_ExchangeRate)
                {

                }

                column(Cr_Line_Discount_Amount; "Purch. Cr. Memo Line"."Line Discount Amount")
                {

                }

                column(Cr_Line_Discount; "Purch. Cr. Memo Line"."Line Discount %")
                {

                }

                column(Cr_TDS_Sec_Code; '')
                {

                }

                column(Cr_ITC_Taken_Month; Cr_Month)
                {

                }
                column(Cr_2B_Month; Cr_Month)
                {

                }
                column(Cr_2B_FY; CopyStr(Year, 1, 4))
                {

                }
                column(Cr_Accounting_Location; "Shortcut Dimension 1 Code")
                {

                }

                column(Cr_UnitCode; "Shortcut Dimension 2 Code")
                {

                }

                column(Cr_GL_AccoutCode; Cr_GL_AccoutCode)
                {

                }

                column(Cr_GL_Account_Name; Cr_GL_Account_Name)
                {

                }

                column(cr_Item_Category_Code; "Purch. Cr. Memo Line"."Item Category Code")
                {

                }

                column(cr_ItemCategoryDescription; cr_ItemCategoryDescription)
                {

                }

                column(cr_ProductGroupCode; cr_ProductGroupCode)
                {

                }

                column(cr_ProductGroupDescription; cr_ProductGroupDescription)
                {

                }

                column(Cr_GRNNo; Cr_GRNNo)
                {

                }

                column(Cr_AmountINR; Cr_AmountINR)
                {

                }

                //-------------------------------PURCHASE CREDIT MEMO LINE TRIGGERS ----------------------------------
                trigger OnAfterGetRecord() //PCML
                var
                    DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
                begin
                    Clear(Cr_CGST);
                    Clear(Cr_SGST);
                    Clear(Cr_IGST);
                    Clear(Cr_GSTBaseAmount);
                    Clear(Cr_TDSAmt);
                    Clear(Cr_TDSRate);
                    Clear(Cr_TotalINR);
                    Clear(Cr_GL_AccoutCode);
                    Clear(Cr_GL_Account_Name);
                    Clear(Cr_ProductGroupDescription);
                    Clear(cr_ProductGroupCode);
                    Clear(cr_ItemCategoryDescription);

                    // GST Amount

                    CalculateGSTAmounts("Document No.", "Line No.", Amount, Cr_CGST, Cr_SGST, Cr_IGST, Cr_GSTBaseAmount);

                    DetailedGSTLedgerEntry.Reset();
                    DetailedGSTLedgerEntry.SetRange("Document No.", "Purch. Cr. Memo Line"."Document No.");
                    DetailedGSTLedgerEntry.SetRange("Document Line No.", "Purch. Cr. Memo Line"."Line No.");
                    DetailedGSTLedgerEntry.SetFilter("Entry Type", '%1', DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");

                    if DetailedGSTLedgerEntry.FindSet() then
                        repeat
                            case DetailedGSTLedgerEntry."GST Component Code" of
                                'CGST':
                                    begin
                                        Cr_CGST += DetailedGSTLedgerEntry."GST Amount";
                                        Cr_TotalINR := Abs(DetailedGSTLedgerEntry."GST Base Amount");
                                    end;

                                'SGST':
                                    begin
                                        Cr_SGST += DetailedGSTLedgerEntry."GST Amount";
                                        Cr_TotalINR := Abs(DetailedGSTLedgerEntry."GST Base Amount");
                                    end;

                                'IGST':
                                    begin
                                        Cr_IGST += DetailedGSTLedgerEntry."GST Amount";
                                        Cr_TotalINR := Abs(DetailedGSTLedgerEntry."GST Base Amount");
                                    end;
                            end;
                        until DetailedGSTLedgerEntry.Next() = 0;

                    //TDS Amount

                    begin
                        crGetTDSAmount("Purch. Cr. Memo Line".RecordId);
                        if Amount <> 0 then
                            Cr_TDSRate := Round((Cr_TDSAmt / Amount) * 100, 0.01);
                    end;

                    //Currency factor

                    Cr_TotalINR := Cr_GSTBaseAmount + Cr_CGST + Cr_SGST + Cr_IGST;
                    cr_TotalQty += "Purch. Cr. Memo Line".Quantity;

                    //GL Account Name and Code

                    if ("Purch. Cr. Memo Line"."Type" = "Purch. Cr. Memo Line"."Type"::"G/L Account") and GLAcc.Get("Purch. Cr. Memo Line"."No.") then begin
                        Cr_GL_AccoutCode := GLAcc."No.";
                        Cr_GL_Account_Name := GLAcc.Name;
                    end;

                    //Item Category Description

                    if (("Purch. Cr. Memo Line"."Item Category Code" <> '') and ItemCategory.Get("Purch. Cr. Memo Line"."Item Category Code")) then
                        cr_ItemCategoryDescription := ItemCategory.Description
                    else
                        cr_ItemCategoryDescription := '';

                    //Product Group Description

                    if GenProdPostingGroup.get("Purch. Cr. Memo Line"."Gen. Prod. Posting Group") then begin
                        Cr_ProductGroupDescription := GenProdPostingGroup.Description;
                        cr_ProductGroupCode := GenProdPostingGroup.Code;
                    end;

                    //Amount INR

                    Cr_AmountINR := GetAmountInINR("Purch. Cr. Memo Hdr."."Currency Code", Amount, "Purch. Cr. Memo Hdr."."Currency Factor");
                end;
            }

            // -----------------------------------------Purchase Credit Memo Header Trigger-----------------------------------------

            trigger OnPreDataItem() //PCMH
            begin
                if (FromDate <> 0D) and (ToDate <> 0D) then
                    "Purch. Cr. Memo Hdr.".SetRange("Posting Date", FromDate, ToDate);

                if LocationCode <> '' then
                    "Purch. Cr. Memo Hdr.".SetRange("Location Code", LocationCode);

                if VendorNo <> '' then
                    "Purch. Cr. Memo Hdr.".SetRange("Buy-from Vendor No.", VendorNo);
            end;

            trigger OnAfterGetRecord() //PCMH
            begin

                Clear(CrCurrencyCode);
                Clear(Cr_Month);
                Clear(Year);

                if Vendor.Get("Buy-from Vendor No.") then;
                CrVendorPANNo := Vendor."P.A.N. No.";

                if LocationRec.Get("Location Code") then;
                Cr_LocationName := LocationRec.Name;

                //Currency Code & Exchange Rate
                if "Purch. Cr. Memo Hdr."."Currency Code" = '' then
                    CrCurrencyCode := 'INR' else
                    CrCurrencyCode := "Purch. Cr. Memo Hdr."."Currency Code";

                // Currency Factor

                if "Currency Factor" <> 0 then
                    Cr_ExchangeRate := 1 / "Currency Factor"
                else
                    Cr_ExchangeRate := 1;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Period)
                {
                    field(FromDate;
                    FromDate)
                    {
                        Caption = 'From Date';
                    }

                    field(ToDate;
                    ToDate)
                    {
                        Caption = 'To Date';
                    }

                    field(LocationCode; LocationCode)
                    {
                        Caption = 'Location Code';
                    }

                    field(VendorNo; VendorNo)
                    {
                        Caption = 'Vendor No';
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        CompInfo.Get();
        CompInfo.CalcFields(Picture);
    end;

    // --------------------- PROCEDURES ---------------------

    //Amount Conversion to INR
    local procedure GetAmountInINR(CurrencyCode: Code[10]; Amount: Decimal; CurrencyFactor: Decimal): Decimal
    begin
        if (CurrencyCode = '') or (CurrencyCode = 'INR') then
            exit(Amount);
        exit(Round(Amount * CurrencyFactor, 0.01));
    end;

    // Purchase Invoice - TDS Amount
    local procedure GetTDSAmount(PurchInvRecID: RecordId)
    begin
        Clear(Inv_TDSAmt);
        Clear(Inv_TDSRate);

        DetailedGSTLedger.Reset();
        DetailedGSTLedger.SetRange("Document No.", "Purch. Inv. Line"."Document No.");
        DetailedGSTLedger.SetRange("Document Line No.", "Purch. Inv. Line"."Line No.");
        DetailedGSTLedger.SetRange("Entry Type", DetailedGSTLedger."Entry Type"::"Initial Entry");
        DetailedGSTLedger.SetFilter("GST Component Code", 'TDS');

        if DetailedGSTLedger.FindSet() then
            repeat
                Inv_TDSAmt += DetailedGSTLedger."GST Amount";
            until DetailedGSTLedger.Next() = 0;

        if Inv_AmountINR <> 0 then
            Inv_TDSRate := Round((Inv_TDSRate / Inv_AmountINR) * 100, 0.01);

    end;

    // Purchase Credit Memo - TDS Amount
    local procedure crGetTDSAmount(PurchCrMemoRecID: RecordId)//CrTds
    var
        Amount: Decimal;
    begin

        Clear(Cr_TDSAmt);
        Clear(Cr_TDSRate);

        DetailedGSTLedger.Reset();
        DetailedGSTLedger.SetRange("Document No.", "Purch. Cr. Memo Line"."Document No.");
        DetailedGSTLedger.SetRange("Document Line No.", "Purch. Cr. Memo Line"."Line No.");
        DetailedGSTLedger.SetRange("Entry Type", DetailedGSTLedger."Entry Type"::"Initial Entry");
        DetailedGSTLedger.SetFilter("GST Component Code", 'TDS');

        if DetailedGSTLedger.FindSet() then
            repeat
                Cr_TDSAmt += DetailedGSTLedger."GST Amount";
            until DetailedGSTLedger.Next() = 0;

        if Amount <> 0 then
            Cr_TDSRate := Round((Cr_TDSAmt / Amount) * 100, 0.01);
    end;

    // GST Amount Calculation

    local procedure CalculateGSTAmounts(DocumentNo: Code[20]; LineNo: Integer; Amount: Decimal; var CGST: Decimal; var SGST: Decimal; var IGST: Decimal; var GSTBaseAmount: Decimal)

    var
        GSTLedgerEntry: Record "Detailed GST Ledger Entry";
    begin
        Clear(CGST);
        Clear(SGST);
        Clear(IGST);
        Clear(GSTBaseAmount);

        GSTLedgerEntry.Reset();
        GSTLedgerEntry.SetRange("Document No.", DocumentNo);
        GSTLedgerEntry.SetRange("Document Line No.", LineNo);
        GSTLedgerEntry.SetFilter("Entry Type", '%1', GSTLedgerEntry."Entry Type"::"Initial Entry");

        if GSTLedgerEntry.FindSet() then
            repeat
                case GSTLedgerEntry."GST Component Code" of
                    'CGST':
                        CGST += GSTLedgerEntry."GST Amount";
                    'SGST':
                        SGST += GSTLedgerEntry."GST Amount";
                    'IGST':
                        IGST += GSTLedgerEntry."GST Amount";
                end;
                GSTBaseAmount := GSTLedgerEntry."GST Base Amount";
            until GSTLedgerEntry.Next() = 0;

        if GSTBaseAmount = 0 then
            GSTBaseAmount := Amount;
    end;

    //---------------------  GLOBAL VARIABLES FOR BOTH  ---------------------

    var

        CompInfo: Record "Company Information";
        FromDate, ToDate : Date;
        LocationCode, VendorNo : code[20];
        Year: Code[10];
        Vendor: Record Vendor;
        CrVendorPANNo: Code[20];
        TaxAccPerRec: Record "Tax Accounting Period";
        DetailedGSTLedger: Record "Detailed GST Ledger Entry";
        LocationRec: Record Location;
        GLAcc: Record "G/L Account";
        GLAccountName: Text;
        GLAccountcode: Code[50];
        GenProdPostingGroup: Record "Gen. Product Posting Group";
        ItemCategory: Record "Item Category";
        ItemLedgerEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        GLEntry: Record "G/L Entry";

        //---------------------  INVOICE SECTION  ---------------------

        Inv_GSTBaseAmount, Inv_CGST, Inv_IGST, Inv_SGST, Inv_TDSAmt, Inv_TDSRate, Inv_TotalINR, InvGetTDSAmount, Inv_ExchangeRate, Inv_AmountINR, Cr_AmountINR, Inv_TotalQty : Decimal;
        InvCurrencyCode: code[10];
        Inv_GL_AccoutName, Inv_ItemCategoryDescription, Inv_LocationName, Inv_Month, Inv_ProductGroupDescription, Inv_Voucher_Narration : Text;
        Inv_GL_AccoutCode, Inv_ProductGroupCode : code[50];
        Inv_GRNNo: Text;

        //---------------------  CREDIT MEMO SECTION  ---------------------

        Cr_GSTBaseAmount, Cr_IGST, Cr_SGST, Cr_CGST, Cr_TDSAmt, Cr_TDSRate, Cr_TotalINR, Cr_ExchangeRate, Cr_TotalQty : Decimal;
        CrCurrencyCode: code[10];
        Cr_GL_AccoutCode, Cr_GRNNo, Cr_ProductGroupCode : Code[50];
        Cr_GL_Account_Name, cr_ItemCategoryDescription, Cr_LocationName, Cr_Month, Cr_ProductGroupDescription : Text;
}