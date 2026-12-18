const cds = require("@sap/cds");
const { message } = require("@sap/cds/lib/log/cds-error");
const { SELECT } = require("@sap/cds/lib/ql/cds-ql");
const { target } = require("@sap/cds/lib/ql/cds.ql-infer");
const Io_actionHandler = require('./ActionHandler');

//ABAP
//CLASS
//Three diffrent TYPES OF EVENT HANDLER

//1.  prexit -      before actual method     -before handler
//2.  postexit-     before actual method      -after handler
//3.   overrideExit -                         -	Implements or handles an operation

module.exports = cds.service.impl((srv) => {

    //Implement the action Handler

   srv.on('MarkAsObsolete', 'Assesments', Io_actionHandler.MarkAsObsolete);
    
    //Handler for the OUtput DAta

    srv.on("READ", "OutputData", async (req, next) => {
        console.log("STEP 1: READ handler triggered");

        // Step 1: Access the Assesments entity
        const { Assesments } = cds.entities("btp.c");

        console.log("STEP 2: Entity resolved:", !!Assesments);

        // Step 2: Initialize transaction
        const tx = cds.tx(req);

        // Step 3: Execute SELECT query
        const aAssesments = await tx.run(SELECT.from(Assesments));

        console.log("STEP 3: SELECT query executed");
        console.log("STEP 4: Assessment data:", aAssesments);
        console.log("STEP 5: Record count:", aAssesments.length);

        // Step 4: Transform data
        const aJSONOutput = [];

        aAssesments.forEach((item) => {
            aJSONOutput.push({
                ID: item.ID,
                COLUMN1: item.AgendaId,
                COLUMN2: item.Agenda,
                COLUMN3: "Dummy Data",
            });
        });

        console.log("STEP 6: Final output:", aJSONOutput);

        return aJSONOutput;
    });


    srv.before("READ", "OutputData", (req) => {
        //CREATE- validation //READ- authorization(before)
        console.log("BEFORE HANDLER");
    });

    srv.after("READ", "OutputData", (data, req) => {
        // Create/update/delete (AFTER -post update Activity )
        console.log("AFTER HANDLER");
    });

    //Custom message/Validation for agenda req

    srv.before("CREATE", "Assesments", (req) => {
        if (req.data.StartDate > req.data.EndDate) {
            req.error({
                code: 501,
                message: "End Date cannot be earlier than Start Date",
                target: "in/EndDate", //specifies the the location for what the error is
            });
        }

        if (req.data.DueDate < req.data.StartDate) {
            req.error({
                code: 501,
                message: "Due Date cannot be Earlier than Start Date",
                target: "in/EndDate",
            });
        }
        //Now Add the correct Id to my agenda
        req.data.AgendaId = "Agenda01";
    });

    //Custom HANDLER FOR READ-  after to get the vitual field info

    srv.after("READ", "Assesments", (data, req) => {
        console.log(data);

        //Manipulate the data
        data.forEach((item) => {
            //write some logic to calculte the Status for this Item
            let ls_status_info = _CalculateStatus(item);
            item.overallStatus = ls_status_info.overallStatus;
            item.overallStatusCriticality = ls_status_info.overallStatusCriticality;
        });

        console.log(data);
    });
});

function _CalculateStatus(data) {
    // Check whether all required dates are available
    if (!data.DueDate || !data.StartDate || !data.EndDate) {
        return {
            overallStatus: "In Preparation",
            overallStatusCriticality: 0,
        };
    }

    // Get today's date
    let lv_today = new Date();
    lv_today.setHours(0, 0, 0, 0);

    // Convert due date
    let lv_duedate = new Date(data.DueDate);
    lv_duedate.setHours(0, 0, 0, 0);

    // Calculate status
    return lv_duedate < lv_today
        ? {
            overallStatus: "Overdue",
            overallStatusCriticality: 1,
        }
        : {
            overallStatus: "On Track",
            overallStatusCriticality: 3,
        };
}
