/* Optional Code Mode helper. Paste the functions above the Node test block.
 * Generate a literal push trigger from the actual claimed lease, not an example.
 * Read-only; no branch creation, workflow write, dispatch or research approval.
 * The caller must enumerate the complete tracked dependency closure.
 */
function ciLeaseIdentity(leasePath) {
  const match = typeof leasePath === "string" &&
    /^agents\/(agent[1-9][0-9]*|director|critic|organizer)\/\.lease\.json$/.exec(leasePath);
  if (!match || match[0] !== leasePath) throw new Error("expected canonical agents/<identity>/.lease.json");
  return match[1];
}

function ciLiteralPath(path) {
  // Conservative exact-path subset: never accidentally emit a GitHub glob.
  if (typeof path !== "string" || !/^[A-Za-z0-9._/-]+$/.test(path) ||
      /[\r\n]/.test(path) || path.split("/").some(part => !part || part === "." || part === "..")) {
    throw new Error("unsupported literal tracked path: " + JSON.stringify(path));
  }
  return path;
}

function buildCiPushTrigger({leasePath, workflowPath, trackedInputs, everyPush = false}) {
  const identity = ciLeaseIdentity(leasePath);
  const branch = "ci/" + identity;
  ciLiteralPath(workflowPath);
  if (!/^\.github\/workflows\/[^/]+\.ya?ml$/.test(workflowPath)) {
    throw new Error("expected a direct .github/workflows/*.yml or .yaml path");
  }
  if (typeof everyPush !== "boolean") throw new Error("everyPush must be boolean");
  if (everyPush) {
    if (trackedInputs !== undefined && (!Array.isArray(trackedInputs) || trackedInputs.length)) {
      throw new Error("everyPush and a tracked input list are alternatives");
    }
  } else if (!Array.isArray(trackedInputs)) {
    throw new Error("explicitly supply the complete trackedInputs list, or everyPush: true");
  }
  const paths = everyPush ? [] : [...new Set([workflowPath, ...trackedInputs.map(ciLiteralPath)])];
  const pushBlock = "  push:\n    branches:\n      - '" + branch + "'\n" +
    (everyPush ? "" : "    paths:\n" + paths.map(path => "      - '" + path + "'\n").join(""));
  return {identity, branch, paths, everyPush, pushBlock, trigger: "on:\n" + pushBlock};
}

async function leaseScopedCiPush(options, client = tools) {
  const scope = buildCiPushTrigger(options);
  const {leasePath, runId, claimedAt} = options;
  if (typeof runId !== "string" || !runId || typeof claimedAt !== "string" ||
      !Number.isFinite(Date.parse(claimedAt))) throw new Error("supply the original exact runId and claimedAt");
  const file = (await client.mcp__GitHub__fetch_file({
    repository_full_name: "FlareZ123/sniper", path: leasePath, ref: "main"
  })).result;
  const lease = JSON.parse(file.content);
  if (lease.run_id !== runId || lease.claimed_at !== claimedAt) throw new Error("lease tuple no longer matches");
  const ageMs = Date.now() - Date.parse(claimedAt);
  if (ageMs < 0 || ageMs >= 100 * 60 * 1000) throw new Error("lease timestamp is in the future or at least 100 minutes old");
  return {...scope, leaseBlob: file.sha, checkedAt: new Date().toISOString()};
}

