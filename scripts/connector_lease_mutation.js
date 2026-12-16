// Optional Code Mode helper for the existing lease protocol; paste the function into a tool execution.
// Does not create normal identities or impose new research locks. See README.

async function mutateLease({identity, action, runId, claimedAt, onPrepared = null} = {}, client = tools, clock = Date.now) {
  const repository = "FlareZ123/sniper";
  const api = "https://api.github.com/repos/" + repository;
  const normal = typeof identity === "string" && /^agent[1-9][0-9]*$/.test(identity) && Number.isSafeInteger(Number(identity.slice(5)));
  const role = ["director", "critic", "organizer"].includes(identity);
  if (!normal && !role) throw Error("Require an existing normal identity or a singleton role");
  if (!["claim","release"].includes(action)) throw Error("Require action claim or release");
  if (typeof runId !== "string" || !runId.trim()) throw Error("Require a unique invocation runId");
  if (onPrepared !== null && typeof onPrepared !== "function") throw Error("onPrepared must be a synchronous function or null");
  const validTime = s => typeof s === "string" && /^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?(?:Z|[+-]\d\d:\d\d)$/.test(s) && Number.isFinite(Date.parse(s));
  if (action === "release" && !validTime(claimedAt)) throw Error("Release requires original claimedAt");
  if (action === "claim" && claimedAt !== undefined) throw Error("Claim timestamp is generated from the runtime clock");
  const path = "agents/" + identity + "/.lease.json";
  const fullSha = x => typeof x === "string" && /^[0-9a-f]{40}$/i.test(x);
  const sha = (x, what) => {
    if (!fullSha(x)) throw Error("Invalid " + what + " SHA");
    return x.toLowerCase();
  };
  const get = async suffix => JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  async function head() {
    const ref = await get("/git/ref/heads/main");
    if (ref.object?.type !== "commit") throw Error("Unexpected main ref");
    return sha(ref.object.sha,"branch");
  }
  async function readTree(id, recursive = false) {
    const t = await get("/git/trees/" + id + (recursive ? "?recursive=1" : ""));
    if (sha(t.sha,"returned tree") !== id || typeof t.truncated !== "boolean" || !Array.isArray(t.tree)) throw Error("Incomplete or inconsistent tree");
    // A truncated recursive response is not evidence of absence. Discard it
    // and use the original targeted reads instead.
    if (t.truncated) {
      if (recursive) return null;
      throw Error("Incomplete or inconsistent tree");
    }
    const result = new Map();
    for (const e of t.tree) {
      if (!e || typeof e.path !== "string" || e.path.split("/").some(p => !p || p === "." || p === "..") || (!recursive && e.path.includes("/")) || result.has(e.path) || !fullSha(e.sha)) throw Error("Invalid tree entry");
      result.set(e.path,e);
    }
    return result;
  }
  function dir(e) {
    if (!e || e.type !== "tree" || e.mode !== "040000") throw Error("Expected directory tree");
    return sha(e.sha,"directory");
  }
  function parseLease(content) {
    let v;
    try { v = JSON.parse(content); } catch { throw Error("Malformed lease JSON"); }
    if (!v || typeof v.run_id !== "string" || !v.run_id.trim() || !validTime(v.claimed_at)) throw Error("Malformed lease identity or timestamp");
    return v;
  }
  const fetchLease = async rev => (await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;
  const isMissing = e => /NOT_FOUND|GitHub API error 404/.test(String(e));
  const revision = await head();
  const c = await get("/git/commits/" + revision);
  if (sha(c.sha,"returned commit") !== revision) throw Error("Inconsistent base commit");
  const baseTree = sha(c.tree?.sha,"base tree");
  const root = await readTree(baseTree);
  // Read only the small agents subtree, not the repository's recursive tree.
  // Keep the immediate sibling entries at both levels to validate the
  // *actual prepared tree* before a ref update.
  async function identityState(rootEntries) {
    const agentsTree = dir(rootEntries.get("agents"));
    const snapshot = await readTree(agentsTree,true);
    let agents, children, folder;
    if (snapshot !== null) {
      agents = new Map([...snapshot].filter(([p])=>!p.includes("/")));
      folder = agents.get(identity);
      if (folder) dir(folder);
      const prefix = identity + "/";
      const descendants = [...snapshot].filter(([p])=>p.startsWith(prefix));
      if (!folder && descendants.length) throw Error("Inconsistent identity subtree");
      children = new Map(descendants.filter(([p])=>!p.slice(prefix.length).includes("/")).map(([p,e])=>[p.slice(prefix.length),e]));
    } else {
      agents = await readTree(agentsTree);
      folder = agents.get(identity);
      children = folder ? await readTree(dir(folder)) : new Map();
    }
    return {agents,folder,children,entry:children.get(".lease.json")};
  }
  function unchangedExcept(before,after,exception,prefix) {
    for (const p of new Set([...before.keys(),...after.keys()])) {
      if (p === exception) continue;
      const a=before.get(p), b=after.get(p);
      if (!a || !b || a.type !== b.type || a.mode !== b.mode || sha(a.sha,"old sibling") !== sha(b.sha,"prepared sibling"))
        throw Error("Unsafe prepared lease tree: unexpected change at " + prefix + p);
    }
  }
  const oldState = await identityState(root);
  const {folder,entry} = oldState;
  if (!folder && normal) return {status:"new-identity-manual",identity,revision};
  let previous = null;
  if (entry) {
    if (entry.type !== "blob" || !["100644","100755"].includes(entry.mode)) throw Error("Lease is not an ordinary file");
    const f = await fetchLease(revision);
    if (sha(f.sha,"lease blob") !== sha(entry.sha,"tree lease blob") || f.encoding !== "utf-8" || f.git_lfs_pointer) throw Error("Inconsistent lease file");
    previous = parseLease(f.content);
  }
  const now = clock();
  if (!Number.isFinite(now)) throw Error("Invalid runtime clock");
  const age = previous ? now-Date.parse(previous.claimed_at) : null;
  if (age !== null && age < 0) return {status:"unknown-future-lease",identity,revision,previous};
  let lease;
  if (action === "claim") {
    if (previous?.run_id === runId) return {status:"run-id-reused",identity,revision,previous};
    if (previous && age < 100*60*1000) return {status:"occupied",identity,revision,previous,ageSeconds:Math.floor(age/1000)};
    lease = {run_id:runId,claimed_at:new Date(now).toISOString()};
  } else {
    if (!previous || previous.run_id !== runId || previous.claimed_at !== claimedAt) return {status:"not-owner",identity,revision,previous};
    if (normal && age < 70*60*1000) return {status:"too-early",identity,revision,ageSeconds:Math.floor(age/1000)};
    lease = previous;
  }
  const mode = entry?.mode ?? "100644";
  const element = action === "claim"
    ? {path,type:"blob",mode,content:JSON.stringify(lease,null,2)+"\n"}
    : {path,type:"blob",mode,sha:null};
  const prefix = normal ? "Agent " + identity.slice(5) : identity[0].toUpperCase()+identity.slice(1);
  const tree = sha((await client.mcp__GitHub__create_tree({repository_full_name:repository,base_tree_sha:baseTree,tree_elements:[element]})).result.sha,"new tree");
  if (tree === baseTree) throw Error("Unexpected unchanged lease tree");
  const commit = sha((await client.mcp__GitHub__create_commit({repository_full_name:repository,message:prefix+": "+action+" lease",tree_sha:tree,parent_sha:revision})).result.sha,"new commit");
  // A fast-forward CAS alone cannot prevent a commit pointing at the
  // wrong tree: 4314e83 accidentally used an identity subtree as the root.
  // Inspect the actual immutable commit and compare every unrelated sibling
  // by mode, type and object ID. Fail before publishing a malformed tree.
  const prepared = await get("/git/commits/" + commit);
  if (sha(prepared.sha,"prepared commit") !== commit || sha(prepared.tree?.sha,"prepared root") !== tree ||
      !Array.isArray(prepared.parents) || prepared.parents.length !== 1 || sha(prepared.parents[0].sha,"prepared parent") !== revision)
    throw Error("Unsafe prepared lease commit: parent or root tree mismatch");
  const proposedRoot = await readTree(tree);
  unchangedExcept(root,proposedRoot,"agents","");
  const proposed = await identityState(proposedRoot);
  unchangedExcept(oldState.agents,proposed.agents,identity,"agents/");
  unchangedExcept(oldState.children,proposed.children,".lease.json","agents/"+identity+"/");
  if (action === "claim") {
    const leaf = proposed.entry;
    if (!leaf || leaf.type !== "blob" || leaf.mode !== mode || leaf.sha === entry?.sha)
      throw Error("Unsafe prepared lease tree: claim leaf missing or unchanged");
    const f = await fetchLease(commit);
    if (sha(f.sha,"prepared lease blob") !== sha(leaf.sha,"prepared lease tree blob") ||
        f.encoding !== "utf-8" || f.git_lfs_pointer || f.content !== element.content)
      throw Error("Unsafe prepared lease tree: incorrect claim bytes");
  } else if (proposed.entry) {
    throw Error("Unsafe prepared lease tree: release did not delete lease");
  }
  // Expose an inert reconciliation record before the ref update, in case
  // the connector interrupts verification or loses the update response.
  if (onPrepared !== null) onPrepared({identity,action,revision,tree,commit,lease:{...lease}});
  let updateError = null;
  try {
    const r=await client.mcp__GitHub__update_ref({repository_full_name:repository,branch_name:"main",sha:commit,expected_sha:revision,force:false});
    if (r.result?.success !== true) updateError="Ref update did not report success";
  } catch(e) { updateError=String(e); }
  const report={identity,action,revision,commit,lease,updateError};
  let observed;
  try {
    observed=await head();
    if (observed === revision) return {...report,head:observed,status:"unconfirmed",reason:"Main remains at base; reconcile publication before retrying"};
    if (observed !== commit) {
      const cmp=(await client.mcp__GitHub__compare_commits({repo_full_name:repository,base:commit,head:observed})).result;
      if (["diverged","behind"].includes(cmp.status)) return {...report,head:observed,status:"conflict"};
      if (cmp.status !== "ahead" || cmp.behind_by !== 0 || !(cmp.ahead_by > 0)) throw Error("Uncertain commit reachability");
    }
    if (action === "claim") {
      let f;
      try { f=await fetchLease(observed); }
      catch(e) { if (isMissing(e)) return {...report,head:observed,status:"lost"}; throw e; }
      if (f.encoding !== "utf-8" || f.git_lfs_pointer) throw Error("Unreadable verification lease");
      const current=parseLease(f.content);
      if (current.run_id !== lease.run_id || current.claimed_at !== lease.claimed_at) return {...report,head:observed,status:"lost",current};
      return {...report,head:observed,status:"claimed"};
    }
    // A successor may already have claimed at a descendant. Prove deletion at
    // this reachable release commit, not absence at a later mutable branch tip.
    try { await fetchLease(commit); }
    catch(e) {
      if (isMissing(e)) return {...report,head:observed,status:"released"};
      throw e;
    }
    throw Error("Lease still present at release commit");
  } catch(e) {
    return {...report,head:observed??null,status:"unconfirmed",verificationError:String(e)};
  }
}

if (typeof module !== "undefined") module.exports = {mutateLease};
