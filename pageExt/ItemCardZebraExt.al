pageextension 50100 "Item Card Zebra Ext" extends "Item Card"
{
    layout
    {
        // 1. Add the invisible Javascript bridge to the page
        addfirst(content)
        {
            usercontrol(ZebraPrinter; ZebraPrinterAddIn)
            {
                ApplicationArea = All;
                trigger ControlReady()
                begin
                    // JS is loaded and ready
                end;
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            // 2. Add the test button
            action(PrintTestLabel)
            {
                Caption = 'Print ZPL Test Label';
                Image = Print;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ZplTemplate: Text;
                    FinalZpl: Text;
                    GaliaNo: Text;
                    RefItem: Text;
                    ItemDesc: Text;
                    Qty: Text;
                    DateStr: Text;
                begin
                    // A. Setup your variables (pulling from the current Item record)
                    GaliaNo := 'GAL-' + Rec."No."; // Example Galia Number
                    RefItem := Rec."No.";
                    ItemDesc := Rec.Description;
                    Qty := '100'; // Hardcoded for test
                    DateStr := Format(WorkDate(), 0, '<Day,2>/<Month,2>/<Year4>'); // Formats to DD/MM/YYYY

                    // B. Paste your exact layout using the multiline string literal (''')
                    //                     ZplTemplate := '''
                    // ^XA
                    // ^CI28
                    // ^PW384
                    // ^LL1680
                    // ^LH32,244
                    // ^PON

                    // ^FO0,0^GB320,792,2,B,2^FS

                    // ^FO0,0^GB56,792,56^FS
                    // ^FO13,0^A0B,30,30^FB792,1,0,C^FR^FD$galiaNo^FS


                    // ^FO70,350^A0B,35,35^FD$refItem^FS

                    // ^FO125,220^A0B,22,22^FB550,2,0,L^FD$description^FS

                    // ^FO65,5^BQN,2,6^FDQA,$galiaNo^FS

                    // ^FO200,0^GB2,792,2^FS
                    // ^FO200,450^GB120,2,2^FS


                    // ^FO240,380^A0B,20,20^FDTaille :^FS
                    // ^FO240,233^A0B,22,22^FB120,1,0,L^FD$quantity^FS

                    // ^FO270,382^A0B,20,20^FDUnité :^FS
                    // ^FO270,230^A0B,22,22^FB120,1,0,L^FDPCS^FS


                    // ^FO210,700^A0B,20,20^FDRef Frs :^FS
                    // ^FO210,550^A0B,22,22^FB120,1,0,L^FDAMPERE^FS


                    // ^FO250,720^A0B,20,20^FDDate :^FS
                    // ^FO250,550^A0B,22,22^FB120,1,0,L^FD$dateStr^FS


                    // ^XZ
                    //                     ''';

                    //                     // C. Replace the placeholders with the actual data
                    //                     FinalZpl := ZplTemplate.Replace('$galiaNo', GaliaNo)
                    //                                            .Replace('$refItem', RefItem)
                    //                                            .Replace('$description', ItemDesc)
                    //                                            .Replace('$quantity', Qty)
                    //                                            .Replace('$dateStr', DateStr);
                    // B. Define the template using % placeholders
                    ZplTemplate := '^XA' +
                                   '^CI28^PW384^LL1680^LH32,244^PON' +
                                   '^FO0,0^GB320,792,2,B,2^FS' +
                                   '^FO0,0^GB56,792,56^FS' +
                                   '^FO13,0^A0B,30,30^FB792,1,0,C^FR^FD%1^FS' +
                                   '^FO70,350^A0B,35,35^FD%2^FS' +
                                   '^FO125,220^A0B,22,22^FB550,2,0,L^FD%3^FS' +
                                   '^FO65,5^BQN,2,6^FDQA,%1^FS' +
                                   '^FO200,0^GB2,792,2^FS' +
                                   '^FO200,450^GB120,2,2^FS' +
                                   '^FO240,380^A0B,20,20^FDTaille :^FS' +
                                   '^FO240,233^A0B,22,22^FB120,1,0,L^FD%4^FS' +
                                   '^FO270,382^A0B,20,20^FDUnité :^FS' +
                                   '^FO270,230^A0B,22,22^FB120,1,0,L^FDPCS^FS' +
                                   '^FO210,700^A0B,20,20^FDRef Frs :^FS' +
                                   '^FO210,550^A0B,22,22^FB120,1,0,L^FDAMPERE^FS' +
                                   '^FO250,720^A0B,20,20^FDDate :^FS' +
                                   '^FO250,550^A0B,22,22^FB120,1,0,L^FD%5^FS' +
                                   '^XZ';

                    // C. Fill the placeholders
                    FinalZpl := StrSubstNo(ZplTemplate, GaliaNo, RefItem, ItemDesc, Qty, DateStr);

                    // D. Send to the Browser Print JavaScript!
                    CurrPage.ZebraPrinter.PrintZPL(FinalZpl);
                end;
            }
        }
    }
}