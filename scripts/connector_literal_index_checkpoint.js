// Optional exact-line index edits with bounded, guarded checkpoint retry.
// Paste with commitResearchFiles and, for portfolio row edits, editPortfolioRow.
// For new distinct-slug registrations, the same checkpoint must create each problem README.
// Paste connector_index_snapshot.js for automatic hash-checked index reads.
// The existing checkpoint remains the sole writer; no locks or approvals.

function applyLiteralIndexPatches(source, {patches, guards = []} = {}) {
  if (typeof source !== "string" || !Array.isArray(patches) || !patches.length ||
      !Array.isArray(guards)) throw Error("Text, nonempty patches and a guards array required");
  function block(s, name, empty = false) {
    if (typeof s !== "string" || (!s && !empty) || (s && !s.endsWith("\n")) ||
        /\r(?!\n)/.test(s)) throw Error(name + " must be exact complete LF/CRLF-terminated lines");
    return s;
  }
  function locate(text, value, name) {
    block(value, name);
    const i = text.indexOf(value);
    if (i < 0 || (i !== 0 && text[i-1] !== "\n") || text.indexOf(value, i+1) >= 0)
      throw Error(name + " missing, non-line-aligned or not unique; refresh and review");
    return i;
  }
  guards.forEach((g,i) => locate(source,g,"Guard "+i));
  const edits = patches.map((p,i) => {
    if (!p || typeof p !== "object") throw Error("Invalid patch "+i);
    const before = block(p.before,"Before "+i), after = block(p.after,"After "+i,true);
    if (before === after) throw Error("No-op patch "+i);
    const start = locate(source,before,"Before "+i);
    return {start,end:start+before.length,before,after};
  }).sort((a,b)=>a.start-b.start);
  let result="", end=0;
  for (const e of edits) {
    if (e.start < end) throw Error("Overlapping patches; use a single full block");
    result += source.slice(end,e.start)+e.after;
    end=e.end;
  }
  result+=source.slice(end);
  // A retry must not silently insert the same material twice. For an insertion,
  // use a before block spanning BOTH sides of the insertion boundary.
  for (const e of edits) if (result.includes(e.before))
    throw Error("Old block still occurs after replacement; patch would be repeatable");
  guards.forEach((g,i) => locate(result,g,"Post-edit guard "+i));
  const anchors = s => {
    const m=new Map();
    let fence=null;
    for(const line of s.split(/\r?\n/)){
      const fm=line.match(/^ {0,3}(`{3,}|~{3,})/);
      if(fm){
        if(!fence)fence=fm[1];
        else if(fm[1][0]===fence[0]&&fm[1].length>=fence.length&&
          line.slice(fm[0].length).trim()==="")fence=null;
        continue;
      }
      if(fence)continue;
      for(const a of line.matchAll(/<a name="(entry-[A-Za-z0-9._-]+)"><\/a>/g))
        m.set(a[1],(m.get(a[1])||0)+1);
    }
    return m;
  };
  const old=anchors(source), next=anchors(result);
  for(const [a,n] of old) if(next.get(a)!==n)
    throw Error("Existing explicit anchor multiplicity changed: "+a);
  for(const [a,n] of next) if(!old.has(a)&&n!==1)
    throw Error("New duplicate explicit anchor: "+a);
  return result;
}

// The existing editor validates the full table and preserves unrelated bytes.
// A registration is narrower than its ordinary insertion mode: a different
// row/link text for the same decoded first-link directory still conflicts.
function insertNewProblemRow(source, {slug,newRow}, editor) {
  const firstLink = /^\|\s*\[[^\]]+\]\(([^()\s]+)\)/;
  if (firstLink.exec(newRow)?.[1] !== slug + "/README.md")
    throw Error("Registration first link must be exactly "+slug+"/README.md");
  // Validate source/new row before examining table boundaries; ordinary
  // insertion also rejects a byte-identical duplicate.
  const next=editor(source,{newRow});
  const lines=source.split(/\r\n|\n|\r/);
  const h=lines.indexOf("| Problem | Status | Current result / next obligation |");
  if(h<0)throw Error("Canonical portfolio header not found");
  for(let i=h+2;i<lines.length&&lines[i].startsWith("|");i++){
    const raw=firstLink.exec(lines[i])?.[1];
    if(!raw)throw Error("Invalid existing portfolio first link");
    const directory=decodeURIComponent(raw.split(/[?#]/,1)[0]).split("/")[0];
    if(directory===slug)throw Error("Problem directory already registered: "+slug);
  }
  return next;
}

async function commitLiteralIndexCheckpoint({
  revision,message,indexPatches,changes=[],readDependencies=null,maxRebases=0,
  branch="main",onPrepared=null,indexReadMode="auto",blobMode="auto",refreshPortfolioCounts=true
}={}, client=tools, checkpoint=commitResearchFiles,
portfolioEditor=typeof editPortfolioRow==="function"?editPortfolioRow:null,
indexReaderFactory=typeof canonicalIndexReader==="function"?canonicalIndexReader:null) {
  const repository="FlareZ123/sniper";
  const allowed=new Set(["results/README.md","results/complete-solutions.md",
    "results/candidate-solutions.md","results/partial-results.md","results/extended-synthesis.md","results/current-findings-detail.md",
    "problems/README.md"]);
  const hash=s=>typeof s==="string"&&/^[a-f0-9]{40}$/i.test(s);
  if(!hash(revision)||typeof message!=="string"||!message.trim())throw Error("Full base revision and message required");
  if(!Number.isInteger(maxRebases)||maxRebases<0||maxRebases>2)throw Error("maxRebases must be 0..2");
  if(readDependencies===null&&maxRebases)throw Error("Explicit readDependencies required for retry");
  if(readDependencies!==null&&!Array.isArray(readDependencies))throw Error("readDependencies must be an array");
  if(!Array.isArray(indexPatches)||!indexPatches.length||!Array.isArray(changes))
    throw Error("Nonempty indexPatches and changes array required");
  const paths=new Set();
  for(const spec of indexPatches){
    if(!spec||!allowed.has(spec.path)||!hash(spec.expectedBlob)||paths.has(spec.path))
      throw Error("Each index patch needs a unique canonical path and original full blob SHA");
    paths.add(spec.path);
    if(spec.path==="problems/README.md"){
      const rows=spec.rows===undefined?[]:spec.rows, registrations=spec.registrations===undefined?[]:spec.registrations;
      if(typeof portfolioEditor!=="function"||!Array.isArray(rows)||!Array.isArray(registrations)||
          (!rows.length&&!registrations.length)||spec.patches!==undefined||spec.guards!==undefined||
          (spec.guardRows!==undefined&&!Array.isArray(spec.guardRows))||
          (maxRebases>0&&!Array.isArray(spec.guardRows)))
        throw Error("Portfolio requires editPortfolioRow, nonempty rows or registrations, and explicit guardRows for retry");
      const seen=new Set();
      for(const row of rows){
        if(!row||typeof row.oldRow!=="string"||typeof row.newRow!=="string")
          throw Error("Portfolio supports exact existing row replacement only");
        const old=row.oldRow.replace(/(?:\r\n|\n|\r)$/,""), next=row.newRow.replace(/(?:\r\n|\n|\r)$/,"");
        if(old===next||seen.has(old))throw Error("Duplicate or no-op portfolio row edit");
        seen.add(old);
      }
      const slugs=new Set();
      for(const registration of registrations){
        if(!registration||typeof registration.slug!=="string"||
            !/^[A-Za-z0-9][A-Za-z0-9_.-]*$/.test(registration.slug)||
            typeof registration.newRow!=="string"||slugs.has(registration.slug))
          throw Error("Each registration needs a unique exact slug and complete newRow");
        const slug=registration.slug, target="problems/"+slug+"/README.md";
        const matches=changes.filter(c=>c?.path===target);
        if(matches.length!==1||matches[0].expectedBlob!==null||
            typeof matches[0].content!=="string"||!matches[0].content.trim())
          throw Error("Registration requires a new problem README in changes: "+target);
        slugs.add(slug);
      }
    } else if(spec.rows!==undefined||spec.registrations!==undefined||spec.guardRows!==undefined||
        (maxRebases>0&&!Array.isArray(spec.guards)))
      throw Error("Use literal patches and explicit guards for results-index retry");
  }
  for(const c of changes) if(!c||paths.has(c.path))throw Error("Index paths may not also be whole-file changes");
  for(const d of readDependencies??[]) if(!d||paths.has(d.path))throw Error("Use an in-index guard, not a duplicate whole-file dependency");
  if(!["auto","contents","blob","ranges"].includes(indexReadMode))throw Error("indexReadMode must be auto, contents, blob or ranges");
  if(typeof refreshPortfolioCounts!=="boolean")throw Error("refreshPortfolioCounts must be boolean");
  if(!["auto","inline","staged"].includes(blobMode))throw Error("blobMode must be auto, inline or staged");
  if(indexReadMode==="blob"&&typeof indexReaderFactory!=="function")
    throw Error("Blob mode requires canonicalIndexReader from connector_index_snapshot.js");
  if(indexReadMode==="ranges"&&typeof indexReaderFactory!=="function")
    throw Error("Ranges mode requires canonicalIndexReader from connector_index_snapshot.js");
  // Reuse immutable metadata across files and retries, but never give the
  // read-only adapter to the checkpoint writer or ancestry comparison.
  // Legacy pasted snippets without the companion reader retain their old
  // Contents-only behavior; current snippets should include the reader.
  const indexClient=typeof indexReaderFactory==="function"?
    indexReaderFactory(client,{transport:indexReadMode}):client;
  revision=revision.toLowerCase();
  let base=revision, rebases=0;
  for(;;){
    const prepared=[];
    for(const spec of indexPatches){
      const f=(await indexClient.mcp__GitHub__fetch_file({repository_full_name:repository,path:spec.path,ref:base})).result;
      if(!f||typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||!hash(f.sha))
        throw Error("Incomplete UTF-8 index response: "+spec.path);
      if(rebases===0&&f.sha.toLowerCase()!==spec.expectedBlob.toLowerCase())
        throw Error("Original index blob mismatch: "+spec.path);
      let content;
      try{
        if(spec.path==="problems/README.md"){
          // Every old row must exist in the original snapshot, not be manufactured
          // by an earlier patch. Then apply the existing full-table validator.
          for(const row of spec.rows??[]) portfolioEditor(f.content,row);
          for(const g of spec.guardRows??[]) {
            if(typeof g!=="string")throw Error("Portfolio guard row must be exact text");
            portfolioEditor(f.content,{oldRow:g,newRow:g});
          }
          content=f.content;
          for(const row of spec.rows??[]) content=portfolioEditor(content,row);
          for(const registration of spec.registrations??[])
            content=insertNewProblemRow(content,registration,portfolioEditor);
          for(const g of spec.guardRows??[]) portfolioEditor(content,{oldRow:g,newRow:g});
        } else content=applyLiteralIndexPatches(f.content,spec);
      }catch(e){
        return {status:"conflict",stage:"literal-index-precondition",path:spec.path,
          requestedRevision:revision,revision:base,rebases,error:String(e)};
      }
      prepared.push({path:spec.path,expectedBlob:f.sha,content});
    }
    // Give the atomic writer the remaining descendant-rebase budget. If all
    // exact inputs are unchanged, its existing guarded retry can reuse the
    // prepared index text, immutable trees and staged blobs without fetching
    // or uploading a catalog again. Only a changed canonical index warrants
    // reconstructing literal patches at the already-checked descendant.
    const budget=maxRebases-rebases;
    // A literal row edit has no caller-supplied whole-index byte contract.
    // Let the atomic writer derive compact counters from the intended
    // scoreboard at each attempted base, including its internal CAS retries.
    const compact=prepared.some(p=>p.path==="problems/README.md"&&
      /^\*\*(?:0|[1-9][0-9]*) open research dossiers · (?:0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |\r?$)/m.test(p.content));
    const result=await checkpoint({revision:base,branch,message,
      changes:[...changes,...prepared],readDependencies,
      maxRebases:budget,onPrepared,blobMode,...(refreshPortfolioCounts&&compact?{refreshPortfolioCounts:true}:{})},client);
    const used=result.rebases??0;
    if(!Number.isInteger(used)||used<0||used>budget)
      throw Error("Invalid atomic-writer rebase accounting");
    const attempted=used>0?result.revision:base;
    if(!hash(attempted)||(used>0&&attempted.toLowerCase()===base))
      throw Error("Invalid atomic-writer rebased revision");
    rebases+=used;
    base=attempted.toLowerCase();
    const annotated={...result,requestedRevision:revision,rebases};
    if(result.rebaseBlocked)return annotated;
    if(used>0&&result.status==="conflict"&&result.stage==="blob-precondition"&&
        paths.has(result.path)&&hash(result.actualBlob)){
      const old=prepared.find(p=>p.path===result.path);
      if(result.expectedBlob===old.expectedBlob.toLowerCase()&&
          result.actualBlob.toLowerCase()!==old.expectedBlob.toLowerCase()){
        // This attempt stopped at the exact blob guard, before publication.
        // The atomic writer already proved ancestry for the consumed rebase.
        // Rebuild at that same revision; do not spend a second rebase for it.
        continue;
      }
    }
    if(rebases>=maxRebases||result.status!=="conflict"||
        !["before-write","publication"].includes(result.stage)||!hash(result.head)||
        result.head.toLowerCase()===base)return annotated;
    const next=result.head.toLowerCase();
    let comparison;
    try{comparison=(await client.mcp__GitHub__compare_commits({repo_full_name:repository,base,head:next})).result;}
    catch(e){return {...annotated,rebaseBlocked:"ancestry-unavailable",ancestryError:String(e)};}
    if(comparison.status!=="ahead"||comparison.behind_by!==0||
        !Number.isInteger(comparison.ahead_by)||comparison.ahead_by<1)
      return {...annotated,rebaseBlocked:"not-descendant"};
    base=next;rebases++;
  }
}

if (typeof module !== "undefined") module.exports = {applyLiteralIndexPatches,commitLiteralIndexCheckpoint};
