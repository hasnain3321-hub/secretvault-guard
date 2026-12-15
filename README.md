# SecretVault Guard

Automated Credential Leakage Prevention System.

## Problem Statement

Developers can accidentally commit credentials
into Git repositories. Deleting a secret from
current source does not remove it from history.

## Engineering Solution

SecretVault Guard integrates early secret
detection into the software development lifecycle.

## Features

- Git staged snapshot scanning
- Automated pre-commit security gate
- Default and custom Gitleaks detection rules
- Git history security verification
- Independent Jenkins security pipeline
- Historical security assessment dashboard
- AI-assisted remediation guidance

## Verified Results

- 8/8 controlled security tests passed
- Synthetic insecure commit blocked
- Secure commit accepted
- Historical secret detected after source cleanup
- 2 actual repository commits scanned
- Zero detected leaks in that repository scan

Local assessment commit: 80c4722.
Jenkins verified commit: 8d88598.
All 5 Jenkins stages passed.

## Setup

Requirements: Git, Bash, Docker and Python 3.

Enable the local Git hook:

    git config core.hooksPath hooks

Scan staged source:

    bash scripts/scan-staged.sh

Scan Git history:

    bash scripts/scan-history.sh

View the dashboard:

    python3 -m http.server 0 \
      --bind 127.0.0.1 --directory dashboard

## Security Limitations

Local Git hooks can be bypassed.
Jenkins CI passed all five stages at commit 8d88598.
Required CI checks and branch protection
are necessary for server-side enforcement.

The dashboard displays historical results.
Zero detected leaks does not guarantee
the absence of all secrets.

All demonstration credentials are synthetic.

## Author

Syed Muhammad Hasnain Abbas Naqvi

Day 38/100 - DevSecOps Engineering Journey
