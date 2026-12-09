// Read-only diagnosis of a prepared research checkpoint's conflicting dependency.
// Paste checkpointConflictDelta into Code Mode; see docs/coordination.md.
async function checkpointConflictDelta({prepared,path,liveRevision=null,offset=0,limit=20,maxTreeReads=16}={},client=tools) {
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const int=(x,min,max)=>Number.isSafeInteger(x)&&x>=min&&x<=max;
  if(!shaOK(prepared)||liveRevision!==null&&!shaOK(liveRevision))throw Error("Supply full lowercase prepared and optional live commit SHAs");
  if(typeof path!=="string"||path.length>2048||!/^[A-Za-z0-9_.-]+(?:\/[A-Za-z0-9_.-]+)*$/.test(path)||
     path.split("/").length>32||path.split("/").some(x=>[".","..",".git"].includes(x.toLowerCase())))
    throw Error("Supply the exact repository-relative conflicting path");
  if(!int(offset,0,1000000)||!int(limit,1,100)||!int(maxTreeReads,1,16)||offset>0&&!liveRevision)
    throw Error("Invalid page or tree budget (1..16); pagination requires original liveRevision");
  const get=async suffix=>JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  const commits=new Map(),trees=new Map();
  let treeReads=0;
  async function commit(sha){
    if(!shaOK(sha))throw Error("Invalid commit SHA");
    if(!commits.has(sha)){
      const c=await get("/git/commits/"+sha);
      if(c.sha!==sha||!shaOK(c.tree?.sha)||!Array.isArray(c.parents)||c.parents.some(p=>!shaOK(p?.sha)))throw Error("Invalid immutable commit metadata: "+sha);
      commits.set(sha,c);
    }
    return commits.get(sha);
  }
  async function tree(sha){
    if(!shaOK(sha))throw Error("Invalid tree SHA");
    if(!trees.has(sha)){
      if(treeReads>=maxTreeReads)throw Error("Tree-read budget exceeded; narrow the conflicting path, or inspect the pinned trees in a checkout. No complete delta returned.");
      treeReads++;
      const t=await get("/git/trees/"+sha);
      if(t.sha!==sha||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete or inconsistent tree: "+sha);
      const m=new Map();
      for(const e of t.tree){
        if(!e||typeof e.path!=="string"||!e.path||e.path.includes("/")||e.path.includes("\0")||[".",".."].includes(e.path)||m.has(e.path)||
           !shaOK(e.sha)||!(e.type==="tree"&&e.mode==="040000"||e.type==="commit"&&e.mode==="160000"||
             e.type==="blob"&&["100644","100755","120000"].includes(e.mode)&&int(e.size,0,Number.MAX_SAFE_INTEGER)))
          throw Error("Invalid or duplicate direct tree entry: "+sha);
        m.set(e.path,{sha:e.sha,type:e.type,mode:e.mode,...(e.type==="blob"?{bytes:e.size}:{})});
      }
      trees.set(sha,m);
    }
    return trees.get(sha);
  }
  const isTree=e=>e?.type==="tree";
  const same=(a,b)=>a===b||!!a&&!!b&&a.sha===b.sha&&a.type===b.type&&a.mode===b.mode;
  const root=c=>({sha:c.tree.sha,type:"tree",mode:"040000"});
  async function locate(c){
    let e=root(c);
    const steps=[];
    for(const n of path.split("/")){
      e=isTree(e)?(await tree(e.sha)).get(n)??null:null;
      steps.push(e);
    }
    return {entry:e,steps};
  }
  const pc=await commit(prepared);
  if(pc.parents.length!==1)throw Error("Prepared checkpoint must have exactly one parent");
  const parent=pc.parents[0].sha, live=liveRevision??(await get("/git/ref/heads/main")).object?.sha;
  if(!shaOK(live))throw Error("Invalid live revision");
  const ac=await commit(parent),bc=await commit(live);
  const a=await locate(ac),c=await locate(pc),b=await locate(bc);
  const expected=a.entry,intended=c.entry,current=b.entry;
  // A requested narrow path may be below a replaced, removed or newly
  // introduced prepared ancestor. Never label that as a disjoint live edit.
  const replacedAncestor=a.steps.slice(0,-1).some((e,i)=>!same(e,c.steps[i])&&!(isTree(e)&&isTree(c.steps[i])));
  let total=0;
  const changes=[],counts={unchangedInPrepared:0,sameObjectAsPrepared:0,differentObjectInPrepared:0,preparedAncestorReplaced:0};
  async function walk(p,a,b,c,ancestorReplaced=false,depth=0){
    if(same(a,b))return;
    if(depth>64)throw Error("Tree nesting exceeds supported depth; narrow the path");
    if(isTree(a)&&isTree(b)){
      const am=await tree(a.sha),bm=await tree(b.sha),cm=isTree(c)?await tree(c.sha):new Map();
      const names=[...new Set([...am.keys(),...bm.keys()])].sort();
      for(const name of names)await walk(p+"/"+name,am.get(name)??null,bm.get(name)??null,cm.get(name)??null,ancestorReplaced||!isTree(c),depth+1);
      return;
    }
    const relation=ancestorReplaced?"preparedAncestorReplaced":same(a,c)?"unchangedInPrepared":same(b,c)?"sameObjectAsPrepared":"differentObjectInPrepared";
    counts[relation]++;
    if(total>=offset&&changes.length<limit){
      const kind=!a?"added":!b?"deleted":a.type!==b.type?"type-changed":a.sha===b.sha?"mode-changed":"modified";
      changes.push({path:p,kind,scope:[a,b,c].some(isTree)?"whole-subtree":"entry",preparedRelation:relation,expected:a,live:b,prepared:c});
    }
    total++;
  }
  await walk(path,expected,current,intended,replacedAncestor);
  if(offset>total)throw Error("Offset exceeds complete delta");
  return {repository,prepared,parent,liveRevision:live,path,guard:{matches:same(expected,current),expected,live:current,prepared:intended},
    treeReads,totalChanges:total,counts,page:{offset,limit,nextOffset:offset+limit<total?offset+limit:null},changes,
    note:"Exact pinned parent-to-live entry changes, with prepared object comparison; added/deleted/replaced subtrees are reported as whole objects. An unchanged-in-prepared path may still be a critical mathematical dependency. No claim that a guard can be relaxed, a checkpoint published, or a proof accepted. Inspect changes and prepare a fresh coherent checkpoint."};
}

async function testCheckpointConflictDelta(){
  const req=(x,m)=>{if(!x)throw Error(m)};
  const id=n=>n.toString(16).padStart(40,"0");
  const blob=(path,n,mode="100644")=>({path,sha:id(n),mode,type:"blob",size:9});
  const dir=(path,n)=>({path,sha:id(n),mode:"040000",type:"tree"});
  const commit=(n,t,parents=[])=>({sha:id(n),tree:{sha:id(t)},parents:parents.map(x=>({sha:id(x)}))});
  const objs=new Map(), calls=[];
  for(const [n,es] of [
    [10,[dir("problems",20)]],[11,[dir("problems",21)]],[12,[dir("problems",22)]],
    [20,[dir("sample",30)]],[21,[dir("sample",31)]],[22,[dir("sample",32)]],
    [30,[blob("same.md",100),blob("review.md",101),blob("proof.md",102),dir("nested",40),dir("removed",41),blob("mode",103),blob("collision.md",113)]],
    [31,[blob("same.md",100),blob("review.md",101),blob("proof.md",104),dir("nested",40),dir("removed",41),blob("mode",103),blob("prepared-only.md",105),blob("collision.md",114)]],
    [32,[blob("same.md",100),blob("review.md",106),blob("proof.md",104),dir("nested",42),dir("new-dir",43),blob("mode",103,"100755"),blob("collision.md",115)]],
    [40,[blob("old",107)]],[41,[blob("a",108)]],[42,[blob("old",109)]],[43,[blob("a",110)]],
    [13,[dir("problems",23)]],[23,[dir("sample",33)]],[33,[blob("nested",112)]]
  ])objs.set("/git/trees/"+id(n),{sha:id(n),truncated:false,tree:es});
  for(const c of [commit(1,10),commit(2,11,[1]),commit(3,12,[1]),commit(4,13,[1]),commit(5,11,[1,3])])objs.set("/git/commits/"+c.sha,c);
  objs.set("/git/ref/heads/main",{object:{sha:id(3)}});
  const client={mcp__GitHub__fetch:async ({url})=>{
    const p=url.split("/repos/FlareZ123/sniper")[1];calls.push(p);
    if(!objs.has(p))throw Error("Unexpected request: "+p);
    return {result:{content:JSON.stringify(objs.get(p))}};
  }};
  const args={prepared:id(2),path:"problems/sample"};
  const r=await checkpointConflictDelta(args,client);
  req(!r.guard.matches&&r.totalChanges===7,"complete live delta");
  req(r.changes.find(x=>x.path.endsWith("proof.md")).preparedRelation==="sameObjectAsPrepared","matching prepared blob");
  req(r.changes.find(x=>x.path.endsWith("collision.md")).preparedRelation==="differentObjectInPrepared","different prepared and live blobs");
  req(r.changes.find(x=>x.path.endsWith("review.md")).preparedRelation==="unchangedInPrepared","live-only review");
  req(r.changes.find(x=>x.path.endsWith("/mode")).kind==="mode-changed","mode-only delta");
  req(r.changes.find(x=>x.path.endsWith("new-dir")).scope==="whole-subtree","added tree collapsed");
  req(r.changes.find(x=>x.path.endsWith("removed")).kind==="deleted","deleted tree");
  req(!calls.includes("/git/trees/"+id(41))&&!calls.includes("/git/trees/"+id(43)),"one-sided trees not traversed");
  const p1=await checkpointConflictDelta({...args,limit:2},client),p2=await checkpointConflictDelta({...args,limit:2,offset:p1.page.nextOffset,liveRevision:p1.liveRevision},client);
  req(p1.totalChanges===7&&p2.changes[0].path===r.changes[2].path,"stable pinned pagination");
  const file=await checkpointConflictDelta({...args,path:"problems/sample/review.md"},client);
  req(file.totalChanges===1&&file.guard.expected.sha===id(101)&&file.guard.live.sha===id(106),"file guard");
  const unchanged=await checkpointConflictDelta({...args,path:"problems/sample/same.md"},client);
  req(unchanged.guard.matches&&unchanged.totalChanges===0,"unchanged path");
  const missing=await checkpointConflictDelta({...args,path:"problems/sample/absent.md"},client);
  req(missing.guard.matches&&missing.guard.expected===null&&missing.totalChanges===0,"absent path");
  const ancestor=await checkpointConflictDelta({...args,prepared:id(4)},client);
  req(ancestor.changes.find(x=>x.path.endsWith("nested/old")).preparedRelation==="preparedAncestorReplaced","prepared type replacement");
  const both=await checkpointConflictDelta({...args,prepared:id(4),path:"problems/sample/nested"},client);
  req(both.totalChanges===1&&both.changes[0].preparedRelation==="preparedAncestorReplaced","scope replacement");
  const narrow=await checkpointConflictDelta({...args,prepared:id(4),path:"problems/sample/nested/old"},client);
  req(narrow.totalChanges===1&&narrow.changes[0].preparedRelation==="preparedAncestorReplaced","narrow replaced ancestor");
  for(const [bad,match] of [
    [{...args,offset:1},/pagination/],[{...args,maxTreeReads:1},/budget/],
    [{...args,prepared:id(5)},/exactly one parent/],[{...args,path:"../x"},/exact repository/]
  ]){
    let fail=false;try{await checkpointConflictDelta(bad,client)}catch(e){fail=match.test(String(e))}req(fail,"expected rejection "+match);
  }
  const t=objs.get("/git/trees/"+id(32));t.truncated=true;
  let failed=false;try{await checkpointConflictDelta(args,client)}catch(e){failed=/Incomplete/.test(String(e))}req(failed,"truncation rejection");
  t.truncated=false;t.tree.push(t.tree[0]);failed=false;
  try{await checkpointConflictDelta(args,client)}catch(e){failed=/duplicate/.test(String(e))}req(failed,"duplicate tree entry rejection");
  return "PASS: three-way pinned tree delta, disjoint/overlapping changes, exact prepared matches, nested and mode changes, collapsed trees, file/absence guards, pinned pagination, replacement ancestors, bounded and malformed input rejection";
}

if(typeof module!=="undefined"){
  module.exports={checkpointConflictDelta,testCheckpointConflictDelta};
  if(require.main===module)testCheckpointConflictDelta().then(console.log,e=>{console.error(e);process.exitCode=1});
}
