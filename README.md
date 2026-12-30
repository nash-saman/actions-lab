 actions-lab

A hands-on GitHub Actions lab. It tests Python code, builds and pushes a Docker image to AWS, runs Terraform with an approval step, and deploys to a temporary Kubernetes cluster. No AWS keys are stored in this repo.

## Workflows

| File | What it does | When it runs |
| --- | --- | --- |
| `ci.yml` | Runs ruff and pytest on Python 3.11, 3.12 and 3.13 | Every pull request |
| `terraform.yml` | Plans on the pull request, applies after merge once approved | Changes in `terraform/` |
| `ecr.yml` | Builds the Docker image and pushes it to Amazon ECR, tagged with the commit ID | Every merge to main |
| `k8s.yml` | Starts a temporary kind cluster, installs a Helm chart and checks the rollout | Changes to the workflow, or by hand |
| `aws.yml` | Checks the AWS login | By hand |
| `hello.yml`, `python.yml` | First examples: triggers, job order, secrets and variables | Every push, or by hand |

## How it works

- **No stored AWS keys.** Workflows log in to AWS with OIDC and get temporary credentials. The IAM role only trusts this repo.
- **Protected main branch.** The CI checks must pass before a pull request can merge.
- **Approval before apply.** Terraform changes wait for a manual approval in the `prod` environment. State is stored in S3 with locking.
- **Shared pipeline.** The Terraform steps live in [shared-workflows](https://github.com/nash-saman/shared-workflows), so other repos can use the same pipeline.
- **Traceable images.** Each image tag is the commit ID it was built from.

I also ran a self-hosted runner on EC2 in a separate private repo, because self-hosted runners are risky on public repos.
