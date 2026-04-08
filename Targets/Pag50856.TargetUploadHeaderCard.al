page 50856 "Target Upload Header Card"
{
    Caption = 'Target Upload Header Card';
    PageType = Card;
    SourceTable = "Target Upload Header";
    ApplicationArea = all;


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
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
            group("Target Lines")
            {
                Caption = 'Target Lines';
                part(TargetLines; "Target Upload LineListPart")
                {
                    ApplicationArea = All;
                    SubPageLink = "Target Code" = field("Target Header Code");
                }
            }
        }

    }
    actions
    {
        area(Processing)
        {
            action(ImportFromExcel)
            {
                Caption = 'Import / Export';
                ApplicationArea = All;
                trigger OnAction()
                var
                    TargetUploadHeader: Record "Target Upload Header";
                    targetlines: Record "Target Upload Lines";
                begin
                    rec.TestField("Target Header Code");
                    Rec.TestField("Target Year");
                    Rec.TestField("Target Month");

                    TargetUploadHeader.Reset();
                    if TargetUploadHeader.find('-') then begin
                        repeat
                            TargetUploadHeader."Active Import" := false;
                            TargetUploadHeader.Modify();
                        until TargetUploadHeader.Next() = 0;

                    end;

                    TargetUploadHeader.Reset();
                    TargetUploadHeader.SetRange("Target Header Code", Rec."Target Header Code");
                    if TargetUploadHeader.find('-') then begin
                        TargetUploadHeader.ModifyAll("Active Import", true);

                    end;
                    targetlines.Reset();
                    targetlines.SetRange("Target Code", Rec."Target Header Code");
                    if targetlines.FindSet() then begin
                        repeat
                            targetlines.Delete();
                        until targetlines.Next() = 0;
                    end;


                    Xmlport.Run(50903);



                end;

            }
        }

    }
}

