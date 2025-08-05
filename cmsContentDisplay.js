import { LightningElement } from 'lwc';
import fetchCMSDocument from '@salesforce/apex/CMSConnectIntegration.fetchCMSDocument';
export default class CmsContentDisplay extends LightningElement {
    cmsContentList;
    connectedCallback() {
        fetchCMSDocument()
        .then (result => {
            this.cmsContentList = result;
            console.log('this.cmsContentList::::'+JSON.stringify(this.cmsContentList));
        });
    }

}