namespace btp.c;

//table-entity
//view--entity+cds.persistence.exists
//STRUCTURE ?


//ABAP--> SAGW/ CDS/RAP...
//ODATA SERVICE --> COMBINATION OF DATA VIA CUSTOM LOGIC- standard get function Module-- custom code --struture with the life


using {cuid} from '@sap/cds/common';


entity Assesments : cuid {
    AgendaId                         : String(30);
    Agenda                           : String(50) @mandatory;
    StartDate                        : Date       @mandatory;
    EndDate                          : Date       @mandatory;
    DueDate                          : Date       @mandatory;
    DaysPlanned                      : Integer    @assert.range: [
        7,
        21
    ];

    virtual overallStatus            : String(50); //Vitual Element : calculated by custom logic
    virtual overallStatusCriticality : Integer;
    IsObsolete                       : Boolean;
    ReasonComment                    : String(50);
}

@cds.persistence.skip
entity OUTPUT_DATA {
    key ID      : String(36);
        COLUMN1 : String(255);
        COLUMN2 : String(255);
        COLUMN3 : String(255);


}


//Media ENTITIES


entity MediaFile : cuid {
    content : LargeBinary
        @Core.MediaType: mediaType
        @Core.ContentDisposition.Filename: filename;

    mediaType : String @Core.IsMediaType;
    filename  : String;
}//THESE ARE SOME BARE MINIMUM THINGS AN MEDIA ENTITY SHOULD HAVE


//Attachments

//upload /Download
   // SEWG-GATEWAY
    //Flag entity as Media Entity
    //Define - media type - Excel/zip/pdf


 //CREATE_STREAM
    //GOS
    //DMS
//GET_STREAM- DOWNLOAD
   //HEADER 
      // FileName
        //Content-disposition

 //Body
    //RAWSTRING


//HANA
  // Data Compression
     //100-->50MB
  //Media
    //Binary data cannot be compressed
      //2gb-->2gb(the cost for storing on the hana db is constly)

//Third party file storage -Azure/google drive(the cost for storing is less as compared to hanadb)
