// Optional atomic test-branch publisher for connector-only agents. See docs/ci-push-scope.md.
async function atomicCiPush(options, helpers) {
  const {client, leaseScope, verifyDelta} = helpers;
  const repo = "FlareZ123/sniper", api = "https://api.github.com/repos/" + repo;
  const {leasePath, runId, claimedAt, baseRevision, workflow, edits = [], dependencies = {}, message} = options;
  const sha = x => typeof x === "string" && /^[0-9a-f]{40}$/.test(x);
  const identity = /^agents\/(agent[1-9][0-9]*|director|critic|organizer)\/\.lease\.json$/.exec(leasePath);
  if (!identity || identity[0] !== leasePath || !sha(baseRevision)) throw Error("canonical lease and exact base revision required");
  const branch = "ci/" + identity[1];
  const prefix = identity[1].startsWith("agent") ? "Agent " + identity[1].slice(5) + ":" : identity[1][0].toUpperCase()+identity[1].slice(1)+":";
  if (typeof message !== "string" || !message.startsWith(prefix) || /[\r\n]/.test(message)) throw Error("commit title must start with " + prefix);
  if (!workflow || !/^\.github\/workflows\/[A-Za-z0-9._-]+\.ya?ml$/.test(workflow.path) ||
      typeof workflow.name !== "string" || !workflow.name.trim() || /[\r\n]/.test(workflow.name) ||
      typeof workflow.body !== "string" || !/^(permissions|jobs|env|defaults|concurrency|run-name):/.test(workflow.body) ||
      /^(?:on|name|["'](?:on|name)["']):/m.test(workflow.body)) throw Error("supply one new push-only workflow name, path and YAML mapping body without name/on");
  if (!Array.isArray(edits) || !dependencies || typeof dependencies !== "object" || Array.isArray(dependencies)) throw Error("invalid edit/dependency plan");
  const paths = new Set([workflow.path]), all = [workflow, ...edits];
  function pathOk(p) {
    return typeof p === "string" && /^[A-Za-z0-9._/-]+$/.test(p) &&
      !p.split("/").some(q=>!q || q==="." || q===".." || q.toLowerCase()===".git" || q===".lease.json") &&
      !p.startsWith("agents/");
  }
  for (const e of edits) {
    if (!e || !pathOk(e.path) || paths.has(e.path) || e.path.startsWith(".github/workflows/")) throw Error("invalid or duplicate edit path");
    paths.add(e.path);
  }
  for (const [p,s] of Object.entries(dependencies)) {
    if (!pathOk(p) || paths.has(p) || !sha(s)) throw Error("invalid or overlapping dependency pin: " + p);
    paths.add(p);
  }
  if (paths.size > 32) throw Error("at most 32 changed and unchanged input paths");
  for (const e of all) {
    if (!(e.before===null || sha(e.before)) || (e!==workflow && typeof e.content!=="string")) throw Error("explicit before pin/null and text required: "+e.path);
  }
  const trackedInputs = [...paths].filter(p=>p!==workflow.path);
  const scopeOptions = {leasePath,runId,claimedAt,workflowPath:workflow.path,trackedInputs};
  const scope = await leaseScope(scopeOptions,client);
  if (scope.branch !== branch) throw Error("lease-derived branch mismatch");
  const workflowContent = "name: " + JSON.stringify(workflow.name) + "\n" + scope.trigger + "\n" + workflow.body.trimEnd() + "\n";
  const plan = [{path:workflow.path,before:workflow.before,content:workflowContent},...edits];
  if (plan.reduce((n,e)=>n+e.content.length,0)>262144) throw Error("bounded text staging limit (262144 UTF-16 code units)");
  const get = async suffix => JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  async function head() {
    try {
      const r = await get("/git/ref/heads/"+branch);
      if (r.ref!=="refs/heads/"+branch || !sha(r.object?.sha) || r.object.type!=="commit") throw Error("inconsistent CI ref");
      return r.object.sha;
    } catch (e) {
      if (/NOT_FOUND|404:/.test(String(e))) return null;
      throw e;
    }
  }
  const initial = await head();
  if (initial !== null && initial !== baseRevision) throw Error("CI branch moved or base differs: "+initial);
  const base = await get("/git/commits/"+baseRevision);
  if (base.sha!==baseRevision || !sha(base.tree?.sha)) throw Error("inconsistent base commit");
  const cache = new Map();
  async function readTree(id) {
    if (cache.has(id)) return cache.get(id);
    if (cache.size>=64) throw Error("tree read budget exhausted");
    const r=await get("/git/trees/"+id);
    if (r.sha!==id || r.truncated!==false || !Array.isArray(r.tree)) throw Error("incomplete tree "+id);
    const m=new Map();
    for (const e of r.tree) {
      if (!e || typeof e.path!=="string" || !e.path || e.path.includes("/") || m.has(e.path) || !sha(e.sha)) throw Error("invalid direct tree entry");
      m.set(e.path,e);
    }
    cache.set(id,m);
    return m;
  }
  async function fileAt(p) {
    let id=base.tree.sha;
    const parts=p.split("/");
    for (let i=0;i<parts.length;i++) {
      const e=(await readTree(id)).get(parts[i]);
      if (!e) return null;
      if (i===parts.length-1) {
        if (e.type!=="blob" || !["100644","100755"].includes(e.mode)) throw Error("not an ordinary file: "+p);
        return e;
      }
      if (e.type!=="tree" || e.mode!=="040000") throw Error("non-directory parent: "+p);
      id=e.sha;
    }
  }
  const old = new Map();
  for (const e of plan) {
    const actual=await fileAt(e.path);
    if ((actual?.sha??null)!==e.before) throw Error("before pin mismatch: "+e.path);
    old.set(e.path,actual);
  }
  for (const [p,s] of Object.entries(dependencies)) {
    if ((await fileAt(p))?.sha!==s) throw Error("required input missing or pin mismatch: "+p);
  }
  const entries=[], after={};
  for (const e of plan) {
    const staged=(await client.mcp__GitHub__create_blob({repository_full_name:repo,content:e.content,encoding:"utf-8"})).result.sha;
    if (!sha(staged)) throw Error("invalid staged blob");
    if (staged===e.before) continue;
    entries.push({path:e.path,mode:old.get(e.path)?.mode??"100644",type:"blob",sha:staged});
    after[e.path]=staged;
  }
  if (!entries.length) return {status:"no-changes",branch,baseRevision,trigger:scope.trigger};
  const tree=(await client.mcp__GitHub__create_tree({repository_full_name:repo,base_tree_sha:base.tree.sha,tree_elements:entries})).result.sha;
  if (!sha(tree)) throw Error("invalid prepared tree");
  const commit=(await client.mcp__GitHub__create_commit({repository_full_name:repo,parent_sha:baseRevision,tree_sha:tree,message})).result.sha;
  if (!sha(commit)) throw Error("invalid prepared commit");
  const delta=await verifyDelta({parent:baseRevision,prepared:commit,paths:entries.map(e=>e.path),expectedAfter:after,maxTreeReads:96},client);
  if (delta.status!=="exact-path-delta") throw Error("prepared tree delta rejected; staged commit "+commit);
  // No ref mutation before all source pins and the complete atomic delta pass.
  await leaseScope(scopeOptions,client);
  if (await head()!==initial) throw Error("CI branch changed during staging; prepared "+commit);
  if (initial===null) {
    await client.mcp__GitHub__create_branch({repository_full_name:repo,branch_name:branch,sha:baseRevision});
    if (await head()!==baseRevision) throw Error("new branch does not match base; prepared "+commit);
    await leaseScope(scopeOptions,client);
  }
  let updateError=null;
  try {
    const r=await client.mcp__GitHub__update_ref({repository_full_name:repo,branch_name:branch,sha:commit,force:false,expected_sha:baseRevision});
    if (r.result.success!==true) updateError="ref update returned failure";
  } catch(e) { updateError=String(e); }
  const finalHead=await head();
  if (finalHead!==commit) throw Error("CI publication not verified; prepared "+commit+", observed "+finalHead+(updateError?"; "+updateError:""));
  return {status:"published",branch,baseRevision,commit,workflowPath:workflow.path,changedPaths:Object.keys(after),after,dependencies,trigger:scope.trigger,updateError};
}

if (typeof module !== "undefined") module.exports = {atomicCiPush};
