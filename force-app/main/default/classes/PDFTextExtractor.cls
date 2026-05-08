public without sharing class PDFTextExtractor {

    public class Request {
        @InvocableVariable(required=true)
        public Id recordId;
    }

    public class Response {
        @InvocableVariable
        public String flowResponse;
    }

    @InvocableMethod(label='PDF Text Extractor')
    public static List<Response> extract(List<Request> requests) {

        List<Response> results = new List<Response>();

        for (Request req : requests) {

            Response res = new Response();

            try {
                List<ContentDocumentLink> links = [
                    SELECT ContentDocumentId
                    FROM ContentDocumentLink
                    WHERE LinkedEntityId = :req.recordId
                    LIMIT 1
                ];

                if (links == null || links.isEmpty()) {
                    res.flowResponse = 'No document found for this Case.';
                    results.add(res);
                    continue;
                }

                List<ContentVersion> versions = [
                    SELECT VersionData, ContentSize
                    FROM ContentVersion
                    WHERE ContentDocumentId = :links[0].ContentDocumentId
                    ORDER BY VersionNumber DESC
                    LIMIT 1
                ];

                if (versions == null || versions.isEmpty()) {
                    res.flowResponse = 'No file version found.';
                    results.add(res);
                    continue;
                }

                if (versions[0].VersionData == null) {
                    res.flowResponse = 'File is empty or unreadable.';
                    results.add(res);
                    continue;
                }

                // ✅ SAFE OUTPUT (NO BASE64)
                res.flowResponse =
                    'PDF retrieved successfully. ' +
                    'Size: ' + versions[0].ContentSize + ' bytes. ' +
                    'Ready for external text extraction.';

            } catch (Exception e) {
                res.flowResponse = 'Error while processing file: ' + e.getMessage();
            }

            results.add(res);
        }

        return results;
    }
}