# Amplify hosting infrastructure

This directory contains the CloudFormation template for the existing Baba's Corner Amplify app. It is kept separate from the static website source. The template targets `ap-southeast-2`, manages the existing GitHub app and its `main` branch, and gives the production branch the default Amplify URL prefix `babascornerkew`.

The stack must **import** the app and branch already created in the Amplify console. Importing adopts existing resources without recreating them. `DeletionPolicy: Retain` protects both if the stack is later removed. The template does not include repository credentials.

## Import the existing app

In the AWS Console, switch to **Asia Pacific (Sydney) / `ap-southeast-2`**, open the Amplify app, and copy the app ID from its URL. App IDs look like `d123abc456def`; `babas-corner-site` is only the display name.

From the repository root, create an import change set (replace the example app ID with the one from the console):

```sh
aws cloudformation create-change-set \
  --region ap-southeast-2 \
  --stack-name babas-corner-site-hosting \
  --change-set-name import-existing-amplify \
  --change-set-type IMPORT \
  --template-body file://infra/cloudformation/template.yaml \
  --resources-to-import '[
    {"ResourceType":"AWS::Amplify::App","LogicalResourceId":"SiteApp","ResourceIdentifier":{"AppId":"d123abc456def"}},
    {"ResourceType":"AWS::Amplify::Branch","LogicalResourceId":"ProductionBranch","ResourceIdentifier":{"AppId":"d123abc456def","BranchName":"main"}}
  ]'
```

Review the change set, then execute it:

```sh
aws cloudformation describe-change-set \
  --region ap-southeast-2 \
  --stack-name babas-corner-site-hosting \
  --change-set-name import-existing-amplify

aws cloudformation execute-change-set \
  --region ap-southeast-2 \
  --stack-name babas-corner-site-hosting \
  --change-set-name import-existing-amplify
```

After import completes, check the stack outputs for `WebsiteUrl`. The template changes the branch's default Amplify URL prefix to `babascornerkew`; it does not buy or configure a custom domain. The imported resources' existing settings should be reviewed in the change set and stack drift view before any later stack update.

Keep AWS credentials and CloudFormation stack exports out of Git. No stack operation has been run from this repository yet.
