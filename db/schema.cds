namespace my.pdfdoc;

entity text {
    key docID         : String(36);
        fileName      : String(255);
        extractedText : LargeString;
}


entity documents {
    key ID            : UUID;
        fileName      : String(255);
        fileType      : String(100) @Core.IsMediaType;
        fileContent   : LargeBinary @Core.MediaType           : fileType
                                    @Core.AcceptableMediaTypes: [
            'application/pdf',
            'application/vnd.openxmlformats-officedocument.wordprocessingml.document'
        ];
        uploadedAt    : Timestamp;
        extractedText : LargeString;
}
