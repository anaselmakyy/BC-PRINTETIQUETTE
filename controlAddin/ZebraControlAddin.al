controladdin ZebraPrinterAddIn
{
    RequestedHeight = 0;
    RequestedWidth = 0;

    // Make sure you downloaded BrowserPrint-3.1.250.min.js from Zebra and put it in this folder!
    Scripts = 'src/js/BrowserPrint-3.1.250.min.js', 'src/js/main.js';
    StartupScript = 'src/js/startup.js';

    event ControlReady();
    procedure PrintZPL(ZPLData: Text);
}