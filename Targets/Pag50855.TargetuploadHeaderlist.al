page 50900 "Target upload Header list"
{
    ApplicationArea = All;
    Caption = 'Target upload Header list';
    PageType = List;
    SourceTable = "Target Upload Header";
    UsageCategory = Lists;
    CardPageId = "Target Upload Header Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Target Code"; Rec."Target Header Code")
                {
                    ApplicationArea = All;
                }
                field("Target Year"; Rec."Target Year")
                {
                    ApplicationArea = All;
                }
                field("Target Month"; Rec."Target Month")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
