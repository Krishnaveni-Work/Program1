report 60000 "Purchase Order"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Purchase Order Report';
    DefaultLayout = RDLC;
    RDLCLayout = 'src\Report Layout\PurchaseOrder.rdl';
    // DefaultRenderingLayout = "PO";

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            RequestFilterFields = "No.";
            DataItemTableView = where("Document Type" = const(Order));
            CalcFields = Amount;

            column(Comp_Picture; CompanyInfo.Picture)
            {

            }

            column(Comp_Name; CompanyInfo.Name)
            {

            }

            column(Comp_Address; (
        CompanyInfo.Address
             + ', ' + CompanyInfo."Address 2"
             + ', ' + CompanyInfo.City
             + '-' + CompanyInfo."Post Code"
             + ', ' + CompanyInfo."State Code"
              + ', ' + CompanyInfo."Country/Region Code").Trim())
            {

            }

            column(Comp_Telephone; CompanyInfo."Phone No.")
            {

            }

            column(Comp_Fax; CompanyInfo."Fax No.")
            {

            }

            column(Comp_CIN; '')
            {

            }

            column(Comp_Email; CompanyInfo."E-Mail")
            {

            }

            column(Comp_GST; CompanyInfo."GST Registration No.")
            {

            }

            column(PO_Date; "Document Date")
            {

            }

            column(PO_No; "No.")
            {

            }

            column(Vendor_Name; vendor.Name)
            {

            }

            column(Vendor_Address; (
            vendor.Address
             + '' + Vendor."Address 2"
             + ' - ' + Vendor."Post Code"
              + ' ' + Vendor."Country/Region Code").Trim())
            {

            }

            column(Vendor_Telephone; "Buy-from Contact No.")
            {

            }

            column(Vendor_State; "Location State Code")
            {

            }

            column(Vendor_GST; "Vendor GST Reg. No.")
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

            column(Ship_to_Post_Code; "Ship-to Post Code")
            {

            }
            column(Ship_to_State; "Location State Code")
            {

            }
            column(Ship_to_Telephone; "Ship-to Contact")
            {

            }
            column(Vendor_GST_Reg__No_; "Vendor GST Reg. No.")
            {

            }


            column(Delivery_Date; "Expected Receipt Date")
            {

            }

            column(AmountInWords; AmountInWords)
            {

            }

            column(Net_Amount; Net_Amount)
            {

            }

            column(TotalCGSTAmount; TotalCGSTAmount)
            {

            }

            column(TotalSGSTAmount; TotalSGSTAmount)
            {

            }

            column(TotalIGSTAmount; TotalIGSTAmount)
            {

            }

            column(CGST_Amount; CGST_Amount)
            {

            }

            column(SGST_Amount; "SGST_Amount")
            {

            }

            column(IGST_Amount; "IGST_Amount")
            {

            }
            column(TotalAmount; TotalAmount)
            {

            }

            column("Prepared_By"; GetNameFromSystemId("SystemCreatedBy"))
            {

            }

            column("Checked_By"; CheckedBy)
            {

            }

            column("Approved_By"; ApprovedBy)
            {

            }

            column("Approved_On"; ApprovedOn)
            {

            }

            dataitem("Purchase Line"; "Purchase Line")
            {

                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Purchase Header";


                column(Blanket_Order_No_; "Blanket Order No.")
                {

                }
                column(Sr_No; Sr_No)
                {

                }

                column(Item_No; "No.")
                {

                }

                column(Description; Description)
                {

                }

                column(Unit_of_Measure; "Unit of Measure")
                {

                }

                column(Quantity; Quantity)
                {

                }

                column(Rate; "Unit Cost")
                {

                }

                column(Line_Discount__; "Line Discount %")
                {

                }

                column(HSN_SAC_Code; "HSN/SAC Code")
                {

                }

                column(GST_Percent; TotalGSTPer)
                {

                }

                column(Amount; Amount)
                {

                }

                column(Variant; "Buy-from Vendor No.")
                {

                }

                column(Prod_No; "Prod. Order No.")
                {

                }

                column(Construction; Construction)
                {

                }

                trigger OnAfterGetRecord()//pl
                var
                    RecID: RecordID;

                begin
                    Sr_No += 1;


                    Item.Reset();
                    if Item.Get("No.") then;
                end;
            }

            trigger OnAfterGetRecord()//ph
            var
                purchaseline: Record "Purchase Line";
            begin

                Clear(TotalAmount);
                Clear(TotalCGSTAmount);
                Clear(TotalSGSTAmount);
                Clear(TotalIGSTAmount);
                clear(Net_Amount);
                Clear(AmountInWords);
                Clear(CheckedBy);
                Clear(ApprovedBy);

                if Vendor.Get("Buy-from Vendor No.") then;

                purchaseline.reset();
                purchaseline.SetRange("Document Type", "Document Type");
                purchaseline.SetRange("Document No.", "No.");
                if purchaseline.FindSet() then
                    repeat
                        Net_Amount += purchaseline.Amount;
                        GetGSTAmount(purchaseline.RecordId);
                    until purchaseline.Next() = 0;

                TotalAmount := Net_Amount + TotalCGSTAmount + TotalSGSTAmount + TotalIGSTAmount;
                RepCheck.InitTextVariable();
                RepCheck.FormatNoText(NoText, TotalAmount, "Currency Code");
                AmountInWords := NoText[1];

                ApprovalEntry.Reset();
                ApprovalEntry.SetRange("Document No.", "No.");
                ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                if ApprovalEntry.FindLast() then begin
                    CheckedBy := ApprovalEntry."Last Modified By User ID";
                    ApprovedBy := ApprovalEntry."Approver ID";
                    ApprovedOn := ApprovalEntry."Last Date-Time Modified";
                end;
            end;
        }
    }

    // rendering
    // {
    //     layout("PO")
    //     {
    //         Type = RDLC;
    //         LayoutFile = 'PurchaseOrder.rdl';
    //     }
    //     layout("PO1")
    //     {
    //         Type = rdlc;
    //         LayoutFile = 'PurchaseOrder1.rdl';
    //     }
    // }

    trigger OnPreReport()
    begin
        Sr_No := 0;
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
        Clear(TotalGSTPer);

        if not GSTSetup.Get() then
            exit;

        TaxTransactionValue.SetRange("Tax Record ID", RecID);
        TaxTransactionValue.SetRange("Value Type", TaxTransactionValue."Value Type"::COMPONENT);
        if GSTSetup."Cess Tax Type" <> '' then
            TaxTransactionValue.SetRange("Tax Type", GSTSetup."GST Tax Type", GSTSetup."Cess Tax Type")
        else
            TaxTransactionValue.SetRange("Tax Type", GSTSetup."GST Tax Type");
        TaxTransactionValue.SetFilter(Percent, '<>%1', 0);
        if TaxTransactionValue.FindFirst() then
            repeat
                if TaxTransactionValue."Value ID" = 2 then begin
                    CGST_Amount := TaxTransactionValue.Amount;
                    CGSTPer := TaxTransactionValue.Percent;
                end;
                if TaxTransactionValue."Value ID" = 6 then begin
                    SGST_Amount := TaxTransactionValue.Amount;
                    SGSTPer := TaxTransactionValue.Percent;
                end;

                if TaxTransactionValue."Value ID" = 3 then begin
                    IGST_Amount := TaxTransactionValue.Amount;
                    IGSTPer := TaxTransactionValue.Percent;
                end;

                TotalGSTAmount += TaxTransactionValue.Amount;
                TotalCGSTAmount += CGST_Amount;
                TotalSGSTAmount += SGST_Amount;
                TotalIGSTAmount += IGST_Amount;
                TotalGSTPer := CGSTPer + SGSTPer + IGSTPer;
            until TaxTransactionValue.Next() = 0;
    end;

    procedure GetNameFromSystemID(SystemID: Guid): Code[50]
    var
        User: Record User;
    begin
        if User.Get(SystemID) then
            exit(User."User Name")
    end;

    var
        CompanyInfo: Record "Company Information";
        AmountInWords: Text;
        RepCheck: Report "Check Report";
        GSTCalc: Report "Purchase Order GST";
        NoText: array[2] of Text;
        Sr_No: Integer;
        CIN: Code[20];
        Net_Amount: Decimal;
        CGST_Amount: Decimal;
        SGST_Amount: Decimal;
        IGST_Amount: Decimal;
        TotalGSTAmount, TotalCGSTAmount, TotalSGSTAmount, TotalIGSTAmount : Decimal;
        TotalAmount: Decimal;
        CGSTPer: Decimal;
        SGSTPer: Decimal;
        IGSTPer: Decimal;
        GST_Percent: Decimal;
        Delivery_Date: Date;
        Vendor: Record Vendor;
        Item: Record Item;
        Construction: Text;
        CheckedBy: Text[100];
        ApprovedBy: Text[100];
        ApprovedOn: DateTime;
        ApprovalEntry: Record "Approval Entry";
        TotalGSTPer: Decimal;
}