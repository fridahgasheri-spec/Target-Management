table 50853 "Target Upload Header"
{
    Caption = 'Target Upload Header';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Target Header Code"; Code[50])
        {
            Caption = 'Target Code';
            Editable = false;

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
        field(4; "Active Import"; Boolean)
        {
            Caption = 'Active Import';
        }
    }
    keys
    {
        key(PK; "Target Header Code")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var

        NoSeriesMngt: Codeunit "No. Series";
        recBoGeneralSetup: Record "Bo General Setup";
    begin
        recBoGeneralSetup.Get();
        recBoGeneralSetup.TestField(recBoGeneralSetup."Target Upload Nos");
        "Target Header Code" := NoSeriesMngt.GetNextNo(recBoGeneralSetup."Target Upload Nos", WorkDate(), true);
    end;





}
