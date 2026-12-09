// Read-only audit for manually prepared Git commits, before moving any ref.
// Paste the function into Code Mode. No checkout or recursive repository tree.
async function verifyPreparedTreeDelta({parent, prepared, paths, expectedAfter = {}, maxTreeReads = 32} = {}, client = tools) {
  const repository = "FlareZ123/sniper";
  const api = "https://api.github.com/repos/" + repository;
  const fullSha = x => typeof x === "string" && /^[0-9a-f]{40}$/i.test(x);
  const sha = (x, label) => {
    if (!fullSha(x)) throw Error("Invalid " + label + " SHA");
    return x.toLowerCase();
  };
  parent = sha(parent, "parent commit");
  prepared = sha(prepared, "prepared commit");
  if (parent === prepared) throw Error("Parent and prepared commits must differ");
  if (!Array.isArray(paths) || !paths.length || paths.length > 32) throw Error("Require 1–32 intended changed file paths");
  if (!Number.isInteger(maxTreeReads) || maxTreeReads < 2 || maxTreeReads > 96) throw Error("Require maxTreeReads 2–96");
  if (!expectedAfter || typeof expectedAfter !== "object" || Array.isArray(expectedAfter)) throw Error("expectedAfter must be a path-to-blob/null object");
  const trie = {children: new Map(), leaf: false};
  const requested = new Set();
  for (const path of paths) {
    if (typeof path !== "string" || path.includes("\\") || /[\x00-\x1f\x7f]/.test(path) ||
        path.split("/").some(p => !p || p === "." || p === ".." || p.toLowerCase() === ".git"))
      throw Error("Invalid intended path: " + path);
    if (requested.has(path)) throw Error("Duplicate intended path: " + path);
    requested.add(path);
    let node = trie;
    for (const part of path.split("/")) {
      if (node.leaf) throw Error("Overlapping intended paths: " + path);
      if (!node.children.has(part)) node.children.set(part, {children: new Map(), leaf: false});
      node = node.children.get(part);
    }
    if (node.children.size) throw Error("Overlapping intended paths: " + path);
    node.leaf = true;
  }
  const pins = new Map();
  for (const [path, pin] of Object.entries(expectedAfter)) {
    if (!requested.has(path)) throw Error("Unexpected after-pin path: " + path);
    pins.set(path, pin === null ? null : sha(pin, "expected after blob"));
  }
  const get = async suffix => JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  const base = await get("/git/commits/" + parent);
  const next = await get("/git/commits/" + prepared);
  if (sha(base.sha, "returned parent") !== parent || sha(next.sha, "returned prepared") !== prepared) throw Error("Inconsistent commit response");
  if (!Array.isArray(next.parents) || next.parents.length !== 1 || sha(next.parents[0].sha, "actual parent") !== parent)
    throw Error("Prepared commit must have exactly the declared parent");
  const rootBefore = sha(base.tree?.sha, "parent root tree"), rootAfter = sha(next.tree?.sha, "prepared root tree");
  const cache = new Map(), empty = new Map(), changes = [];
  let treeReads = 0;
  async function tree(id) {
    if (id === null) return empty;
    if (cache.has(id)) return cache.get(id);
    if (treeReads >= maxTreeReads) throw Error("Tree-read budget exhausted; delta not established");
    treeReads++;
    const t = await get("/git/trees/" + id);
    if (sha(t.sha, "returned tree") !== id || t.truncated !== false || !Array.isArray(t.tree)) throw Error("Incomplete or inconsistent tree " + id);
    const m = new Map();
    for (const e of t.tree) {
      if (!e || typeof e.path !== "string" || !e.path || e.path.includes("/") || e.path === "." || e.path === ".." || m.has(e.path) ||
          typeof e.mode !== "string" || typeof e.type !== "string" || !fullSha(e.sha)) throw Error("Invalid tree entry in " + id);
      m.set(e.path, {mode:e.mode,type:e.type,sha:sha(e.sha,"entry")});
    }
    cache.set(id,m);
    return m;
  }
  const same = (a,b) => !a && !b || !!a && !!b && a.sha === b.sha && a.mode === b.mode && a.type === b.type;
  const ordinary = e => !e || e.type === "blob" && ["100644","100755"].includes(e.mode);
  const directory = e => !e || e.type === "tree" && e.mode === "040000";
  function defect(reason,path,before,after) {
    return {reason,path,before:before??null,after:after??null};
  }
  async function compare(beforeId,afterId,node,prefix) {
    const before = await tree(beforeId), after = await tree(afterId);
    // Compare every direct sibling outside the explicit edit trie. Identical
    // subtree object IDs prove that their complete contents are unchanged.
    for (const name of [...new Set([...before.keys(),...after.keys()])].sort()) {
      if (!node.children.has(name) && !same(before.get(name),after.get(name)))
        return defect("unexpected-path-change",prefix+name,before.get(name),after.get(name));
    }
    for (const [name,child] of node.children) {
      const path=prefix+name, a=before.get(name), b=after.get(name);
      if (child.leaf) {
        if (!ordinary(a) || !ordinary(b)) return defect("not-an-ordinary-file",path,a,b);
        if (same(a,b)) return defect("declared-path-unchanged",path,a,b);
        if (pins.has(path) && pins.get(path) !== (b?.sha??null)) return defect("after-pin-mismatch",path,a,b);
        changes.push({path,before:a??null,after:b??null});
      } else {
        if (!directory(a) || !directory(b)) return defect("not-a-directory",path,a,b);
        const failed = await compare(a?.sha??null,b?.sha??null,child,path+"/");
        if (failed) return failed;
      }
    }
    return null;
  }
  const failed = await compare(rootBefore,rootAfter,trie,"");
  return {status:failed?"mismatch":"exact-path-delta",parent,prepared,rootBefore,rootAfter,treeReads,changes,...(failed?{failure:failed}:{})};
}

if (typeof module !== "undefined") module.exports = {verifyPreparedTreeDelta};
