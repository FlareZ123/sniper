// Optional read-only bulk explicit review-pin census; see docs/research-lookup.md.
// Paste both functions; for large source text pass canonicalIndexReader(tools) as the third argument.
function reviewPinRecords(source, markdown) {
  const pattern=/\]\(([^()\s]+)\)[ \t]*(?:[,;][ \t]*|\([ \t]*)?`?(?:at[ \t]+)?(?:(?:exact|pinned)[ \t]+)?blob[ \t]+`?([0-9a-f]{40})(?![0-9a-f])`?/gi;
  const historical=/^https:\/\/github\.com\/FlareZ123\/sniper\/blob\/[0-9a-f]{40}\/problems\/[^#?]+(?:[?#].*)?$/i;
  const records=[]; let fence=null,malformed=0;
  for(const [i,line] of markdown.split(/\r\n|\n|\r/).entries()){
    const mark=line.match(/^ {0,3}(`{3,}|~{3,})/);
    if(fence){if(mark&&mark[1][0]===fence[0]&&mark[1].length>=fence.length&&!line.slice(mark[0].length).trim())fence=null;continue;}
    if(mark){fence=mark[1];continue;}
    for(const m of line.matchAll(pattern)){
      const raw=m[1],expected=m[2].toLowerCase();
      if(historical.test(raw)){records.push({line:i+1,target:raw,expected,kind:"historical"});continue;}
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
      if(parts[0]==="problems"&&parts.length>1)records.push({line:i+1,target:parts.join("/"),expected,kind:"local"});
    }
  }
  return {records,malformed};
}

async function catalogReviewPins({source="candidate",revision=null,prefix="problems",status="attention",offset=0,limit=20,maxTreeRequests=120}={},client=tools,indexClient=client){
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const sources={portfolio:"problems/README.md",root:"results/README.md",complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",partial:"results/partial-results.md",extended:"results/extended-synthesis.md",current:"results/current-findings-detail.md"};
  const sha=x=>typeof x==="string"&&/^[0-9a-f]{40}$/.test(x);
  if(!Object.prototype.hasOwnProperty.call(sources,source)||revision!==null&&!sha(revision))throw Error("Choose a canonical source and optional full lowercase revision");
  if(typeof prefix!=="string"||!/^problems(?:\/[A-Za-z0-9_.-]+)*$/.test(prefix)||prefix.split("/").some(x=>x==="."||x===".."))throw Error("Use problems or an exact problem-relative path prefix");
  if(!["attention","all","match","different","missing","notBlob","historical"].includes(status)||!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>50||!Number.isSafeInteger(maxTreeRequests)||maxTreeRequests<1||maxTreeRequests>250)throw Error("Invalid status, page or tree request budget");
  if(offset>0&&revision===null)throw Error("Pagination requires the original immutable revision");
  const get=async p=>JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!sha(rev))throw Error("Invalid resolved revision");
  const commit=await get("/git/commits/"+rev);
  if(commit.sha!==rev||!sha(commit.tree?.sha))throw Error("Inconsistent commit metadata");
  const cache=new Map();let requests=0;
  async function tree(id){
    if(cache.has(id))return cache.get(id);
    if(requests>=maxTreeRequests)throw Error("Tree request budget exhausted; narrow prefix and rerun at the same revision");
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
  const path=sources[source], sourceEntry=await lookup(path);
  if(sourceEntry?.type!=="blob")throw Error("Canonical source is not a tracked blob");
  const file=(await indexClient.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;
  if(!file||file.sha!==sourceEntry.sha||typeof file.content!=="string"||file.encoding!=="utf-8"||file.git_lfs_pointer||file.content.includes("\0")||file.content.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Incomplete or inconsistent canonical source response");
  // For the default connector path also reject obvious text truncation. For
  // byte-level identity and large blobs pass canonicalIndexReader as indexClient.
  let bytes=0;
  for(const ch of file.content){const cp=ch.codePointAt(0);if(cp>=0xd800&&cp<=0xdfff)throw Error("Unpaired surrogate in source");bytes+=cp<128?1:cp<2048?2:cp<65536?3:4;}
  if(!Number.isSafeInteger(sourceEntry.size)||bytes!==sourceEntry.size)throw Error("Canonical source byte length mismatch; use the immutable index reader");
  const parsed=reviewPinRecords(path,file.content);
  const inScope=p=>p===prefix||p.startsWith(prefix+"/");
  const selected=parsed.records.filter(r=>r.kind==="local"?inScope(r.target):prefix==="problems");
  const targets=[...new Set(selected.filter(r=>r.kind==="local").map(r=>r.target))];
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
      sourceUrl:`https://github.com/${repository}/blob/${rev}/${path}#L${r.line}`};
  });
  const filtered=rows.filter(r=>status==="all"||status===r.status||status==="attention"&&["different","missing","notBlob"].includes(r.status));
  if(offset>filtered.length)throw Error("Offset exceeds filtered pin count");
  return {revision:rev,source,path,sourceBlob:file.sha,prefix,status,treeRequests:requests,uniqueLocalTargets:targets.length,counts,
    historicalExcludedByPrefix:prefix==="problems"?0:parsed.records.filter(r=>r.kind==="historical").length,malformedLocalPinPathsSkipped:parsed.malformed,
    page:{offset,limit,total:filtered.length,nextOffset:offset+limit<filtered.length?offset+limit:null},rows:filtered.slice(offset,offset+limit),
    note:"Explicit adjacent full blob pins only. Historical links are unverified and counted separately (whole problems scope only). Different/missing/notBlob are revision handoffs, not mathematical verdicts. No inference about unpaired hashes, review independence or verified solution counts."};
}

if (typeof module !== "undefined") module.exports={reviewPinRecords,catalogReviewPins};
