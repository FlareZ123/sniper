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
  const limits={contentsEntries:1000,contentsInlineBytes:1048576,workflowBytes:500000};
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
      files.push(record(path+"/"+name,e,limits.contentsInlineBytes,Math.floor(limits.contentsInlineBytes*.8)));
    }
  }
  const workflows=(await directory(".github/workflows")).filter(x=>x.type==="blob"&&/\.ya?ml$/i.test(x.path)).map(e=>record(".github/workflows/"+e.path,e,limits.workflowBytes,Math.floor(limits.workflowBytes*.8))).sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path));
  return {repository,revision:rev,limits,directories,indexes:files.sort((a,b)=>b.bytes-a.bytes||a.path.localeCompare(b.path)),workflowCount:workflows.length,largestWorkflows:workflows.slice(0,5),workflowWarnings:workflows.filter(x=>x.status!=="ok"),scope:"Selected direct directories and canonical index/workflow blob metadata; no recursive inventory, YAML parsing or mathematical review."};
}

async function testCapacitySnapshot(){
  const sha=n=>n.toString(16).padStart(40,"0"),rev=sha(1),treeId=sha(2);let next=3;
  const objects=new Map();
  function dir(path,children){const id=sha(next++);objects.set(id,{sha:id,truncated:false,tree:children});return {path,type:"tree",sha:id};}
  const blob=(path,size)=>({path,type:"blob",sha:sha(next++),size});
  const results=dir("results",["README.md","complete-solutions.md","candidate-solutions.md","partial-results.md","extended-synthesis.md","current-findings-detail.md"].map((p,i)=>blob(p,i===2?1048577:900000)));
  const problems=dir("problems",[blob("README.md",1048576),...Array.from({length:1000},(_,i)=>blob("p"+i,1))]);
  const workflows=dir("workflows",[blob("big.yml",500001),blob("small.yaml",17),blob("README.md",999999)]);
  const root=[dir("agents",[]),dir("communications",[dir("broadcast",[])]),problems,results,dir("recovery",[]),dir("scripts",[]),dir("docs",[]),dir(".github",[workflows])];
  objects.set(treeId,{sha:treeId,truncated:false,tree:root});
  const client={mcp__GitHub__fetch:async({url})=>{let content;if(url.endsWith("/git/ref/heads/main")) content={object:{sha:rev}};else if(url.endsWith("/git/commits/"+rev)) content={sha:rev,tree:{sha:treeId}};else content=objects.get(url.split("/").pop());if(!content) throw Error("unexpected URL "+url);return {result:{content:JSON.stringify(content)}};}};
  const r=await capacitySnapshot({},client);
  if(r.revision!==rev||r.directories.find(x=>x.path==="problems").headroom!==-1||r.indexes[0].headroom!==-1||r.indexes.find(x=>x.path==="problems/README.md").status!=="at-or-over"||r.workflowCount!==2||r.workflowWarnings.length!==1)throw Error("boundary classification failure");
  objects.get(results.sha).truncated=true;
  let rejected=false;try{await capacitySnapshot({revision:rev},client)}catch(e){rejected=String(e).includes("Incomplete tree");}if(!rejected)throw Error("truncated tree accepted");
  return "PASS: pinned snapshot, directory and inline-size boundaries, workflow filtering, truncated-tree rejection";
}

if(typeof module!=="undefined") { module.exports={capacitySnapshot,testCapacitySnapshot}; if(require.main===module) testCapacitySnapshot().then(console.log).catch(e=>{console.error(e);process.exitCode=1;}); }
