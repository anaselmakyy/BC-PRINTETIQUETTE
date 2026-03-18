
// // function PrintZPL(zplData) {
// //     // Force the Zebra library to use the HTTPS port
// //     BrowserPrint.Device.prototype.sendUrl = "https://127.0.0.1:9101/write";
// //     BrowserPrint.Device.prototype.readUrl = "https://127.0.0.1:9101/read";
// //     BrowserPrint.Device.prototype.readAllUrl = "https://127.0.0.1:9101/readAll";

// //     BrowserPrint.getDefaultDevice("printer", function(device) {
// //         device.send(zplData, function(success) {
// //             alert("Success!");
// //         }, function(error) {
// //             alert("Error sending to " + device.name + ": " + error);
// //         });
// //     }, function(error) {
// //         alert("Could not connect to Zebra Service on 9101: " + error);
// //     });
// // }

// function PrintZPL(zplData) {
//     // 1. Get ALL devices
//     BrowserPrint.getLocalDevices(function(device_list) {
        
//         // 2. Find the printer that matches your IP
//         var myPrinter = device_list.find(d => d.name.includes("192.168.1.50"));
        
//         if (myPrinter) {
//             myPrinter.send(zplData, function(success) {
//                 alert("Success!");
//             }, function(error) {
//                 alert("Failed: " + error);
//             });
//         } else {
//             alert("Printer 192.168.1.50 not found in list: " + JSON.stringify(device_list));
//         }
//     }, function(error) {
//         alert("Error: " + error);
//     }, "printer");
// }

function PrintZPL(zplData) {
    BrowserPrint.getLocalDevices(function(device_list) {
        
        // Check the 'uid' instead of the 'name'
        var myPrinter = device_list.find(d => d.uid.includes("192.168.1.50"));
        
        if (myPrinter) {
            alert("Found printer: " + myPrinter.uid);
            myPrinter.send(zplData, function(success) {
                alert("Success! Label sent.");
            }, function(error) {
                alert("Failed to send: " + error);
            });
        } else {
            alert("Printer not found! List: " + JSON.stringify(device_list));
        }
    }, function(error) {
        alert("Error: " + error);
    }, "printer");
}