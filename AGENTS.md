# Repository instructions

## Important: the public website is offline

Whenever work starts in this repository, tell the user that the public website is currently offline: the AWS Amplify Gen 3 app `babascorner` was deleted at the user's request on 2026-12-05, and `https://babascorner.amplify.app` returned HTTP 404 afterward. The source repository remains available. Do not claim it is hosted or recreate AWS hosting unless the user explicitly asks.

The user can resume the conversation about the shutdown with:

```sh
codex resume 01a242fa-2dfa-77e0-9e52-bc8507c659bd
```

## AWS credentials and account

Run AWS CLI commands from a login shell so the intended credentials are loaded. A plain non-login shell previously selected a different AWS account. Verify the identity before making AWS calls:

```sh
bash -lic 'aws sts get-caller-identity --query "{Account:Account,Arn:Arn}" --output json'
```

Expected identity: account `433617670499`, user `admin`. If it differs, stop and investigate the shell's credential setup; never print, copy, or commit access key or secret values. The app was in `ap-southeast-2` and used Amplify Gen 3 (`aws amplifygen3`), not the legacy `aws amplify` CLI namespace.

The Amplify app and its deployment history were deleted, and no `babascorner-hosting` CloudFormation stack exists yet. Recreating the app or other public hosting requires an explicit user request. The repeatable on/off configuration is in `infra/cloudformation/template.yaml` and `infra/cloudformation/site-state.sh`; read `infra/cloudformation/README.md` before changing hosting. See the root README for the current project and hosting status.
