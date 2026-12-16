// Read-only Code Mode helper; paste this function into functions.exec, then call:
// text(await problemDossier({slug:"single-lamination-disk-real-rooted"}));
// Page with the returned revision, scope and nextOffset; use includeUnlinked:true for all tracked non-directory entries.
// scope:"synthesis" and scope:"catalogs" partition the full scan; individual source scopes are also available.
// includeDetails:true optionally follows exact forward-linked detail sections of selected result indexes.
// detailSelection:"problem-linked" follows only literal same-line or catalog-record associations; incomplete by design.
// This is an evidence locator, not a proof review or task assignment. No writes or CI runs.

async function problemDossier({slug, revision = null, offset = 0, limit = 30, includeUnlinked = false, scope = "all", treeMode = "auto", includeDetails = false, maxDetailFiles = 24, detailFiles = null, detailSelection = "all"} = {}, client = tools) {
  const repository = "FlareZ123/sniper";
  const api = "https://api.github.com/repos/" + repository;
  const root = "problems/" + slug;
  if (typeof slug !== "string" || !/^[A-Za-z0-9][A-Za-z0-9_.-]*$/.test(slug)) throw new Error("Use an exact problem directory name.");
  if (revision !== null && (typeof revision !== "string" || !/^[0-9a-f]{40}$/i.test(revision))) throw new Error("revision must be a full commit SHA.");
  if (!Number.isSafeInteger(offset) || offset < 0 || !Number.isSafeInteger(limit) || limit < 1 || limit > 50 || typeof includeUnlinked !== "boolean") throw new Error("Use offset >= 0, limit 1..50, and a boolean includeUnlinked.");
  if (offset > 0 && revision === null) throw new Error("Pagination requires the original immutable revision.");
  if (!["auto","direct"].includes(treeMode)) throw new Error("treeMode must be auto or direct.");
  const singleSources = {
    portfolio:"problems/README.md",root:"results/README.md",
    complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",
    partial:"results/partial-results.md",extended:"results/extended-synthesis.md",
    current:"results/current-findings-detail.md"
  };
  if (!["all","synthesis","catalogs","local",...Object.keys(singleSources)].includes(scope))
    throw new Error("scope must be all, synthesis, catalogs, local, portfolio, root, complete, candidate, partial, extended or current.");
  if (typeof includeDetails !== "boolean" || !Number.isSafeInteger(maxDetailFiles) || maxDetailFiles < 1 || maxDetailFiles > 64)
    throw Error("includeDetails must be boolean and maxDetailFiles must be 1..64.");
  const shardName = x => typeof x === "string" && /^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(x);
  if (detailFiles !== null && (!includeDetails || !Array.isArray(detailFiles) || detailFiles.length > maxDetailFiles ||
      new Set(detailFiles).size !== detailFiles.length || !detailFiles.every(shardName)))
    throw Error("detailFiles must be distinct exact shard basenames within the budget; includeDetails is required.");
  if (!["all","problem-linked"].includes(detailSelection) || (detailSelection !== "all" && (!includeDetails || detailFiles !== null)))
    throw Error("detailSelection must be all or problem-linked; problem-linked requires includeDetails and no explicit detailFiles.");
  if (includeDetails && ["local","portfolio"].includes(scope))
    throw Error("includeDetails follows selected results indexes only, not the portfolio or local README.");
  // A closing fence must use the opening character, at least its length, and
  // have no non-whitespace suffix. Keep original line numbers for citations.
  function visibleLines(lines) {
    let fence = null;
    return lines.map(line => {
      const m = line.match(/^ {0,3}(\x60{3,}|~{3,})/);
      if (fence) {
        if (m && m[1][0] === fence[0] && m[1].length >= fence.length && !line.slice(m[0].length).trim()) fence = null;
        return false;
      }
      if (m) { fence = m[1]; return false; }
      return true;
    });
  }
  function routeDossierDetails(lines, visible, source, root) {
    // Advisory literal routing, not a proof of relevance or exhaustive discovery.
    // Catalog records have stable standalone anchors; synthesis uses same-line
    // associations only, since headings there may cover many independent problems.
    const catalog = /^results\/(?:complete-solutions|candidate-solutions|partial-results)\.md$/.test(source);
    const owners = [], counts = new Map(), matchingOwners = new Set(), matchingLines = new Set(), routes = [];
    let owner = null;
    function localProblemLink(raw) {
      if (/^(#|\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(raw)) return false;
      let decoded;
      try { decoded = decodeURIComponent(raw.split("#",1)[0].split("?",1)[0]); } catch { return false; }
      if (!decoded || decoded.includes("\\") || decoded.includes("\0")) return false;
      const parts = source.split("/").slice(0,-1);
      for (const p of decoded.split("/")) {
        if (!p || p === ".") continue;
        if (p === "..") { if (!parts.length) return false; parts.pop(); }
        else parts.push(p);
      }
      const target = parts.join("/");
      return target === root || target.startsWith(root+"/");
    }
    for (let j=0; j<lines.length; j++) {
      if (!visible[j]) continue;
      const line=lines[j];
      if (catalog) {
        if (/^ {0,3}#{1,2}(?:\s|$)/.test(line)) owner=null;
        const a=/^<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>$/.exec(line.trim());
        if (a) {
          owner=a[1];
          counts.set(owner,(counts.get(owner)??0)+1);
        }
      }
      owners[j]=owner;
      if ([...line.matchAll(/\]\(([^()\s]+)\)/g)].some(m=>localProblemLink(m[1]))) {
        matchingLines.add(j);
        if (owner!==null) matchingOwners.add(owner);
      }
      for (const m of line.matchAll(/\]\((?:\.\/)?(catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#(entry-[A-Za-z0-9._-]+)\)/g))
        routes.push({name:m[1],anchor:m[2],line:j});
    }
    return routes.map(r=>({...r,match:matchingLines.has(r.line)?"same-line":
      owners[r.line]!==null && counts.get(owners[r.line])===1 && matchingOwners.has(owners[r.line])?"same-anchor-record":null}));
  }
  async function getJSON(path) {
    const value = await client.mcp__GitHub__fetch({url:api+path});
    return JSON.parse(value.result.content);
  }
  async function getTree(sha, recursive = false, allowTruncated = false, exactSha = true) {
    const tree = await getJSON("/git/trees/" + sha + (recursive ? "?recursive=1" : ""));
    if (exactSha && tree.sha !== sha) throw new Error("Inconsistent tree identity for " + sha);
    if (allowTruncated && tree.truncated === true) return null;
    if (tree.truncated !== false || !Array.isArray(tree.tree)) throw new Error("Incomplete tree response for " + sha);
    return tree.tree;
  }
  // Discard any truncated recursive listing. Direct mode also avoids a
  // recursive response rejected by the connector before its flag is visible.
  async function problemSubtree(sha) {
    if (treeMode === "auto") {
      const recursive = await getTree(sha, true, true);
      if (recursive !== null) return {entries:recursive,traversal:"recursive"};
    }
    const pending = [{sha,prefix:""}], entries = [];
    let expanded = 0;
    while (pending.length) {
      if (++expanded > 100) throw new Error("Direct subtree exceeds 100 directories; use narrower directory navigation.");
      const next = pending.pop();
      const names = new Set();
      for (const e of await getTree(next.sha)) {
        if (!e || typeof e.path !== "string" || !e.path || e.path === "." || e.path === ".." ||
            e.path.includes("/") || e.path.includes("\0") || names.has(e.path) ||
            !/^[0-9a-f]{40}$/.test(e.sha ?? "") || !["tree","blob","commit"].includes(e.type))
          throw new Error("Invalid or duplicate direct tree entry for " + next.sha);
        names.add(e.path);
        const path = next.prefix + e.path;
        entries.push({...e,path});
        if (entries.length > 100000) throw new Error("Direct subtree exceeds 100,000 entries; use narrower directory navigation.");
        if (e.type === "tree") pending.push({sha:e.sha,prefix:path+"/"});
      }
    }
    return {entries,traversal:"direct"};
  }
  async function getDocument(path, rev) {
    const value = await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev});
    if (typeof value.result.content !== "string" || value.result.encoding !== "utf-8" || value.result.git_lfs_pointer) throw new Error("Cannot read text document: " + path);
    return value.result.content;
  }
  const rev = revision || (await getJSON("/git/refs/heads/main")).object.sha;
  if (!/^[0-9a-f]{40}$/i.test(rev)) throw new Error("Unexpected branch head.");
  const scanSynthesis = scope === "all" || scope === "synthesis";
  const synthesisSources = ["problems/README.md", "results/README.md"];
  const catalogSources = ["results/complete-solutions.md", "results/candidate-solutions.md", "results/partial-results.md"];
  const sources = scope === "all" ? [...synthesisSources, ...catalogSources] :
    scope === "synthesis" ? synthesisSources : scope === "catalogs" ? catalogSources :
    scope === "local" ? [] : [singleSources[scope]];
  const [rootTree, documents] = await Promise.all([getTree(rev,false,false,false), Promise.all(sources.map(p=>getDocument(p,rev)))]);
  // The root link is present from the split revision onward; older revisions lack it.
  for (const name of ["extended-synthesis.md", "current-findings-detail.md"]) {
    if (!scanSynthesis || !documents[1].includes("]("+name)) continue;
    const path = "results/"+name;
    documents.push(await getDocument(path,rev));
    sources.push(path);
  }
  const problemsTree = rootTree.find(e=>e.path==="problems" && e.type==="tree");
  if (!problemsTree) throw new Error("No problems directory at " + rev);
  const problem = (await getTree(problemsTree.sha)).find(e=>e.path===slug && e.type==="tree");
  if (!problem) throw new Error("No exact tracked problem directory " + root + " at " + rev);
  const {entries:subtree,traversal:treeTraversal} = await problemSubtree(problem.sha);
  const entries = new Map([[root,{type:"tree",sha:problem.sha}]]);
  for (const e of subtree) entries.set(root+"/"+e.path,e);
  const readme = root+"/README.md";
  const problemReadmeTracked = entries.get(readme)?.type === "blob";
  const readmeIncluded = (scanSynthesis || scope === "local") && problemReadmeTracked;
  if (readmeIncluded) {
    sources.push(readme);
    documents.push(await getDocument(readme,rev));
  }
  // A shard may mix records from different canonical sources. Scan only the
  // visible sections explicitly linked from this invocation's selected result
  // indexes; a direct link is navigation evidence, not proof of record ownership.
  const linkedDetails = [], detailCoverage = [];
  if (includeDetails) {
    const linked = new Map();
    const canonicalPaths = new Set(Object.values(singleSources).filter(p => p.startsWith("results/")));
    for (let i=0; i<sources.length; i++) {
      if (!canonicalPaths.has(sources[i])) continue;
      const lines = documents[i].split(/\r\n|\n|\r/), visible = visibleLines(lines);
      for (const route of routeDossierDetails(lines,visible,sources[i],root)) {
        const {name,anchor,match}=route;
        if (!linked.has(name)) linked.set(name, {anchors:new Set(), from:new Set(), routedAnchors:new Set(), routedFrom:new Set()});
        const e=linked.get(name); e.anchors.add(anchor); e.from.add(sources[i]);
        if (match) { e.routedAnchors.add(anchor); e.routedFrom.add(sources[i]); }
      }
    }
    for (const [name,e] of linked) linkedDetails.push({name,linkedSections:e.anchors.size,linkedFrom:[...e.from],routedSections:e.routedAnchors.size,routedFrom:[...e.routedFrom]});
    if (detailFiles !== null) for (const name of detailFiles)
      if (!linked.has(name)) throw Error("Detail file is not linked from selected results indexes: "+name);
    const selected = [...linked].filter(([name,e]) => detailSelection === "problem-linked" ? e.routedAnchors.size > 0 : detailFiles === null || detailFiles.includes(name))
      .map(([name,e]) => [name, detailSelection === "problem-linked" ? {anchors:e.routedAnchors,from:e.routedFrom} : e]);
    if (selected.length > maxDetailFiles)
      throw Error("Detail-file budget exhausted; use detailFiles:[] with detailSelection:all to discover exact linked names, then select files or narrow scope at this revision.");
    // Read each selected file once, never recursively follow links inside it.
    for (const [name,e] of selected) {
      const path = "results/"+name;
      const f = (await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;
      if (!f || typeof f.content !== "string" || f.encoding !== "utf-8" || f.git_lfs_pointer ||
          !/^[0-9a-f]{40}$/.test(f.sha ?? "") || f.content.includes("\0") ||
          f.content.startsWith("version https://git-lfs.github.com/spec/v1"))
        throw Error("Incomplete pinned detail document: "+path);
      // The optional immutable index helper can also independently hash the
      // shard text, when pasted alongside this function.
      if (typeof gitTextBlobIdentity === "function" && gitTextBlobIdentity(f.content).sha !== f.sha)
        throw Error("Detail blob identity mismatch: "+path);
      const lines = f.content.split(/\r\n|\n|\r/), visible = visibleLines(lines), markers = [];
      for (let j=0; j<lines.length; j++) if (visible[j])
        for (const m of lines[j].matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g))
          markers.push({anchor:m[1],literal:m[0],line:j});
      const keep = new Uint8Array(lines.length);
      for (const anchor of e.anchors) {
        const hits = markers.filter(m => m.anchor === anchor);
        if (hits.length !== 1 || lines[hits[0].line].trim() !== hits[0].literal)
          throw Error("Missing, ambiguous or non-standalone detail anchor: "+path+"#"+anchor);
        const hit = hits[0], next = markers.find(m => m.line > hit.line);
        keep.fill(1, hit.line, next?.line ?? lines.length);
      }
      // Blank unrelated sections, including their links and pins, rather than
      // deleting lines; source references still point to the original file.
      documents.push(lines.map((line,j) => keep[j] && visible[j] ? line : "").join("\n"));
      sources.push(path);
      detailCoverage.push({path,blob:f.sha,scannedSections:e.anchors.size,linkedFrom:[...e.from]});
    }
  }
  function normalize(path) {
    const out = [];
    for (const part of path.split("/")) {
      if (!part || part === ".") continue;
      if (part === ".." && out.length && out[out.length-1] !== "..") out.pop();
      else out.push(part);
    }
    return out.join("/");
  }
  const linked = new Map();
  const pins = new Map();
  const pinCounts = {match:0,different:0,missing:0,notBlob:0};
  // Match the explicit adjacent full-blob convention of check_review_pins.py.
  // Position, not link text or target, associates the hash with its exact link.
  const PIN = /\]\(([^()\s]+)\)[ \t]*(?:[,;][ \t]*|\([ \t]*)?`?(?:at[ \t]+)?(?:(?:exact|pinned)[ \t]+)?blob[ \t]+`?([0-9a-f]{40})(?![0-9a-f])`?/gi;
  let malformedEncoding = 0;
  const matchingLines = sources.map(()=>new Set());
  for (let i=0;i<documents.length;i++) {
    const directory = sources[i].slice(0,sources[i].lastIndexOf("/"));
    const lines = documents[i].split(/\r\n|\n|\r/), visible = visibleLines(lines);
    for (let j=0;j<lines.length;j++) {
      const line = lines[j];
      if (!visible[j]) continue;
      const pinByIndex = new Map(Array.from(line.matchAll(PIN), m=>[m.index,m[2].toLowerCase()]));
      for (const match of line.matchAll(/\]\(([^()\s]+)\)/g)) {
        const raw = match[1];
        if (/^(#|\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(raw)) continue;
        const path = raw.split("#",1)[0].split("?",1)[0];
        if (!path) continue;
        let decoded;
        try { decoded=decodeURIComponent(path); } catch { malformedEncoding++; continue; }
        const target = normalize(directory+"/"+decoded);
        if (target!==root && !target.startsWith(root+"/")) continue;
        matchingLines[i].add(j+1);
        if (!linked.has(target)) linked.set(target,new Map());
        const refs = linked.get(target);
        if (!refs.has(i)) refs.set(i,new Set());
        refs.get(i).add(j+1);
        const expected = pinByIndex.get(match.index);
        if (expected !== undefined) {
          const e = entries.get(target);
          const status = !e ? "missing" : e.type !== "blob" ? "notBlob" : e.sha.toLowerCase() === expected ? "match" : "different";
          pinCounts[status]++;
          if (!pins.has(target)) pins.set(target,[]);
          pins.get(target).push({source:i,line:j+1,expected,status});
        }
      }
    }
  }
  const selected = new Set(linked.keys());
  if (includeUnlinked) for (const [path,e] of entries) if(e.type!=="tree") selected.add(path);
  const rows = [...selected].map(path=>{
    const e=entries.get(path), refs=linked.get(path)||new Map();
    const row = {path:path===root?".":path.slice(root.length+1),kind:e?.type||"missing",sha:e?.sha||null,bytes:e?.size??null,refs:[...refs].map(([i,ns])=>[i,[...ns]])};
    if (pins.has(path)) row.reviewPins = pins.get(path);
    return row;
  }).sort((a,b)=>Number(b.kind==="missing")-Number(a.kind==="missing") || (a.path<b.path?-1:a.path>b.path?1:0));
  if (offset > rows.length) throw new Error("Offset exceeds matching evidence row count.");
  return {
    revision:rev,root,treeMode,treeTraversal,
    browserBase:"https://github.com/"+repository,
    scope,problemReadmeTracked,readmeIncluded,sources,
    includeDetails,detailSelection,linkedDetails,detailCoverage,
    detailComplete:includeDetails&&detailCoverage.reduce((n,x)=>n+x.scannedSections,0)===linkedDetails.reduce((n,x)=>n+x.linkedSections,0),
    summary:{trackedNonDirectories:subtree.filter(e=>e.type!=="tree").length,linkedTargets:linked.size,missingLinkedTargets:[...linked.keys()].filter(p=>!entries.has(p)).length,matchingLinesBySource:matchingLines.map(s=>s.size),malformedPercentEncodedLinksSkipped:malformedEncoding,explicitLocalReviewPins:pinCounts},
    page:{includeUnlinked,offset,limit,total:rows.length,nextOffset:offset+limit<rows.length?offset+limit:null},
    rows:rows.slice(offset,offset+limit)
  };
}

if (typeof module !== "undefined") module.exports = {problemDossier};
