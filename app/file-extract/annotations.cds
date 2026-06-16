using PDFDocumentService as service from '../../srv/documents';
annotate service.Documents with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'fileName',
                Value : fileName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'fileType',
                Value : fileType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'fileContent',
                Value : fileContent,
            },
            {
                $Type : 'UI.DataField',
                Label : 'uploadedAt',
                Value : uploadedAt,
            },
            {
                $Type : 'UI.DataField',
                Label : 'extractedText',
                Value : extractedText,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'fileName',
            Value : fileName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'fileType',
            Value : fileType,
        },
        {
            $Type : 'UI.DataField',
            Label : 'fileContent',
            Value : fileContent,
        },
        {
            $Type : 'UI.DataField',
            Label : 'uploadedAt',
            Value : uploadedAt,
        },
        {
            $Type : 'UI.DataField',
            Label : 'extractedText',
            Value : extractedText,
        },
    ],
);

