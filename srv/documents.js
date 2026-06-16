const cds = require('@sap/cds');
const pdfParse = require('pdf-parse');
const mammoth = require('mammoth');

module.exports = class PDFDocumentService extends cds.ApplicationService {

    init() {
        const documents = this.entities.Documents;
        //const text = this.entities.Text;

        this.on('CREATE', documents, async (req, next) => {
            console.log(req.data);
            let textContent = '';
            const filedata = [];
            for await (const file of req.data.fileContent) {
                filedata.push(file);
            }
            const buffer = Buffer.concat(filedata);
            if (req.data.fileType === 'application/vnd.openxmlformats-officedocument.wordprocessingml.document') {
                const result = await mammoth.extractRawText({ buffer: buffer });
                textContent = result.value;
                console.log(textContent.trim());
                console.log('Word data extracted successfully', result);
            }
            else if (req.data.fileType === 'application/pdf') {
                const data = await pdfParse(buffer);
                textContent = data.text;
                console.log(textContent.trim());
                console.log('PDF data extracted successfully');
            }
            req.data.extractedText = textContent.trim();
            await INSERT.into('text').entries({
                docID: req.data.ID,
                fileName: req.data.fileName,
                //fileType: req.data.fileType,
                extractedText: textContent.trim()
            });
            return next();
        })

        return super.init();

    };

}
