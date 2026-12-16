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
  const limits={contentsEntries:1000,contentsInlineBytes:1048576,canonicalBlobReadBytes:4*1024*1024,canonicalRangeReadBytes:16*1024*1024,detailShardBytes:128*1024,workflowBytes:500000,resultRecordBytes:64*1024,resultRecordCorpusBytes:64*1024*1024};
  const directoryPaths=[".","agents","communications","communications/broadcast","problems","results","recovery","scripts","docs",".github/workflows"];
  const resultEntries=await directory("results");
  const recordsEntry=resultEntries.find(e=>e.path==="records");
  if(recordsEntry&&recordsEntry.type!=="tree")throw Error("results/records is not a direct Git tree");
  const layout=recordsEntry?"result-records":"historical-catalog";
  if(recordsEntry)directoryPaths.push("results/records");
  const directories=[];
  for(const path of directoryPaths){
    const count=(await directory(path)).length;
    directories.push({path,entries:count,headroom:limits.contentsEntries-count,status:count>=1000?"at-or-over":count>=700?"approaching":"ok"});
  }
  const files=[];
  const names={"problems":["README.md"],"results":recordsEntry?["README.md"]:["README.md","complete-solutions.md","candidate-solutions.md","partial-results.md","extended-synthesis.md","current-findings-detail.md"]};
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
  // Match the metadata limits of result_record_lookup.py without fetching or
  // interpreting record bodies. Bounded examples, never a solution count.
  let resultRecords=null;
  if(recordsEntry){
    const entries=await directory("results/records"),eligible=[],invalid=[];
    for(const e of entries){
      if(e.type==="blob"&&["100644","100755"].includes(e.mode)&&/^[a-z0-9][a-z0-9-]*\.md$/.test(e.path))
        eligible.push(record("results/records/"+e.path,e,limits.resultRecordBytes,Math.floor(limits.resultRecordBytes*.8)));
      else invalid.push({path:"results/records/"+e.path,type:e.type,mode:e.mode??null});
    }
    eligible.sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path));
    const oversize=eligible.filter(e=>e.bytes>limits.resultRecordBytes);
    const total=eligible.filter(e=>e.bytes<=limits.resultRecordBytes).reduce((a,e)=>a+e.bytes,0);
    if(!Number.isSafeInteger(total))throw Error("Record corpus byte sum exceeds safe integer bound");
    const cap=limits.resultRecordCorpusBytes;
    resultRecords={tree:recordsEntry.sha,directEntries:entries.length,ordinaryRecordFiles:eligible.length,
      nonRecordEntries:invalid.length,nonRecordExamples:invalid.slice(0,5),
      oversizedRecordCount:oversize.length,oversizedRecordExamples:oversize.slice(0,5),
      largestRecords:eligible.slice(0,5),lookupCorpus:{bytes:total,limit:cap,headroom:cap-total,
        status:total>cap?"over":total===cap?"at-limit":total>=Math.floor(cap*.8)?"approaching":"ok"}};
  }
  const detailShards=resultEntries
    .filter(e=>e.type==="blob"&&/^catalog-details-.*\.md$/i.test(e.path))
    .map(e=>record("results/"+e.path,e,limits.detailShardBytes,Math.floor(limits.detailShardBytes*.8)))
    .sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path));
  const workflows=(await directory(".github/workflows")).filter(x=>x.type==="blob"&&/\.ya?ml$/i.test(x.path)).map(e=>record(".github/workflows/"+e.path,e,limits.workflowBytes,Math.floor(limits.workflowBytes*.8))).sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path));
  return {repository,revision:rev,layout,limits,directories,resultRecords,indexes:files.sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path)),connectorBlobReadWarnings:files.filter(x=>x.connectorBlobRead.status!=="ok"),connectorRangeReadWarnings:files.filter(x=>x.connectorRangeRead.status!=="ok"),detailShards,detailShardWarnings:detailShards.filter(x=>x.status!=="ok"),workflowCount:workflows.length,largestWorkflows:workflows.slice(0,5),workflowWarnings:workflows.filter(x=>x.status!=="ok"),scope:"Selected direct directories, canonical index, result-record, detail-shard and workflow blob metadata; no recursive inventory, record-body parsing, YAML parsing or mathematical review."};
}

