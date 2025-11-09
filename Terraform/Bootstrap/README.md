#--------------------------------------------------------#
# Bootstrap
#--------------------------------------------------------#

It’s called bootstrap because it sets up the foundation (the “bootstrapping” resources) that the main Terraform code depends on.

We need to run this small Terraform first so that the main infrastructure (located in the "Infrastructure" folder) can safely use the S3 bucket and DynamoDB Database as a remote backend to store and lock the state file.