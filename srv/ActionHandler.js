// module.exports.MarkAsObsolete=function(req){

//     //here we will handle the request coming on MarkAsObsolete

//     //Get the inpuut data
//     //Assesement key
//     //Input reason commment

//     var SReasonComment=req.data.Reason;
//     var SAssesmentId=req.paramS[0].ID;

//      //UPADATE THE DB--> We can do it by Two Ways 

//      //option 1 - 
//        //UPDATE sql with tx.run 


//      //option 2- 
//          //Create a database procedure and call DB procedure(AMDP) with data to perform this operation



     

// }


const cds = require('@sap/cds');
const { UPDATE } = cds.ql;

module.exports.MarkAsObsolete = async function (req) {

    // Get input data
    const SReasonComment = req.data.Reason;

    // Get Assessment ID
    const SAssessmentId = req.params[0].ID;

    // UPDATE DB

    // Option 1 - UPDATE SQL with tx.run
    const { Assesments } = cds.entities('btp.c');

    const tx = cds.tx(req);

    await tx.run(
        UPDATE(Assesments)
           .set({
                IsObsolete: true,
                ReasonComment: SReasonComment
            })
            .where({
                ID: SAssessmentId
            })
    );

    return req.reply({
        message: 'Assessment marked as obsolete successfully'
    });

    // Option 2 - Create a database procedure
    // We will implement this later for SAP HANA.
};
