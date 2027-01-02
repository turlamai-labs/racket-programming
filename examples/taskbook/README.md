# Taskbook — a small teaching application

**English** · [简体中文](README.zh-CN.md)

Companion project to chapter 59. The code is original to this book and licensed under [MIT](../../LICENSE-CODE); it is not copied from Taskly and has a separate data format. Requires full Racket 9.3; no third-party packages.

From this directory, run these commands with a new, unused database path (not a real Taskly database):

```sh
raco test taskbook-test.rkt
racket cli.rkt practice.sqlite init
racket cli.rkt practice.sqlite add "Read a chapter"
racket cli.rkt practice.sqlite add "Write a test"
racket cli.rkt practice.sqlite done 1
racket cli.rkt practice.sqlite list
racket cli.rkt practice.sqlite reopen 1
racket cli.rkt practice.sqlite export
```

After done, list shows:

```text
1 [x] Read a chapter
2 [ ] Write a test
```

- core.rkt: immutable task records, validated fields, pure add/complete/reopen/filter rules. Task IDs are unique, positive SQLite integers. The teaching project has no delete operation.
- store.rkt: explicit SQLite file initialization, version check, parameterized SQL, transactional snapshot update and disconnect.
- cli.rkt: explicit database argument, textual list and versioned JSON export; nonzero exit on errors (1 for operational failure, 2 for usage).
- taskbook-test.rkt: domain tests, real CLI subprocesses, restart persistence, invalid input, and an injected SQL failure after a partial transaction.

The project assumes a small local dataset and one interactive writer at a time. A transaction replaces the entire snapshot for pedagogical clarity, not performance; concurrent writers may encounter database busy errors, and there is no retry policy. The version check is not a full schema/security verifier. Initialization never deliberately truncates an existing file; if it fails after creating a new file, inspect that file before retrying with a new path. Export is a JSON snapshot, not a tested backup/restore workflow. No encryption, production migration, delete or packaged release is included. To try another UI, reuse core.rkt and store.rkt rather than recreating rules; the book's Glaze, Rivet and Loom examples are independent starting points, not adapters already integrated with Taskbook.

Start with the tests; then implement a pure rename-task rule and its ordinary, missing-ID and empty-title cases, followed by a CLI entry and transaction tests.

## Optional local HTTP API

After initializing a disposable database, set a fresh nonempty TASKBOOK_TOKEN in your terminal environment and run `racket api.rkt practice.sqlite`. The server binds to 127.0.0.1:8766 only. In a second terminal with the same token set, try (POSIX shell):

```sh
curl -H "Authorization: Bearer $TASKBOOK_TOKEN" http://127.0.0.1:8766/tasks
curl -H "Authorization: Bearer $TASKBOOK_TOKEN" -H "Content-Type: application/json" -d '{"title":"Learn HTTP"}' http://127.0.0.1:8766/tasks
curl -H "Authorization: Bearer $TASKBOOK_TOKEN" -H "Content-Type: application/json" -d '{"done":true}' http://127.0.0.1:8766/tasks/1/completion
```

GET /tasks returns a snapshot; POST /tasks adds a task (201); POST /tasks/ID/completion changes its completion state (200). Use an existing ID in the last command. Errors are JSON with status 400/401/404/405/413/415/500. Stop the server before writing from another CLI process. The token is a simple local demonstration guard, not production authentication; no CORS is enabled. The parser limit is checked after the server receives the body, not a transport-level defense. Do not expose the port, tunnel it, or deploy publicly. The API uses Racket's built-in Web Server, not Loom. `raco test api-test.rkt` checks synthetic request/response objects and shared SQLite behavior with CLI; `racket http-smoke.rkt` (free local port 8766) additionally launches the real server against a temporary SQLite database, checks HTTP status/headers/JSON, verifies rejected writes, stops the server before CLI writes, then restarts and checks persistence. It uses a synthetic token and cleans up its own child process and files. Browser/native UI and production security are not covered.

## Optional native desktop window

After initializing a disposable database, run `racket desktop.rkt practice.sqlite` in a graphical session. Use the title field, Add, select a task, Complete/Reopen, and Refresh. Enter in the title field also adds a task. The view retains its last known snapshot on failure and displays an error dialog; the title is cleared only after successful addition. This is a basic `racket/gui/base` example, not a Glaze or Rivet application. Stop other writing entry points before using it. Short SQLite operations are synchronous in this small example; long-running work needs the background-worker approach in chapter 34.

`raco test desktop-test.rkt` tests the display-independent controller, failure behavior and CLI interoperability; `raco make desktop.rkt` compiles the window source. Neither proves native-window behavior. Manually test focus, selection, errors, resizing, refresh, and close/reopen on the intended platform. See the [design and prototype](../../design/DESIGN.md). No native window acceptance is claimed here.
