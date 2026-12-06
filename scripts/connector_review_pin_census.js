// Optional read-only bulk explicit review-pin census; see docs/research-lookup.md.
// Paste both functions; for large source text pass canonicalIndexReader(tools) as the third argument.
function reviewPinRecords(source, markdown, hashSyntax="explicit") {
  if(!["explicit","adjacent-code"].includes(hashSyntax))throw Error("hashSyntax must be explicit or adjacent-code");
  const explicitPattern=/\]\(([^()\s]+)\)[ \t]*(?:[,;][ \t]*|\([ \t]*)?`?(?:at[ \t]+)?(?:(?:exact|pinned)[ \t]+)?blob[ \t]+`?([0-9a-f]{40})(?![0-9a-f])`?/gi;
  // This is a separate literal lead syntax, not an assertion that the hash is a blob pin.
  // Deliberately require a single backtick code span, a full SHA, and intervening
  // horizontal whitespace. Do not infer associations from detached or grouped hashes.
  const pattern=hashSyntax==="explicit"?explicitPattern:/\]\(([^()\s]+)\)[ \t]+\x60([0-9a-f]{40})\x60(?!\x60)/gi;
  const annotation=hashSyntax==="adjacent-code"?{hashSyntax}:{};
  const historical=/^https:\/\/github\.com\/FlareZ123\/sniper\/blob\/[0-9a-f]{40}\/problems\/[^#?]+(?:[?#].*)?$/i;
  const records=[]; let fence=null,malformed=0;
  for(const [i,line] of markdown.split(/\r\n|\n|\r/).entries()){
    const mark=line.match(/^ {0,3}(`{3,}|~{3,})/);
    if(fence){if(mark&&mark[1][0]===fence[0]&&mark[1].length>=fence.length&&!line.slice(mark[0].length).trim())fence=null;continue;}
    if(mark){fence=mark[1];continue;}
    for(const m of line.matchAll(pattern)){
      const raw=m[1],expected=m[2].toLowerCase();
      if(historical.test(raw)){records.push({line:i+1,target:raw,expected,kind:"historical",...annotation});continue;}
      if(/^(#|\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(raw))continue;
      let path;
      try{path=decodeURIComponent(raw.split("#",1)[0].split("?",1)[0]);}catch{malformed++;continue;}
      if(!path||path.startsWith("/")||path.includes("\\")||path.includes("\0")){malformed++;continue;}
      const parts=source.split("/").slice(0,-1);
      let escaped=false;
      for(const p of path.split("/")){
        if(!p||p===".")continue;
        if(p===".."){if(!parts.length){escaped=true;break;}parts.pop();}
        else parts.push(p);
      }
      if(escaped){malformed++;continue;}
      if(parts[0]==="problems"&&parts.length>1)records.push({line:i+1,target:parts.join("/"),expected,kind:"local",...annotation});
    }
  }
  return {records,malformed};
}

