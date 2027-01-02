# Optional library labs

**English** · [简体中文](README.zh-CN.md)

These original MIT-licensed teaching programs connect chapters 7 and 26 with two external Racket packages. They are optional; the basic book and Taskbook do not depend on them. Full Racket 9.3, Git, Bash and network access are needed for the isolated check.

| Library | Source revision | Package version in info.rkt |
| --- | --- | --- |
| [validate](https://github.com/turlamai-labs/validate/tree/a7540bd6d4d631e191a1fa6e502b87e94f2a8d0f) | a7540bd6d4d631e191a1fa6e502b87e94f2a8d0f | 0.1 |
| [crc](https://github.com/turlamai-labs/crc/tree/56818469b7e41625b41f1c81369e502e12ac9a0f) | 56818469b7e41625b41f1c81369e502e12ac9a0f | 0.2 |

Both upstream packages use MIT. Neither had a GitHub Release when this revision was inspected; the version fields are not release tags. The exact source commits are pinned, not the moving package catalog. From the book root run:

```sh
bash examples/library-labs/check.sh
```

This installs the packages in a temporary PLTUSERHOME and removes it after the tests. No changes to your usual user packages, devices, or real application data are intended. CI uses an independent workflow, not the publication gate.

- validate-lab.rkt: declarative JSON shape, closed objects, false versus missing, multiple nested error paths and a separate unique-ID business invariant. This is not a replacement for Taskbook's full database validation or JSON import.
- crc-lab.rkt: readable CRC-8/SMBUS reference, catalogue check value, independent library comparison, CRC-32 incremental and port input. A CRC detects many accidental changes; it provides no cryptographic authentication. A frame/protocol may define additional bit order, coverage and serialization rules. No automotive hardware or protocol compliance is tested.

See [CRC catalogue](https://reveng.sourceforge.io/crc-catalogue/) and the pinned upstream source for the exact APIs. Actual test status comes from the matching commit's Actions run.
