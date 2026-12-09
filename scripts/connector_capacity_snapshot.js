// Optional read-only metadata capacity snapshot. See root README. No file contents or recursive trees downloaded.
async function capacitySnapshot({revision=null}={},client=tools) {
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const valid=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const get=async path=>JSON.parse((await client.mcp__GitHub__fetch({url:api+path})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!valid(rev)) throw Error("Full commit SHA required");
  const commit=await get("/git/commits/"+rev);
  if(commit.sha!==rev||!valid(commit.tree?.sha)) throw Error("Inconsistent commit");
  const cache=new Map();
  async function tree(sha){
    if(cache.has(sha)) return cache.get(sha);
    const t=await get("/git/trees/"+sha);
    if(t.sha!==sha||t.truncated!==false||!Array.isArray(t.tree)) throw Error("Incomplete tree: "+sha);
    const names=new Set();
    for(const e of t.tree){
      if(!e||typeof e.path!=="string"||!e.path||e.path.includes("/")||e.path.includes("\0")||names.has(e.path)||!valid(e.sha)||!["tree","blob","commit"].includes(e.type)||
        (e.type==="blob"&&(!Number.isSafeInteger(e.size)||e.size<0))) throw Error("Invalid direct entry: "+sha);
      names.add(e.path);
    }
    cache.set(sha,t.tree);return t.tree;
  }
  async function directory(path){
    let sha=commit.tree.sha;
    for(const name of path==="."?[]:path.split("/")){
      const item=(await tree(sha)).find(e=>e.path===name);
      if(!item||item.type!=="tree") throw Error("Missing expected directory: "+path);
      sha=item.sha;
    }
    return tree(sha);
  }
  // Keep this independent of the 1 MiB Contents inline-text threshold.
  // Whole immutable blob reads are bounded to 4 MiB; automatic or explicit ranges to 16 MiB and 128 pages.
  const limits={contentsEntries:1000,contentsInlineBytes:1048576,canonicalBlobReadBytes:4*1024*1024,canonicalRangeReadBytes:16*1024*1024,detailShardBytes:128*1024,workflowBytes:500000};
  const directoryPaths=[".","agents","communications","communications/broadcast","problems","results","recovery","scripts","docs",".github/workflows"];
  const directories=[];
  for(const path of directoryPaths){
    const count=(await directory(path)).length;
    directories.push({path,entries:count,headroom:limits.contentsEntries-count,status:count>=1000?"at-or-over":count>=700?"approaching":"ok"});
  }
  const files=[];
  const names={"problems":["README.md"],"results":["README.md","complete-solutions.md","candidate-solutions.md","partial-results.md","extended-synthesis.md","current-findings-detail.md"]};
  function record(path,e,limit,threshold){
    return {path,blob:e.sha,bytes:e.size,headroom:limit-e.size,status:e.size>=limit?"at-or-over":e.size>=threshold?"approaching":"ok"};
  }
  for(const [path,list] of Object.entries(names)){
    const entries=await directory(path);
    for(const name of list){
      const e=entries.find(x=>x.path===name);
      if(!e||e.type!=="blob") throw Error("Missing canonical index: "+path+"/"+name);
      const r=record(path+"/"+name,e,limits.contentsInlineBytes,Math.floor(limits.contentsInlineBytes*.8));
      const hard=limits.canonicalBlobReadBytes;
      r.connectorBlobRead={limit:hard,headroom:hard-e.size,
        status:e.size>hard?"over":e.size===hard?"at-limit":e.size>=Math.floor(hard*.8)?"approaching":"ok"};
      const range=limits.canonicalRangeReadBytes;
      r.connectorRangeRead={limit:range,headroom:range-e.size,
        status:e.size>range?"over":e.size===range?"at-limit":e.size>=Math.floor(range*.8)?"approaching":"ok"};
      files.push(r);
    }
  }
  const detailShards=(await directory("results"))
    .filter(e=>e.type==="blob"&&/^catalog-details-.*\.md$/i.test(e.path))
    .map(e=>record("results/"+e.path,e,limits.detailShardBytes,Math.floor(limits.detailShardBytes*.8)))
    .sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path));
  const workflows=(await directory(".github/workflows")).filter(x=>x.type==="blob"&&/\.ya?ml$/i.test(x.path)).map(e=>record(".github/workflows/"+e.path,e,limits.workflowBytes,Math.floor(limits.workflowBytes*.8))).sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path));
  return {repository,revision:rev,limits,directories,indexes:files.sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path)),connectorBlobReadWarnings:files.filter(x=>x.connectorBlobRead.status!=="ok"),connectorRangeReadWarnings:files.filter(x=>x.connectorRangeRead.status!=="ok"),detailShards,detailShardWarnings:detailShards.filter(x=>x.status!=="ok"),workflowCount:workflows.length,largestWorkflows:workflows.slice(0,5),workflowWarnings:workflows.filter(x=>x.status!=="ok"),scope:"Selected direct directories, canonical index/detail-shard/workflow blob metadata; no recursive inventory, YAML parsing or mathematical review."};
}

