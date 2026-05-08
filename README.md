# Agentforce-StarSummary

A Salesforce DX project scaffold for an Agentforce-native app with Apex, Lightning Web Components, and Flow support.

## Included artifacts

- `force-app/main/default/classes/AgentforceStarSummaryController.cls`
- `force-app/main/default/lwc/agentforceSummary`
- `force-app/main/default/flows/Agentforce_Summary_Flow.flow`
- `sfdx-project.json`
- `config/project-scratch-def.json`

## Quick start

1. Install Salesforce CLI: https://developer.salesforce.com/tools/sfdxcli
2. Authenticate to your org:
   - `sfdx auth:web:login -d -a MyDevHub`
3. Create a scratch org:
   - `sfdx force:org:create -s -f config/project-scratch-def.json -a AgentforceStarSummary`
4. Push source to the scratch org:
   - `sfdx force:source:push`
5. Open the scratch org:
   - `sfdx force:org:open`

## Notes

- The sample LWC is exposed for App Page, Record Page, and Home Page.
- The sample Apex class is callable from LWC and prepared for Flow integration.
- The Flow is a starter autolaunched flow with a `recordId` variable.
