page 50998 "Target Upload LineListPart"
{
    Caption = 'Target Upload LineListPart';
    PageType = ListPart;
    SourceTable = "Target Upload Lines";
    Editable = False;

    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("SKU Code"; Rec."SKU Code")
                {
                    ApplicationArea = All;
                }
                field("SKU Name"; Rec."SKU Name")
                {
                    ApplicationArea = All;
                }
                field("Market Name"; Rec."Market Name")
                {
                    ApplicationArea = All;
                }
                field("Market Code"; Rec."Market Code")
                {
                    ApplicationArea = All;
                }
                field("Territory Code"; Rec."Territory Code")
                {
                    ApplicationArea = All;
                }
                field("Territory Name"; Rec."Territory Name")
                {
                    ApplicationArea = All;
                }
                field("Region Code"; Rec."Region Code")
                {
                    ApplicationArea = all;
                }
                field("Region Name"; Rec."Region Name")
                {
                    ApplicationArea = all;
                }

                field("Pack Size"; Rec."Pack Size")
                {
                    ApplicationArea = All;
                }
                field("ProductSource"; Rec."Product Source")
                {
                    ApplicationArea = All;
                }
                field("SBU"; Rec.SBU)
                {
                    ApplicationArea = All;
                }
                field("Unit TP"; Rec."Unit TP")
                {
                    ApplicationArea = All;
                }

                field("Target QTY"; Rec."Target QTY")
                {
                    ApplicationArea = All;
                }
                field("Target Value"; Rec."Target Value")
                {
                    ApplicationArea = All;
                }
                field("Net Value"; Rec."Net Value")
                {
                    ApplicationArea = All;
                }
                field("Target Date"; Rec."Target Date")
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}