// Visible direct shard links, mapped to the unique canonical anchor owning each link.
// A shard may contain records belonging to multiple catalogs. Follow only the
// exact linked sections; never treat every record in the file as this source.
function reviewPinVisibleLines(markdown) {
  let fence=null;
  return markdown.split(/\r\n|\n|\r/).map(line=>{
    const mark=line.match(/^ {0,3}(?:(\x60{3,})|(~{3,}))/);
    const token=mark&&(mark[1]||mark[2]);
    if(fence){if(token&&token[0]===fence[0]&&token.length>=fence.length&&!line.slice(mark[0].length).trim())fence=null;return "";}
    if(token){fence=token;return "";}
    return line;
  });
}
function reviewPinDetailLinks(markdown) {
  const links=new Map(), owners=new Map();let owner=null;
  for(const line of reviewPinVisibleLines(markdown)){
    const anchors=[...line.matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)].map(m=>m[1]);
    for(const a of anchors)owners.set(a,(owners.get(a)||0)+1);
    if(anchors.length)owner=anchors.length===1?anchors[0]:null;
    for(const m of line.matchAll(/\]\((catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#(entry-[A-Za-z0-9._-]+)\)/g)){
      if(!owner)throw Error("Detail link has no unique canonical owner: "+m[1]+"#"+m[2]);
      if(!links.has(m[1]))links.set(m[1],new Map());
      const set=links.get(m[1]);
      if(set.has(m[2])&&set.get(m[2])!==owner)throw Error("Detail link has multiple canonical owners: "+m[1]+"#"+m[2]);
      set.set(m[2],owner);
    }
  }
  for(const [file,set] of links)for(const [anchor,owner] of set)
    if(owners.get(owner)!==1)throw Error("Ambiguous canonical owner: "+file+"#"+anchor);
  return links;
}
function reviewPinRootDetailLinks(markdown) {
  // Root records in the three legacy synthesis sections use a unique leading
  // explicit anchor or their heading backlink. A heading-owned paragraph or
  // bullet elsewhere needs a reserved, unique entry-root-owner-* anchor.
  const headings=new Map([
    ["## Current cross-problem findings","current-cross-problem-findings"],
    ["## What has been achieved","what-has-been-achieved"],
    ["## Important continuing research fronts","important-continuing-research-fronts"]
  ]);
  const links=new Map(),otherDetailLinks=[],counts=new Map(),anchorCounts=new Map();
  let section=null;
  for(const [i,line] of reviewPinVisibleLines(markdown).entries()){
    for(const a of line.matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g))anchorCounts.set(a[1],(anchorCounts.get(a[1])||0)+1);
    const leading=line.match(/^(?:- )?<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a> /);
    const explicitOwner=!!leading&&/^entry-root-owner-[A-Za-z0-9._-]+$/.test(leading[1])&&line.slice(leading[0].length).startsWith("**");
    if(/^##(?: |$)/.test(line)){
      section=headings.get(line.trim())??null;
      if(section)counts.set(section,(counts.get(section)||0)+1);
    }
    for(const m of line.matchAll(/\]\((catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#(entry-[A-Za-z0-9._-]+)\)/g)){
      const [_,file,anchor]=m;
      // A root reference to a catalog-owned section is not a root-owned
      // detail. Report it explicitly; audit via its canonical owner or shard.
      if(!anchor.startsWith("entry-root-")){
        if(!otherDetailLinks.some(x=>x.file===file&&x.anchor===anchor&&x.line===i+1))otherDetailLinks.push({file,anchor,line:i+1});
        continue;
      }
      if(!explicitOwner&&(!section||!/^[-*] /.test(line)))throw Error("Root detail link has no supported root bullet owner or explicit heading-owned record: "+file+"#"+anchor);
      if(!links.has(file))links.set(file,new Map());
      const set=links.get(file), previous=set.get(anchor);
      if(previous&&previous.canonicalLine!==i+1)throw Error("Root detail link has multiple root owners: "+file+"#"+anchor);
      set.set(anchor,{canonicalAnchor:leading?.[1]??section,canonicalLine:i+1,section:explicitOwner?null:section});
    }
  }
  for(const [file,set] of links)for(const [anchor,owner] of set){
    if(owner.section!==null&&counts.get(owner.section)!==1)throw Error("Ambiguous root section: "+file+"#"+anchor);
    if(owner.canonicalAnchor!==owner.section&&anchorCounts.get(owner.canonicalAnchor)!==1)throw Error("Ambiguous root record anchor: "+file+"#"+anchor);
  }
  return {links,otherDetailLinks};
}
function reviewPinDetailRecords(source, markdown, canonicalPath, linkedAnchors, hashSyntax="explicit") {
  const lines=markdown.split(/\r\n|\n|\r/), visible=reviewPinVisibleLines(markdown), markers=[];
  for(let i=0;i<visible.length;i++)for(const m of visible[i].matchAll(/<a (name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g))
    markers.push({anchor:m[2],marker:m[0],line:i});
  const records=[];let malformed=0;
  for(const [anchor,owner] of linkedAnchors){
    const hits=markers.filter(m=>m.anchor===anchor);
    if(hits.length!==1||visible[hits[0].line].trim()!==hits[0].marker)
      throw Error("Missing, ambiguous, or non-standalone detail anchor: "+source+"#"+anchor);
    const hit=hits[0], next=markers.find(m=>m.line>hit.line), end=next?.line??lines.length;
    const canonicalName=canonicalPath.split("/").pop();
    const rootOwner=canonicalPath==="results/README.md"&&typeof owner==="object"&&owner!==null;
    const canonicalAnchor=rootOwner?owner.canonicalAnchor:owner;
    const target=canonicalName+"#"+canonicalAnchor;
    const backlink=visible.slice(hit.line,end).some(line=>[...line.matchAll(/\]\(([^()\s]+)\)/g)].some(m=>m[1]===target));
    if(!backlink)throw Error("Missing exact canonical backlink: "+source+"#"+anchor+" -> "+target);
    const parsed=reviewPinRecords(source,lines.slice(hit.line,end).join("\n"),hashSyntax);
    malformed+=parsed.malformed;
    for(const r of parsed.records)records.push({...r,line:r.line+hit.line,detailAnchor:anchor,canonicalAnchor,
      ...(rootOwner?{canonicalLine:owner.canonicalLine}:{})});
  }
  return {records,malformed};
}

async function catalogReviewPins({source="candidate",revision=null,prefix="problems",status="attention",offset=0,limit=20,maxTreeRequests=120,includeDetails=false,maxDetailFiles=24,detailFiles=null,hashSyntax="explicit",targetOffset=0,targetLimit=null}={},client=tools,indexClient=client){
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const sources={portfolio:"problems/README.md",root:"results/README.md",complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",partial:"results/partial-results.md",extended:"results/extended-synthesis.md",current:"results/current-findings-detail.md"};
  const sha=x=>typeof x==="string"&&/^[0-9a-f]{40}$/.test(x);
  const directDetail=typeof source==="string"&&/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(source);
  if((!Object.prototype.hasOwnProperty.call(sources,source)&&!directDetail)||revision!==null&&!sha(revision))throw Error("Choose a canonical source or exact detail shard filename and optional full lowercase revision");
  if(!["explicit","adjacent-code"].includes(hashSyntax))throw Error("hashSyntax must be explicit or adjacent-code");
  if(typeof includeDetails!=="boolean"||includeDetails&&!["candidate","partial","current","root"].includes(source)||!Number.isSafeInteger(maxDetailFiles)||maxDetailFiles<1||maxDetailFiles>64)
    throw Error("includeDetails is for candidate, partial, current or root; maxDetailFiles must be 1..64");
  if(detailFiles!==null&&(!includeDetails||!Array.isArray(detailFiles)||detailFiles.length>maxDetailFiles||new Set(detailFiles).size!==detailFiles.length||detailFiles.some(n=>typeof n!=="string"||!/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(n))))throw Error("detailFiles must be a unique array of exact linked shard filenames (includeDetails required) within the detail-file budget");
  if(typeof prefix!=="string"||!/^problems(?:\/[A-Za-z0-9_.-]+)*$/.test(prefix)||prefix.split("/").some(x=>x==="."||x===".."))throw Error("Use problems or an exact problem-relative path prefix");
  if(!["attention","all","match","different","missing","notBlob","historical"].includes(status)||!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>50||!Number.isSafeInteger(maxTreeRequests)||maxTreeRequests<1||maxTreeRequests>250)throw Error("Invalid status, page or tree request budget");
  if(!Number.isSafeInteger(targetOffset)||targetOffset<0||targetLimit!==null&&(!Number.isSafeInteger(targetLimit)||targetLimit<1||targetLimit>50)||targetLimit===null&&targetOffset!==0)throw Error("targetOffset requires targetLimit 1..50; offsets must be nonnegative integers");
  if((offset>0||targetOffset>0)&&revision===null)throw Error("Pagination requires the original immutable revision");
  const get=async p=>JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!sha(rev))throw Error("Invalid resolved revision");
  const commit=await get("/git/commits/"+rev);
  if(commit.sha!==rev||!sha(commit.tree?.sha))throw Error("Inconsistent commit metadata");
  const cache=new Map();let requests=0;
  async function tree(id){
    if(cache.has(id))return cache.get(id);
    if(requests>=maxTreeRequests)throw Error("Tree request budget exhausted; use a smaller targetLimit or narrow prefix and rerun at the same revision");
    requests++;
    const pending=(async()=>{
      const t=await get("/git/trees/"+id);
      if(t.sha!==id||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete or inconsistent tree "+id);
      const entries=new Map();
      for(const e of t.tree){
        if(!e||typeof e.path!=="string"||!e.path||e.path.includes("/")||e.path.includes("\0")||[".",".."].includes(e.path)||entries.has(e.path)||!sha(e.sha)||!["tree","blob","commit"].includes(e.type))throw Error("Invalid direct tree entry "+id);
        entries.set(e.path,e);
      }
      return entries;
    })();
    cache.set(id,pending);
    try{return await pending;}catch(e){cache.delete(id);throw e;}
  }
  async function lookup(path){
    let id=commit.tree.sha;
    const parts=path.split("/");
    for(let i=0;i<parts.length;i++){
      const e=(await tree(id)).get(parts[i]);
      if(!e)return null;
      if(i===parts.length-1)return e;
      if(e.type!=="tree")return null;
      id=e.sha;
    }
    return null;
  }
  const path=directDetail?"results/"+source:sources[source];
  async function readSource(p){
    const entry=await lookup(p);
    if(entry?.type!=="blob")throw Error("Census source is not a tracked blob: "+p);
    let f;
    // If the documented immutable-reader functions were pasted together,
    // use the already resolved tracked blob directly, avoiding a second walk
    // of the commit and results trees for every canonical source.
    if(typeof gitTextBlobIdentity==="function"&&typeof client.mcp__GitHub__fetch_blob==="function"){
      if(!Number.isSafeInteger(entry.size)||entry.size<0||entry.size>4*1024*1024)
        throw Error("Source exceeds immutable text-reader byte bound: "+p);
      const content=(await client.mcp__GitHub__fetch_blob({repository_full_name:repository,blob_sha:entry.sha})).result?.content;
      const identity=gitTextBlobIdentity(content);
      if(identity.sha!==entry.sha||identity.size!==entry.size)throw Error("Census source blob identity mismatch: "+p);
      f={sha:entry.sha,content,encoding:"utf-8"};
    }else f=(await indexClient.mcp__GitHub__fetch_file({repository_full_name:repository,path:p,ref:rev})).result;
    if(!f||f.sha!==entry.sha||typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||f.content.includes("\0")||f.content.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Incomplete or inconsistent canonical/source response: "+p);
    // Compare pinned blob metadata and exact UTF-8 byte length. The optional
    // immutable index reader also hash-checks canonical source text.
    let bytes=0;
    for(const ch of f.content){const cp=ch.codePointAt(0);if(cp>=0xd800&&cp<=0xdfff)throw Error("Unpaired surrogate in source");bytes+=cp<128?1:cp<2048?2:cp<65536?3:4;}
    if(!Number.isSafeInteger(entry.size)||bytes!==entry.size)throw Error("Canonical/source byte length mismatch; use the immutable index reader for large canonical files: "+p);
    return f;
  }
  const file=await readSource(path);
  const parsed=reviewPinRecords(path,file.content,hashSyntax), detailCoverage=[], linkedDetailFiles=[];
  const primaryRecordCount=parsed.records.length;
  let otherDetailLinks=[];
  if(includeDetails){
    let links;
    if(source==="root")({links,otherDetailLinks}=reviewPinRootDetailLinks(file.content));
    else links=reviewPinDetailLinks(file.content);
    for(const [name,anchors] of links)linkedDetailFiles.push({name,linkedSections:anchors.size});
    if(detailFiles!==null)for(const name of detailFiles)if(!links.has(name))throw Error("Requested detail file is not linked from this source: "+name);
    const selectedLinks=detailFiles===null?[...links]:[...links].filter(([name])=>detailFiles.includes(name));
    if(selectedLinks.length>maxDetailFiles)throw Error("Detail-file budget exhausted; select a bounded detailFiles array or audit exact detail filenames at this revision");
    for(const [name,anchors] of selectedLinks){
      const p="results/"+name, f=await readSource(p), detail=reviewPinDetailRecords(p,f.content,path,anchors,hashSyntax);
      parsed.malformed+=detail.malformed;
      for(const r of detail.records)parsed.records.push({...r,sourcePath:p,sourceBlob:f.sha});
      detailCoverage.push({path:p,blob:f.sha,linkedSections:anchors.size,...(hashSyntax==="explicit"?{explicitReferences:detail.records.length}:{adjacentCodeReferences:detail.records.length})});
    }
  }
  const inScope=p=>p===prefix||p.startsWith(prefix+"/");
  const scoped=parsed.records.filter(r=>r.kind==="local"?inScope(r.target):prefix==="problems");
  const allTargets=[...new Set(scoped.filter(r=>r.kind==="local").map(r=>r.target))];
  let targets=allTargets, selected=scoped, targetPage=null;
  if(targetLimit!==null){
    // Page unique target paths BEFORE resolving their trees. Sort paths to
    // cluster sibling directories; keep occurrence order in the returned rows.
    allTargets.sort();
    if(targetOffset>allTargets.length)throw Error("Target offset exceeds scoped unique local target count");
    targets=allTargets.slice(targetOffset,targetOffset+targetLimit);
    const chosen=new Set(targets);
    // Historical references require no tree lookup. Include them only on
    // the first target page, so disjoint pages partition all occurrences.
    selected=scoped.filter(r=>r.kind==="local"?chosen.has(r.target):targetOffset===0);
    const historical=scoped.filter(r=>r.kind==="historical").length;
    const end=targetOffset+targets.length;
    targetPage={offset:targetOffset,limit:targetLimit,total:allTargets.length,
      nextOffset:end<allTargets.length?end:null,selectedTargets:targets.length,
      firstTarget:targets[0]??null,lastTarget:targets[targets.length-1]??null,
      scopeLocalReferences:scoped.length-historical,scopeHistoricalReferences:historical,
      includedHistoricalReferences:targetOffset===0?historical:0,
      selectedReferences:selected.length,complete:targetOffset===0&&end===allTargets.length};
  }
  const found=new Map();
  // Bounded parallel lookup; shared immutable directory requests coalesce.
  for(let i=0;i<targets.length;i+=8){
    const chunk=targets.slice(i,i+8), values=await Promise.all(chunk.map(lookup));
    chunk.forEach((p,j)=>found.set(p,values[j]));
  }
  const counts={match:0,different:0,missing:0,notBlob:0,historical:0};
  const rows=selected.map(r=>{
    const e=found.get(r.target);
    const state=r.kind==="historical"?"historical":!e?"missing":e.type!=="blob"?"notBlob":e.sha===r.expected?"match":"different";
    counts[state]++;
    return {...r,status:state,actual:e?.sha??null,actualType:e?.type??null,
      sourceUrl:`https://github.com/${repository}/blob/${rev}/${r.sourcePath??path}#L${r.line}`};
  });
  const filtered=rows.filter(r=>status==="all"||status===r.status||status==="attention"&&["different","missing","notBlob"].includes(r.status));
  if(offset>filtered.length)throw Error("Offset exceeds filtered pin count");
  return {revision:rev,source,path,sourceBlob:file.sha,prefix,status,hashSyntax,includeDetails,detailCoverage,linkedDetailFiles,detailComplete:includeDetails&&detailCoverage.length===linkedDetailFiles.length,primaryRecordCount,detailRecordCount:parsed.records.length-primaryRecordCount,...(source==="root"&&includeDetails?{otherDetailLinks}:{}),treeRequests:requests,uniqueLocalTargets:targets.length,...(targetPage?{targetPage}:{}),counts,
    historicalExcludedByPrefix:prefix==="problems"?0:parsed.records.filter(r=>r.kind==="historical").length,malformedLocalPinPathsSkipped:parsed.malformed,
    page:{offset,limit,total:filtered.length,nextOffset:offset+limit<filtered.length?offset+limit:null},rows:filtered.slice(offset,offset+limit),
    note:(hashSyntax==="explicit"?"Explicit adjacent full blob pin occurrences only. Different/missing/notBlob are revision handoffs, not mathematical verdicts. ":"Unlabeled adjacent code-span hash leads only. A match establishes literal equality to the tracked blob; a different/missing/notBlob result does not establish a stale review, because the hash may designate a commit, other object, or unrelated reference. Inspect the original context before classifying. ")+(targetPage?"Counts and row pagination refer only to this target page; scope totals and the next unique-target offset are in targetPage. Keep the revision, source, prefix, hash syntax and detail selection fixed across target pages; historical references occur only on targetOffset 0. ":"")+"Occurrences may repeat across sources. Optional one-hop detail coverage is limited to exact forward-linked sections with matching canonical backlinks; detailComplete is false when linked files were not selected or detail following was disabled. For root, detailComplete covers only root-owned entry-root-* sections; otherDetailLinks lists cross-catalog direct links for separate audit. Historical links are unverified and counted separately (whole problems scope only). No inference about detached hashes, review independence or verified solution counts."};
}

if (typeof module !== "undefined") module.exports={reviewPinRecords,reviewPinVisibleLines,reviewPinDetailLinks,reviewPinRootDetailLinks,reviewPinDetailRecords,catalogReviewPins};
