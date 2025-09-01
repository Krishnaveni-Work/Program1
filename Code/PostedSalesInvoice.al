report 60002 "Posted Sales Invoice"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Posted Sales Invoice';
    DefaultRenderingLayout = PostedSalesInvoice;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Sales Invoice No.';

            column(No_; "No.")
            {

            }
            column(FilterStartNo; FilterStartNo)
            {

            }
            column(FilterEndNo; FilterEndNo)
            {

            }

            column(Comp_Picture; CompanyInfo.Picture)
            {

            }
            column(work_des; GetWorkDescription())
            {

            }
            column(IRNNo; IRN_No)
            {

            }
            column(AckNo; Acknowledge_No)
            {

            }
            column(AckDate; Acknowledge_Date)
            {

            }
            column(Comp_Name; CompanyInfo.Name)
            {

            }
            column(Comp_Address; (CompanyInfo.Address + ',' + CompanyInfo."Address 2" + ', ' + ', ' + CompanyInfo.City + '- ' + CompanyInfo."Post Code").Trim())
            {

            }
            column(Comp_GST; CompanyInfo."GST Registration No.")
            {

            }
            column(PAN; CompanyInfo."P.A.N. No.")
            {

            }
            column(CompanyState; "StateDesc")
            {

            }
            column(CompanyStateCode; "Location State Code")
            {

            }
            column(Comp_Email; CompanyInfo."E-Mail")
            {

            }
            column(InvoiceNo; "Sales Invoice Header"."No.")
            {

            }
            column(InvoiceDate; "Sales Invoice Header"."Posting Date")
            {

            }
            column(E_Way_Bill_No_; "Sales Invoice Header"."E-Way Bill No.")
            {

            }
            column(PaymentTerms; "Sales Invoice Header"."Payment Terms Code")
            {

            }
            column(Order_No; "Sales Invoice Header"."External Document No.")
            {

            }
            column(Order_Date; "Sales Invoice Header"."Order Date")
            {

            }
            column(Dispatch_Doc; "Sales Invoice Header"."No.")
            {

            }
            column(Other_Reference; "Your Reference")
            {

            }
            column(Dispatch_through; "Transport Method")
            {

            }
            column(Destination; "Ship-to City")
            {

            }
            column(Sell_to_Country_Region_Code; "Sell-to Country/Region Code")
            {

            }
            column(Ship_to_Name; "Ship-to Name")
            {

            }
            column(Ship_to_Address; (
                    "Ship-to Address"
                    + ' ' + "Ship-to Address 2"
                    + ' ' + "Ship-to City"
                     + ' ' + "Ship-to Country/Region Code").TrimStart())
            {

            }
            column(Ship_to_Phone_No_; "Ship-to Contact")
            {

            }
            column(Ship_to_Country_Region_Code; "Ship-to Country/Region Code")
            {

            }
            column(Bill_to_Name; "Bill-to Name")
            {

            }
            column(Bill_to_Address; (
                    "Bill-to Address" + ' ' +
                    "Bill-to Address 2" + ' ' +
                    "Bill-to City" + ' ' +
                    "Bill-to Country/Region Code"))
            {

            }
            column(Bill_to_Contact; "Bill-to Contact")
            {

            }

            column(TotalCGSTAmount; TotalCGSTAmount)
            {

            }
            column(TotalCGST; TotalCGST)
            {

            }
            column(TotalSGSTAmount; TotalSGSTAmount)
            {

            }
            column(TotalSGST; TotalSGST)
            {

            }
            column(TotalIGSTAmount; TotalIGSTAmount)
            {

            }
            column(TotalIGST; TotalIGST)
            {

            }
            column(TotalGSTAmount; TotalGSTAmount)
            {

            }
            column(CGST_Amount; CGST_Amount)
            {

            }

            column(CGSTAmt; CGSTAmt)
            {

            }
            column(SGST_Amount; "SGST_Amount")
            {

            }
            column(SGSTAmt; SGSTAmt)
            {

            }
            column(IGST_Amount; IGST_Amount)
            {

            }
            column(IGSTAmt; IGSTAmt)
            {

            }
            column(TCSAmount; TCS_Amount)
            {

            }
            column(RoundingOff; Round(TotalAmount) - TotalAmount)
            {

            }
            column(GrandTotalAmount; TotalAmount)
            {

            }

            column(TaxAbleAmt; TaxAbleAmt)
            {

            }
            column(AmountInWords; AmountInWords)
            {

            }
            column(Swift_Code; CompanyInfo."SWIFT Code")
            {

            }
            column(TotalTaxAmount; TotalTaxAmount)
            {

            }

            column(QR_Code; "QR Code")
            {

            }

            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {

                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");
                DataItemLinkReference = "Sales Invoice Header";
                RequestFilterFields = "Document No.", "Line No.";
                column(Sr_No; Sr_No)
                {

                }

                column(Product_Name; (Description + '' + "Description 2"))
                {

                }

                column(HSNSACCode; "HSN/SAC Code")
                {

                }

                column(GSTPer; GST_Percent)
                {

                }

                column(CGSTPer; CGSTPer)
                {

                }

                column(SGSTPer; SGSTPer)
                {

                }

                column(IGSTPer; IGSTPer)
                {

                }

                column(Quantity; Quantity)
                {

                }

                column(UnitofMeasure; "Unit of Measure")
                {

                }

                column(Rate; AdjustedUnitPrice)
                {

                }

                column(NetTaxableValue; Net_Amount)
                {

                }

                column(Taxable_Value; (Quantity * AdjustedUnitPrice) - "Line Discount Amount")
                {

                }

                column(Line_Discount_Amount; "Line Discount Amount")
                {

                }

                column(Beneficiary_Name; CompanyInfo.Name)
                {

                }

                column(Bank_Name; CompanyInfo."Bank Name")
                {

                }

                column(Branch_Name; CompanyInfo."Bank Branch No.")
                {

                }

                column(Account_No; CompanyInfo."Bank Account No.")
                {

                }

                column(IFSC_Code; CompanyInfo."Payment Routing No.")
                {

                }

                trigger OnPreDataItem()//sl
                begin
                    Sr_No := 0;
                end;

                trigger OnAfterGetRecord()//sl
                var
                    DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
                    SalesInvoiceLine: Record "Sales Invoice Line";
                begin
                    Clear(AdjustedUnitPrice);

                    Sr_No += 1;
                    HeaderCurrencyCode := "Sales Invoice Header"."Currency Code";
                    HeaderCurrencyFactor := "Sales Invoice Header"."Currency Factor";

                    if HeaderCurrencyCode = '' then begin
                        AdjustedUnitPrice := "Sales Invoice Line"."Unit Price"
                    end
                    else begin
                        AdjustedUnitPrice := "Sales Invoice Line"."Unit Price" * (1 / "Sales Invoice Header"."Currency Factor");
                    end;

                    Clear(CGSTAmt);
                    Clear(SGSTAmt);
                    Clear(IGSTAmt);
                    Clear(TotalCGST);
                    Clear(TotalSGST);
                    Clear(TotalIGST);
                    Clear(TaxAbleAmt);

                    DetailedGSTLedgerEntry.RESET;
                    DetailedGSTLedgerEntry.SETRANGE("Document No.", "Document No.");
                    DetailedGSTLedgerEntry.SETRANGE("Document Line No.", "Line No.");
                    DetailedGSTLedgerEntry.SETRANGE("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
                    IF DetailedGSTLedgerEntry.FIND('-') THEN
                        REPEAT
                            IF DetailedGSTLedgerEntry."GST Component Code" = 'CGST' THEN BEGIN
                                CGSTPer := DetailedGSTLedgerEntry."GST %";
                                CGSTAmt += DetailedGSTLedgerEntry."GST Amount" * -1;
                                TaxableAmt := DetailedGSTLedgerEntry."GST Base Amount" * -1;
                            END;

                            IF DetailedGSTLedgerEntry."GST Component Code" = 'SGST' THEN BEGIN
                                SGSTPer := DetailedGSTLedgerEntry."GST %";
                                SGSTAmt += DetailedGSTLedgerEntry."GST Amount" * -1;
                                TaxableAmt := DetailedGSTLedgerEntry."GST Base Amount" * -1;
                            END;

                            IF DetailedGSTLedgerEntry."GST Component Code" = 'IGST' THEN BEGIN
                                IGSTPer := DetailedGSTLedgerEntry."GST %";
                                IGSTAmt += DetailedGSTLedgerEntry."GST Amount" * -1;
                                TaxableAmt := DetailedGSTLedgerEntry."GST Base Amount" * -1;
                            END;

                        UNTIL DetailedGSTLedgerEntry.NEXT = 0;

                    TotalCGST += CGSTAmt;
                    TotalSGST += SGSTAmt;
                    TotalIGST += IGSTAmt;

                end;
            }

            trigger OnPreDataItem()//sh
            begin

                if Invoice_No <> '' then
                    "Sales Invoice Header".SetRange("Sales Invoice Header"."No.", Invoice_No)
                else
                    "Sales Invoice Header".SetFilter("No.", '%1..%2', FilterStartNo, FilterEndNo);

            end;

            trigger OnAfterGetRecord()//sh
            var
                StateRec: Record State;
                SalesLineRec: Record "Sales Invoice Line";
                LineTaxableAmount: Decimal;
                AdjustedUnitPriceLocal: Decimal;
            begin
                IRN_No := 'TEST-IRN_No-123';
                Acknowledge_Date := CurrentDateTime;
                Acknowledge_No := 'ACK1234567890';

                StateRec.SetRange(Code, "Location State Code");

                if StateRec.FindFirst() then
                    StateDesc := StateRec.Description;

                clear(Net_Amount);
                Clear(TotalCGSTAmount);
                Clear(TotalSGSTAmount);
                Clear(TotalIGSTAmount);
                Clear(TotalAmount);
                Clear(TCS_Amount);
                Clear(AmountInWords);

                SalesLineRec.SetRange("Document No.", "No.");
                if SalesLineRec.FindSet() then
                    repeat
                        GetGSTAmount(SalesLineRec.RecordId);

                        if "Currency Code" = '' then
                            AdjustedUnitPriceLocal := SalesLineRec."Unit Price"
                        else
                            AdjustedUnitPriceLocal := SalesLineRec."Unit Price" * (1 / "Currency Factor");

                        LineTaxableAmount := (SalesLineRec.Quantity * AdjustedUnitPriceLocal) - (SalesLineRec."Line Discount Amount" * AdjustedUnitPriceLocal);

                        Net_Amount += LineTaxableAmount;

                    until SalesLineRec.Next() = 0;

                TotalGSTAmount := TotalCGSTAmount + TotalSGSTAmount + TotalIGSTAmount;
                TotalAmount := Net_Amount + TotalGSTAmount;

                RepCheck.InitTextVariable();
                RepCheck.FormatNoText(NoText, Round(TotalAmount), "Currency Code");
                AmountInWords := NoText[1];

                TotalTaxAmount := TotalCGSTAmount + TotalSGSTAmount + TotalIGSTAmount;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group("Filter")
                {
                    field(FilterStartNo; FilterStartNo)
                    {
                        TableRelation = "Sales Invoice Header";
                    }
                    field(FilterEndNo; FilterEndNo)
                    {
                        TableRelation = "Sales Invoice Header";
                    }
                }
            }
        }
    }
    rendering
    {
        layout(PostedSalesInvoice)
        {
            Type = RDLC;
            LayoutFile = 'src\Report Layout\PostedSalesInvoice.rdl';
        }
        layout(PSI1)
        {
            Type = RDLC;
            LayoutFile = 'src\Report Layout\PSI1.rdl';
        }
        layout(PSI2)
        {
            Type = RDLC;
            LayoutFile = 'src\Report Layout\PSI2.rdl';
        }
    }

    trigger OnPreReport() //sh
    begin

        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
    end;

    local procedure GetGSTAmount(RecID: RecordID)
    var
        TaxTransactionValue: Record "Tax Transaction Value";
        GSTSetup: Record "GST Setup";
    begin
        Clear(CGST_Amount);
        Clear(SGST_Amount);
        Clear(IGST_Amount);
        Clear(CGSTPer);
        Clear(SGSTPer);
        Clear(IGSTPer);

        if not GSTSetup.Get() then
            exit;

        TaxTransactionValue.SetRange("Tax Record ID", RecID);
        TaxTransactionValue.SetRange("Value Type", TaxTransactionValue."Value Type"::COMPONENT);
        TaxTransactionValue.SetFilter(Percent, '<>%1', 0);

        if GSTSetup."Cess Tax Type" <> '' then
            TaxTransactionValue.SetRange("Tax Type", GSTSetup."GST Tax Type", GSTSetup."Cess Tax Type")
        else
            TaxTransactionValue.SetRange("Tax Type", GSTSetup."GST Tax Type");

        if TaxTransactionValue.FindSet() then
            repeat
                case TaxTransactionValue."Value ID" of
                    2:
                        begin
                            CGST_Amount := TaxTransactionValue.Amount;
                            CGSTPer := TaxTransactionValue.Percent;
                        end;
                    6:
                        begin
                            SGST_Amount := TaxTransactionValue.Amount;
                            SGSTPer := TaxTransactionValue.Percent;
                        end;
                    3:
                        begin
                            IGST_Amount := TaxTransactionValue.Amount;
                            IGSTPer := TaxTransactionValue.Percent;
                        end;
                end;
                TotalGSTAmount += TaxTransactionValue.Amount;
                TotalCGSTAmount += CGST_Amount;
                TotalSGSTAmount += SGST_Amount;
                TotalIGSTAmount += IGST_Amount;
            until TaxTransactionValue.Next() = 0;

    end;

    local procedure GetFilterRangeFromRecord(var SalesInvHeader: Record "Sales Invoice Header";
    var
    StartNo: Code[20];
     var EndNo: Code[20])
    var
        FilterText: Text;
        Parts: List of [Text];
    begin
        Clear(StartNo);
        Clear(EndNo);

        FilterText := SalesInvHeader.GETFILTER("No.");

        if StrPos(FilterText, '..') > 0 then begin
            Parts := FilterText.Split('..');
            if Parts.Count >= 1 then
                StartNo := Parts.Get(1);
            if Parts.Count >= 2 then
                EndNo := Parts.Get(2);
        end else begin
            Parts := FilterText.Split('|');
            if Parts.Count >= 1 then
                StartNo := Parts.Get(1);
            if Parts.Count >= 2 then
                EndNo := Parts.Get(Parts.Count);
        end;
    end;

    var
        CompanyInfo: Record "Company Information";
        AmountInWords: Text;
        RepCheck: Report "Check Report";
        NoText: array[2] of Text;
        Sr_No: Integer;
        CGST_Amount, SGST_Amount, IGST_Amount, CGSTAmt, SGSTAmt, IGSTAmt : Decimal;
        TotalGSTAmount, TotalCGSTAmount, TotalSGSTAmount, TotalIGSTAmount, TCS_Amount, TotalTaxAmount, Net_Amount, TotalAmount, TotalSGST, TaxAbleAmt, TotalCGST, TotalIGST : Decimal;
        IRN_No, Acknowledge_No : Text[100];
        Acknowledge_Date: DateTime;
        CGSTPer, SGSTPer, IGSTPer, GST_Percent : Decimal;
        State, StateDesc : Text[50];
        AdjustedUnitPrice: Decimal;
        HeaderCurrencyCode, HSNSACCode : Code[10];
        HeaderCurrencyFactor: Decimal;
        FilterStartNo, FilterEndNo : code[20];
        SIH: Record "Sales Invoice Header";
        Invoice_No: code[20];
}