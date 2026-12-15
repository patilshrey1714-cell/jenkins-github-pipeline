# Jenkins + Private GitHub Repository Integration

This repository demonstrates securely integrating Jenkins with a private GitHub repository using Jenkins Credentials and a declarative `Jenkinsfile`.

## Repository Structure
```text
jenkins-github-pipeline-demo/
├── Jenkinsfile
├── Jenkinsfile.windows
├── scripts/
│   └── validate.sh
└── README.md
```

## Setup Summary
1. Create a private repository on GitHub (e.g., `varsh2101/jenkins-github-pipeline-demo`).
2. Push this folder's contents to the `main` branch.
3. Generate a GitHub Personal Access Token (PAT) with read access to the private repository.
4. In Jenkins: **Manage Jenkins -> Credentials -> System -> Global credentials -> Add Credentials**
   - Kind: `Username with password`
   - Username: your GitHub username (`varsh2101`)
   - Password: your GitHub PAT
   - ID: `github-private-repo-pat`
5. Create a **Pipeline** job in Jenkins:
   - Definition: `Pipeline script from SCM`
   - SCM: `Git`
   - Repository URL: `https://github.com/varsh2101/jenkins-github-pipeline-demo.git`
   - Credentials: `github-private-repo-pat`
   - Branch Specifier: `*/main`
   - Script Path: `Jenkinsfile` (or `Jenkinsfile.windows` on Windows agents)
6. Run **Build with Parameters** and verify all stages succeed and `build-execution.log` is archived.
