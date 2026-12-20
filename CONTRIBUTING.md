# Contributing to OverTool

Thanks for helping improve OverTool. Keep contributions focused, understandable and compatible with Termux.

## Before opening a pull request

1. Check existing issues and discussions for duplicates.
2. Explain the problem or user benefit.
3. Keep the project Bash-native unless a change has a clear, documented reason.
4. Do not add a plugin framework; OverTool's modules are maintained in the repository.
5. Keep network checks bounded and require clear user-provided targets.
6. Never add credential collection, stealth, persistence, destructive actions or unauthorized access features.

## Local checks

Run syntax validation for changed shell scripts:

```bash
bash -n overt.sh install.sh lib/*.sh
```

Test on a Termux installation where possible. Clearly state what was tested and what was not.

## Pull request checklist

- [ ] The change solves a described problem.
- [ ] Shell scripts pass `bash -n`.
- [ ] User input is validated and external commands have sensible timeouts.
- [ ] Output and errors are understandable.
- [ ] Documentation and CHANGELOG.md are updated where needed.
- [ ] No secrets, personal data or generated reports are committed.

By contributing, you agree that your contribution is provided under the repository's MIT license.
