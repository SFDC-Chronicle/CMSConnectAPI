public with sharing class CMSConnectIntegration {
    @AuraEnabled
    public static List<CMSContentWrapper> fetchCMSDocument(String channelId, Integer pageParam, Integer pageSize, String language, String managedContentType, Boolean includeMetadata, String startDate, String endDate, Boolean showAbsoluteUrl) {
        //ConnectApi.ManagedContentVersionCollection contentList = ConnectApi.ManagedContent.getAllContent(String channelId, Integer pageParam, Integer pageSize, String language, String managedContentType, Boolean includeMetadata, String startDate, String endDate, Boolean showAbsoluteUrl);
        List<CMSContentWrapper> cmscontentList = new List<CMSContentWrapper>();
        ConnectApi.ManagedContentVersionCollection contentList = ConnectApi.ManagedContent.getAllContent('0apak000002cujBAAQ', null, null, language, 'cms_image', true, '2025-07-31T18:24:31.000Z', '2025-08-04T18:24:31.000Z', true);
        System.debug('Content List: ' + contentList);
        for (ConnectApi.ManagedContentVersion content : contentList.items) {
            Map<String, ConnectApi.ManagedContentNodeValue> nodeValue = content.contentNodes;
            for(String key : nodeValue.keySet()){
                System.debug('key:::'+key +' Value::::'+nodeValue.get(key));
                if(key == 'source'){
                    ConnectApi.ManagedContentMediaSourceNodeValue mediaSourceNode = (ConnectApi.ManagedContentMediaSourceNodeValue) nodeValue.get(key);
                    System.debug('fileName::::'+mediaSourceNode.fileName);
                    System.debug('mediaType::::'+mediaSourceNode.mediaType);
                    System.debug('unauthenticatedUrl::::'+mediaSourceNode.unauthenticatedUrl);
                    System.debug('Url::::'+mediaSourceNode.Url);
					CMSContentWrapper cmscontent = new CMSContentWrapper();
					cmscontent.contentKey = content.contentKey;
                    cmscontent.contentUrlName = content.contentUrlName;
                    cmscontent.language = content.language;
                    cmscontent.mimeType = mediaSourceNode.mimeType;
                    cmscontent.fileName = mediaSourceNode.fileName;
                    cmscontent.unauthenticatedUrl = mediaSourceNode.unauthenticatedUrl;
                    cmscontent.contentURL = mediaSourceNode.URL;
                    cmscontentList.add(cmscontent);
                }
            }
            System.debug('associations: ' +content.associations);
            System.debug('contentKey: ' +content.contentKey);
            System.debug('contentNodes: ' +content.contentNodes);
            System.debug('contentUrlName: ' +content.contentUrlName);
            System.debug('language: ' +content.language);
            System.debug('type: ' +content.type);
            System.debug('typeLabel: ' +content.typeLabel);
            //System.debug('Content Title: ' + content.title);
            // Add more fields as needed
        }
        System.debug('cmscontentList::::'+cmscontentList);
        return cmscontentList;
    }
	
    public class CMSContentWrapper{        
        @AuraEnabled
        public String contentKey {get; set;}
        
        @AuraEnabled
        public String contentUrlName {get; set;}
        
        @AuraEnabled
        public String language {get; set;}
        
        @AuraEnabled
        public String mimeType {get; set;}
        
        @AuraEnabled
        public String fileName {get; set;}        
        
        @AuraEnabled
        public String unauthenticatedUrl {get; set;}
        
        @AuraEnabled
        public String contentURL {get; set;}
        
    }
}