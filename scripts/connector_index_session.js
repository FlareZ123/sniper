// Read-only revision-pinned index session and exact catalog anchor backlink locator.
// Paste with connector_index_snapshot.js; see docs/research-lookup.md.
// No new generated index, mathematical classification, research gate or writes.

function canonicalIndexSessionPaths() {
  return {
    portfolio:"problems/README.md",root:"results/README.md",
    complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",
    partial:"results/partial-results.md",extended:"results/extended-synthesis.md",
    current:"results/current-findings-detail.md"
  };
}

async function openCanonicalIndexSession({revision=null,cacheBytes=8*1024*1024,transport="auto"}={},client=tools,
  readerFactory=typeof canonicalIndexReader==="function"?canonicalIndexReader:null) {
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const sha=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  if(revision!==null&&!sha(revision))throw Error("Session revision must be a full lowercase commit SHA");
  if(!Number.isSafeInteger(cacheBytes)||cacheBytes<0||cacheBytes>16*1024*1024)throw Error("cacheBytes must be 0..16 MiB");
  if(!["auto","blob","contents","ranges"].includes(transport)||typeof readerFactory!=="function")
    throw Error("Include canonicalIndexReader from connector_index_snapshot.js and a valid transport");
  const rev=revision??JSON.parse((await client.mcp__GitHub__fetch({url:api+"/git/ref/heads/main"})).result.content).object?.sha;
  if(!sha(rev))throw Error("Invalid resolved session revision");
  const reader=readerFactory(client,{transport}), paths=new Set(Object.values(canonicalIndexSessionPaths()));
  const cache=new Map(), pending=new Map();
  let bytes=0, hits=0, misses=0, coalesced=0, evictions=0, bypasses=0;
  // Budget measures UTF-8 bytes retained in the cache, not actual V8 heap usage.
  function byteLength(s) {
    let n=0;
    for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4;}
    return n;
  }
  // Result schema is flat. Copy its metadata on each return so a locator
  // cannot mutate the cached record; JS strings are immutable.
  const copy=r=>({...r,result:{...r.result}});
  const sessionClient={
    mcp__GitHub__fetch:args=>reader.mcp__GitHub__fetch(args),
    mcp__GitHub__fetch_commit:args=>reader.mcp__GitHub__fetch_commit(args),
    async mcp__GitHub__fetch_file(args) {
      if(args.repository_full_name!==repository||!paths.has(args.path)){
        bypasses++;return reader.mcp__GitHub__fetch_file(args);
      }
      if(args.ref!==rev)throw Error("Canonical session requires its exact pinned revision; do not mix snapshots");
      if((args.encoding!=null&&args.encoding!=="utf-8")||args.start_line!=null||args.end_line!=null){
        bypasses++;return reader.mcp__GitHub__fetch_file(args);
      }
      const key=args.path;
      if(cache.has(key)){
        hits++;
        const entry=cache.get(key);cache.delete(key);cache.set(key,entry);
        return copy(entry.response);
      }
      if(pending.has(key)){coalesced++;return copy(await pending.get(key));}
      misses++;
      const task=(async()=>{
        // The companion reader verifies full canonical UTF-8 text against its
        // Git blob identity before returning; do not bypass it or cache errors.
        const response=await reader.mcp__GitHub__fetch_file(args);
        const f=response.result;
        if(!f||typeof f.content!=="string"||f.encoding!=="utf-8"||!sha(f.sha)||f.git_lfs_pointer)
          throw Error("Incomplete canonical reader response: "+key);
        const stable=copy(response), size=byteLength(f.content);
        if(cacheBytes>0&&size<=cacheBytes){
          while(bytes+size>cacheBytes&&cache.size){
            const oldKey=cache.keys().next().value, old=cache.get(oldKey);
            cache.delete(oldKey);bytes-=old.size;evictions++;
          }
          cache.set(key,{size,response:stable});bytes+=size;
        }
        return stable;
      })();
      pending.set(key,task);
      try{return copy(await task);}
      finally{if(pending.get(key)===task)pending.delete(key);}
    }
  };
  return {revision:rev,client:sessionClient,stats:()=>({revision:rev,transport,cacheBudgetBytes:cacheBytes,
    cachedBytes:bytes,cachedEntries:cache.size,inFlight:pending.size,hits,misses,coalesced,evictions,bypasses})};
}

