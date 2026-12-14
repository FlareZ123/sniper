#!/usr/bin/env node
"use strict";
const assert = require("node:assert/strict");
const {connectorGithubClient} = require("./connector_github_client.js");

const sha = "a".repeat(40);
const fixtures = {
  fetch: {content: '{"object":{"sha":"' + sha + '"}}'},
  fetch_file: {content: "exact source\n", encoding: "utf-8", sha},
  fetch_blob: {content: "exact source\n"},
  fetch_commit: {commit: {sha}},
  compare_commits: {status: "ahead", ahead_by: 1, behind_by: 0},
  create_blob: {sha},
  create_tree: {sha},
  create_commit: {sha},
  update_ref: {success: true},
  create_file: {commit_sha: sha},
  update_file: {commit_sha: sha, content_sha: "b".repeat(40)},
  delete_file: {commit_sha: sha}
};

async function main() {
  let assertions = 0;
  function check(fn) { fn(); assertions++; }
  async function rejects(fn, predicate) { await assert.rejects(fn, predicate); assertions++; }

  // Every explicit method maps literally and remains inert until invoked.
  // Check original receiver and argument identity, not merely copied values.
  for (const [method, payload] of Object.entries(fixtures)) {
    for (const surface of ["current", "legacy"]) {
      let calls = 0;
      const args = Object.freeze({literal: "$() `text`\n", expected_sha: sha, force: false});
      const name = (surface === "current" ? "mcp__codex_apps__github_" : "mcp__GitHub__") + method;
      const source = {
        [name]: async function (received) {
          calls++;
          check(() => assert.strictEqual(this, source));
          check(() => assert.strictEqual(received, args));
          return surface === "current"
            ? {isError: false, content: [{type: "text", text: "Action completed."}], structuredContent: payload}
            : {result: payload};
        }
      };
      const client = connectorGithubClient(source);
      check(() => assert.equal(calls, 0));
      check(() => assert.deepEqual(Object.keys(client), ["mcp__GitHub__" + method]));
      check(() => assert.ok(Object.isFrozen(client)));
      const result = await client["mcp__GitHub__" + method](args);
      check(() => assert.strictEqual(result.result, payload));
      check(() => assert.equal(calls, 1));
      check(() => assert.deepEqual(args, {literal: "$() `text`\n", expected_sha: sha, force: false}));
    }
  }

  // Capability detection is accurate; constructing an empty/partial adapter
  // does not advertise an immutable-blob reader or a mutation it cannot call.
  const empty = connectorGithubClient({});
  check(() => assert.deepEqual(Object.keys(empty), []));
  check(() => assert.equal(typeof empty.mcp__GitHub__fetch_blob, "undefined"));
  check(() => assert.equal(typeof empty.mcp__GitHub__update_ref, "undefined"));
  check(() => assert.equal(typeof empty.mcp__GitHub__get_profile, "undefined"));
  for (const value of [null, 0, "tools", true])
    check(() => assert.throws(() => connectorGithubClient(value), TypeError));

  // Existing legacy surface wins; a failed write must never be attempted a
  // second time on another spelling, even when both functions are available.
  let legacyCalls = 0, currentCalls = 0;
  const upstream = new Error("ambiguous write: inspect remote ref before retry");
  const both = {
    mcp__GitHub__update_ref: async function () {
      legacyCalls++;
      check(() => assert.strictEqual(this, both));
      throw upstream;
    },
    mcp__codex_apps__github_update_ref: async function () { currentCalls++; return {structuredContent: {success: true}}; }
  };
  await rejects(() => connectorGithubClient(both).mcp__GitHub__update_ref({force: false, expected_sha: sha}),
    error => error === upstream);
  check(() => assert.equal(legacyCalls, 1));
  check(() => assert.equal(currentCalls, 0));

  const falseResult = {success: false};
  const rejectedRef = connectorGithubClient({mcp__codex_apps__github_update_ref: async () => ({structuredContent: falseResult})});
  check(() => assert.equal(currentCalls, 0));
  const failed = await rejectedRef.mcp__GitHub__update_ref({expected_sha: sha, force: false});
  check(() => assert.strictEqual(failed.result, falseResult));
  check(() => assert.equal(failed.result.success, false));

  // Structured NOT_FOUND survives as both readable diagnostics and exact data.
  // Existing helpers explicitly recognize NOT_FOUND / GitHub API error 404.
  const missing = {error: "GitHub API error 404: file missing", error_code: "NOT_FOUND", error_data: {status: "404"}};
  for (const surface of ["current", "legacy"]) {
    for (const flag of [true, false]) {
      const name = (surface === "current" ? "mcp__codex_apps__github_" : "mcp__GitHub__") + "fetch_file";
      const field = surface === "current" ? "structuredContent" : "result";
      const response = {isError: flag, [field]: missing};
      await rejects(() => connectorGithubClient({[name]: async () => response}).mcp__GitHub__fetch_file({}), error => {
        assert.match(String(error), /NOT_FOUND/);
        assert.match(String(error), /GitHub API error 404/);
        assert.equal(error.error_code, "NOT_FOUND");
        assert.strictEqual(error.error_data, missing.error_data);
        assert.strictEqual(error.response, response);
        return true;
      });
    }
  }
  const textError = {isError: true, content: [{type: "text", text: "GitHub API error 404: missing"}]};
  await rejects(() => connectorGithubClient({mcp__codex_apps__github_fetch: async () => textError}).mcp__GitHub__fetch({}),
    error => /GitHub API error 404/.test(String(error)) && error.response === textError);

  // An error-coded mutation response is not a successful commit even when it
  // includes a candidate SHA. Retain all original evidence for reconciliation.
  let mutationCalls = 0;
  const ambiguous = {isError: true, structuredContent: {error_code: "CONFLICT", error: "CAS rejected", commit_sha: sha}};
  await rejects(() => connectorGithubClient({mcp__codex_apps__github_create_file: async () => {
    mutationCalls++; return ambiguous;
  }}).mcp__GitHub__create_file({path: "literal"}), error => {
    assert.match(String(error), /CONFLICT.*CAS rejected/);
    assert.strictEqual(error.response, ambiguous);
    return true;
  });
  check(() => assert.equal(mutationCalls, 1));

  // Never parse a text block, infer a successful result from isError:false, or
  // accept an absent, primitive, empty, or wrongly typed operation payload.
  const malformed = [
    null, [], "Action completed.", {}, {isError: false},
    {isError: false, content: [{type: "text", text: JSON.stringify({sha})}]},
    {structuredContent: null}, {structuredContent: []}, {structuredContent: "text"},
    {structuredContent: {}}, {structuredContent: {sha: "truncated"}},
    {isError: "false", structuredContent: {sha}}, {result: {sha}}
  ];
  for (const response of malformed)
    await rejects(() => connectorGithubClient({mcp__codex_apps__github_create_commit: async () => response})
      .mcp__GitHub__create_commit({}), error => /Malformed GitHub connector response/.test(String(error)) && error.response === response);
  await rejects(() => connectorGithubClient({mcp__GitHub__fetch: async () => ({structuredContent: {content: "text"}})})
    .mcp__GitHub__fetch({}), /Malformed GitHub connector response/);

  for (const [method, payload] of Object.entries({
    fetch: {content: []}, fetch_blob: {content: null}, fetch_file: {content: "x", sha, encoding: "guessed"},
    fetch_commit: {commit: []}, compare_commits: {status: "unknown"}, update_ref: {success: "true"},
    create_file: {commit_sha: null}, update_file: {}, delete_file: {sha}
  })) {
    await rejects(() => connectorGithubClient({["mcp__codex_apps__github_" + method]: async () => ({structuredContent: payload})})
      ["mcp__GitHub__" + method]({}), /Malformed GitHub connector response/);
  }

  console.log("connector_github_client: " + assertions + " assertions passed");
}

main().catch(error => { console.error(error); process.exitCode = 1; });
