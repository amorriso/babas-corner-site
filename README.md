# Baba's Corner website

A small static website for Baba's Corner in Kew. It uses plain HTML and CSS and can run locally without a database or application server.

## Current hosting status — offline

The public website is intentionally offline. On 2026-12-05, the AWS Amplify Gen 3 app `babascorner` was deleted at the user's request. The URL <https://babascorner.amplify.app> returned HTTP 404 after deletion. The GitHub repository and its `main` branch remain; the last pushed app commit is `9c5c863` (`Add consistent menu dish cards and photos`). As of the same date, AWS reports no `babascorner` Amplify app and no `babascorner-hosting` CloudFormation stack in `ap-southeast-2`.

Do not describe the site as live or recreate its AWS hosting unless the user asks. To continue the conversation that took the site offline, run:

```sh
codex resume 01a242fa-2dfa-77e0-9e52-bc8507c659bd
```

## Run locally

From this directory, run:

```sh
python3 -m http.server 8000
```

Then open <http://localhost:8000>.

## AWS account access

Use the login shell to load the user's intended AWS environment before running AWS commands. A plain non-login shell previously selected a different account. Run and verify the identity with:

```sh
bash -lic 'aws sts get-caller-identity --query "{Account:Account,Arn:Arn}" --output json'
```

The expected account is `433617670499`, with ARN `arn:aws:iam::433617670499:user/admin`. Stop if the identity differs. The Amplify region was `ap-southeast-2`; use the Amplify Gen 3 CLI namespace (`aws amplifygen3`), not the legacy `aws amplify` namespace. Never print or store access key or secret values in this repository.

The Amplify app and its deployment history were deleted. The CloudFormation template at [`infra/cloudformation/template.yaml`](infra/cloudformation/template.yaml) is the source of truth for future hosting. Its `HostingEnabled` parameter defaults to `false`; `infra/cloudformation/site-state.sh` applies either state. See [`infra/cloudformation/README.md`](infra/cloudformation/README.md) for the exact commands and the effects of turning hosting off and on. Recreating the app still requires an explicit user request.

## Content notes

The menu text and local menu photos are transcribed or cropped from menu photos publicly listed for Baba's Corner. Prices and availability can change; the site links to the venue's Google Maps listing and phone number so visitors can confirm directly. Opening hours are from the public restaurant listing.
