// Read-only exact-object recovery planning for a rejected prepared checkpoint.
// Paste preparedRecoveryPlan into Code Mode; see recovery/README.md.
async function preparedRecoveryPlan({prepared, pins, revision=null, maxTreeReads=12}={},client=tools) {
  const repo="FlareZ123/sniper", api="https://api.github.com/repos/"+repo;
  const shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  if(!shaOK(prepared)||revision!==null&&!shaOK(revision))throw Error("Supply exact lowercase commit SHAs");
  if(!pins||typeof pins!=="object"||Array.isArray(pins))throw Error("Supply explicit source path-to-blob pins");
  const paths=Object.keys(pins).sort();
  if(paths.length<1||paths.length>12||!Number.isInteger(maxTreeReads)||maxTreeReads<1||maxTreeReads>64)throw Error("Require 1–12 pins and a 1–64 direct-tree read budget");
  for(const p of paths){
    const parts=p.split("/");
    if(p.length>1024||parts.length>20||parts.some(x=>!/^[A-Za-z0-9_.-]+$/.test(x)||[".","..",".git"].includes(x.toLowerCase()))||
      !shaOK(pins[p])||!(parts[0]==="problems"&&parts.length>=3&&
        (parts.length===3&&parts[2]==="README.md"||parts.length>=4&&["im-results","sims","results","workplace","resources","formal"].includes(parts[2]))||
        parts.length===3&&parts[0]==="results"&&parts[1]==="records"&&parts[2].endsWith(".md")))throw Error("Unsupported archive source path or pin: "+p);
  }
  const get=async p=>JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const commits=new Map(), trees=new Map();
  let treeReads=0;
  async function commit(id){
    if(!shaOK(id))throw Error("Invalid commit ID");
    if(!commits.has(id)){
      const c=await get("/git/commits/"+id);
      if(c.sha!==id||!shaOK(c.tree?.sha)||!Array.isArray(c.parents)||c.parents.some(p=>!shaOK(p?.sha)))throw Error("Inconsistent commit metadata: "+id);
      commits.set(id,c);
    }
    return commits.get(id);
  }
  async function tree(id,recursive=false){
    const key=id+(recursive?":recursive":"");
    if(!trees.has(key)){
      if(treeReads>=maxTreeReads)throw Error("Tree-read budget exceeded; no archive plan returned");
      treeReads++;
      const t=await get("/git/trees/"+id+(recursive?"?recursive=1":""));
      if(t.sha!==id||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete or inconsistent tree: "+id);
      const m=new Map();
      for(const e of t.tree){
        if(!e||typeof e.path!=="string"||!e.path||(!recursive&&e.path.includes("/"))||e.path.includes("\0")||e.path.split("/").some(n=>!n||[".",".."].includes(n))||m.has(e.path)||!shaOK(e.sha)||
          !(e.type==="tree"&&e.mode==="040000"||e.type==="commit"&&e.mode==="160000"||e.type==="blob"&&["100644","100755","120000"].includes(e.mode)&&Number.isSafeInteger(e.size)&&e.size>=0))throw Error("Invalid tree entry: "+id);
        m.set(e.path,e);
      }
      trees.set(key,m);
    }
    return trees.get(key);
  }
  const ordinary=e=>e?.type==="blob"&&["100644","100755"].includes(e.mode);
  const summary=e=>e?{sha:e.sha,type:e.type,mode:e.mode,...(e.type==="blob"?{bytes:e.size}:{})}:null;
  async function locate(c,p){
    let e={sha:c.tree.sha,type:"tree",mode:"040000"};
    const parts=p.split("/");
    for(let i=0;i<parts.length;i++){
      if(e.type!=="tree")return {entry:null,blocked:summary(e)};
      if(i===2&&parts[0]==="problems"&&parts.length>3){
        // Bound recursion to the selected problem subtree, never the repository root.
        const m=await tree(e.sha,true);
        for(let j=i;j<parts.length;j++){
          e=m.get(parts.slice(i,j+1).join("/"));
          if(!e)return {entry:null,blocked:null};
          if(j<parts.length-1&&e.type!=="tree")return {entry:null,blocked:summary(e)};
        }
        break;
      }
      e=(await tree(e.sha)).get(parts[i]);
      if(!e)return {entry:null,blocked:null};
    }
    return {entry:e,blocked:null};
  }
  const pc=await commit(prepared);
  if(pc.parents.length!==1)throw Error("Prepared commit must have exactly one parent");
  const parent=pc.parents[0].sha, ac=await commit(parent);
  const live=revision??(await get("/git/ref/heads/main")).object?.sha, bc=await commit(live);
  const root="recovery/prepared-checkpoints/"+prepared;
  const occupied=await locate(bc,root);
  if(occupied.entry||occupied.blocked)throw Error("Archive destination exists or an ancestor is not a directory; inspect it rather than overwrite");
  const entries=[], copies=[];
  for(const p of paths){
    const a=await locate(ac,p), b=await locate(bc,p), c=await locate(pc,p);
    if(!ordinary(c.entry)||c.entry.sha!==pins[p]||c.blocked)throw Error("Prepared ordinary-file pin mismatch: "+p);
    if(a.blocked||a.entry&&!ordinary(a.entry))throw Error("Prepared source replaces nonordinary path: "+p);
    if(a.entry?.sha===c.entry.sha)throw Error("Source content unchanged from prepared parent: "+p);
    const relation=b.entry?.sha===c.entry.sha&&ordinary(b.entry)?"already-live":b.blocked?"live-ancestor-blocked":b.entry?"live-different":"live-absent";
    const destination=relation==="already-live"?null:root+"/"+p;
    entries.push({source:p,parent:summary(a.entry),prepared:summary(c.entry),live:summary(b.entry),liveBlocked:b.blocked,relation,destination});
    if(destination)copies.push({path:destination,mode:"100644",type:"blob",sha:c.entry.sha});
  }
  const manifest={schema:"prepared-checkpoint-evidence-v1",prepared,parent,observedLive:live,entries,note:"Exact selected author evidence only; not a published checkpoint, proof review, or change of status. Archived files are inert, with original modes recorded. Reconcile against current dependencies before any canonical integration."};
  return {repository:repo,prepared,parent,revision:live,baseTree:bc.tree.sha,archiveRoot:root,treeReads,entries,copies,manifestPath:root+"/MANIFEST.json",manifestContent:JSON.stringify(manifest,null,2)+"\n",note:"Read-only plan. Publish only to a fresh checked base using the ordinary non-force atomic tree/commit procedure; verify exact delta. No lease, dossier, portfolio or result mutation authorized."};
}

async function testPreparedRecoveryPlan(){
  const id=n=>n.toString(16).padStart(40,"0"), req=(v,m)=>{if(!v)throw Error(m)};
  const d=(path,n)=>({path,sha:id(n),mode:"040000",type:"tree"}), f=(path,n,mode="100644")=>({path,sha:id(n),mode,type:"blob",size:5});
  const objects=new Map();
  for(const [n,es] of [[10,[d("problems",20)]],[11,[d("problems",21)]],[12,[d("problems",22),d("recovery",70)]],[20,[d("sample",30)]],[21,[d("sample",31)]],[22,[d("sample",32)]],[30,[d("im-results",40)]],[31,[d("im-results",41)]],[32,[d("im-results",42)]],[40,[f("old.md",100)]],[41,[f("old.md",101),f("new.lean",102,"100755"),f("gone.md",103),f("same.md",104)]],[42,[f("old.md",105),f("same.md",104)]],[70,[]]])objects.set("/git/trees/"+id(n),{sha:id(n),truncated:false,tree:es});
  for(const [n,t,p] of [[1,10,[]],[2,11,[1]],[3,12,[1]],[4,11,[1,3]]])objects.set("/git/commits/"+id(n),{sha:id(n),tree:{sha:id(t)},parents:p.map(x=>({sha:id(x)}))});
  for(const [root,child] of [[30,40],[31,41],[32,42]]){
    const parent=objects.get("/git/trees/"+id(root)), files=objects.get("/git/trees/"+id(child)).tree;
    objects.set("/git/trees/"+id(root)+"?recursive=1",{sha:id(root),truncated:false,tree:[...parent.tree,...files.map(e=>({...e,path:"im-results/"+e.path}))]});
  }
  objects.set("/git/ref/heads/main",{object:{sha:id(3)}});
  const mock={mcp__GitHub__fetch:async ({url})=>{const key=url.split("/repos/FlareZ123/sniper")[1];if(!objects.has(key))throw Error("Unexpected request "+key);return {result:{content:JSON.stringify(objects.get(key))}}}};
  const p="problems/sample/im-results/", args={prepared:id(2),pins:{[p+"old.md"]:id(101),[p+"new.lean"]:id(102),[p+"gone.md"]:id(103),[p+"same.md"]:id(104)}};
  const r=await preparedRecoveryPlan(args,mock);
  req(r.copies.length===3&&r.entries.find(e=>e.source.endsWith("same.md")).relation==="already-live","skip already present");
  req(r.entries.find(e=>e.source.endsWith("old.md")).relation==="live-different","preserve conflicting author blob inertly");
  req(r.entries.find(e=>e.source.endsWith("new.lean")).prepared.mode==="100755"&&r.copies.every(e=>e.mode==="100644"),"preserve bytes but archive nonexecutable");
  req(r.copies.every(e=>e.path.startsWith(r.archiveRoot+"/"))&&r.revision===id(3)&&r.parent===id(1),"exact pinned destination");
  req(JSON.parse(r.manifestContent).entries.length===4,"manifest complete");
  async function reject(a,re){let ok=false;try{await preparedRecoveryPlan(a,mock)}catch(e){ok=re.test(String(e))}req(ok,"expected rejection "+re)}
  await reject({...args,pins:{"agents/agent9/memory.md":id(101)}},/Unsupported/);
  await reject({...args,pins:{[p+"old.md"]:id(999)}},/pin mismatch/);
  await reject({...args,prepared:id(4)},/exactly one parent/);
  await reject({...args,maxTreeReads:1},/budget/);
  objects.get("/git/trees/"+id(30)+"?recursive=1").tree.push(f("im-results/same.md",104));
  await reject(args,/unchanged/);
  objects.get("/git/trees/"+id(30)+"?recursive=1").tree.pop();
  objects.get("/git/trees/"+id(70)).tree.push(d("prepared-checkpoints",71));objects.set("/git/trees/"+id(71),{sha:id(71),truncated:false,tree:[d(id(2),72)]});
  await reject(args,/destination exists/);
  objects.get("/git/trees/"+id(70)).tree.pop();
  objects.get("/git/trees/"+id(32)+"?recursive=1").truncated=true;
  await reject(args,/Incomplete/);
  objects.get("/git/trees/"+id(32)+"?recursive=1").truncated=false;
  // Formal certificates may be compressed binary blobs. The planner must
  // copy their exact object IDs without a text read or execution.
  const pt=objects.get("/git/trees/"+id(31)+"?recursive=1");
  pt.tree.push(d("formal",43),f("formal/full.lean.xz",106),f("formal/finite.lean.gz",107,"100755"),f("formal/link.lean",108,"120000"));
  const formal=await preparedRecoveryPlan({prepared:id(2),pins:{
    "problems/sample/formal/full.lean.xz":id(106),"problems/sample/formal/finite.lean.gz":id(107)}},mock);
  req(formal.copies.length===2&&formal.copies.every(e=>e.mode==="100644")&&
      formal.entries.find(e=>e.source.endsWith("full.lean.xz")).prepared.sha===id(106)&&
      formal.entries.find(e=>e.source.endsWith("finite.lean.gz")).prepared.mode==="100755","compressed exact formal blob copies");
  await reject({prepared:id(2),pins:{"problems/sample/formal/link.lean":id(108)}},/ordinary-file pin mismatch/);
  await reject({prepared:id(2),pins:{"problems/sample/formal/../bad.lean":id(106)}},/Unsupported/);
  return "PASS: exact source/parent/live pins, absent and divergent evidence, skip published blob, inert executable copy, no private paths, no overwrite, malformed and bounded tree rejection, compressed formal certificates and symlink rejection";
}

if(typeof module!=="undefined"){
  module.exports={preparedRecoveryPlan,testPreparedRecoveryPlan};
  if(require.main===module)testPreparedRecoveryPlan().then(console.log,e=>{console.error(e);process.exitCode=1});
}