async function testCapacitySnapshot(){
  const sha=n=>n.toString(16).padStart(40,"0"),rev=sha(1),treeId=sha(2);let next=3;
  const objects=new Map();
  function dir(path,children){const id=sha(next++);objects.set(id,{sha:id,truncated:false,tree:children});return {path,type:"tree",sha:id};}
  const blob=(path,size)=>({path,type:"blob",mode:"100644",sha:sha(next++),size});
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
  // Current layout: retired catalogs need not exist, direct record tree is
  // complete beyond the Contents cap, and oversized/non-record entries are explicit.
  const recdir=dir("records",[
    ...Array.from({length:1001},(_,i)=>blob("p"+i+".md",1024)),
    blob("at-limit.md",65536),blob("too-large.md",65537),blob("README.md",1),
    {...blob("symlink.md",15),mode:"120000"},dir("nested",[])
  ]);
  objects.get(results.sha).tree=[blob("README.md",300),recdir];
  const modern=await capacitySnapshot({revision:rev},client), rr=modern.resultRecords;
  if(modern.layout!=="result-records"||modern.indexes.length!==2||modern.detailShards.length!==0||
     modern.directories.find(x=>x.path==="results/records").headroom!==-6||
     rr.directEntries!==1006||rr.ordinaryRecordFiles!==1003||rr.nonRecordEntries!==3||
     rr.oversizedRecordCount!==1||rr.oversizedRecordExamples[0].path!=="results/records/too-large.md"||
     rr.lookupCorpus.bytes!==1001*1024+65536||rr.largestRecords.length!==5)
    throw Error("modern record layout/Contents boundary failure");
  const many=objects.get(recdir.sha).tree;
  for(const item of many)if(/^p[0-9]+\.md$/.test(item.path))item.size=65536;
  many.push(...Array.from({length:23},(_,i)=>blob("extra"+i+".md",65536)));
  const over=await capacitySnapshot({revision:rev},client);
  if(over.resultRecords.lookupCorpus.status!=="over"||over.resultRecords.lookupCorpus.headroom!==-65536)
    throw Error("modern record lookup corpus limit failure");
  objects.get(recdir.sha).truncated=true;
  let incompleteRecords=false;try{await capacitySnapshot({revision:rev},client)}catch(e){incompleteRecords=String(e).includes("Incomplete tree");}
  if(!incompleteRecords)throw Error("truncated direct record tree accepted");
  objects.get(recdir.sha).truncated=false;
  objects.get(results.sha).tree=[blob("README.md",300),blob("records",1)];
  let wrongType=false;try{await capacitySnapshot({revision:rev},client)}catch(e){wrongType=String(e).includes("not a direct Git tree");}
  if(!wrongType)throw Error("non-tree record directory accepted");
  objects.get(results.sha).truncated=true;
  let rejected=false;try{await capacitySnapshot({revision:rev},client)}catch(e){rejected=String(e).includes("Incomplete tree");}if(!rejected)throw Error("truncated tree accepted");
  return "PASS: pinned modern and historical snapshots, direct >1000-record tree, record/64 MiB lookup bounds, inline-size, 4 MiB blob, 16 MiB range-reader and 128 KiB historical detail-shard boundaries, workflow filtering, truncated-tree rejection";
}

if(typeof module!=="undefined") { module.exports={capacitySnapshot,testCapacitySnapshot}; if(require.main===module) testCapacitySnapshot().then(console.log).catch(e=>{console.error(e);process.exitCode=1;}); }