async function testCapacitySnapshot(){
  const sha=n=>n.toString(16).padStart(40,"0"),rev=sha(1),treeId=sha(2);let next=3;
  const objects=new Map();
  function dir(path,children){const id=sha(next++);objects.set(id,{sha:id,truncated:false,tree:children});return {path,type:"tree",sha:id};}
  const blob=(path,size)=>({path,type:"blob",sha:sha(next++),size});
  const hard=4*1024*1024, threshold=Math.floor(hard*.8);
  const sizes=[hard+1,hard,threshold,1048577,threshold-1,900000];
  const detailNames=["catalog-details-over.md","catalog-details-limit.md","catalog-details-near.md","catalog-details-ok.md"],detailSizes=[131073,131072,104857,104856];
  const results=dir("results",[...(["README.md","complete-solutions.md","candidate-solutions.md","partial-results.md","extended-synthesis.md","current-findings-detail.md"].map((p,i)=>blob(p,sizes[i]))),...detailNames.map((p,i)=>blob(p,detailSizes[i]))]);
  const problems=dir("problems",[blob("README.md",1048576),...Array.from({length:1000},(_,i)=>blob("p"+i,1))]);
  const workflows=dir("workflows",[blob("big.yml",500001),blob("small.yaml",17),blob("README.md",999999)]);
  const root=[dir("agents",[]),dir("communications",[dir("broadcast",[])]),problems,results,dir("recovery",[]),dir("scripts",[]),dir("docs",[]),dir(".github",[workflows])];
  objects.set(treeId,{sha:treeId,truncated:false,tree:root});
  const client={mcp__GitHub__fetch:async({url})=>{let content;if(url.endsWith("/git/ref/heads/main")) content={object:{sha:rev}};else if(url.endsWith("/git/commits/"+rev)) content={sha:rev,tree:{sha:treeId}};else content=objects.get(url.split("/").pop());if(!content) throw Error("unexpected URL "+url);return {result:{content:JSON.stringify(content)}};}};
  const r=await capacitySnapshot({},client);
  if(r.revision!==rev||r.directories.find(x=>x.path==="problems").headroom!==-1||r.indexes.find(x=>x.path==="results/partial-results.md").headroom!==-1||r.indexes.find(x=>x.path==="problems/README.md").status!=="at-or-over"||r.workflowCount!==2||r.workflowWarnings.length!==1||r.detailShards.length!==4||r.detailShardWarnings.length!==3)throw Error("boundary classification failure");
  const detailState=name=>r.detailShards.find(x=>x.path==="results/"+name);
  if(r.limits.detailShardBytes!==131072||detailState("catalog-details-over.md").status!=="at-or-over"||detailState("catalog-details-over.md").headroom!==-1||detailState("catalog-details-limit.md").status!=="at-or-over"||detailState("catalog-details-limit.md").headroom!==0||detailState("catalog-details-near.md").status!=="approaching"||detailState("catalog-details-ok.md").status!=="ok")throw Error("detail-shard budget boundary classification failure");
  const hardState=name=>r.indexes.find(x=>x.path==="results/"+name).connectorBlobRead;
  if(r.limits.canonicalBlobReadBytes!==hard||
      hardState("README.md").status!=="over"||hardState("README.md").headroom!==-1||
      hardState("complete-solutions.md").status!=="at-limit"||hardState("complete-solutions.md").headroom!==0||
      hardState("candidate-solutions.md").status!=="approaching"||
      hardState("extended-synthesis.md").status!=="ok"||r.connectorBlobReadWarnings.length!==3)
    throw Error("canonical immutable reader boundary classification failure");
  const range=16*1024*1024, rangeThreshold=Math.floor(range*.8);
  const items=objects.get(results.sha).tree;
  [range+1,range,rangeThreshold,rangeThreshold-1].forEach((size,i)=>{items[i].size=size});
  const r2=await capacitySnapshot({revision:rev},client);
  const rangeState=name=>r2.indexes.find(x=>x.path==="results/"+name).connectorRangeRead;
  if(r2.limits.canonicalRangeReadBytes!==range||rangeState("README.md").status!=="over"||
     rangeState("complete-solutions.md").status!=="at-limit"||rangeState("complete-solutions.md").headroom!==0||
     rangeState("candidate-solutions.md").status!=="approaching"||rangeState("partial-results.md").status!=="ok"||
     r2.connectorRangeReadWarnings.length!==3)throw Error("canonical range reader boundary classification failure");
  objects.get(results.sha).truncated=true;
  let rejected=false;try{await capacitySnapshot({revision:rev},client)}catch(e){rejected=String(e).includes("Incomplete tree");}if(!rejected)throw Error("truncated tree accepted");
  return "PASS: pinned snapshot, directory, inline-size, 4 MiB blob, 16 MiB range-reader and 128 KiB detail-shard boundaries, workflow filtering, truncated-tree rejection";
}

if(typeof module!=="undefined") { module.exports={capacitySnapshot,testCapacitySnapshot}; if(require.main===module) testCapacitySnapshot().then(console.log).catch(e=>{console.error(e);process.exitCode=1;}); }
