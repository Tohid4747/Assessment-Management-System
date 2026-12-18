using btp.c as b from '../db/data-model';


service MyControllerService {

    @odata.draft.enabled
    entity Assesments as select from b.Assesments
        actions {
            action MarkAsObsolete(Reason: String(50));
        };

    @readonly
    entity OutputData as select from b.OUTPUT_DATA;
    //we will be writing some logic so that this  data can be selected

    entity MediaFile as select from b.MediaFile;



}



//NODE.JS
//give executioin capabilities -synchronous or Asynchronous
//Easy Connection to the open source libararies

annotate MyControllerService.Assesments with @(UI: {
    LineItem             : [
        {
            $Type: 'UI.DataField',
            Value: AgendaId,
        },
        {
            $Type: 'UI.DataField',
            Value: Agenda,
        },
        {
            $Type: 'UI.DataField',
            Value: StartDate,
        },
        {
            $Type: 'UI.DataField',
            Value: EndDate
        },
        {
            $Type: 'UI.DataField',
            Value: DueDate,
        },
        {
            $Type: 'UI.DataField',
            Value: DaysPlanned,
        },
        {
            $Type      : 'UI.DataField',
            Value      : overallStatus,
            Criticality: overallStatusCriticality,

        },

        {
            $Type: 'UI.DataField',
            Value: IsObsolete,
        },
        {
            $Type: 'UI.DataField',
            Value: ReasonComment,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'MyControllerService.MarkAsObsolete',
            Label : 'Mark As Obsolete'
        }
    ],

    //Defining the feild group for the Object page

    FieldGroup #BasicData: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: Agenda,
            },
            {
                $Type: 'UI.DataField',
                Value: StartDate,
            },
            {
                $Type: 'UI.DataField',
                Value: EndDate
            },
            {
                $Type: 'UI.DataField',
                Value: DueDate,
            },
            {
                $Type: 'UI.DataField',
                Value: DaysPlanned,
            },
            {
                $Type      : 'UI.DataField',
                Value      : overallStatus,
                Criticality: overallStatusCriticality,

            },
        // {
        //     $Type: 'UI.DataField',
        //     Value: overallStatusCriticality,
        // },
        // {
        //     $Type: 'UI.DataField',
        //     Value: IsObsolete,
        // },
        // {
        //     $Type: 'UI.DataField',
        //     Value: ReasonComment,
        // }
        ]
    },

    Facets               : [{
        $Type : 'UI.ReferenceFacet',
        Target: '@UI.FieldGroup#BasicData',
        Label : 'BasicData',
        ID    : 'idBasicData'
    }, ],
}

) {
    //HERE FOR ALL THE FEILDS WILL BE LABELLED
    AgendaId      @title: 'Agenda Id';
    Agenda        @title: 'Agenda';
    StartDate     @title: 'StartDate';
    EndDate       @title: 'EndDAte';
    DueDate       @title: 'DueDate';
    DaysPlanned   @title: 'DaysPlanned';
    overallStatus @title: 'Overall Status';
    IsObsolete    @title: 'Obsolete';
    ReasonComment @title: 'ReasonComment';

}

