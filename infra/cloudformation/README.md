# Amplify Gen 3 hosting controls

`template.yaml` is the CloudFormation definition for the optional Baba's Corner Amplify Gen 3 site. Hosting is intentionally disabled by default. The template creates the Amplify app and its two minimal, scoped execution roles only when `HostingEnabled` is `true`.

The public site is currently offline. The app was deleted manually on 2026-12-05, so there is no CloudFormation stack yet. The site URL returned 404 after deletion. No AWS changes were made while adding this template.

## Use the correct AWS identity

AWS credentials in a non-login shell previously resolved to a different account. Run the state script inside a login shell and verify that it prints account `433617670499` and user `admin` before proceeding. The script also checks the account and refuses to continue if it does not match.

```sh
bash -lic 'aws sts get-caller-identity --query "{Account:Account,Arn:Arn}" --output json'
```

Do not print or store access key or secret values. This stack is in `ap-southeast-2` and manages AWS Amplify Gen 3, not the legacy Amplify Hosting service.

## Turn hosting off

From the repository root, run:

```sh
bash -lic './infra/cloudformation/site-state.sh off'
```

The script asks before proceeding. It updates the `babascorner-hosting` CloudFormation stack with `HostingEnabled=false`. CloudFormation deletes the Amplify app and its execution roles; the GitHub repository and source files remain. The app's deployment history is removed, and its public Amplify URL should return 404. This is the same outcome as the current manual shutdown.

## Turn hosting back on

From the repository root, run:

```sh
bash -lic './infra/cloudformation/site-state.sh on'
```

This creates or updates the stack with `HostingEnabled=true`, connects the Amplify Gen 3 app to `https://github.com/amorriso/babas-corner-site` on `main`, and configures its build to run `npm install` and `npm run build` with `dist` as output. GitHub source authorization must still be available to the AWS account. Check the production deployment before sharing the URL:

```sh
bash -lic 'aws amplifygen3 deployment list --app babascorner --env production --region ap-southeast-2 --output table'
bash -lic 'aws amplifygen3 app get --app babascorner --region ap-southeast-2 --output table'
```

The app has no backend. Recreating it creates fresh deployment history; it does not restore the deleted deployment records. Do not turn it back on unless the user asks.

## Why CloudFormation

Amplify Gen 3 provides the [`AWS::AmplifyGen3::App` CloudFormation resource](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-amplifygen3-app.html), which is available in `ap-southeast-2`. This repo uses that resource so the hosting switch is reviewable and repeatable. The `HostingEnabled` condition removes hosting when set to false and recreates it when set to true. No Terraform is used.
