// Read-only bounded discovery of recoverable evidence after rejected checkpoints.
// Paste the first function into Code Mode. Use preparedRecoveryPlan separately
// for selected exact pins. Offline: node scripts/connector_rejected_checkpoint_evidence.js.
async function discoverRejectedCheckpointEvidence({revision=null,limit=3,page=1,maxCalls=18,maxPins=12,runIds=null,inspectPackets=false,includePrefixMismatch=false,includePushWrappers=false}={},client=tools){
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const sha=x=>typeof x==="string"&&/^[0-9a-f]{40}$/.test(x);
  const integer=(x,a,b)=>Number.isSafeInteger(x)&&x>=a&&x<=b;
  if(revision!==null&&!sha(revision)||!integer(limit,1,8)||!integer(page,1,100)||!integer(maxCalls,8,20)||!integer(maxPins,1,12))
    throw Error("Use optional exact revision, 1..8 runs, page 1..100, 8..20 calls, 1..12 pins per run");
  if(runIds!==null&&(!Array.isArray(runIds)||runIds.length<1||runIds.length>8||
      runIds.some(id=>!integer(id,1,Number.MAX_SAFE_INTEGER))||new Set(runIds).size!==runIds.length))
    throw Error("runIds must contain 1..8 distinct exact positive workflow run IDs");
  if(typeof inspectPackets!=="boolean"||typeof includePrefixMismatch!=="boolean"||typeof includePushWrappers!=="boolean"||
      (includePrefixMismatch||includePushWrappers)&&runIds===null||runIds!==null&&page!==1)
    throw Error("Use boolean inspection options; prefix-mismatch or push-wrapper inspection requires exact runIds; page applies only to listing");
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
  let selection;
  if(runIds===null){
    const data=await get("/actions/runs?status=failure&per_page="+limit+"&page="+page);
    if(!Array.isArray(data.workflow_runs)||data.workflow_runs.length>limit)throw Error("Unexpected bounded workflow-run page");
    selection=data.workflow_runs;
  }else selection=runIds.map(requestedId=>({requestedId}));
  // Deliberately recognize a small literal YAML subset, not arbitrary YAML.
  // Never run or evaluate workflow content; fail closed on ambiguous shapes.
  function literalPushPublisher(source, branch){
    if(typeof source!=="string"||source.length>65536||source.includes("\t")||source.includes("\0"))
      throw Error("Unsupported push wrapper size or characters");
    const lines=source.replace(/\r\n/g,"\n").split("\n");
    const hits=lines.map((line,i)=>line.includes("scripts/publish_research_checkpoint.py")&&
      !/^\s*#/.test(line)&&!/^ +\/scripts\/publish_research_checkpoint\.py\s*$/.test(line)?i:-1).filter(i=>i>=0);
    if(!hits.length)return null;
    if(hits.length!==1||!/^ {8}run: python3 scripts\/publish_research_checkpoint\.py *$/.test(lines[hits[0]]))
      throw Error("Unsupported or multiple publisher command occurrences");
    let i=hits[0]-1;
    const values=new Map();
    for(;i>=0;i--){
      if(lines[i]==="        env:")break;
      const m=/^ {10}([A-Z][A-Z0-9_]*): (.+)$/.exec(lines[i]);
      if(!m||values.has(m[1]))throw Error("Unsupported or duplicate publisher step env entry");
      values.set(m[1],m[2].trimEnd());
    }
    if(i<1||!/^ {6}- name: [^|>{}\[\]&*!#][^\r\n]*$/.test(lines[i-1]))
      throw Error("No unambiguous literal publisher step");
    const prior=(from,indent)=>{
      for(let j=from;j>=0;j--){
        if(!lines[j].trim()||/^\s*#/.test(lines[j]))continue;
        if(lines[j].length-lines[j].trimStart().length<=indent)return j;
      }
      return -1;
    };
    const steps=prior(i-2,4),job=prior(steps-1,2),jobs=prior(job-1,0);
    if(steps<0||lines[steps]!=="    steps:"||job<0||!/^ {2}[A-Za-z0-9_-]+:$/.test(lines[job])||
        jobs<0||lines[jobs]!=="jobs:")
      throw Error("Publisher step is not in an unambiguous jobs/steps sequence");
    const literal=(key,pattern)=>{
      const value=values.get(key);
      if(typeof value!=="string")throw Error("Missing literal "+key);
      const unquoted=value.startsWith("'")&&value.endsWith("'")||value.startsWith('"')&&value.endsWith('"')?value.slice(1,-1):value;
      if(!pattern.test(unquoted))throw Error("Nonliteral or invalid "+key);
      return unquoted;
    };
    const agent=literal("AGENT",/^agent[1-9][0-9]*$/), prepared=literal("PREPARED",/^[0-9a-f]{40}$/);
    if(branch!=="ci/"+agent)throw Error("Publisher AGENT does not match run branch");
    return {agent,prepared};
  }
  let liveProblems=null;
  const seen=new Set(), reports=[];
  for(const item of selection){
    let run=item;
    if(runIds!==null){
      try{
        run=await get("/actions/runs/"+item.requestedId);
        if(!run||run.id!==item.requestedId)throw Error("Requested run ID does not match response");
      }catch(error){
        reports.push({runId:item.requestedId,status:"incomplete",error:String(error)});
        if(calls>=maxCalls)break;
        continue;
      }
    }
    const info={runId:run.id,createdAt:run.created_at};
    let agent,prepared;
    if(run.path===".github/workflows/publish-research-checkpoint.yml"){
      const title=run.display_title??run.name;
      const match=typeof title==="string"&&/^Research checkpoint (agent[1-9][0-9]*) ([0-9a-f]{40})$/.exec(title);
      if(!match||!integer(run.id,1,Number.MAX_SAFE_INTEGER)||run.event!=="workflow_dispatch"||run.conclusion!=="failure"){
        reports.push({...info,status:"unrecognized-run-metadata"});continue;
      }
      [,agent,prepared]=match;
    }else if(includePushWrappers&&run.event==="push"&&run.conclusion==="failure"&&
      integer(run.id,1,Number.MAX_SAFE_INTEGER)&&sha(run.head_sha)&&
      typeof run.path==="string"&&/^\.github\/workflows\/[A-Za-z0-9_.-]+\.ya?ml$/.test(run.path)&&
      typeof run.head_branch==="string"&&/^ci\/agent[1-9][0-9]*$/.test(run.head_branch)){
      try{
        const wf=await counted(async()=> (await client.mcp__GitHub__fetch_file({
          repository_full_name:repository,path:run.path,ref:run.head_sha})).result);
        if(!wf||!sha(wf.sha)||wf.encoding!=="utf-8"||wf.git_lfs_pointer)throw Error("Incomplete pinned workflow file");
        const parsed=literalPushPublisher(wf.content,run.head_branch);
        if(!parsed){reports.push({...info,status:"other-workflow"});continue;}
        ({agent,prepared}=parsed);
        Object.assign(info,{source:"literal-push-wrapper",workflowHead:run.head_sha,workflowPath:run.path,workflowBlob:wf.sha});
      }catch(error){reports.push({...info,status:"incomplete",error:String(error)});if(calls>=maxCalls)break;continue;}
    }else{reports.push({...info,status:"other-workflow"});continue;}
    Object.assign(info,{agent,prepared});
    if(seen.has(prepared)){reports.push({...info,status:"duplicate-prepared-in-page"});continue;}
    seen.add(prepared);
    const packet=archives.get(prepared), manifest="recovery/prepared-checkpoints/"+prepared+"/MANIFEST.json";
    if(packet&&!inspectPackets){
      reports.push({...info,status:"packet-exists",manifest,
        note:"An existing packet may contain only selected objects; no completeness conclusion. Use inspectPackets:true with exact runIds."});continue;
    }
    try{
      const pc=await get("/git/commits/"+prepared), n=agent.slice(5);
      if(pc.sha!==prepared||!sha(pc.tree?.sha)||!Array.isArray(pc.parents)||pc.parents.length!==1||
         !sha(pc.parents[0]?.sha)||typeof pc.message!=="string")
        throw Error("Unrecognized prepared commit or parent");
      const prefixMatches=pc.message.startsWith("Agent "+n+": "); // Same literal prefix as the guarded publisher.
      if(!prefixMatches&&!includePrefixMismatch)throw Error("Unrecognized prepared title prefix; exact runIds with includePrefixMismatch:true permits evidence inspection only");
      info.titlePrefixMatches=prefixMatches;
      if(!prefixMatches)info.identityWarning="Run metadata and prepared commit prefix disagree; exact object leads only, no agent attribution or automatic planner arguments.";
      const parent=pc.parents[0].sha, d=await compare(parent,prepared);
      if(d.status!=="ahead"||d.ahead_by!==1||d.behind_by!==0||d.too_large||
        !Array.isArray(d.files)||d.files.length>=300||new Set(d.files.map(x=>x.filename)).size!==d.files.length)
        throw Error("Prepared comparison incomplete or inconsistent");
      const eligible=d.files.filter(x=>["added","modified"].includes(x.status)&&!x.previous_filename&&safeParts(x.filename)&&
        /^problems\/[^/]+\/(?:im-results|results|sims|workplace|formal)\/.+/.test(x.filename));
      if(!eligible.length){reports.push({...info,parent,status:"no-eligible-changed-paths",comparisonFiles:d.files.length,...(packet?{manifest}:{})});continue;}
      let packetTree=null;
      if(packet){
        if(packet.type!=="tree")throw Error("Existing archive path is not a directory");
        packetTree=await treeBySha(packet.sha,true);
        const m=packetTree.get("MANIFEST.json");
        if(!ordinary(m)||m.mode!=="100644")throw Error("Existing packet has no ordinary inert manifest");
      }
      if(liveProblems===null)liveProblems=parseTree(await get("/git/trees/"+live+":problems"),false);
      const groups=new Map();
      for(const f of eligible){
        const slug=f.filename.split("/")[1];
        if(!groups.has(slug))groups.set(slug,[]);
        groups.get(slug).push(f);
      }
      const candidates=[],skip={identicalAtPath:0,identicalElsewhereInDossier:0,identicalInPacket:0,nonordinary:0};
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
          const a=packetTree?.get(f.filename);
          if(a?.type==="blob"&&a.mode==="100644"&&a.sha===p.sha){skip.identicalInPacket++;continue;}
          candidates.push({path:f.filename,blob:p.sha,mode:p.mode,bytes:p.size,
            relation:l?"live-different":"live-absent",live:l?{sha:l.sha,type:l.type,mode:l.mode}:null,
            ...(packetTree?{packet:a?{sha:a.sha,type:a.type,mode:a.mode}:null}: {})});
        }
      }
      const selected=candidates.slice(0,maxPins);
      reports.push({...info,parent,status:"checked",comparisonFiles:d.files.length,eligiblePaths:eligible.length,
        skip,candidateCount:candidates.length,omittedCandidates:candidates.length-selected.length,candidates:selected,
        ...(packetTree?{packetCoverage:{manifest,tree:packet.sha,
          coveredLive:skip.identicalAtPath+skip.identicalElsewhereInDossier,
          coveredByExactInertPacketWhenNotLive:skip.identicalInPacket,uncoveredOrdinary:candidates.length,
          note:"Exact tree coverage of eligible changed ordinary files only; manifest semantics not checked. Never overwrite this packet."}}:{}),
        ...(!packet&&prefixMatches?{suggestedPlannerArgs:{prepared,revision:live,pins:Object.fromEntries(selected.map(x=>[x.path,x.blob]))}}:{})});
    }catch(error){reports.push({...info,status:"incomplete",error:String(error)});}
    if(calls>=maxCalls)break;
  }
  return {repository,revision:live,...(runIds===null?{selection:"failure-page",page,runLimit:limit}:{selection:"exact-run-ids",requestedRunIds:runIds}),listedRuns:selection.length,reportedRuns:reports.length,
    calls,maxCalls,reports,note:"Bounded read-only failure metadata and exact prepared/live tree comparison. Run listing can change between pages; exact runIds avoid page drift. Optional exact push-wrapper inspection recognizes only literal publisher steps at the run head SHA. Not a complete loss census or a proof verdict. Existing packets may be partial; inspectPackets checks exact eligible objects, not manifest validity. Live-different may be a newer revision. Only selected ordinary problem-local proof/workplace/sim/formal files are eligible; no statuses, dossier README, agent state, resources or messages. Inspect candidates; pass nonempty exact pins to preparedRecoveryPlan against a fresh revision only for a new packet. Do not overwrite an existing packet or infer author identity from a mismatched prefix."};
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
    const s=url.slice(api.length), obj=s.startsWith("/actions/runs?")?{workflow_runs:runs}:
      /^\/actions\/runs\/[0-9]+$/.test(s)?runs.find(r=>r.id===Number(s.split("/").pop())):routes.get(s);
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
  // Exact run selection is independent of page drift; explicit archive inspection
  // checks stored blob identity and mode without accepting or overwriting it.
  runs=[run(10,2),{...run(13,9),path:".github/workflows/lean-replay.yml"}];
  routes.set("/git/trees/"+live+":problems",tr(20,[d("sample",21)]));
  let exact=await discoverRejectedCheckpointEvidence({runIds:[10,13]},client);
  req(exact.selection==="exact-run-ids"&&exact.requestedRunIds.join(",")==="10,13"&&
      exact.reports[0].candidateCount===2&&exact.reports[1].status==="other-workflow","exact run selection");
  const missingRun=await discoverRejectedCheckpointEvidence({runIds:[999,10]},client);
  req(missingRun.reports[0].runId===999&&missingRun.reports[0].status==="incomplete"&&missingRun.reports[1].status==="checked","missing exact run reports incomplete");
  const archives=routes.get("/git/trees/"+id(11));archives.tree.push(d(p,13));
  routes.set("/git/trees/"+id(13)+"?recursive=1",tr(13,[f("MANIFEST.json",200),
      f("problems/sample/im-results/new.md",100),f("problems/sample/im-results/revised.md",102)]));
  exact=await discoverRejectedCheckpointEvidence({runIds:[10]},client);
  req(exact.reports[0].status==="packet-exists","default archive behavior unchanged");
  const audited=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true},client);
  const a=audited.reports[0];
  req(a.status==="checked"&&a.skip.identicalInPacket===1&&a.candidateCount===1&&
      a.packetCoverage.coveredLive===2&&a.packetCoverage.coveredByExactInertPacketWhenNotLive===1&&
      a.packetCoverage.uncoveredOrdinary===1&&a.candidates[0].packet.sha===id(102)&&!a.suggestedPlannerArgs,"partial packet exact coverage");
  const packetTree=routes.get("/git/trees/"+id(13)+"?recursive=1");
  packetTree.tree[2]=f("problems/sample/im-results/revised.md",101,"100755");
  const executable=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true},client);
  req(executable.reports[0].candidateCount===1&&executable.reports[0].candidates[0].packet.mode==="100755","noninert archived file not counted");
  packetTree.tree[2]=f("problems/sample/im-results/revised.md",101);
  const complete=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true},client);
  req(complete.reports[0].packetCoverage.uncoveredOrdinary===0&&complete.reports[0].skip.identicalInPacket===2,"fully covered eligible subset");
  packetTree.truncated=true;
  const truncPacket=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true},client);
  req(truncPacket.reports[0].status==="incomplete"&&!truncPacket.reports[0].packetCoverage,"truncated archive not reported complete");
  packetTree.truncated=false;
  routes.get("/git/commits/"+p).message="Agent8: proof"; // Missing space: actual Agent64 failure shape.
  const badPrefix=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true},client);
  req(badPrefix.reports[0].status==="incomplete","prefix mismatch refused by default");
  const inspectPrefix=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true,includePrefixMismatch:true},client);
  req(inspectPrefix.reports[0].status==="checked"&&inspectPrefix.reports[0].titlePrefixMatches===false&&
      !!inspectPrefix.reports[0].identityWarning&&!inspectPrefix.reports[0].suggestedPlannerArgs,"explicit mismatch inspection only");
  routes.get("/git/commits/"+p).message="Agent 8:proof";
  const missingPostColonSpace=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true,includePrefixMismatch:true},client);
  req(missingPostColonSpace.reports[0].titlePrefixMatches===false,"publisher also requires a post-colon space");
  routes.get("/git/commits/"+p).message="Wrong author title: proof";
  archives.tree.pop();
  const noPacketMismatch=await discoverRejectedCheckpointEvidence({runIds:[10],includePrefixMismatch:true},client);
  req(noPacketMismatch.reports[0].candidateCount===2&&!noPacketMismatch.reports[0].suggestedPlannerArgs,"mismatch no auto recovery even without packet");
  for(const opts of [{runIds:[10,10]},{runIds:[0]},{runIds:[]},{includePrefixMismatch:true},{runIds:[10],page:2}]){
    let refused=false;try{await discoverRejectedCheckpointEvidence(opts,client)}catch(e){refused=true}
    req(refused,"invalid exact selection options rejected");
  }
  // Regression: compressed Lean sources under formal/ are Git blobs, not
  // UTF-8 text. Preserve exact IDs; reject nonordinary formal paths.
  routes.get("/git/commits/"+p).message="Agent 8: proof";
  const formalTree=routes.get("/git/trees/"+p+":problems/sample?recursive=1");
  formalTree.tree.push(f("formal/proof.lean.xz",106),f("formal/finite.lean.gz",107),f("formal/link.lean",108,"120000"));
  comparison.files.push(...["proof.lean.xz","finite.lean.gz","link.lean"].map(name=>({filename:"problems/sample/formal/"+name,status:"added"})));
  const formal=await discoverRejectedCheckpointEvidence({runIds:[10]},client);
  const fr=formal.reports[0];
  req(fr.status==="checked"&&fr.candidateCount===4&&fr.skip.nonordinary===2&&
    fr.suggestedPlannerArgs.pins["problems/sample/formal/proof.lean.xz"]===id(106)&&
    fr.suggestedPlannerArgs.pins["problems/sample/formal/finite.lean.gz"]===id(107)&&
    !("problems/sample/formal/link.lean" in fr.suggestedPlannerArgs.pins),"compressed formal source pins and symlink exclusion");
  archives.tree.push(d(p,13));
  packetTree.tree.push(f("problems/sample/formal/proof.lean.xz",106),f("problems/sample/formal/finite.lean.gz",107,"100755"));
  const formalPacket=await discoverRejectedCheckpointEvidence({runIds:[10],inspectPackets:true},client);
  req(formalPacket.reports[0].packetCoverage.coveredByExactInertPacketWhenNotLive===3&&
      formalPacket.reports[0].candidateCount===1&&formalPacket.reports[0].candidates[0].blob===id(107),
      "exact compressed formal archive coverage; executable copy not inert");
  // Exact push wrapper regressions. Use the actual A11/A64 wrapper shape,
  // not a guessed run title or branch tip. Unsupported dynamic/duplicate
  // metadata remains incomplete and never returns planner arguments.
  archives.tree.pop();
  runs=[{id:20,created_at:"2026-12-15T03:39:05Z",event:"push",conclusion:"failure",
    path:".github/workflows/agent8-check.yml",head_branch:"ci/agent8",head_sha:id(40),display_title:"not a dispatch title"}];
  let workflow="name: Agent8 push\non:\n  push:\n    branches: [ci/agent8]\njobs:\n  publish:\n    steps:\n      - uses: actions/checkout@v4\n        with:\n          sparse-checkout: |\n            /scripts/publish_research_checkpoint.py\n            /scripts/result_records.py\n      - name: Replay prepared data without executing it\n        env:\n          PREPARED: '"+p+"'\n          AGENT: agent8\n          REPLAY_INDEXES: '[]'\n        run: python3 scripts/publish_research_checkpoint.py\n";
  let workflowReads=0;
  client.mcp__GitHub__fetch_file=async({repository_full_name,path,ref})=>{
    req(repository_full_name==="FlareZ123/sniper"&&path===runs[0].path&&ref===id(40),"exact workflow run head pin");
    workflowReads++;return {result:{sha:id(41),encoding:"utf-8",content:workflow}};
  };
  const skippedPush=await discoverRejectedCheckpointEvidence({runIds:[20]},client);
  req(skippedPush.reports[0].status==="other-workflow"&&workflowReads===0,"push inspection opt-in");
  const push=await discoverRejectedCheckpointEvidence({runIds:[20],includePushWrappers:true},client);
  req(push.reports[0].status==="checked"&&push.reports[0].source==="literal-push-wrapper"&&
    push.reports[0].workflowHead===id(40)&&push.reports[0].workflowBlob===id(41)&&
    push.reports[0].prepared===p&&push.reports[0].candidateCount===4,"literal wrapper and exact candidates");
  const literal=workflow;
  for(const bad of [
    literal.replace("PREPARED: '"+p+"'","PREPARED: "+String.fromCharCode(36)+"{{ inputs.prepared }}"),
    literal.replace("AGENT: agent8","AGENT: agent9"),
    literal.replace("    steps:","    steps: |"),
    literal.replace("AGENT: agent8","AGENT: agent8\n          AGENT: agent8"),
    literal+"\n        run: python3 scripts/publish_research_checkpoint.py\n",
    literal.replace("run: python3 scripts/publish_research_checkpoint.py","run: |\n          python3 scripts/publish_research_checkpoint.py")
  ]){
    workflow=bad;
    const invalid=await discoverRejectedCheckpointEvidence({runIds:[20],includePushWrappers:true},client);
    req(invalid.reports[0].status==="incomplete"&&!invalid.reports[0].suggestedPlannerArgs,"ambiguous or dynamic wrapper fails closed");
  }
  workflow=literal;
  routes.get("/git/commits/"+p).message="Wrong author title: proof";
  const badPushPrefix=await discoverRejectedCheckpointEvidence({runIds:[20],includePushWrappers:true,includePrefixMismatch:true},client);
  req(badPushPrefix.reports[0].status==="checked"&&!badPushPrefix.reports[0].titlePrefixMatches&&
    !badPushPrefix.reports[0].suggestedPlannerArgs,"push prefix mismatch evidence only");
  let broadRefused=false;try{await discoverRejectedCheckpointEvidence({includePushWrappers:true},client)}catch(e){broadRefused=true}
  req(broadRefused,"push wrapper inspection requires exact IDs");
  return "PASS: exact pins, identical/moved files, archive/duplicate, other workflow, cap, budget, truncated/oversized metadata, absent dossier, invalid title; exact run IDs, missing runs, partial/complete inert packet coverage, truncation, explicit title-mismatch inspection, invalid selections, compressed formal certificate coverage, and literal pinned push wrappers with ambiguous/dynamic fail-closed cases";
}
if(typeof module!=="undefined"&&module.exports){
  module.exports={discoverRejectedCheckpointEvidence};
  if(require.main===module)testRejectedCheckpointEvidence().then(console.log,e=>{console.error(e);process.exitCode=1;});
}