// Offline self-tests. No connector calls, branch changes, or dispatches.
if (typeof module !== "undefined" && module.exports) {
  module.exports = {ciLeaseIdentity, ciLiteralPath, buildCiPushTrigger, leaseScopedCiPush};
  if (require.main === module) (async () => {
    const assert = require("node:assert/strict");
    const base = {
      leasePath: "agents/agent117/.lease.json",
      workflowPath: ".github/workflows/agent117-test.yml",
      trackedInputs: ["problems/example/sims/Test.lean", ".github/actions/setup-pinned-lean/action.yml",
        "problems/example/sims/Test.lean", ".github/workflows/agent117-test.yml"]
    };
    const scope = buildCiPushTrigger(base);
    assert.equal(scope.identity, "agent117");
    assert.equal(scope.branch, "ci/agent117");
    assert.deepEqual(scope.paths, [base.workflowPath, ...base.trackedInputs.slice(0, 2)]);
    assert.equal(scope.trigger, "on:\n  push:\n    branches:\n      - 'ci/agent117'\n    paths:\n" +
      scope.paths.map(path => "      - '" + path + "'\n").join(""));
    for (const identity of ["director", "critic", "organizer", "agent1", "agent145"]) {
      assert.equal(buildCiPushTrigger({...base, leasePath: "agents/" + identity + "/.lease.json"}).branch, "ci/" + identity);
    }
    for (const leasePath of ["agent50/.lease.json", "agents/agent0/.lease.json", "agents/agent01/.lease.json",
      "agents/agent50/.lease.json\n", "agents/../.lease.json", "agents/agent50/memory.md"]) {
      assert.throws(() => buildCiPushTrigger({...base, leasePath}), /canonical/);
    }
    for (const path of ["x/**", "!x", "x/[ab]", "x+a", "x?", "a/../b", "/a", "a//b", "x\n", "a\\b"]) {
      assert.throws(() => buildCiPushTrigger({...base, trackedInputs: [path]}), /literal/);
    }
    assert.throws(() => buildCiPushTrigger({...base, workflowPath: ".github/workflows/sub/a.yml"}), /direct/);
    assert.throws(() => buildCiPushTrigger({...base, trackedInputs: undefined}), /explicitly supply/);
    assert.throws(() => buildCiPushTrigger({...base, everyPush: true}), /alternatives/);
    assert.throws(() => buildCiPushTrigger({...base, everyPush: "true"}), /boolean/);
    assert.deepEqual(buildCiPushTrigger({...base, trackedInputs: []}).paths, [base.workflowPath]);
    assert.equal(buildCiPushTrigger({...base, trackedInputs: undefined, everyPush: true}).trigger,
      "on:\n  push:\n    branches:\n      - 'ci/agent117'\n");
    const runId = "fixture-original-run", claimedAt = new Date(Date.now() - 60000).toISOString();
    let calls = 0;
    const mock = {mcp__GitHub__fetch_file: async args => {
      calls++;
      assert.deepEqual(args, {repository_full_name: "FlareZ123/sniper", path: base.leasePath, ref: "main"});
      return {result: {content: JSON.stringify({run_id: runId, claimed_at: claimedAt}), sha: "fixture-blob"}};
    }};
    const valid = await leaseScopedCiPush({...base, runId, claimedAt}, mock);
    assert.equal(valid.branch, "ci/agent117");
    assert.equal(valid.leaseBlob, "fixture-blob");
    await assert.rejects(leaseScopedCiPush({...base, runId: "other", claimedAt}, mock), /no longer matches/);
    await assert.rejects(leaseScopedCiPush({...base, runId, claimedAt: new Date().toISOString()}, mock), /no longer matches/);
    assert.equal(calls, 3);
    for (const delta of [-101 * 60000, 60000]) {
      const date = new Date(Date.now() + delta).toISOString();
      const stale = {mcp__GitHub__fetch_file: async () => ({result: {content: JSON.stringify({run_id: runId, claimed_at: date})}})};
      await assert.rejects(leaseScopedCiPush({...base, runId, claimedAt: date}, stale), /future or at least 100/);
    }
    await assert.rejects(leaseScopedCiPush({...base, runId, claimedAt}, {
      mcp__GitHub__fetch_file: async () => { throw new Error("404 missing"); }
    }), /404 missing/);
    console.log("PASS: lease-derived push trigger, literal dependency filters, exact lease tuple, stale/missing lease rejection");
  })().catch(error => { console.error(error); process.exitCode = 1; });
}
