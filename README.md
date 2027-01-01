# blog-infra

What the blog runs on, in AWS.

| Where | What |
|---|---|
| `environments/production` | the copy that readers use, with its values in `terraform.tfvars` |
| `modules/` | how each part is made |
| `.github/workflows/plan.yml` | a pull request: what would change |
| `.github/workflows/apply.yml` | a merge: plan again, ask a person, apply that plan |
| `.github/workflows/drift.yml` | does production still match these files? |

Nobody applies from a laptop. Open a pull request, read its plan, merge, and approve the plan of `main`.
