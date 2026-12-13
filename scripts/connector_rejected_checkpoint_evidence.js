// Read-only bounded discovery of recoverable evidence after rejected checkpoints.
// Paste the first function into Code Mode. Use preparedRecoveryPlan separately
// for selected exact pins. Offline: node scripts/connector_rejected_checkpoint_evidence.js.
async function discoverRejectedCheckpointEvidence({revision=null,limit=3,page=1,maxCalls=18,maxPins=12}={},client=tools){
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const sha=x=>typeof x==="string"&&/^[0-9a-f]{40}$/.test(x);
  const integer=(x,a,b)=>Number.isSafeInteger(x)&&x>=a&&x<=b;
  if(revision!==null&&!sha(revision)||!integer(limit,1,8)||!integer(page,1,100)||!integer(maxCalls,8,20)||!integer(maxPins,1,12))
    throw Error("Use optional exact revision, 1..8 runs, page 1..100, 8..20 calls, 1..12 pins per run");
  let calls=0;
  async function counted(f){
    if(calls>=maxCalls)throw Error("API call budget exhausted; no complete report for this run");
    calls++;
    return f();
  }
  const get=path=>counted(async()=>JSON.parse((await client.mcp__GitHub__fetch({url:api+path})).result.content));
  const compare=(base,head)=>counted(async()=>(await client.mcp__GitHub__compare_commits({repo_full_name:repository,base,head})).result);
  const live=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!sha(live))throw Error("Invalid live revision");
  const safeParts=path=>typeof path==="string"&&path.length<=1024&&path.split("/").length<=20&&
    path.split("/").every(x=>/^[A-Za-z0-9_.-]+$/.test(x)&&![".","..",".git"].includes(x.toLowerCase()));
  function parseTree(t,recursive,expected=null){
    if(!sha(t.sha)||expected!==null&&t.sha!==expected||t.truncated!==false||!Array.isArray(t.tree))
      throw Error("Incomplete or inconsistent tree");
    const m=new Map();
    for(const e of t.tree){
      if(!e||typeof e.path!=="string"||!e.path||e.path.includes("\0")||(!recursive&&e.path.includes("/"))||
        e.path.split("/").some(n=>!n||n==="."||n==="..")||m.has(e.path)||!sha(e.sha)||
        !(e.type==="tree"&&e.mode==="040000"||e.type==="commit"&&e.mode==="160000"||
          e.type==="blob"&&["100644","100755","120000"].includes(e.mode)&&integer(e.size,0,Number.MAX_SAFE_INTEGER)))
        throw Error("Invalid direct or recursive tree entry");
      m.set(e.path,e);
    }
    return m;
  }
  const cache=new Map(), ordinary=e=>e?.type==="blob"&&["100644","100755"].includes(e.mode);
  async function treeBySha(id,recursive){
    const key=id+(recursive?":r":":d");
    if(!cache.has(key))cache.set(key,parseTree(await get("/git/trees/"+id+(recursive?"?recursive=1":"")),recursive,id));
    return cache.get(key);
  }
  const recovery=parseTree(await get("/git/trees/"+live+":recovery"),false);
  const archiveEntry=recovery.get("prepared-checkpoints");
  if(archiveEntry&&archiveEntry.type!=="tree")throw Error("Recovery archive root is not a tree");
  const archives=archiveEntry?await treeBySha(archiveEntry.sha,false):new Map();
  // The repository-wide runs endpoint is supported by the connector. The
  // workflow-specific runs endpoint is not. Non-checkpoint failures are skipped.
  const data=await get("/actions/runs?status=failure&per_page="+limit+"&page="+page);
  if(!Array.isArray(data.workflow_runs)||data.workflow_runs.length>limit)throw Error("Unexpected bounded workflow-run page");
  let liveProblems=null;
  const seen=new Set(), reports=[];
  for(const run of data.workflow_runs){
    const info={runId:run.id,createdAt:run.created_at};
    if(run.path!==".github/workflows/publish-research-checkpoint.yml"){
      reports.push({...info,status:"other-workflow"});continue;
    }
    const title=run.display_title??run.name;
    const match=typeof title==="string"&&/^Research checkpoint (agent[1-9][0-9]*) ([0-9a-f]{40})$/.exec(title);
    if(!match||!integer(run.id,1,Number.MAX_SAFE_INTEGER)||run.event!=="workflow_dispatch"||run.conclusion!=="failure"){
      reports.push({...info,status:"unrecognized-run-metadata"});continue;
    }
    const [,agent,prepared]=match;
    Object.assign(info,{agent,prepared});
    if(seen.has(prepared)){reports.push({...info,status:"duplicate-prepared-in-page"});continue;}
    seen.add(prepared);
    if(archives.has(prepared)){
      reports.push({...info,status:"packet-exists",manifest:"recovery/prepared-checkpoints/"+prepared+"/MANIFEST.json",
        note:"An existing packet may contain only selected objects; no completeness conclusion."});continue;
    }
    try{
      const pc=await get("/git/commits/"+prepared), n=agent.slice(5);
      if(pc.sha!==prepared||!sha(pc.tree?.sha)||!Array.isArray(pc.parents)||pc.parents.length!==1||
         !sha(pc.parents[0]?.sha)||typeof pc.message!=="string"||!new RegExp("^Agent ?"+n+":").test(pc.message))
        throw Error("Unrecognized prepared commit identity or parent");
      const parent=pc.parents[0].sha, d=await compare(parent,prepared);
      if(d.status!=="ahead"||d.ahead_by!==1||d.behind_by!==0||d.too_large||
        !Array.isArray(d.files)||d.files.length>=300||new Set(d.files.map(x=>x.filename)).size!==d.files.length)
        throw Error("Prepared comparison incomplete or inconsistent");
      const eligible=d.files.filter(x=>["added","modified"].includes(x.status)&&!x.previous_filename&&safeParts(x.filename)&&
        /^problems\/[^/]+\/(?:im-results|results|sims|workplace)\/.+/.test(x.filename));
      if(!eligible.length){reports.push({...info,parent,status:"no-eligible-changed-paths",comparisonFiles:d.files.length});continue;}
      if(liveProblems===null)liveProblems=parseTree(await get("/git/trees/"+live+":problems"),false);
      const groups=new Map();
      for(const f of eligible){
        const slug=f.filename.split("/")[1];
        if(!groups.has(slug))groups.set(slug,[]);
        groups.get(slug).push(f);
      }
      const candidates=[],skip={identicalAtPath:0,identicalElsewhereInDossier:0,nonordinary:0};
      for(const [slug,files] of groups){
        const pTree=parseTree(await get("/git/trees/"+prepared+":problems/"+slug+"?recursive=1"),true);
        const liveDir=liveProblems.get(slug);
        if(liveDir&&liveDir.type!=="tree")throw Error("Live dossier path is not a tree: "+slug);
        const lTree=liveDir?await treeBySha(liveDir.sha,true):new Map();
        const allLive=new Set([...lTree.values()].filter(ordinary).map(e=>e.sha));
        for(const f of files){
          const rel=f.filename.split("/").slice(2).join("/"), p=pTree.get(rel),l=lTree.get(rel);
          if(!p)throw Error("Changed path absent from prepared tree: "+f.filename);
          if(!ordinary(p)){skip.nonordinary++;continue;}
          if(ordinary(l)&&l.sha===p.sha){skip.identicalAtPath++;continue;}
          if(allLive.has(p.sha)){skip.identicalElsewhereInDossier++;continue;}
          candidates.push({path:f.filename,blob:p.sha,mode:p.mode,bytes:p.size,
            relation:l?"live-different":"live-absent",live:l?{sha:l.sha,type:l.type,mode:l.mode}:null});
        }
      }
      const selected=candidates.slice(0,maxPins);
      reports.push({...info,parent,status:"checked",comparisonFiles:d.files.length,eligiblePaths:eligible.length,
        skip,candidateCount:candidates.length,omittedCandidates:candidates.length-selected.length,candidates:selected,
        suggestedPlannerArgs:{prepared,revision:live,pins:Object.fromEntries(selected.map(x=>[x.path,x.blob]))}});
    }catch(error){reports.push({...info,status:"incomplete",error:String(error)});}
    if(calls>=maxCalls)break;
  }
  return {repository,revision:live,page,runLimit:limit,listedRuns:data.workflow_runs.length,reportedRuns:reports.length,
    calls,maxCalls,reports,note:"Bounded read-only failure metadata and exact prepared/live tree comparison. Run listing can change between pages. Not a complete loss census or a proof verdict. Existing packets may be partial; live-different may be a newer revision. Only selected ordinary problem-local proof/workplace/sim files are eligible; no statuses, dossier README, agent state, resources or messages. Inspect candidates and pass nonempty exact pins to preparedRecoveryPlan against a fresh revision before publication."};
}

