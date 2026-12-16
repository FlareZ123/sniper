// Optional, connector-only atomic text checkpoint for research files. Paste into Code Mode.
// Fetch an immutable base commit and exact blob SHAs first. Default: no retries.
// Opt in to at most two guarded rebases across unrelated descendant commits;
// explicitly enumerate all additional tracked read dependencies (or []).
// A published result confirms the new commit was reachable from the observed branch head.
// An unconfirmed result requires explicit reconciliation; never blindly repeat publication.
// Large checkpoints stage text blobs separately to bound aggregate tree payloads.
// Default targeted tree reads are cached per directory SHA; treeMode:"recursive"
// is available for broad edits when a complete recursive snapshot fits.
// A new problem-local reviewed-blob archive may copy a guarded source from the
// base tree by object ID, without downloading or re-encoding its bytes.
// Optional refreshPortfolioCounts derives only compact portfolio counters at each CAS base.
// The separate identity/role lease protocol remains authoritative.

async function commitResearchFiles({revision, changes, message, branch = "main", treeMode = "targeted", maxRebases = 0, readDependencies = null, onPrepared = null, blobMode = "auto", refreshPortfolioCounts = false} = {}, client = tools) {
  const repository = "FlareZ123/sniper";
  const api = "https://api.github.com/repos/" + repository;
  const fullSha = x => typeof x === "string" && /^[0-9a-f]{40}$/i.test(x);
  const requireSha = (x, what) => {
    if (!fullSha(x)) throw new Error("Invalid " + what + " SHA");
    return x.toLowerCase();
  };
  revision = requireSha(revision, "base commit");
  if (typeof branch !== "string" || !/^[A-Za-z0-9][A-Za-z0-9_./-]*$/.test(branch) || branch.includes("..") || branch.split("/").some(s => !s || s.startsWith(".") || s.endsWith(".lock"))) throw new Error("Invalid branch");
  if (typeof message !== "string" || !message.trim()) throw new Error("Commit message required");
  if (!["targeted","recursive"].includes(treeMode)) throw new Error("treeMode must be targeted or recursive");
  if (!["auto","inline","staged"].includes(blobMode)) throw new Error("blobMode must be auto, inline or staged");
  if (!Array.isArray(changes) || changes.length === 0) throw new Error("Nonempty changes required");
  if (!Number.isInteger(maxRebases) || maxRebases<0 || maxRebases>2) throw new Error("maxRebases must be 0, 1 or 2");
  if (typeof refreshPortfolioCounts!=="boolean") throw Error("refreshPortfolioCounts must be boolean");
  if (onPrepared!==null && typeof onPrepared!=="function") throw new Error("onPrepared must be a synchronous function or null");
  const explicitReadPlan = readDependencies !== null;
  if (readDependencies===null) {
    if (maxRebases>0) throw new Error("Explicit readDependencies required for rebasing (use [] only when no additional dependencies)");
    readDependencies=[];
  }
  if (!Array.isArray(readDependencies)) throw new Error("readDependencies must be an array");
  function validatePath(path) {
    if (typeof path !== "string" || path.includes("\\") || /[\x00-\x1f\x7f]/.test(path) || path.split("/").some(p => !p || p === "." || p === ".." || p.toLowerCase() === ".git")) throw new Error("Invalid repository file path: " + path);
  }
  const specs = new Map();
  for (const change of changes) {
    if (!change || typeof change !== "object") throw new Error("Invalid change");
    const {path, expectedBlob, content, archiveFrom} = change;
    validatePath(path);
    if (path.endsWith("/.lease.json")) throw new Error("Use the separate lease protocol for lease files");
    if (specs.has(path)) throw new Error("Duplicate change: " + path);
    if (expectedBlob !== null && !fullSha(expectedBlob)) throw new Error("Expected blob must be a full SHA or null: " + path);
    let archive=null;
    if (archiveFrom!==undefined) {
      if (!archiveFrom || typeof archiveFrom!=="object" || content!==undefined || expectedBlob!==null) throw new Error("Archive requires a new path and archiveFrom instead of content: "+path);
      const source=archiveFrom.path, sourceBlob=requireSha(archiveFrom.expectedBlob,"archive source blob");
      validatePath(source);
      const parts=source.split("/");
      if (parts.length<3 || parts[0]!=="problems" || source.endsWith("/.lease.json") || parts.slice(2,4).join("/")==="im-results/reviewed-blobs") throw new Error("Archive source must be a nonarchive problem-local file");
      const destination=parts.slice(0,2).join("/")+"/im-results/reviewed-blobs/"+sourceBlob+"/"+parts.slice(2).join("/")+".blob";
      if (path!==destination) throw new Error("Archive destination must be "+destination);
      archive={path:source,expectedBlob:sourceBlob};
    } else {
      if (content !== null && typeof content !== "string") throw new Error("Content must be UTF-8 text or null: " + path);
      if (expectedBlob === null && content === null) throw new Error("Cannot delete a new file: " + path);
    }
    specs.set(path,{expectedBlob:expectedBlob === null ? null : expectedBlob.toLowerCase(),content,archive});
  }
  // A single unescaped cardinality pipe in a direct checkpoint can block
  // unrelated guarded CI publications. Validate the existing canonical format
  // before any remote object creation; do not rewrite or infer cell contents.
  const portfolio = specs.get("problems/README.md");
  // Match the guarded publisher's compact one-row-per-dossier grammar.
  // Legacy tables retain their original format. A compact index cannot
  // become a legacy one merely by dropping its count marker.
  const compactMarker=/^\*\*(?:0|[1-9][0-9]*) open research dossiers · (?:0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |$)/;
  let compactPortfolio=false, portfolioOpenCount=0;
  if (portfolio && portfolio.content===null) throw Error("Cannot delete the canonical portfolio");
  if (portfolio && typeof portfolio.content === "string") {
    const lines=portfolio.content.split(/\r\n|\n|\r/);
    const endings=portfolio.content.match(/\r\n|\n|\r/g)??[];
    const header="| Problem | Status | Current result / next obligation |";
    const heads=lines.flatMap((line,i)=>line===header?[i]:[]);
    if(heads.length!==1||!/^\|(?:\s*:?-{3,}:?\s*\|){3}\s*$/.test(lines[heads[0]+1]??""))
      throw Error("Portfolio: missing or ambiguous canonical header/separator");
    const markerLines=lines.flatMap((line,i)=>compactMarker.test(line)?[i]:[]);
    compactPortfolio=markerLines.length>0;
    if(compactPortfolio&&(markerLines.length!==1||markerLines[0]>=heads[0]))
      throw Error("Expected one compact portfolio count line before the table");
    const dossierLines=new Map();
    let i=heads[0]+2;
    for(;i<lines.length&&lines[i].startsWith("|");i++){
      const row=lines[i], first=/^\|\s*\[[^\]]+\]\(([^()\s]+)\)/.exec(row);
      const target=first?.[1].split(/[?#]/,1)[0], positions=[...row.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length), pipes=positions.length;
      if(!row.endsWith("|")||pipes!==4||!target||!(/^[a-z0-9][a-z0-9-]*\/[^\s]+$/).test(target)||
         target.split("/").some(part=>!part||part==="."||part===".."))
        throw Error("Malformed portfolio row at line "+(i+1)+": "+(target??"(missing first link)")+"; "+pipes+" unescaped pipes, expected 4");
      if(positions[3]!==row.length-1||first[0].length>positions[1])
        throw Error("Malformed portfolio row at line "+(i+1)+": "+target+"; misplaced table delimiter");
      if(compactPortfolio){
        const m=/^([a-z0-9][a-z0-9-]*)\/README\.md$/.exec(first[1]);
        if(!m||!endings[i]?.endsWith("\n"))
          throw Error("Noncanonical compact portfolio row at line "+(i+1)+"; expected exact slug/README.md and LF line ending");
        if(dossierLines.has(m[1]))
          throw Error("Duplicate compact portfolio dossier "+m[1]+" at line "+(i+1)+"; first at line "+dossierLines.get(m[1]));
        dossierLines.set(m[1],i+1);
        if(row.slice(positions[1]+1,positions[2]).replace(/^[ \t\r\n\v\f]+|[ \t\r\n\v\f]+$/g,"")==="Open for research")
          portfolioOpenCount++;
      }
    }
    if(i===heads[0]+2||lines.slice(i).some(line=>line.startsWith("|")))
      throw Error("Portfolio: empty or detached canonical table");
  }
  if(refreshPortfolioCounts&&!compactPortfolio)
    throw Error("refreshPortfolioCounts requires a compact problems/README.md write");
  // Reuse the same scoreboard grammar for both record-transition validation
  // and optional derived portfolio counters. Never infer record status.
  function scoreboardCounterMatches(content){
    const patterns=[
      /^(\*\*)(0|[1-9][0-9]*)( internally verified complete original-problem solutions\*\*[ \t]*\r?)$/gm,
      /^(\| Complete candidates awaiting verification \| )(0|[1-9][0-9]*)( \|[ \t]*\r?)$/gm,
      /^(\| Internally verified solutions \| )(0|[1-9][0-9]*)( \|[ \t]*\r?)$/gm
    ];
    const matches=patterns.map(p=>[...content.matchAll(p)]);
    if(matches.some(m=>m.length!==1)||matches[0][0][2]!==matches[2][0][2])
      throw Error("Results scoreboard has malformed or mismatched count lines");
    return matches;
  }
  for (const path of specs.keys()) {
    const parts = path.split("/");
    for (let n=1;n<parts.length;n++) if (specs.has(parts.slice(0,n).join("/"))) throw new Error("File/directory collision in changes: " + path);
  }
  const guards = new Map();
  for (const dep of readDependencies) {
    if (!dep || typeof dep !== "object") throw new Error("Invalid read dependency");
    const {path,expectedBlob}=dep;
    validatePath(path);
    if (specs.has(path) || guards.has(path)) throw new Error("Duplicate read/write dependency: " + path);
    if (expectedBlob!==null && !fullSha(expectedBlob)) throw new Error("Expected dependency blob must be a full SHA or null: " + path);
    guards.set(path,expectedBlob===null?null:expectedBlob.toLowerCase());
  }
  // A copy observes the old source even if the same atomic checkpoint edits
  // or deletes it. Otherwise automatically guard it as an unchanged input.
  for (const {archive} of specs.values()) if (archive) {
    const source=specs.get(archive.path);
    if (source) {
      if (source.expectedBlob!==archive.expectedBlob) throw new Error("Archive source disagrees with write precondition: "+archive.path);
    } else {
      if (guards.has(archive.path) && guards.get(archive.path)!==archive.expectedBlob) throw new Error("Archive source disagrees with read precondition: "+archive.path);
      guards.set(archive.path,archive.expectedBlob);
    }
  }
  const paths=[...specs.keys(),...guards.keys()];
  async function getJSON(path) {
    const result = await client.mcp__GitHub__fetch({url:api+path});
    return JSON.parse(result.result.content);
  }
  async function head() {
    const ref=await getJSON("/git/refs/heads/"+branch.split("/").map(encodeURIComponent).join("/"));
    if (ref.object?.type !== "commit") throw new Error("Branch is not a commit ref");
    return requireSha(ref.object.sha,"branch head");
  }
  // Reuse immutable trees across guarded rebase attempts, not just paths
  // in one attempt. A changed ancestor/tree SHA still requires a new read.
  const treeCache=new Map();
  async function readTree(sha, recursive = false) {
    const key=(recursive?"recursive:":"direct:")+sha;
    if (treeCache.has(key)) return treeCache.get(key);
    const snapshot=await getJSON("/git/trees/"+sha+(recursive?"?recursive=1":""));
    if (!fullSha(snapshot.sha) || snapshot.sha.toLowerCase()!==sha ||
        snapshot.truncated!==false || !Array.isArray(snapshot.tree)) {
      throw new Error("Incomplete or inconsistent tree; no writes attempted: "+sha);
    }
    const result=new Map();
    for (const entry of snapshot.tree) {
      if (!entry || typeof entry.path!=="string" || !entry.path ||
          (!recursive && entry.path.includes("/")) || result.has(entry.path) ||
          !fullSha(entry.sha)) throw new Error("Malformed or duplicate tree entry: "+sha);
      result.set(entry.path,entry);
    }
    // Cache only completely validated immutable Git trees, never branch refs
    // or mutable path-to-blob observations.
    treeCache.set(key,result);
    return result;
  }
  // A tree request containing several growing indexes can be much larger than
  // any individual file. Stage the largest text entries as immutable Git blobs
  // until the inline JSON-encoded text budget is met. This is a conservative
  // heuristic, not a guarantee of any connector/service request-size limit.
  // Cache only successful object creations, by exact text, within this call.
  // Object creation does not publish a ref; all write/read guards are checked
  // before staging, and the same non-force CAS remains the sole publication.
  const inlineBudget = 512 * 1024, stagedBlobs = new Map();
  function serializedBytes(content) {
    let n=0;
    for(const ch of JSON.stringify(content)) {
      const cp=ch.codePointAt(0);
      n+=cp<0x80?1:cp<0x800?2:cp<0x10000?3:4;
    }
    return n;
  }
  async function stageTreeElements(elements) {
    if(blobMode==="inline") return elements;
    const entries=elements.flatMap((e,i)=>typeof e.content==="string"?[{i,bytes:serializedBytes(e.content)}]:[]);
    let remaining=entries.reduce((n,e)=>n+e.bytes,0);
    if(blobMode==="auto"&&remaining<=inlineBudget)return elements;
    entries.sort((a,b)=>b.bytes-a.bytes||a.i-b.i);
    const out=elements.slice();
    for(const {i,bytes} of entries) {
      if(blobMode==="auto"&&remaining<=inlineBudget)break;
      const {content,...entry}=elements[i];
      for(const ch of content) {
        const cp=ch.codePointAt(0);
        if(cp>=0xd800&&cp<=0xdfff)throw Error("Cannot stage non-UTF-8 text: "+entry.path);
      }
      let sha=stagedBlobs.get(content);
      if(!sha) {
        const response=await client.mcp__GitHub__create_blob({repository_full_name:repository,content,encoding:"utf-8"});
        sha=requireSha(response.result?.sha,"staged blob");
        stagedBlobs.set(content,sha);
      }
      out[i]={...entry,sha};
      remaining-=bytes;
    }
    return out;
  }
  async function attempt(revision) {
    const originalHead=await head();
    if (originalHead!==revision) return {status:"conflict",revision,head:originalHead,stage:"before-write"};
    const baseCommit=await getJSON("/git/commits/"+revision);
    if (requireSha(baseCommit.sha,"base response commit")!==revision) throw new Error("Wrong base commit returned");
    const baseTree=requireSha(baseCommit.tree?.sha,"base tree");
    // Fetch only touched directory trees by default. This avoids transferring the
    // entire growing repository tree for a small proof/catalog checkpoint.
    // Cache by immutable tree SHA, but record entries by full repository path.
    let entries;
    if (treeMode==="recursive") {
      entries=await readTree(baseTree,true);
    } else {
      entries=new Map();
      for (const path of paths) {
        const parts=path.split("/");
        let sha=baseTree;
        for (let n=0;n<parts.length;n++) {
          const entry=(await readTree(sha)).get(parts[n]);
          if (!entry) break; // absent parent implies absent descendants at this revision
          entries.set(parts.slice(0,n+1).join("/"),entry);
          if (n===parts.length-1 || entry.type!=="tree") break;
          sha=requireSha(entry.sha,"directory tree");
        }
      }
    }
    // Guard every declared input, including unchanged proofs and optional lease
    // blobs. Missing paths are allowed only with an explicit null expectation.
    for (const [path,expectedBlob] of guards) {
      const actual=entries.get(path);
      if (actual && (actual.type!=="blob" || !["100644","100755"].includes(actual.mode))) throw new Error("Only ordinary files may be read dependencies: "+path);
      const parts=path.split("/");
      for(let n=1;n<parts.length;n++){
        const p=parts.slice(0,n).join("/");
        if(entries.has(p)&&entries.get(p).type!=="tree") throw new Error("Existing non-directory dependency ancestor: "+p);
      }
      if ((actual?.sha?.toLowerCase()??null)!==expectedBlob) return {status:"conflict",revision,stage:"read-dependency",path,expectedBlob,actualBlob:actual?.sha??null};
    }
    // Only the exceptional marker-removal/legacy path needs an extra pinned
    // read. Normal compact edits already carry the marker and require none.
    if(portfolio&&!compactPortfolio&&portfolio.expectedBlob!==null){
      const path="problems/README.md",actual=entries.get(path);
      if((actual?.sha?.toLowerCase()??null)!==portfolio.expectedBlob)
        return {status:"conflict",revision,stage:"blob-precondition",path,expectedBlob:portfolio.expectedBlob,actualBlob:actual?.sha??null};
      const old=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:revision})).result;
      if(old?.sha?.toLowerCase()!==portfolio.expectedBlob||old.encoding!=="utf-8"||typeof old.content!=="string"||old.git_lfs_pointer)
        throw Error("Incomplete UTF-8 portfolio snapshot");
      if(old.content.split(/\r\n|\n|\r/).some(line=>compactMarker.test(line)))
        throw Error("Cannot remove the compact portfolio count line");
    }
    // On the record layout, an atomic results checkpoint may change only
    // individual result records and counters derived from their transitions.
    // The branch CAS still pins every byte; refresh prepared count spans after
    // a conflicting direct connector publication rather than guessing a delta.
    if ([...specs.keys()].some(p=>p==="results"||p.startsWith("results/"))) {
      const explicitResultsTree=entries.get("results");
      const recordsTree=treeMode==="recursive"?entries.get("results/records"):
        explicitResultsTree?.type==="tree"?(await readTree(explicitResultsTree.sha)).get("records"):null;
      if(recordsTree?.type==="tree"){
        const recordPath=/^results\/records\/[a-z0-9][a-z0-9-]*\.md$/;
        const root="results/README.md";
        const readExact=async (path,expected) => {
          const f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:revision})).result;
          if(f?.sha?.toLowerCase()!==expected||typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer)
            throw Error("Incomplete UTF-8 result snapshot: "+path);
          return f.content;
        };
        function identity(text,path){
          const status=[...text.matchAll(/^\*\*Status:\*\* (Candidate|Verified)[ \t]*\r?$/gm)];
          const dossierFields=text.split("\n").filter(line=>line.startsWith("**Dossier:**"));
          const dossier=dossierFields.map(line=>/^\*\*Dossier:\*\* \[[^\[\]\\\x00-\x20\x7f][^\[\]\\\x00-\x1f\x7f]*\]\(\.\.\/\.\.\/(problems\/[a-z0-9][a-z0-9-]*)\/README\.md\)[ \t]*\r?(?![\s\S])/.exec(line)).filter(Boolean);
          if(!text.startsWith("# ")||status.length!==1||dossier.length!==1||dossierFields.length!==1||
             !["Result","Proof","Checks"].every(field=>[...text.matchAll(new RegExp("^\\*\\*"+field+":\\*\\* \\S[^\\r\\n]*","gm"))].length===1))
            throw Error("Malformed result record: "+path);
          return {status:status[0][1],dossier:dossier[0][1]};
        }
        let dv=0,dc=0;
        for(const [path,spec] of specs){
          if(path==="results")throw Error("Cannot replace the results directory");
          if(!path.startsWith("results/")||path===root)continue;
          if(!recordPath.test(path))throw Error("Retired or unsupported results path: "+path);
          const actual=entries.get(path);
          if((actual?.sha?.toLowerCase()??null)!==spec.expectedBlob)
            return {status:"conflict",revision,stage:"blob-precondition",path,expectedBlob:spec.expectedBlob,actualBlob:actual?.sha??null};
          if(spec.archive||(actual&&actual.mode!=="100644"))throw Error("Expected an ordinary result record: "+path);
          const old=spec.expectedBlob?identity(await readExact(path,spec.expectedBlob),path):null;
          const next=spec.content===null?null:identity(spec.content,path);
          if(old&&next&&old.dossier!==next.dossier)throw Error("Record cannot change dossier: "+path);
          const dossier=next?.dossier??old.dossier;
          if(old?.status!==next?.status&&!([...specs.keys()].some(p=>p.startsWith(dossier+"/"))))
            throw Error("Change the dossier and record status in the same commit: "+path);
          dv+=+(next?.status==="Verified")-+(old?.status==="Verified");
          dc+=+(next?.status==="Candidate")-+(old?.status==="Candidate");
        }
        if(specs.has(root)!==!!(dv||dc))throw Error("Change the scoreboard exactly when the prepared record totals change");
        if(specs.has(root)){
          const spec=specs.get(root),actual=entries.get(root);
          if((actual?.sha?.toLowerCase()??null)!==spec.expectedBlob)
            return {status:"conflict",revision,stage:"blob-precondition",path:root,expectedBlob:spec.expectedBlob,actualBlob:actual?.sha??null};
          if(!actual||actual.mode!=="100644"||typeof spec.content!=="string")throw Error("Missing ordinary results scoreboard");
          const original=await readExact(root,spec.expectedBlob);
          const matches=scoreboardCounterMatches(original);
          const deltas=[dv,dc,dv];
          let patched=original;
          for(const [m,i] of matches.map((a,i)=>[a[0],i]).sort((a,b)=>b[0].index-a[0].index)){
            const value=Number(m[2])+deltas[i];
            if(!Number.isSafeInteger(value)||value<0)throw Error("Invalid adjusted results counter");
            const offset=m.index+m[1].length;
            patched=patched.slice(0,offset)+value+patched.slice(offset+m[2].length);
          }
          if(patched!==spec.content)throw Error("Results README must change only the counters, matching record status changes");
        }
      }
    }
    // The full-file writer is exact by default. When explicitly requested,
    // refresh only the two derived numeric fields, on every attempted base.
    // The intended scoreboard has already passed the transition checks if
    // changed; otherwise read its immutable blob at this attempt's revision.
    // The branch CAS still guards publication, even if main advances here.
    let revisedPortfolio=null, portfolioCountRefresh=null;
    if(refreshPortfolioCounts){
      const path="problems/README.md",root="results/README.md",actual=entries.get(path);
      if((actual?.sha?.toLowerCase()??null)!==portfolio.expectedBlob)
        return {status:"conflict",revision,stage:"blob-precondition",path,expectedBlob:portfolio.expectedBlob,actualBlob:actual?.sha??null};
      const rootEntry=treeMode==="recursive"?entries.get("results"):
        (await readTree(baseTree)).get("results");
      if(rootEntry?.type!=="tree")throw Error("Portfolio count refresh requires the current results layout");
      const resultTree=await readTree(rootEntry.sha.toLowerCase());
      if(resultTree.get("records")?.type!=="tree")
        throw Error("Portfolio count refresh requires the current result-record layout");
      const scoreEntry=resultTree.get("README.md");
      if(scoreEntry?.type!=="blob"||scoreEntry.mode!=="100644")
        throw Error("Portfolio count refresh requires the ordinary results scoreboard");
      let score=specs.get(root)?.content;
      if(!specs.has(root)){
        const f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path:root,ref:revision})).result;
        if(f?.sha?.toLowerCase()!==scoreEntry.sha.toLowerCase()||f.encoding!=="utf-8"||
           typeof f.content!=="string"||f.git_lfs_pointer)
          throw Error("Incomplete pinned scoreboard for portfolio count refresh");
        score=f.content;
      }
      const candidates=scoreboardCounterMatches(score)[1][0][2];
      revisedPortfolio=portfolio.content.replace(/^(\*\*)(0|[1-9][0-9]*)( open research dossiers · )(0|[1-9][0-9]*)( complete candidates awaiting verification\.\*\*)(?= |\r?$)/m,
        (_,lead,oldOpen,middle,oldCandidates,tail)=>{
          portfolioCountRefresh={previous:{openDossiers:oldOpen,completeCandidates:oldCandidates},
            current:{openDossiers:String(portfolioOpenCount),completeCandidates:candidates},
            baseScoreboardBlob:scoreEntry.sha,scoreboardChangedInCheckpoint:specs.has(root)};
          return lead+portfolioOpenCount+middle+candidates+tail;
        });
      if(!portfolioCountRefresh)throw Error("Validated compact portfolio marker could not be refreshed");
    }
    const elements=[];
    for (const [path,{expectedBlob,content,archive}] of specs) {
      const actual=entries.get(path);
      if (actual && (actual.type!=="blob" || !["100644","100755"].includes(actual.mode))) throw new Error("Only ordinary tracked files may be edited: "+path);
      if ((actual?.sha?.toLowerCase()??null)!==expectedBlob) return {status:"conflict",revision,stage:"blob-precondition",path,expectedBlob,actualBlob:actual?.sha??null};
      const parts=path.split("/");
      for(let n=1;n<parts.length;n++){
        const p=parts.slice(0,n).join("/");
        if(entries.has(p)&&entries.get(p).type!=="tree") throw new Error("Existing non-directory ancestor: "+p);
      }
      const mode=actual?.mode??"100644";
      // A reference to the existing Git blob is a byte-for-byte copy.
      // All archive sources are checked by the write/read preconditions
      // before tree creation, including source file mode and ancestors.
      // Use non-executable mode and .blob suffix for archival data.
      elements.push(archive?{path,mode:"100644",type:"blob",sha:archive.expectedBlob}:content===null?{path,mode,type:"blob",sha:null}:{path,mode,type:"blob",content:path==="problems/README.md"&&revisedPortfolio!==null?revisedPortfolio:content});
    }
    const treeElements=await stageTreeElements(elements);
    const createdTree=requireSha((await client.mcp__GitHub__create_tree({repository_full_name:repository,base_tree_sha:baseTree,tree_elements:treeElements})).result.sha,"new tree");
    if(createdTree===baseTree)return {status:"no-change",revision,tree:baseTree};
    const commit=requireSha((await client.mcp__GitHub__create_commit({repository_full_name:repository,message,tree_sha:createdTree,parent_sha:revision})).result.sha,"new commit");
    // Emit the candidate before attempting publication. Connector execution
    // ceilings can interrupt the final verification and suppress the return.
    // A caller can print this record and reconcile it in a fresh execution.
    // Preserve the original, already checked extra read pins for an optional
    // CI handoff. Do not invent an empty explicit plan when the caller
    // omitted it. Include inferred unchanged archive-source dependencies.
    // These are not a declaration that all mathematical inputs were supplied.
    if (onPrepared!==null) onPrepared({revision,commit,tree:createdTree,
      ...(explicitReadPlan?{readDependencies:Object.fromEntries(guards)}:{}),
      ...(portfolioCountRefresh?{portfolioCountRefresh}:{})});
    const refreshDetails=portfolioCountRefresh?{portfolioCountRefresh}:{};
    let updateError=null;
    try {
      const r=await client.mcp__GitHub__update_ref({repository_full_name:repository,branch_name:branch,sha:commit,force:false,expected_sha:revision});
      if(r.result?.success!==true) updateError="Ref update did not report success";
    }catch(e){updateError=String(e);}
    // A transport error may arrive after publication. Never blindly retry a write.
    let observed;
    try{
      observed=await head();
      if(observed===commit)return {status:"published",revision,commit,tree:createdTree,head:observed,updateError,...refreshDetails};
      if(observed===revision)return {status:updateError?"not-published":"unconfirmed",revision,commit,tree:createdTree,head:observed,updateError,...refreshDetails};
      const comparison=(await client.mcp__GitHub__compare_commits({repo_full_name:repository,base:commit,head:observed})).result;
      if(comparison.status==="ahead" && comparison.behind_by===0 && comparison.ahead_by>0) return {status:"published",revision,commit,tree:createdTree,head:observed,updateError,...refreshDetails};
      if(comparison.status==="diverged" || comparison.status==="behind")return {status:"conflict",revision,commit,tree:createdTree,head:observed,stage:"publication",updateError,...refreshDetails};
      return {status:"unconfirmed",revision,commit,tree:createdTree,head:observed,updateError,...refreshDetails,verificationError:"Unexpected comparison status"};
    }catch(e){return {status:"unconfirmed",revision,commit,tree:createdTree,head:observed??null,updateError,...refreshDetails,verificationError:String(e)};}
  }
  // The caller's exact expectations do not change between attempts. Every
  // retry uses a freshly observed descendant as parent, rechecks all write
  // blobs and declared read blobs, and uses the same non-force CAS.
  // Never retry a published, unconfirmed, denied/no-publication, or
  // blob-conflict result. A ref conflict must be positively reconciled first.
  let base=revision, rebases=0;
  for (;;) {
    const result=await attempt(base);
    if (maxRebases>0) Object.assign(result,{requestedRevision:revision,rebases});
    if (rebases>=maxRebases || result.status!=="conflict" ||
        !["before-write","publication"].includes(result.stage) ||
        !result.head || result.head===base) return result;
    let ancestry;
    try {
      ancestry=(await client.mcp__GitHub__compare_commits({repo_full_name:repository,base,head:result.head})).result;
    } catch(e) {return {...result,rebaseBlocked:"ancestry-unavailable",ancestryError:String(e)};}
    if (ancestry.status!=="ahead" || ancestry.behind_by!==0 || !Number.isInteger(ancestry.ahead_by) || ancestry.ahead_by<1) return {...result,rebaseBlocked:"not-descendant"};
    base=result.head;
    rebases++;
  }
}

if (typeof module !== "undefined") module.exports = {commitResearchFiles};
