# Content acceptance and publication handoff

The editorial revision covers 60 chapters and six appendices, with the
preface. The foundations revision adds reader routes, collection examples and a small task model. The teaching route uses Glaze, Rivet and Loom, with
Taskly as the integrated case. Folio publishes this material through
Pollen on full Racket 9.3.

## Publication checks

Run these checks from the repository root after installing the pinned Folio
revision from the [build guide](../pollen-pilot/README.md):

```sh
bash scripts/check-book
raco folio build
raco folio check
```

The book checks cover source numbering, README titles, image references and
alternative text, internal links, Racket syntax, 61 selected manuscript example groups (60 main-chapter groups and one appendix group)
extracted directly from the manuscript, the standalone Taskbook project tests (including actual CLI subprocesses, SQLite rollback and local HTTP handler/CLI data interoperability and real loopback HTTP/CLI restart smoke on Ubuntu CI, display-independent desktop controller tests and desktop module compilation), and Web and FFI smoke tests. The
shared CI action builds twice, compares the output trees and runs browser
checks for every chapter, including rendered code fidelity.

The verifier requires the existing chapter and volume paths, including the
preface, home page and sitemap. The new appendices use chapter numbers 4–6
under the existing appendix URL structure. Heading fragments removed by the
editorial revision resolve at the start of the original chapter. Identical
headings retain their existing fragments.

## Book directory

The homepage presents the preface, seven volumes and appendix in their canonical reading order. Each volume expands directly to chapter titles. The duplicate thematic and library directories have been retired; optional reading advice remains in chapter 5. Publication verification checks all 67 content routes exactly once in order, eight disclosure groups, the sitemap and legacy heading aliases. Old volume routes and homepage fragment aliases are preserved. The pinned Folio browser suite verifies keyboard interaction, static links and expanded layouts. The candidate requires its own publication and reproduction checks.

## Clean-commit reproduction

Run `bash scripts/reproduce-book.sh` from a Git checkout with the prerequisites in the [build guide](../pollen-pilot/README.md). The independent Ubuntu workflow checks invalid arguments, archives HEAD, installs pinned Folio in a fresh user environment, runs source checks and compares two verified publications without changing the checkout. PR #30 passed [publication](https://github.com/turlamai-labs/racket-programming/actions/runs/47730156780) and [isolated reproduction](https://github.com/turlamai-labs/racket-programming/actions/runs/47730156901), then merged at `1adec17bd2a438433520129d89fc035f8aa1701d`. These are historical results for that revision, not evidence of the final combined commit. The optional `--browser` wrapper still requires separate execution; ordinary publication CI already verifies reader interaction and rendered code. The wrapper does not run optional library/native FFI labs.

## External reader links

After building, run `python3 scripts/external_links.py dist > external-links.json`. Publication CI runs the offline unit tests and uploads this inventory separately from the site. It parses rendered HTML anchors (including reader chrome), deduplicates URLs and records their relative page paths. It excludes same-site links, code text, images and non-HTTP links; source-only README links are outside its scope. The report does not certify the availability of any external website.

For trusted published content only, optionally run `python3 scripts/external_links.py dist --check-host docs.racket-lang.org > external-links-reviewed.json`. Repeat `--check-host` for explicitly reviewed hosts. Only HTTPS targets without credentials, queries or nonstandard ports are probed; redirects outside the selected scope are not followed. Responses are classified as reachable (2xx), review-missing (404/410), or inconclusive (including access denial, rate limits, redirects outside scope, and transport failures). Review missing links manually before changing citations; a 2xx response does not prove the linked claim, fragment, or absence of a soft 404. No network requests are made by publication CI; third-party availability must not gate deployment. The JSON is a diagnostic artifact, not published content.

## Optional library experiments

The Validate/CRC lab runs separately via `bash examples/library-labs/check.sh`. The pinned Loom HTTP smoke runs separately via `bash examples/framework-labs/check-loom.sh`, with its own temporary checkout and package environment. The Keel contract lab runs separately via `bash examples/contract-lab/check.sh` using a temporary package environment and a pinned upstream revision. Its workflow is independent of the publication job; a green publication run alone is not evidence of a passing optional lab. Folio examples reuse the publication pin and existing reproducibility checks rather than adding a moving dependency. The descriptor compatibility checks do not verify any real Rivet or Glaze transport.

## Native FFI verification

`bash tests/check-native-ffi.sh` compiles a temporary C shared library with `cc` and invokes it through real FFI bindings, using `raco test` so RackUnit failures fail the command. The independent native FFI workflow explicitly selects Ubuntu x86_64 and macOS arm64 Racket installations; on macOS the runner also targets the actual VM architecture and checks the Mach-O slice with lipo. Check both jobs on the relevant commit. It covers fixed-width values, synchronous callbacks, buffer capacity, embedded NUL and the untouched sentinel. It does not cover Windows, asynchronous callbacks, arbitrary C libraries or an embedded Racket host. The ordinary Web and FFI smoke checks also use `raco test` to make assertion failures fail publication.

## Scope of runtime verification

The selected examples do not cover every interactive snippet or platform.
Native-window behavior, full Loom and Taskly integration beyond the selected smoke, and the appearance
of every illustration on physical mobile devices still require separate
verification. Publication checks and runtime verification have separate
evidence.

## Deployment and recovery

Production deploys the verified Folio artifact from `master` to
`racket.jrtx.site`. To recover the previous edition, revert the editorial
merge on `master` and allow the same workflow to verify and deploy the
previous manuscript.