async function testRejectedCheckpointEvidence(){
  const req=(x,m)=>{if(!x)throw Error(m)};
  const id=n=>n.toString(16).padStart(40,"0"), api="https://api.github.com/repos/FlareZ123/sniper";
  const f=(path,n,mode="100644")=>({path,sha:id(n),mode,type:"blob",size:5});
  const d=(path,n)=>({path,sha:id(n),mode:"040000",type:"tree"});
  const tr=(n,tree,extra={})=>({sha:id(n),truncated:false,tree,...extra});
  const run=(n,p,agent=8)=>({id:n,created_at:"2026-12-12T00:00:00Z",display_title:"Research checkpoint agent"+agent+" "+id(p),event:"workflow_dispatch",conclusion:"failure",path:".github/workflows/publish-research-checkpoint.yml"});
  const p=id(2), base=id(1), live=id(3);
  const routes=new Map([
    ["/git/ref/heads/main",{object:{sha:live}}],
    ["/git/trees/"+live+":recovery",tr(10,[d("prepared-checkpoints",11)])],
    ["/git/trees/"+id(11),tr(11,[d(id(4),12)])],
    ["/git/trees/"+live+":problems",tr(20,[d("sample",21)])],
    ["/git/trees/"+id(21)+"?recursive=1",tr(21,[f("im-results/revised.md",102),f("sims/same.py",103),f("workplace/renamed.txt",104)])],
    ["/git/commits/"+p,{sha:p,tree:{sha:id(30)},parents:[{sha:base}],message:"Agent 8: proof"}],
    ["/git/trees/"+p+":problems/sample?recursive=1",tr(31,[f("im-results/new.md",100),f("im-results/revised.md",101),f("sims/same.py",103),f("sims/moved.txt",104),f("sims/link",105,"120000")])]
  ]);
  let runs=[run(10,2),run(11,4),run(12,2),{...run(13,9),path:".github/workflows/lean-replay.yml"}];
  const filenames=["im-results/new.md","im-results/revised.md","sims/same.py","sims/moved.txt","sims/link"];
  let comparison={status:"ahead",ahead_by:1,behind_by:0,too_large:false,files:[...filenames.map((s,i)=>({filename:"problems/sample/"+s,status:i===1?"modified":"added"})),
    {filename:"problems/sample/README.md",status:"modified"},{filename:"agents/agent8/memory.md",status:"modified"},
    {filename:"problems/sample/sims/renamed.py",status:"renamed",previous_filename:"problems/sample/sims/old.py"}]};
  const client={mcp__GitHub__fetch:async({url})=>{
    const s=url.slice(api.length), obj=s.startsWith("/actions/runs?")?{workflow_runs:runs}:routes.get(s);
    if(!obj)throw Error("missing "+s);
    return {result:{content:JSON.stringify(obj)}};
  },mcp__GitHub__compare_commits:async({base:b,head:h})=>{req(b===base&&h===p,"comparison pins");return {result:comparison};}};
  const r=await discoverRejectedCheckpointEvidence({limit:4},client);
  req(r.revision===live&&r.reports[0].candidateCount===2,"candidate count");
  req(r.reports[0].skip.identicalAtPath===1&&r.reports[0].skip.identicalElsewhereInDossier===1&&r.reports[0].skip.nonordinary===1,"skips");
  req(r.reports[0].candidates[0].relation==="live-absent"&&r.reports[0].candidates[1].relation==="live-different","relation");
  req(r.reports[0].suggestedPlannerArgs.pins["problems/sample/im-results/new.md"]===id(100),"exact pin");
  req(r.reports[1].status==="packet-exists"&&r.reports[2].status==="duplicate-prepared-in-page"&&r.reports[3].status==="other-workflow","archive, duplicate, other workflow");
  const capped=await discoverRejectedCheckpointEvidence({limit:4,maxPins:1},client);
  req(capped.reports[0].omittedCandidates===1,"explicit omitted count");
  runs=[run(10,2)];
  const budget=await discoverRejectedCheckpointEvidence({limit:1,maxCalls:8},client);
  req(budget.reports[0].status==="incomplete"&&budget.calls===8,"bounded call failure");
  const treePath="/git/trees/"+id(21)+"?recursive=1",original=routes.get(treePath);
  routes.set(treePath,{...original,truncated:true});
  const trunc=await discoverRejectedCheckpointEvidence({limit:1},client);
  req(trunc.reports[0].status==="incomplete"&&!trunc.reports[0].suggestedPlannerArgs,"truncated tree fails closed");
  routes.set(treePath,original);
  comparison={...comparison,too_large:true};
  const oversized=await discoverRejectedCheckpointEvidence({limit:1},client);
  req(oversized.reports[0].status==="incomplete","oversized compare");
  comparison={...comparison,too_large:false};
  routes.set("/git/trees/"+live+":problems",tr(20,[]));
  const absent=await discoverRejectedCheckpointEvidence({limit:1},client);
  req(absent.reports[0].candidateCount===4&&absent.reports[0].candidates.every(x=>x.relation==="live-absent"),"absent dossier");
  runs=[{...run(10,2),display_title:"unrecognized"}];
  const invalid=await discoverRejectedCheckpointEvidence({limit:1},client);
  req(invalid.reports[0].status==="unrecognized-run-metadata","malformed title");
  return "PASS: exact pins, identical/moved files, archive/duplicate, other workflow, cap, budget, truncated/oversized metadata, absent dossier, invalid title";
}
if(typeof module!=="undefined"&&module.exports){
  module.exports={discoverRejectedCheckpointEvidence};
  if(require.main===module)testRejectedCheckpointEvidence().then(console.log,e=>{console.error(e);process.exitCode=1;});
}
