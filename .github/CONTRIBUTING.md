# Contributing to Vibify.Gateway

## Workflow

1. Branch off `master` using the `feature/<short-description>` naming convention.
2. Make your changes, keeping each commit focused.
3. Make sure the checks below pass locally.
4. Open a pull request against `master` and fill in the template.

CI must pass (the **All Checks Passed** check) before a pull request is merged.

## Local Checks

```bash
docker build --tag gateway-svc .
docker run --rm gateway-svc nginx -t
```
