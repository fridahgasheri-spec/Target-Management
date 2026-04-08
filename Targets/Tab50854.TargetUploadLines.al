table 50854 "Target Upload Lines"
{
    Caption = 'Target Upload Lines';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Target Code"; Code[50])
        {
            Caption = 'Target Code';
        }
        field(2; "Target Year"; Code[50])
        {
            Caption = 'Target Year';
        }
        field(3; "Target Month"; Option)
        {
            Caption = 'Target Month';
            OptionMembers = " ","January","February","March","April","May","June","July","August","September","October","November","December";
        }
        field(4; "Market Code"; Code[50])
        {
            Caption = 'Market Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = const(2));
            // trigger OnValidate()
            // begin
            //     UpdateTerritoryFromMarket();
            // end;

        }
        field(5; "Market Name"; Text[50])
        {
        }
        field(6; "SKU Code"; Code[50])
        {
            Caption = 'SKU Code';
            TableRelation = Item."No.";
        }
        field(7; "Pack Size"; Code[50])
        {
            Caption = 'Pack Size';
        }
        field(8; "Unit TP"; Decimal)
        {
            Caption = 'Unit TP';
        }
        field(9; "Target QTY"; Decimal)
        {
            Caption = 'Target QTY';
        }
        field(10; "Target Value"; Decimal)
        {
            Caption = 'Target Value';
        }
        field(11; "Net Value"; Decimal)
        {
            Caption = 'Net Value';
            DataClassification = ToBeClassified;
        }
        field(12; SBU; Code[50])
        {
            Caption = 'SBU';
            TableRelation = "SBU Setup"."SBU Code";
        }

        field(13; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }

        field(15; "Target Date"; Date)
        {


        }
        field(16; "Territory Name"; Text[50])
        {


        }
        field(17; "Territory Code"; Code[50])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = const(2));

        }
        field(18; "Product Source"; Code[50])
        {
            TableRelation = "Product Source Setup".Code;

        }
        field(19; "SalesPerson Code"; Code[50])
        { }
        field(20; "Region Code"; Code[50])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = const(1));
        }
        field(21; "Region Name"; Text[50])
        { }
        field(22; "SKU Name"; Text[100])
        {
            Caption = 'SKU Name';
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; "Target Code", "Entry No.", "Market Code", "Territory Code", "SKU Code", "Target Year", "Target Month", "Product Source")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        ObjectDimensionValue: Record "Dimension Value";
        OjectItem: Record Item;
        OjectTargetUploadHeader: Record "Target Upload Header";
        TableStructure: Record "sales structures";

    begin
        ObjectDimensionValue.Reset();
        ObjectDimensionValue.SetRange("Global Dimension No.", 3);
        ObjectDimensionValue.SetRange(code, Rec."Market Code");
        if ObjectDimensionValue.FindFirst() then
            Rec."Market Name" := ObjectDimensionValue."Name";



        ObjectDimensionValue.Reset();
        ObjectDimensionValue.SetRange("Global Dimension No.", 2);
        ObjectDimensionValue.SetRange(code, Rec."Territory Code");
        if ObjectDimensionValue.FindFirst() then
            Rec."Territory Name" := ObjectDimensionValue."Name";


        ObjectDimensionValue.Reset();
        ObjectDimensionValue.SetRange("Global Dimension No.", 1);
        ObjectDimensionValue.SetRange(Code, Rec."Region Code");
        if ObjectDimensionValue.FindFirst() then
            Rec."Region Name" := ObjectDimensionValue."Name";



        // tableStructure.Reset();
        // TableStructure.SetRange(Market, Rec."Market Code");
        // if TableStructure.FindFirst() then
        //     Rec."Market Name" := TableStructure."Market Name";
        // Rec."Territory Code" := TableStructure.Territory;
        // rec."Territory Name" := TableStructure."Territory Name";



        OjectItem.Reset();
        OjectItem.SetRange("No.", Rec."SKU Code");
        if OjectItem.FindFirst() then
            Rec."Pack Size" := OjectItem.PackSize;
        Rec.SBU := OjectItem.SBU;
        rec."Product Source" := OjectItem."Product Source";
        rec."SKU Name" := OjectItem.Description;

        OjectTargetUploadHeader.Reset();
        OjectTargetUploadHeader.SetRange("Target Header Code", Rec."Target Code");
        if OjectTargetUploadHeader.FindFirst() then begin
            Rec."Target Year" := OjectTargetUploadHeader."Target Year";
            Rec."Target Month" := OjectTargetUploadHeader."Target Month";


        end;
        Rec."Net Value" := Rec."Unit TP";
    end;

    // local procedure UpdateTerritoryFromMarket()
    // var
    //     TableStructure: Record "sales structures";
    // begin
    //     if "Market Code" = '' then begin
    //         "Territory Code" := '';
    //         "Territory Name" := '';
    //         exit;
    //     end;

    //     TableStructure.Reset();
    //     TableStructure.SetRange(Market, "Market Code");

    //     if TableStructure.FindFirst() then begin
    //         if "Territory Code" <> TableStructure.Territory then begin
    //             "Territory Code" := TableStructure.Territory;
    //             "Territory Name" := TableStructure."Territory Name";
    //         end;
    //     end;
    // end;



}

