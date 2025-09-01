report 60006 "Sales Register"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'src\Report Layout\salesregister.rdl';
    Caption = 'Sales Register';

    dataset
    {
        //---------------------------------------SALES INVOICE HEADER---------------------------------------
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = "No.", "Posting Date", "Document Date", "Sell-to Customer No.", "Currency Code";

            column(CompName; CompanyInfo.Name)
            {

            }

            column(CompAdd; (CompanyInfo.Address + ' ' + CompanyInfo."Address 2" + ' ' + CompanyInfo.City + ' - ' + CompanyInfo."Post Code").Trim())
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

            column(CustomerNo; CustomerNo)
            {

            }

            column(SI_No; "Sales Invoice Header"."No.")
            {

            }

            column(SI_PostingDate; "Sales Invoice Header"."Posting Date")
            {

            }

            column(SI_PostingMonths; SI_PostingMonths)
            {

            }

            column(SI_CustomerNo; "Sales Invoice Header"."Sell-to Customer No.")
            {

            }

            column(SI_CustomerName; "Sales Invoice Header"."Sell-to Customer Name")
            {

            }

            column(SI_ExternalDocNo; "Sales Invoice Header"."External Document No.")
            {

            }

            column(SI_RegistrationNo; "Sales Invoice Header"."Customer GST Reg. No.")
            {

            }

            column(SI_StateOfSupply; SI_StateOfSupply)
            {

            }

            column(SI_CustomerPriceGroup; "Sales Invoice Header"."Customer Price Group")
            {

            }

            column(SI_Currency_Code; "Sales Invoice Header"."Currency Code")
            {

            }

            column(SI_ExchangeRate; SI_ExchangeRate)
            {

            }

            column(SI_AmountLCY; SI_AmountLCY)
            {

            }

            column(SI_Country; "Sales Invoice Header"."Sell-to Country/Region Code")
            {

            }

            column(SI_SalespersonCode; "Sales Invoice Header"."Salesperson Code")
            {

            }

            column(SI_TaxableAmountLCY; SI_TaxableAmountLCY)
            {

            }

            column(SI_GSTPercent; SI_GSTPercent)
            {

            }

            column(SI_GSTAmt; SI_GSTAmt)
            {

            }

            column(SI_IGSTAmt; SI_IGSTAmt)
            {

            }

            column(SI_SGSTAmt; SI_SGSTAmt)
            {

            }

            column(SI_CGSTAmt; SI_CGSTAmt)
            {

            }

            column(SI_TCSAmt; SI_TCSAmt)
            {

            }

            column(SI_InvoiceValueLCY; SI_InvoiceValueLCY)
            {

            }

            column(SI_Account_No_; SI_Account_No)
            {

            }

            column(SI_Location_Code; "Sales Invoice Header"."Location Code")
            {

            }

            column(SI_GSTRegistrationType; SI_GSTRegistrationType)
            {

            }

            column(SI_AmountAfterDiscountFCY; "Sales Invoice Line"."Line Amount")
            {

            }

            //---------------------------------------SALES INVOICE LINE---------------------------------------
            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                RequestFilterFields = "No.", "Sell-to Customer No.";
                DataItemTableView = sorting("Document No.", "Line No.")
                                    where(Type = filter(item | "G/L Account" | "Fixed Asset"),
                                          Quantity = filter(<> 0),
                                          "No." = filter(<> ''));
                DataItemLink = "Document No." = field("No.");

                column(SC_Line_No; "Line No.")
                {

                }

                column(SI_DocumentNo; "Sales Invoice Line"."Document No.")
                {

                }

                column(SI_DocumentLineNo; "Sales Invoice Line"."Line No.")
                {

                }

                column(SI_IsTheItemGoodsOrService; SI_IsTheItemGoodsOrService)
                {

                }

                column(SI_ItemDescriptionGST; "Sales Invoice Line".Description)
                {

                }

                column(SI_HSN_SAC_Code; "Sales Invoice Line"."HSN/SAC Code")
                {

                }

                column(SI_Type; "Sales Invoice Line".Type)
                {

                }

                column(SI_ItemNo; "Sales Invoice Line"."No.")
                {

                }

                column(SI_ProductionName; SI_ProductionName)
                {

                }

                column(SI_ProductionGenericName; SI_ProductionGenericName)
                {

                }

                column(SI_DiscountAmountFCY; "Sales Invoice Line"."Line Discount Amount")
                {

                }

                column(SI_Quantity; "Sales Invoice Line".Quantity)
                {

                }

                column(SI_Unit_of_Measure; "Sales Invoice Line"."Unit of Measure")
                {

                }

                column(SI_UnitPriceLCY; SI_UnitPriceLCY)
                {

                }

                column(SI_UnitPriceFCY; "Sales Invoice Line"."Unit Price")
                {

                }

                column(SI_DiscountAmountLCY; SI_DiscountAmountLCY)
                {

                }

                column(SI_GSTGroupCode; "Sales Invoice Line"."GST Group Code")
                {

                }

                column(SI_AmountAfterDiscountLCY; SI_AmountAfterDiscountLCY)
                {

                }

                column(SI_AmountFCY; "Sales Invoice Line".Amount)
                {

                }

                column(SI_AccountingLocation; "Sales Invoice Line"."Shortcut Dimension 1 Code")
                {

                }

                column(SI_ProductCategory; "Sales Invoice Line"."Shortcut Dimension 2 Code")
                {

                }

                column(SI_Customer_Type; "Sales Invoice Line"."GST Customer Type")
                {

                }

                column(SI_GLAccountName; SI_GLAccountName)
                {

                }

                column(SI_ItemDescription; SI_ItemDescription)
                {

                }

                column(SI_ExportLocal; SI_ExportLocal)
                {

                }

                column(SI_TypeOfExport; SI_TypeOfExport)
                {

                }

                column(SI_BlanketOrderNo; "Sales Invoice Line"."Blanket Order No.")
                {

                }

                column(SI_BlanketOrderRate; SI_BlanketOrderRate)
                {

                }

                column(SI_GSTUOM; SI_GSTUOM)
                {

                }

                //-------------------------------SALES INVOICE LINE TRIGGERS ----------------------------------
                trigger OnAfterGetRecord()
                var
                    SalesLineRec: Record "Sales Line";
                    DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";

                begin
                    // Clear line-level temp/text fields
                    Clear(SI_IsTheItemGoodsOrService);
                    Clear(SI_GSTUOM);
                    Clear(SI_ProductionName);
                    Clear(SI_ProductionGenericName);
                    Clear(SI_DiscountAmountLCY);
                    Clear(SI_GLAccountName);
                    Clear(SI_ItemDescription);
                    Clear(SI_GSTPercent);
                    Clear(SI_Account_No);

                    // Goods or Service
                    case "GST Group Type" of
                        "GST Group Type"::Goods:
                            SI_IsTheItemGoodsOrService := 'G';
                        "GST Group Type"::Service:
                            SI_IsTheItemGoodsOrService := 'S';
                    end;

                    //Unit Price LCY & Amount LCY

                    if "Sales Invoice Header"."Currency Code" <> '' then begin
                        SI_UnitPriceLCY := "Sales Invoice Line"."Unit Price" * SI_ExchangeRate;
                        SI_AmountLCY := "Sales Invoice Line".Amount * SI_ExchangeRate;
                        SI_DiscountAmountLCY := "Sales Invoice Line"."Line Discount Amount" * SI_ExchangeRate;
                    end
                    else begin
                        SI_UnitPriceLCY := "Sales Invoice Line"."Unit Price";
                        SI_AmountLCY := "Sales Invoice Line".Amount;
                        SI_DiscountAmountLCY := "Sales Invoice Line"."Line Discount Amount";
                        "Sales Invoice Header"."Currency Code" := 'INR';
                    end;

                    // Export or Local
                    if "Sales Invoice Header"."Sell-to Country/Region Code" = 'IN' then
                        SI_ExportLocal := 'Local'
                    else
                        SI_ExportLocal := 'Export';

                    // types of export 
                    if "Sales Invoice Header"."Sell-to Country/Region Code" <> 'IN' then
                        SI_TypeOfExport := 'Export'
                    else
                        SI_TypeOfExport := 'Local';

                    // GST UOM
                    GetSIGSTUOM(SI_GSTUOM, "Sales Invoice Line");

                    // Production Info
                    if GenProdPostingGroup.Get("Sales Invoice Line"."Gen. Prod. Posting Group") then begin
                        SI_ProductionName := GenProdPostingGroup.Code;
                        SI_ProductionGenericName := GenProdPostingGroup.Description;
                    end;

                    // GL Account Name 
                    if ("Sales Invoice Line"."Type" = "Sales Invoice Line"."Type"::"G/L Account") and GLAcc.Get("Sales Invoice Line"."No.") then begin
                        SI_GLAccountName := GLAcc.Name;
                        SI_Account_No := GLAcc."No.";
                    end;

                    // Item Category Description
                    if ("Sales Invoice Line"."Item Category Code" <> '') and ItemCategory.Get("Sales Invoice Line"."Item Category Code") then
                        SI_ItemDescription := ItemCategory.Description
                    else
                        SI_ItemDescription := '';

                    // GST Amount

                    SIGetGSTAmount("Sales Invoice Header".RecordId);

                    // blanket order rate & no.

                    SI_BlanketOrderRate := 0;
                    if "Sales Invoice Line"."Blanket Order No." <> '' then begin
                        SalesLineRec.Reset();
                        SalesLineRec.SetRange("Document Type", SalesLineRec."Document Type"::"Blanket Order");
                        SalesLineRec.SetRange("Document No.", "Sales Invoice Line"."Blanket Order No.");
                        SalesLineRec.SetRange("Line No.", "Sales Invoice Line"."Blanket Order Line No.");
                        if SalesLineRec.FindFirst() then
                            SI_BlanketOrderRate := SalesLineRec."Unit Price";
                    end;
                end;
            }

            //-------------------------------SALES INVOICE HEADER TRIGGERS ----------------------------------
            trigger OnPreDataItem()
            begin
                if (FromDate <> 0D) or (ToDate <> 0D) then
                    SetRange("Posting Date", FromDate, ToDate);

                if LocationCode <> '' then
                    SetRange("Location Code", LocationCode);

                if CustomerNo <> '' then
                    SetRange("Sell-to Customer No.", CustomerNo);
            end;

            trigger OnAfterGetRecord()
            var
                SILRec: Record "Sales Invoice Line";
            begin
                // Clear header calculated fields
                Clear(SI_PostingMonths);
                Clear(SI_ExchangeRate);
                Clear(SI_AmountLCY);
                Clear(SI_TCSAmt);
                Clear(SI_AmountAfterDiscountLCY);
                Clear(SI_InvoiceValueLCY);
                Clear(SI_GSTRegistrationType);

                // Posting Months

                TaxAccPerRec.SetFilter("Starting Date", '<=%1', "Sales Invoice Header"."Posting Date");
                if TaxAccPerRec.FindLast() then
                    SI_PostingMonths := TaxAccPerRec.Name;

                // Exchange Rate 
                if "Sales Invoice Header"."Currency Factor" <> 0 then
                    SI_ExchangeRate := 1 / "Sales Invoice Header"."Currency Factor"
                else
                    SI_ExchangeRate := 1;

                // State of Supply
                GetStateOfSupplySI(SI_StateOfSupply, "Sales Invoice Header");

                // GST Registration Type

                if Customer.get("Sales Invoice Header"."Sell-to Customer No.") then
                    SI_GSTRegistrationType := Format(Customer."GST Customer Type");

                //Net  Amount

                SILRec.Reset();
                SILRec.SetRange("Document No.", "Sales Invoice Header"."No.");
                if SILRec.FindSet() then
                    repeat
                        SI_AmountLCY += GetAmountLCY("Sales Invoice Header"."Currency Code", SILRec."Line Amount", "Sales Invoice Header"."Currency Factor")

                    until SILRec.Next() = 0;

                SI_TCSAmt := SITCSAmt("Sales Invoice Header".RecordId);

                // invoice value LCY
                SI_InvoiceValueLCY := SI_AmountAfterDiscountLCY + SI_GSTAmt + SI_TCSAmt;

                // Invoice Value LCY = Net (LCY) + GST + TCS
                SI_InvoiceValueLCY := SI_AmountAfterDiscountLCY + SI_GSTAmt + SI_TCSAmt;
            end;
        }

        //---------------------------------------SALES CREDIT MEMO HEADER---------------------------------------
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            RequestFilterFields = "No.", "Posting Date", "Sell-to Customer No.", "Location Code";

            column(SC_No; "Sales Cr.Memo Header"."No.")
            {

            }

            column(SC_PostingDate; "Sales Cr.Memo Header"."Posting Date")
            {

            }

            column(SC_PostingMonths; SC_PostingMonths)
            {

            }

            column(SC_CustomerNo; "Sales Cr.Memo Header"."Sell-to Customer No.")
            {

            }

            column(SC_CustomerName; "Sales Cr.Memo Header"."Sell-to Customer Name")
            {

            }

            column(SC_ExternalDocNo; "Sales Cr.Memo Header"."External Document No.")
            {

            }

            column(SC_RegistrationNo; "Sales Cr.Memo Header"."Customer GST Reg. No.")
            {

            }

            column(SC_StateOfSupply; SC_StateOfSupply)
            {

            }

            column(SC_CustomerPriceGroup; "Sales Cr.Memo Header"."Customer Price Group")
            {

            }

            column(SC_Currency_Code; "Sales Cr.Memo Header"."Currency Code")
            {

            }

            column(SC_ExchangeRate; SC_ExchangeRate)
            {

            }

            column(SC_AmountLCY; SC_AmountLCY)
            {

            }

            column(SC_Country; "Sales Cr.Memo Header"."Sell-to Country/Region Code")
            {

            }

            column(SC_SalespersonCode; "Sales Cr.Memo Header"."Salesperson Code")
            {

            }

            column(SC_TaxableAmountLCY; SC_TaxableAmountLCY)
            {

            }

            column(SC_GSTPercent; SC_GSTPercent)
            {

            }

            column(SC_GSTAmt; SC_GSTAmt)
            {

            }

            column(SC_IGSTAmt; SC_IGSTAmt)
            {

            }

            column(SC_SGSTAmt; SC_SGSTAmt)
            {

            }

            column(SC_CGSTAmt; SC_CGSTAmt)
            {

            }

            column(SC_TCSAmt; SC_TCSAmt)
            {

            }

            column(SC_InvoiceValueLCY; SC_InvoiceValueLCY)
            {

            }

            column(SC_Location_Code; "Sales Cr.Memo Header"."Location Code")
            {

            }

            column(SC_GSTRegistrationType; SC_GSTRegistrationType)
            {

            }

            column(SC_PaymentReceiptDate; "Sales Cr.Memo Header"."Payment Date")
            {

            }

            column(SC_ShippingBillDate; "Sales Cr.Memo Header"."Bill Of Export Date")
            {

            }

            column(SC_ShippingBillNo; "Sales Cr.Memo Header"."Bill Of Export No.")
            {

            }

            //------------------------------------SALES CREDIT MEMO LINE -------------------------------------
            dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
            {
                RequestFilterFields = "No.", "Sell-to Customer No.";
                DataItemTableView = sorting("Document No.", "Line No.")
                                    where(Type = FILTER(Item | "G/L Account" | "Fixed Asset"),
                                          Quantity = filter(<> 0),
                                          "No." = filter(<> ''));
                DataItemLink = "Document No." = field("No.");

                column(SC_DocumentNo; "Sales Cr.Memo Line"."Document No.")
                {

                }

                column(SC_DocumentLineNo; "Sales Cr.Memo Line"."Line No.")
                {

                }

                column(SC_IsTheItemGoodsOrService; SC_IsTheItemGoodsOrService)
                {

                }

                column(SC_ItemDescriptionGST; "Sales Cr.Memo Line".Description)
                {

                }

                column(SC_HSN_SAC_Code; "Sales Cr.Memo Line"."HSN/SAC Code")
                {

                }

                column(SC_Type; "Sales Cr.Memo Line".Type)
                {

                }

                column(SC_ItemNo; "Sales Cr.Memo Line"."No.")
                {

                }

                column(SC_ProductionName; SC_ProductionName)
                {

                }

                column(SC_ProductionGenericName; SC_ProductionGenericName)
                {

                }

                column(SC_DiscountAmountFCY; "Sales Cr.Memo Line"."Line Discount Amount")
                {

                }

                column(SC_Quantity; "Sales Cr.Memo Line".Quantity)
                {

                }

                column(SC_Unit_of_Measure; "Sales Cr.Memo Line"."Unit of Measure")
                {

                }

                column(SC_UnitPriceLCY; SC_UnitPriceLCY)
                {

                }

                column(SC_UnitPriceFCY; "Sales Cr.Memo Line"."Unit Price")
                {

                }

                column(SC_DiscountAmountLCY; SC_DiscountAmountLCY)
                {

                }

                column(SC_AmountAfterDiscountLCY; SC_AmountAfterDiscountLCY)
                {

                }

                column(SC_AmountFCY; "Sales Cr.Memo Line".Amount)
                {

                }

                column(SC_AccountingLocation; "Sales Cr.Memo Line"."Shortcut Dimension 1 Code")
                {

                }

                column(SC_ProductCategory; "Sales Cr.Memo Line"."Shortcut Dimension 2 Code")
                {

                }

                column(SC_Customer_Type; "Sales Cr.Memo Line"."GST Customer Type")
                {

                }

                column(SC_Account_No_; SC_Account_No)
                {

                }

                column(SC_GLAccountName; SC_GLAccountName)
                {

                }

                column(SC_ItemDescription; SC_ItemDescription)
                {

                }

                column(SC_ExportLocal; SC_ExportLocal)
                {

                }

                column(SC_TypeOfExport; SC_TypeOfExport)
                {

                }

                column(SC_AmountAfterDiscountFCY; "Sales Cr.Memo Line"."Line Amount")
                {

                }

                column(SC_BlanketOrderNo; "Sales Cr.Memo Line"."Blanket Order No.")
                {

                }

                column(SC_BlanketOrderRate; SC_BlanketOrderRate)
                {

                }

                column(SC_GSTGroupCode; "Sales Cr.Memo Line"."GST Group Code")
                {

                }

                column(SC_GSTUOM; SC_GSTUOM)
                {

                }

                //-------------------------------SALES CREDIT LINE TRIGGERS ----------------------------------
                trigger OnAfterGetRecord()
                var
                    SalesLineRec: Record "Sales Line";
                    DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";

                begin
                    // clear per-line text/vars
                    Clear(SC_IsTheItemGoodsOrService);
                    Clear(SC_ProductionName);
                    Clear(SC_ProductionGenericName);
                    Clear(SC_DiscountAmountLCY);

                    Clear(SC_GLAccountName);
                    Clear(SC_ItemDescription);
                    Clear(SC_StateOfSupply);
                    Clear(SC_AmountAfterDiscountLCY);

                    Clear(SC_InvoiceValueLCY);

                    Clear(SC_GSTRegistrationType);
                    Clear(SC_GSTUOM);
                    Clear(SC_Account_No);

                    // Exchange Rate for header (safe)
                    if "Sales Cr.Memo Header"."Currency Factor" <> 0 then
                        SC_ExchangeRate := 1 / "Sales Cr.Memo Header"."Currency Factor"
                    else
                        SC_ExchangeRate := 1;

                    // Goods or Service
                    if "GST Group Type" = "GST Group Type"::Goods then
                        SC_IsTheItemGoodsOrService := 'G'
                    else if "GST Group Type" = "GST Group Type"::Service then
                        SC_IsTheItemGoodsOrService := 'S';

                    // Production info
                    if GenProdPostingGroup.Get("Sales Cr.Memo Line"."Gen. Prod. Posting Group") then begin
                        SC_ProductionName := GenProdPostingGroup.Code;
                        SC_ProductionGenericName := GenProdPostingGroup.Description;
                    end;

                    // Discount LCY per line
                    SC_DiscountAmountLCY := GetAmountLCY("Sales Cr.Memo Header"."Currency Code", "Sales Cr.Memo Line"."Line Discount Amount", "Sales Cr.Memo Header"."Currency Factor");

                    // GL Account Name for G/L lines
                    if ("Sales Cr.Memo Line"."Type" = "Sales Cr.Memo Line"."Type"::"G/L Account") and GLAcc.Get("Sales Cr.Memo Line"."No.") then begin
                        SC_GLAccountName := GLAcc.Name;
                        SC_Account_No := GLAcc."No.";
                    end;

                    // Item category description
                    if ("Sales Cr.Memo Line"."Item Category Code" <> '') and ItemCategory.Get("Sales Cr.Memo Line"."Item Category Code") then
                        SC_ItemDescription := ItemCategory.Description
                    else
                        SC_ItemDescription := '';

                    // GST Registraton Type
                    if Customer.Get("Sales Cr.Memo Header"."Sell-to Customer No.") then
                        SC_GSTRegistrationType := Format(Customer."GST Customer Type");

                    // State of supply
                    GetStateOfSupplySC(SC_StateOfSupply, "Sales Cr.Memo Header");

                    //Unit Price LCY & Amount LCY

                    if "Sales Cr.Memo Header"."Currency Code" <> '' then begin
                        SC_UnitPriceLCY := "Sales Cr.Memo Line"."Unit Price" * SC_ExchangeRate;
                        SC_AmountLCY := "Sales Cr.Memo Line".Amount * SC_ExchangeRate;
                        SC_DiscountAmountLCY := "Sales Cr.Memo Line"."Line Discount Amount" * SC_ExchangeRate;
                    end
                    else begin
                        SC_UnitPriceLCY := "Sales Cr.Memo Line"."Unit Price";
                        SC_AmountLCY := "Sales Cr.Memo Line".Amount;
                        SC_DiscountAmountLCY := "Sales Cr.Memo Line"."Line Discount Amount";
                    end;

                    // Export vs Local
                    if "Sales Cr.Memo Header"."Sell-to Country/Region Code" = 'IN' then
                        SC_ExportLocal := 'Local'
                    else
                        SC_ExportLocal := 'Export';

                    // Types of export

                    if "Sales Cr.Memo Header"."Sell-to Country/Region Code" <> 'IN' then
                        SC_TypeOfExport := 'Export'
                    else
                        SC_TypeOfExport := 'Local';

                    // GST UOM
                    GetSCGSTUOM(SC_GSTUOM, "Sales Cr.Memo Line");

                    // GST Amount
                    begin
                        SCGetGSTAmount("Sales Cr.Memo Header".RecordId);
                    end;


                    // Blanket order rate 
                    SC_BlanketOrderRate := 0;
                    if "Sales Cr.Memo Line"."Blanket Order No." <> '' then begin
                        SalesLineRec.Reset();
                        SalesLineRec.SetRange("Document Type", SalesLineRec."Document Type"::"Blanket Order");
                        SalesLineRec.SetRange("Document No.", "Sales Cr.Memo Line"."Blanket Order No.");
                        SalesLineRec.SetRange("Line No.", "Sales Cr.Memo Line"."Blanket Order Line No.");
                        if SalesLineRec.FindFirst() then
                            SC_BlanketOrderRate := SalesLineRec."Unit Price";
                    end;
                end;
            }

            //-------------------------------SALES CREDIT HEADER TRIGGERS ----------------------------------
            trigger OnPreDataItem()
            begin
                if (FromDate <> 0D) or (ToDate <> 0D) then
                    SetRange("Posting Date", FromDate, ToDate);

                if LocationCode <> '' then
                    SetRange("Location Code", LocationCode);

                if CustomerNo <> '' then
                    SetRange("Sell-to Customer No.", CustomerNo);
            end;

            trigger OnAfterGetRecord()
            var
                SCLRec: Record "Sales Cr.Memo Line";
            begin
                // Clear header-level computed fields
                Clear(SC_PostingMonths);
                Clear(SC_StateOfSupply);
                Clear(SC_GSTUOM);
                Clear(SC_AmountLCY);
                Clear(SC_GSTAmt);
                Clear(SC_CGSTAmt);
                Clear(SC_IGSTAmt);
                Clear(SC_SGSTAmt);
                Clear(SC_GSTPercent);
                Clear(SC_TCSAmt);
                Clear(SC_AmountAfterDiscountLCY);
                Clear(SC_InvoiceValueLCY);

                // Posting month (Tax Accounting Period)
                TaxAccPerRec.SetFilter("Starting Date", '<=%1', "Sales Cr.Memo Header"."Posting Date");
                if TaxAccPerRec.FindLast() then
                    SC_PostingMonths := TaxAccPerRec.Name;

                // Exchange Rate 
                if "Sales Cr.Memo Header"."Currency Factor" <> 0 then
                    SC_ExchangeRate := 1 / "Sales Cr.Memo Header"."Currency Factor"
                else
                    SC_ExchangeRate := 1;

                // Amount LCY
                SCLRec.Reset();
                SCLRec.SetRange("Document No.", "Sales Cr.Memo Header"."No.");
                if SCLRec.FindSet() then
                    repeat
                        SC_AmountLCY += GetAmountLCY("Sales Cr.Memo Header"."Currency Code", SCLRec.Amount, "Sales Cr.Memo Header"."Currency Factor");

                    until SCLRec.Next() = 0;

                // Taxable Amount LCY
                SC_TaxableAmountLCY := 0;
                SCLRec.Reset();
                SCLRec.SetRange("Document No.", "Sales Cr.Memo Header"."No.");
                if SCLRec.FindSet() then
                    repeat
                        SC_TaxableAmountLCY += GetAmountLCY("Sales Cr.Memo Header"."Currency Code", SCLRec."Line Amount", "Sales Cr.Memo Header"."Currency Factor");
                    until SCLRec.Next() = 0;

                // GST & TCS
                SCGetGSTAmount("Sales Cr.Memo Header".RecordId);

                SC_TCSAmt := SCTCSAmt("Sales Cr.Memo Header".RecordId);

                if SC_TaxableAmountLCY <> 0 then
                    SC_GSTPercent := Round((SC_GSTAmt / SC_TaxableAmountLCY) * 100, 0.01)
                else
                    SC_GSTPercent := 0;

                // Invoice value LCY = Net LCY + taxes
                SC_InvoiceValueLCY := SC_AmountAfterDiscountLCY + SC_GSTAmt + SC_TCSAmt;
            end;
        }

    } // end dataset

    //---------------------------------------REQUEST PAGE---------------------------------------
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Period)
                {
                    field(FromDate; FromDate)
                    {
                        Caption = 'From Date';
                    }
                    field(ToDate; ToDate)
                    {
                        Caption = 'To Date';
                    }
                    field(LocationCode; LocationCode)
                    {
                        Caption = 'Location Code';
                    }
                    field(CustomerNo; CustomerNo)
                    {
                        Caption = 'Customer No.';
                    }
                }
            }
        }
    }

    //---------------------------------------REPORT TRIGGERS---------------------------------------
    trigger OnPreReport()
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
    end;

    //---------------------------------------PROCEDURES---------------------------------------

    // State of Supply - Sales Invoice
    local procedure GetStateOfSupplySI(var OutStateName: Text; SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        State.SetRange("Code", SalesInvoiceHeader."GST Bill-to State Code");
        if State.FindFirst() then
            OutStateName := State.Description
        else
            OutStateName := 'Other State';
    end;

    // State of Supply - Sales Credit Memo 
    local procedure GetStateOfSupplySC(var OutStateName: Text; SalesCreditMemoHeader: Record "Sales Cr.Memo Header")
    begin
        State.SetRange("Code", SalesCreditMemoHeader."GST Bill-to State Code");
        if State.FindFirst() then
            OutStateName := State.Description
        else
            OutStateName := 'Other State';
    end;

    // GST UOM (UQC) - Sales Credit Memo Line
    local procedure GetSCGSTUOM(var OutUOM: Text; SalesCreditMemoLine: Record "Sales Cr.Memo Line")
    var
        UOM: Record "Unit of Measure";
    begin
        OutUOM := '';
        UOM.SetRange(Code, SalesCreditMemoLine."Unit of Measure Code");
        if UOM.FindFirst() then
            OutUOM := UOM."International Standard Code";
    end;

    // GST UOM (UQC) - Sales Invoice Line
    local procedure GetSIGSTUOM(var OutUOM: Text; SalesInvoiceLine: Record "Sales Invoice Line")
    var
        UOM: Record "Unit of Measure";
    begin
        OutUOM := '';
        UOM.SetRange(Code, SalesInvoiceLine."Unit of Measure Code");
        if UOM.FindFirst() then
            OutUOM := UOM."International Standard Code";
    end;

    // Amount LCY conversion 
    local procedure GetAmountLCY(CurrencyCode: Code[10]; FCYAmount: Decimal; CurrencyFactor: Decimal): Decimal
    var
        CurrencyRec: Record Currency;
        RoundingPrecision: Decimal;
    begin
        if (CurrencyCode = '') or (CurrencyFactor = 0) then
            exit(FCYAmount);
        if CurrencyRec.Get(CurrencyCode) then
            RoundingPrecision := CurrencyRec."Amount Rounding Precision"
        else
            RoundingPrecision := 0.01;
        exit(Round(FCYAmount * CurrencyFactor, RoundingPrecision));
    end;

    // SI - GST Amount
    local procedure SIGetGSTAmount(SalesInvRecID: RecordId)
    begin
        Clear(SI_GSTAmt);
        Clear(SI_CGSTAmt);
        Clear(SI_IGSTAmt);
        Clear(SI_SGSTAmt);
        Clear(SI_GSTPercent);
        Clear(SI_TaxableAmountLCY);

        DetailedGSTLedger.Reset();
        DetailedGSTLedger.SetRange("Document No.", "Sales Invoice Line"."Document No.");
        DetailedGSTLedger.SetRange("Document Line No.", "Sales Invoice Line"."Line No.");
        DetailedGSTLedger.SetRange("Entry Type", DetailedGSTLedger."Entry Type"::"Initial Entry");

        if DetailedGSTLedger.FindSet() then
            repeat
                case DetailedGSTLedger."GST Component Code" of
                    'CGST':
                        begin
                            SI_CGSTAmt += abs(DetailedGSTLedger."GST Amount");
                            SI_TaxableAmountLCY := abs(DetailedGSTLedger."GST Base Amount");
                        end;
                    'SGST':
                        SI_SGSTAmt += abs(DetailedGSTLedger."GST Amount");
                    'IGST':
                        begin
                            SI_IGSTAmt += abs(DetailedGSTLedger."GST Amount");
                            SI_TaxableAmountLCY := abs(DetailedGSTLedger."GST Base Amount");
                        end;


                end;
            until DetailedGSTLedger.Next() = 0;

        SI_GSTPercent += DetailedGSTLedger."GST %";
    end;

    // SC - GST amount
    local procedure SCGetGSTAmount(RecID: RecordId)

    begin
        // Clear previous
        clear(SC_GSTAmt);
        Clear(SC_CGSTAmt);
        Clear(SC_IGSTAmt);
        Clear(SC_SGSTAmt);
        Clear(SC_GSTPercent);

        DetailedGSTLedger.Reset();
        DetailedGSTLedger.SetRange("Document No.", "Sales Cr.Memo Line"."Document No.");
        DetailedGSTLedger.SetRange("Entry Type", DetailedGSTLedger."Entry Type"::"Initial Entry");
        // Optionally filter for only component GST entries, if needed

        if DetailedGSTLedger.FindSet() then
            repeat
                case DetailedGSTLedger."GST Component Code" of
                    'CGST':
                        SC_CGSTAmt := abs(DetailedGSTLedger."GST Amount");
                    'SGST':
                        SC_SGSTAmt := abs(DetailedGSTLedger."GST Amount");
                    'IGST':
                        SC_IGSTAmt := abs(DetailedGSTLedger."GST Amount");
                end;
            until DetailedGSTLedger.Next() = 0;

        SC_GSTPercent += DetailedGSTLedger."GST %";

    end;

    // SI - TCS from Tax Transaction Value
    local procedure SITCSAmt(SalesInvoiceRecID: RecordId): Decimal

    begin
        SI_TCSAmt := 0;

        DetailedGSTLedger.Reset();
        DetailedGSTLedger.SetRange("Document No.", "Sales Invoice Line"."Document No.");
        DetailedGSTLedger.SetRange("Entry Type", DetailedGSTLedger."Entry Type"::"Initial Entry");
        DetailedGSTLedger.SetFilter("GST Component Code", 'TCS');

        if DetailedGSTLedger.FindSet() then
            repeat
                SI_TCSAmt += DetailedGSTLedger."GST Amount";
            until DetailedGSTLedger.Next() = 0;
    end;

    // SC - TCS 
    local procedure SCTCSAmt(SalesCrMemoRecID: RecordId): Decimal

    begin
        SC_TCSAmt := 0;

        DetailedGSTLedger.Reset();
        DetailedGSTLedger.SetRange("Document No.", Format(SalesCrMemoRecID));
        DetailedGSTLedger.SetRange("Entry Type", DetailedGSTLedger."Entry Type"::"Initial Entry");
        DetailedGSTLedger.SetFilter("GST Component Code", 'TCS');

        if DetailedGSTLedger.FindSet() then
            repeat
                SC_TCSAmt += DetailedGSTLedger."GST Amount";
            until DetailedGSTLedger.Next() = 0;

    end;

    //---------------------------------------GLOBAL VARIABLES---------------------------------------
    var
        CompanyInfo: Record "Company Information";
        Customer: Record Customer;
        TaxAccPerRec: Record "Tax Accounting Period";
        DetailedGSTLedger: Record "Detailed GST Ledger Entry";
        State: Record State;
        GenProdPostingGroup: Record "Gen. Product Posting Group";
        GLAcc: Record "G/L Account";
        ItemCategory: Record "Item Category";
        SalesLine: Record "Sales Line";
        SIL: Record "Sales Invoice Line";
        SCL: Record "Sales Cr.Memo Line";

        // Request filters
        FromDate, ToDate : Date;
        LocationCode, CustomerNo : Code[20];

        //---------------------------------------SALES INVOICE VARIABLES---------------------------------------
        SI_PostingMonths, SI_StateOfSupply, SI_ProductionName, SI_GSTRegistrationType : Text[50];
        SI_IsTheItemGoodsOrService, SI_ExportLocal, SI_TypeOfExport : Text[10];
        SI_ProductionGenericName, SI_GLAccountName, SI_ItemDescription : Text[100];
        SI_GSTUOM: Text[20];
        SI_Account_No: Code[20];

        SI_ExchangeRate, SI_DiscountAmountLCY, SI_AmountLCY, SI_TaxableAmountLCY, SI_AmountAfterDiscountLCY, SI_InvoiceValueLCY, SI_GSTAmt, SI_IGSTAmt, SI_SGSTAmt, SI_CGSTAmt, SI_TCSAmt, SI_GSTPercent, SI_BlanketOrderRate, SI_UnitPriceLCY : Decimal;

        //---------------------------------------SALES CREDIT MEMO VARIABLES---------------------------------------
        SC_PostingMonths, SC_StateOfSupply, SC_ProductionName, SC_GSTRegistrationType : Text[50];
        SC_IsTheItemGoodsOrService, SC_ExportLocal, SC_TypeOfExport : Text[10];
        SC_ProductionGenericName, SC_GLAccountName, SC_ItemDescription : Text[100];
        SC_GSTUOM: Text[20];
        SC_Account_No: Code[20];
        SC_ExchangeRate, SC_BlanketOrderRate, SC_DiscountAmountLCY, SC_AmountLCY, SC_TaxableAmountLCY, SC_AmountAfterDiscountLCY, SC_InvoiceValueLCY, SC_GSTAmt, SC_IGSTAmt, SC_SGSTAmt, SC_CGSTAmt, SC_TCSAmt, SC_GSTPercent, SC_UnitPriceLCY : Decimal;
}