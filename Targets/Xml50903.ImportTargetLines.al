namespace MadawaBc.MadawaBc;
using Microsoft.Finance.Dimension;
using Microsoft.Inventory.Item;

xmlport 50903 "Import Target Lines"
{
    Caption = 'Import Target Lines';
    Direction = Import;
    Format = VariableText;
    TextEncoding = UTF8;
    UseRequestPage = false;


    schema
    {
        textelement(RootNodeName)
        {

            tableelement(TargetUploadLines; "Target Upload Lines")
            {
                AutoReplace = true;
                AutoSave = true;



                fieldelement("SKUCode"; TargetUploadLines."SKU Code")
                {
                    trigger OnAfterAssignField()
                    var
                        OjectItem: Record Item;
                    begin
                        OjectItem.Reset();
                        OjectItem.SetRange("No.", TargetUploadLines."SKU Code");
                        if OjectItem.FindFirst() then
                            TargetUploadLines."Pack Size" := OjectItem.PackSize;
                        TargetUploadLines."SBU" := OjectItem.SBU;
                        TargetUploadLines."Product Source" := OjectItem."Product Source";
                        TargetUploadLines."SKU Name" := OjectItem.Description;



                    end;
                }
                fieldelement("MarketCode"; TargetUploadLines."Market Code")
                {


                    trigger OnAfterAssignField()
                    var
                        myInt: Integer;
                        ObjectDimensionValue: Record "Dimension Value";

                    begin
                        ObjectDimensionValue.Reset();
                        ObjectDimensionValue.SetRange("Global Dimension No.", 3);
                        ObjectDimensionValue.SetRange(code, TargetUploadLines."Market Code");
                        if ObjectDimensionValue.FindFirst() then
                            TargetUploadLines."Market Name" := ObjectDimensionValue."Name";



                    end;
                }


                fieldelement("TerritoryCode"; TargetUploadLines."Territory Code")
                {
                    trigger OnAfterAssignField()
                    var
                        myInt: Integer;
                        ObjectDimensionValue: Record "Dimension Value";
                        tableStructure: record "sales structures";
                    begin
                        ObjectDimensionValue.Reset();
                        ObjectDimensionValue.SetRange("Global Dimension No.", 2);
                        ObjectDimensionValue.SetRange(code, TargetUploadLines."Territory Code");
                        if ObjectDimensionValue.FindFirst() then
                            TargetUploadLines."Territory Name" := ObjectDimensionValue."Name";


                    end;

                }
                fieldelement("SalesPersonCode"; TargetUploadLines."Salesperson Code")
                {
                }




                fieldelement("UnitTP"; TargetUploadLines."Unit TP")
                {
                    trigger OnAfterAssignField()
                    begin
                        TargetUploadLines."Net Value" := TargetUploadLines."Unit TP";
                    end;

                }
                fieldelement("TargetQTY"; TargetUploadLines."Target QTY")
                {
                }
                fieldelement("TargetValue"; TargetUploadLines."Target Value")
                {
                }

                trigger OnAfterInitRecord()
                var
                    objetTargetHeader: Record "Target Upload Header";

                    TargetYear: Integer;
                begin
                    objetTargetHeader.SetRange("Active Import", true);
                    if objetTargetHeader.FindFirst() then begin
                        entr := entr + 1;
                        TargetUploadLines."Target Code" := objetTargetHeader."Target Header Code";
                        TargetUploadLines."Target Year" := objetTargetHeader."Target Year";
                        TargetUploadLines."Target Month" := objetTargetHeader."Target Month";
                        TargetUploadLines."Entry No." := entr;
                        TargetYear := Date2DMY(Today, 3);
                        TargetUploadLines."Target Date" := DMY2DATE(1, objetTargetHeader."Target Month", TargetYear);
                    end;

                end;

                trigger OnBeforeInsertRecord()
                var
                    tableStructure: record "sales structures";
                begin


                    if (TargetUploadLines."Market Code" <> '') and (TargetUploadLines."Territory Code" = '') then begin

                        tableStructure.Reset();
                        tableStructure.SetRange("Market", TargetUploadLines."Market Code");
                        if tableStructure.FindFirst() then begin
                            TargetUploadLines."Territory Code" := tableStructure."Territory";
                            TargetUploadLines."Territory Name" := tableStructure."Territory Name";
                            TargetUploadLines."Region Code" := tableStructure.Region;
                            TargetUploadLines."Region Name" := tableStructure."Region Name";


                        end;
                    end;

                    if (TargetUploadLines."Territory Code" <> '') and (TargetUploadLines."Market Code" = '') then begin


                        tableStructure.Reset();
                        tableStructure.SetRange("Territory", TargetUploadLines."Territory Code");
                        if tableStructure.FindFirst() then begin
                            TargetUploadLines."Market Code" := tableStructure.Market;
                            TargetUploadLines."Market Name" := tableStructure."Market Name";
                            TargetUploadLines."Region Code" := tableStructure.Region;
                            TargetUploadLines."Region Name" := tableStructure."Region Name";

                        end;








                    end;

                end;


            }

        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    var
        entr: Integer;
        OjectItem: Record Item;

}
