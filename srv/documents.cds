using { my.pdfdoc as db } from '../db/schema';

service PDFDocumentService {
    entity Documents as projection on db.documents;
    entity Text as projection on db.text;
    //action ExtractText(fileName: String, fileContent: LargeString, fileType: String) 
    //returns String;
}
annotate PDFDocumentService.Documents with @odata.draft.enabled: true;
