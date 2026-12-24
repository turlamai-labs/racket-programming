# Framework version reference and optional Loom smoke

**English** · [简体中文](README.zh-CN.md)

This book's framework chapters refer to the following inspected revisions, not a promise about moving catalog heads or current releases.

| Chapter | Upstream source revision | Package metadata / maturity |
| --- | --- | --- |
| 30–31 | [Glaze](https://github.com/turlamai-labs/glaze/tree/47bd2f09f5e21a1e9cfb34572f4d897f5a142944) | 0.20; native WebView, HTTP default in 0.x or explicit native GLZ1 |
| 32–33 | [Rivet](https://github.com/turlamai-labs/rivet/tree/1e36e554b64b8881483ed3e4a80405f49cae543c) | 0.17; first-party desktop UIs over RVT1 |
| 55 | [Loom](https://github.com/turlamai-labs/loom/tree/bbbc65f226b8ece372adef06ca0d4e9645f01659) | 0.0.2 development preview; not the v0.0.1 tag |
| 49 | [Waybill](https://github.com/turlamai-labs/waybill/tree/3159ef849e3b8150a51e8aa009c6b849196afcda) | 0.1; source capabilities, consumer migration not qualified |
| 60 | [Taskly](https://github.com/turlamai-labs/taskly/tree/aff041fe905ed8e7eb99f2acb442e95522e08e2c) | development preview, source-available BUSL-1.1 at this revision |

Taskly's CI at that revision pins Rivet `0db8b76396f70dde6d0a9c7935a0bd91d8c066f3` and Glaze `f50e9fc133b1c4e08b56e5f9661e7d6672dbcfa6`. Do not substitute the separate chapter revisions. Direct source pins are not a full transitive dependency lock. Glaze/Rivet/Waybill/Loom are independent projects; no framework is required for Taskbook.

On Linux with full Racket 9.3, Git, Bash, curl, Python 3, the upstream system prerequisites (including libargon2-1 on Ubuntu) and network access, run from the book root:

```sh
bash examples/framework-labs/check-loom.sh
```

The script uses a temporary source checkout and PLTUSERHOME, runs Loom's main module tests and its Taskboard HTTP smoke on loopback port 18880. Use a free port and a disposable environment. The upstream smoke creates a temporary database, exercises CSRF rejection, creation, escaping, completion, deletion and method rejection, and cleans up. It does not test a public deployment, browser UI, production load or restart recovery. The independent CI records actual results. No Glaze/Rivet native-window, Taskly build, or Waybill installed-product upgrade is asserted by this check.
