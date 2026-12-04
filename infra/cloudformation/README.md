# CloudFormation and Amplify Gen 3

The connected `babas-corner-site` app uses Amplify Gen 3. AWS describes Gen 3 as framework-defined infrastructure and does not manage its app configuration with CloudFormation or CDK. The earlier classic Amplify CloudFormation template was for a different Amplify service and has been removed.

This static site needs no separate AWS resources beyond the existing Amplify Gen 3 app. Its app name, connected GitHub repository, and environment settings remain managed by Amplify. The website build is defined by the repository's `package.json` script and the app's existing build settings.

If a future change requires CloudFormation-managed infrastructure, keep that template in this directory and use it for supported resources outside the Gen 3 app. Replacing the hosting service with classic Amplify Hosting or S3 and CloudFront would be a separate architecture change.
