# OBS Theme Production Framework

A modular, platform-independent production framework for creating, validating and distributing OBS Studio themes.

**Author:** Reiven Shadowmoon · **Version:** v1.0.0 · **Status:** Stable v1.0.0; authorized for public release December 19, 2026.

Independent community project, not an official OBS Studio standard or endorsement.

## Start here

- [Quick start](docs/Quick-Start.md)
- [Production standard v1.0](docs/OBS-Production-Standard-Public-v1.0.md) — authoritative requirements.
- [Workflow guide](docs/Production-Workflow.md)
- [Optional modules](docs/Optional-Modules.md)
- [Release history](CHANGELOG.md)
- [Feedback policy](CONTRIBUTING.md)
- [Licensing and attribution](LICENSING.md)

The framework supports eight recommended scenes, six production stages, four approval gates and eight optional modules. It can be used manually or with an AI assistant. OBS Studio and any project-specific plugins or streaming services are separate dependencies.

## AI platform compatibility

This framework was developed and tested using ChatGPT and is intended to work with other AI platforms offering comparable capabilities. Compatibility with other platforms has not yet been verified, and a complete production cycle under the current standard remains outstanding. AI assistance is optional.

## Availability

The approved standard is included. Reusable forms, examples, AI instructions and three owner-tested starter collection configurations v1.0.0 are included. The private master is not distributed.

The modular workflow has not yet completed a full production cycle. Offline checks are not proof of OBS runtime compatibility. Linux and macOS R04 and Windows R06 each passed 17 owner-reported runtime tests (51/51 total). See [consolidated validation](VALIDATION-R07.md) for scope and limitations.

See [release notes](RELEASE-NOTES.md) and [release status](PROJECT-STATUS.md).

## Production toolkit

- [Working forms](forms/README.md)
- [Essential example](examples/Essential.md)
- [Enhanced example](examples/Enhanced.md)
- [Full Production example](examples/Full-Production.md)
- [Optional AI instructions](ai/README.md)

## Cross-platform starter
See [template setup](templates/OBS-Public-Template_v1.0.0/README.md). Windows supports PowerShell 5.1 and a batch launcher; Linux and macOS retain Python. Stable classification covers the recorded owner-tested environments, not universal compatibility.

R06 corrects Windows PowerShell 5.1 URL parsing and improves interactive prompts and sanitized diagnostics. Native R06 regression and Windows OBS runtime acceptance are complete. See [validation](VALIDATION-R07.md) and [Windows troubleshooting](docs/Windows-Troubleshooting.md).