async function catalogBacklinks({catalog,anchor,source="all",revision=null,offset=0,limit=20}={},session=null) {
  const repository="FlareZ123/sniper", paths=canonicalIndexSessionPaths();
  const sha=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const own=(o,k)=>Object.prototype.hasOwnProperty.call(o,k);
  if(!["complete","candidate","partial","extended","current"].includes(catalog)||
     typeof anchor!=="string"||!/^entry-[A-Za-z0-9._-]+$/.test(anchor))
    throw Error("Choose a detailed catalog and exact entry-* anchor");
  if(source!=="all"&&!own(paths,source))throw Error("Choose all, portfolio, root, complete, candidate, partial, extended or current");
  if(revision!==null&&!sha(revision))throw Error("Use a full immutable commit SHA");
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>40)
    throw Error("Use offset >= 0 and limit 1..40 matching lines");
  if(offset>0&&revision===null&&session===null)throw Error("Later pages require the discovery revision or original session");
  const s=session??await openCanonicalIndexSession({revision});
  if(!sha(s.revision)||!s.client||typeof s.client.mcp__GitHub__fetch_file!=="function"||
    (revision!==null&&revision!==s.revision))throw Error("Invalid or mismatched canonical session revision");
  const rev=s.revision,target=paths[catalog],selected=source==="all"?Object.keys(paths):[source];
  const rows=[], coverage=[], definitions=[];
  let malformed=0;
  function localTarget(from,raw){
    if(/^(\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(raw))return null;
    const i=raw.indexOf("#");
    if(i<0)return null;
    const fragment=decodeURIComponent(raw.slice(i+1));
    if(fragment!==anchor)return null;
    const relative=decodeURIComponent(raw.slice(0,i).split("?",1)[0]);
    if(!relative)return from;
    if(relative.includes("\\")||relative.startsWith("/"))return null;
    const parts=from.split("/").slice(0,-1);
    for(const p of relative.split("/")){
      if(!p||p===".")continue;
      if(p===".."){if(!parts.length)return null;parts.pop();}
      else parts.push(p);
    }
    return parts.join("/");
  }
  for(const key of selected){
    const path=paths[key], f=(await s.client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;
    if(!f||typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||!sha(f.sha))
      throw Error("Incomplete canonical document: "+path);
    let fence=null, matchedLines=0, occurrences=0;
    for(const [i,line] of f.content.split(/\r\n|\n|\r/).entries()){
      const marker=line.match(/^ {0,3}(`{3,}|~{3,})/);
      if(fence){if(marker&&marker[1][0]===fence[0]&&marker[1].length>=fence.length&&!line.slice(marker[0].length).trim())fence=null;continue;}
      if(marker){fence=marker[1];continue;}
      if(path===target){
        for(const m of line.matchAll(/<a (name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g))
          if(m[2]===anchor)definitions.push({line:i+1,attribute:m[1]});
      }
      let first=-1,count=0;
      for(const m of line.matchAll(/\]\(([^()\s]+)\)/g)){
        let resolved;
        try{resolved=localTarget(path,m[1]);}catch(e){malformed++;continue;}
        if(resolved!==target)continue;
        if(first<0)first=m.index;
        count++;
      }
      if(!count)continue;
      matchedLines++;occurrences+=count;
      const cp=Array.from(line),start=Math.max(0,Array.from(line.slice(0,first)).length-100),end=Math.min(cp.length,start+240);
      rows.push({source:key,path,blob:f.sha,line:i+1,occurrences:count,
        preview:(start?"…":"")+cp.slice(start,end).join("")+(end<cp.length?"…":""),
        url:`https://github.com/${repository}/blob/${rev}/${path}#L${i+1}`});
    }
    coverage.push({source:key,path,blob:f.sha,matchedLines,occurrences});
  }
  if(offset>rows.length)throw Error("Offset exceeds matching line count at this revision");
  return {revision:rev,target:{catalog,path:target,anchor,definitionCoverage:selected.includes(catalog),
      definitionCount:selected.includes(catalog)?definitions.length:null,
      definitions:definitions.slice(0,20)},source,coverage,
    totals:{matchedLines:rows.length,occurrences:coverage.reduce((n,x)=>n+x.occurrences,0),malformedPercentEncodingSkipped:malformed},
    page:{offset,limit,total:rows.length,nextOffset:offset+limit<rows.length?offset+limit:null},matches:rows.slice(offset,offset+limit),
    note:"Exact simple relative Markdown links to the requested catalog anchor, including same-document fragments, in selected visible canonical documents. External URLs, complex/reference links, local dossiers, unlinked mentions and fenced examples are outside scope. Counts are navigation records, not proofs, reviews or distinct solutions. No match is not evidence that no other references exist."};
}

if (typeof module !== "undefined") module.exports={canonicalIndexSessionPaths,openCanonicalIndexSession,catalogBacklinks};
