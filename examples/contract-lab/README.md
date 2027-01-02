# Optional contract lab

**English** · [简体中文](README.zh-CN.md)

Original MIT-licensed teaching example for chapter 46, using [Keel source 9020441f3322d31165e4b85b54c31844f8dd3f1b](https://github.com/turlamai-labs/keel/tree/9020441f3322d31165e4b85b54c31844f8dd3f1b) (package metadata 0.4). The upstream project also has a v0.4.0 release; this exercise pins the inspected source commit, not the release tag. Requires full Racket 9.3, Git, Bash and network access. From the book root:

```sh
bash examples/contract-lab/check.sh
```

The script installs in a temporary PLTUSERHOME, runs the tests, then removes the temporary directory. It does not change Taskbook or the book's pinned Folio environment.

The lab tests value round trips, canonical map order, an Int64 golden vector, invalid values and malformed trailing bytes, structured errors, a task-shaped command descriptor, and directional schema compatibility. Optional record-field addition is compatible according to the pinned Keel descriptor rules; required-field addition and removal are breaking. A descriptor is not an executed command, a full domain validator, a negotiated protocol or a security boundary. Different runtimes must independently verify compatibility and transport behavior. No Glaze/Rivet installation, network listener, native UI, update signing or production deployment is included.

Read the upstream [normative contract](https://github.com/turlamai-labs/keel/blob/9020441f3322d31165e4b85b54c31844f8dd3f1b/docs/contract-v1.md), not a second independently maintained wire specification. Verification results are recorded by the independent contract-lab workflow for the exact book commit.
