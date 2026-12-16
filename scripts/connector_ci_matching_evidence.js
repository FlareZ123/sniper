// Read-only, bounded exact-input comparison; paste matchingCiEvidence into Code Mode.
async function matchingCiEvidence(options, client = tools) {
  const {revision, branch, workflowPath, trackedInputs, page = 1, limit = 8, scope = "completed", setupOnly = false} = options;
  const repo = "FlareZ123/sniper", api = `https://api.github.com/repos/${repo}`;
  const shaOK = s => typeof s === "string" && /^[0-9a-f]{40}$/.test(s);
  const pathOK = s => typeof s === "string" && s.length <= 512 &&
    s.split("/").every(p => p && p !== "." && p !== ".." && !/[\u0000-\u001f\\*?[\]{}]/.test(p));
  if (!shaOK(revision) || typeof branch !== "string" || !branch || branch.length > 200 ||
      !/^\.github\/workflows\/[^/]+\.ya?ml$/.test(workflowPath) || !pathOK(workflowPath) ||
      !Array.isArray(trackedInputs) || (!setupOnly && trackedInputs.length < 1) || trackedInputs.length > 12 ||
      !trackedInputs.every(pathOK) || !Number.isInteger(page) || page < 1 || page > 100 ||
      !Number.isInteger(limit) || limit < 1 || limit > 12 || !["completed","all"].includes(scope) || typeof setupOnly !== "boolean" || (setupOnly && scope !== "completed"))
    throw new Error("invalid bounded CI evidence request");
  const paths = [...new Set([workflowPath, ...trackedInputs])];
  if (!setupOnly && paths.length < 2) throw new Error("declare at least one tracked non-workflow input");
  let reads = 0, jobQueries = 0;
  const jobCache = new Map();
  async function setupJobs(run) {
    if (run.status !== "completed" || run.conclusion !== "failure") return {classification:"not-completed-failure"};
    if (!jobCache.has(run.id)) {
      ++jobQueries;
      jobCache.set(run.id, (async () => {
        try {
          const response = await client.mcp__GitHub_Actions_MCP__actions_list({method:"list_workflow_jobs",owner:"FlareZ123",repo:"sniper",resource_id:String(run.id),page:1,perPage:1,workflow_jobs_filter:{filter:"all"}});
          const data = response.workflow_jobs;
          if (!data || !Number.isSafeInteger(data.total_count) || data.total_count < 0 || !Array.isArray(data.jobs) || data.jobs.length !== Math.min(1,data.total_count)) throw new Error("invalid jobs page");
          return {classification:data.total_count===0?"zero-jobs":"jobs-present",total:data.total_count};
        } catch(e) { return {classification:"unavailable",reason:String(e).slice(0,240)}; }
      })());
    }
    return jobCache.get(run.id);
  }
  const cache = new Map();
  async function get(kind, sha) {
    if (!shaOK(sha)) throw new Error("invalid Git object pin");
    const key = `${kind}/${sha}`;
    if (!cache.has(key)) {
      if (++reads > 180) throw new Error("Git metadata budget exceeded");
      cache.set(key, (async () => {
        const response = await client.mcp__GitHub__fetch({url:`${api}/git/${key}`});
        const data = JSON.parse(response.result.content);
        if (data.sha !== sha) throw new Error("Git object pin mismatch");
        if (kind === "trees" && (data.truncated !== false || !Array.isArray(data.tree)))
          throw new Error("incomplete Git tree");
        return data;
      })());
    }
    return cache.get(key);
  }
  async function snapshot(head) {
    const commit = await get("commits", head);
    const pins = Object.create(null);
    for (const path of paths) {
      let tree = commit.tree?.sha;
      const parts = path.split("/");
      for (let i=0; i<parts.length; i++) {
        const d = await get("trees", tree);
        const entries = d.tree.filter(x => x.path === parts[i]);
        if (entries.length !== 1) throw new Error(`missing or ambiguous input: ${path}`);
        const x = entries[0];
        if (!shaOK(x.sha)) throw new Error(`invalid entry pin: ${path}`);
        if (i === parts.length-1) {
          if (x.type !== "blob" || !["100644","100755"].includes(x.mode))
            throw new Error(`nonregular input: ${path}`);
          pins[path] = `${x.mode}:${x.sha}`;
        } else {
          if (x.type !== "tree" || x.mode !== "040000") throw new Error(`non-tree parent: ${path}`);
          tree = x.sha;
        }
      }
    }
    return pins;
  }
  const target = await snapshot(revision);
  const query = {method:"list_workflow_runs",owner:"FlareZ123",repo:"sniper",
    resource_id:workflowPath.split("/").pop(),page,perPage:limit,
    workflow_runs_filter:{branch,event:"push",...(scope==="completed"?{status:"completed"}:{})}};
  const response = await client.mcp__GitHub_Actions_MCP__actions_list(query);
  const data = response.workflow_runs;
  if (!data || !Array.isArray(data.workflow_runs) || data.workflow_runs.length > limit)
    throw new Error("invalid Actions page");
  const rows = [], snapshots = new Map([[revision, Promise.resolve(target)]]);
  for (const run of data.workflow_runs) {
    if (run.path !== workflowPath || run.event !== "push" || run.head_branch !== branch ||
        !shaOK(run.head_sha) || !Number.isSafeInteger(run.id) || run.id <= 0 ||
        (scope==="completed" && run.status!=="completed")) {
      rows.push({id:run.id??null,match:"unavailable",reason:"unexpected run metadata"});
      continue;
    }
    const row = {id:run.id,url:`https://github.com/${repo}/actions/runs/${run.id}`,
      revision:run.head_sha,status:run.status,conclusion:run.conclusion??null};
    try {
      if (!snapshots.has(run.head_sha)) snapshots.set(run.head_sha,snapshot(run.head_sha));
      const pins = await snapshots.get(run.head_sha);
      const different = paths.filter(p=>pins[p]!==target[p]);
      rows.push({...row,match:different.length?"different":setupOnly?"declared-setup-identical":"declared-inputs-identical",different,...(setupOnly?{setupJobs:await setupJobs(run)}:{})});
    } catch (e) {
      rows.push({...row,match:"unavailable",reason:String(e).slice(0,240)});
    }
  }
  return {revision,branch,workflowPath,scope,page,limit,totalReported:data.total_count??null,
    target,reads,rows,...(setupOnly?{setupOnly:true,jobQueries}:{}),note:setupOnly?"Setup-only comparison of declared tracked Git modes/blob pins and completed failure job counts (all attempts); zero jobs is a setup lead, not a diagnosed cause, successful test, or mathematical verdict. No inferred dependency closure.":"Exact tracked Git modes/blob pins only; no inferred dependency closure, external environment equivalence, proof verdict, or scheduling guarantee."};
}

async function testMatchingCiEvidence(fn) {
  const A="a".repeat(40),B="b".repeat(40),C="c".repeat(40),D="d".repeat(40);
  const H=n=>n.toString(16).padStart(40,"0");
  const wf=".github/workflows/test.yml",input="proof.lean", branch="ci/agent50";
  const objects={}; const blob=(path,n,mode="100644")=>({path,type:"blob",sha:H(n),mode});
  function put(head,root,proof,mode="100644",truncated=false){
    objects[`commits/${head}`]={sha:head,tree:{sha:H(root)}};
    objects[`trees/${H(root)}`]={sha:H(root),truncated,tree:[{path:".github",type:"tree",mode:"040000",sha:H(10)},blob(input,proof,mode)]};
  }
  objects[`trees/${H(10)}`]={sha:H(10),truncated:false,tree:[{path:"workflows",type:"tree",mode:"040000",sha:H(11)}]};
  objects[`trees/${H(11)}`]={sha:H(11),truncated:false,tree:[blob("test.yml",12)]};
  put(A,20,30);put(B,21,30);put(C,22,31);put(D,23,30,"120000");
  const run=(id,head,status="completed",conclusion="success")=>({id,head_sha:head,status,conclusion,path:wf,event:"push",head_branch:branch});
  let runs=[run(1,B),run(2,C),run(3,D),run(4,A,"completed","failure"),{...run(5,B),path:"other.yml"},run(6,B)];
  let queries=[],hits={};
  const mock={
    mcp__GitHub__fetch:async ({url})=>{const key=url.split("/git/")[1];hits[key]=(hits[key]??0)+1;if(!objects[key])throw Error("missing object");return {result:{content:JSON.stringify(objects[key])}};},
    mcp__GitHub_Actions_MCP__actions_list:async q=>{queries.push(q);return {workflow_runs:{total_count:runs.length,workflow_runs:runs}};}
  };
  const opts={revision:A,branch,workflowPath:wf,trackedInputs:[input],limit:8};
  function assert(x,msg){if(!x)throw Error(msg);}
  const x=await fn(opts,mock);
  assert(x.rows.map(r=>r.match).join(",")==="declared-inputs-identical,different,unavailable,declared-inputs-identical,unavailable,declared-inputs-identical","classification");
  assert(x.rows[1].different.join(",")===input && x.rows[3].conclusion==="failure","changed input and failed conclusion");
  assert(hits[`commits/${B}`]===1 && hits[`trees/${H(10)}`]===1,"cache shared objects");
  assert(queries[0].workflow_runs_filter.status==="completed" && queries[0].perPage===8,"bounded completed query");
  runs=[run(7,B,"queued",null)];
  const y=await fn({...opts,scope:"all"},mock);
  assert(y.rows[0].status==="queued" && y.rows[0].match==="declared-inputs-identical" && !("status" in queries[1].workflow_runs_filter),"queued is not success");
  objects[`trees/${H(20)}`].truncated=true;
  let rejected=false;try{await fn(opts,mock);}catch(e){rejected=String(e).includes("incomplete Git tree");}
  assert(rejected,"reject incomplete target");
  for(const bad of [{trackedInputs:["../proof.lean"]},{trackedInputs:[]},{limit:13},{revision:"main"}]){
    let fail=false;try{await fn({...opts,...bad},mock);}catch(e){fail=true;}assert(fail,"reject unsafe request");
  }
  return "PASS: exact matches, different blob, nonregular input, failed/queued status, unrelated run, cache, bounded request, incomplete target and invalid parameters";
}

async function testMatchingSetupEvidence(fn) {
  const H=n=>n.toString(16).padStart(40,"0"), A=H(1), B=H(2), C=H(3), D=H(4);
  const wf=".github/workflows/test.yml", callee=".github/workflows/lean-replay.yml", branch="ci/agent50";
  const objects={};
  const tree=(n,entries)=>objects["trees/"+H(n)]={sha:H(n),truncated:false,tree:entries};
  const t=(path,n)=>({path,sha:H(n),mode:"040000",type:"tree"});
  const b=(path,n)=>({path,sha:H(n),mode:"100644",type:"blob"});
  tree(10,[b("test.yml",90),b("lean-replay.yml",91)]);
  tree(11,[b("test.yml",90),b("lean-replay.yml",92)]);
  tree(12,[b("test.yml",93),b("lean-replay.yml",91)]);
  for(const [head,n,wfTree,proof] of [[A,20,10,70],[B,21,10,71],[C,22,11,71],[D,23,12,71]]) {
    objects["commits/"+head]={sha:head,tree:{sha:H(n)}};
    tree(n,[t(".github",n+10),b("proof.lean",proof)]);
    tree(n+10,[t("workflows",wfTree)]);
  }
  const run=(id,head,conclusion="failure")=>({id,head_sha:head,status:"completed",conclusion,path:wf,event:"push",head_branch:branch});
  const runs=[run(1,B),run(2,C),run(3,D),run(4,A,"success"),run(5,A),run(6,B),run(7,B),run(1,B)];
  const calls=[];
  const mock={
    mcp__GitHub__fetch:async ({url})=>({result:{content:JSON.stringify(objects[url.split("/git/")[1]])}}),
    mcp__GitHub_Actions_MCP__actions_list:async q=>{
      if(q.method==="list_workflow_runs")return {workflow_runs:{total_count:runs.length,workflow_runs:runs}};
      calls.push(q);
      if(q.resource_id==="7")throw Error("unavailable");
      if(q.resource_id==="6")return {workflow_jobs:{total_count:0,jobs:[{}]}};
      if(q.resource_id==="5")return {workflow_jobs:{total_count:2,jobs:[{id:50}]}};
      return {workflow_jobs:{total_count:0,jobs:[]}};
    }
  };
  function assert(x,msg){if(!x)throw Error(msg);}
  const opts={revision:A,branch,workflowPath:wf,trackedInputs:[callee],setupOnly:true,limit:8};
  const x=await fn(opts,mock);
  assert(x.rows.map(r=>r.match).join(",")==="declared-setup-identical,different,different,declared-setup-identical,declared-setup-identical,declared-setup-identical,declared-setup-identical,declared-setup-identical","exact setup pins separate from proof inputs");
  assert(x.rows[1].different[0]===callee && x.rows[2].different[0]===wf,"changed callee and caller are distinct");
  assert(x.rows.map(r=>r.setupJobs.classification).join(",")==="zero-jobs,zero-jobs,zero-jobs,not-completed-failure,jobs-present,unavailable,unavailable,zero-jobs","zero, nonzero, success, malformed, error");
  assert(x.jobQueries===6 && calls.length===6 && calls.every(q=>q.perPage===1 && q.workflow_jobs_filter.filter==="all"),"bounded all-attempt lookup and cache");
  const y=await fn({...opts,trackedInputs:[]},mock);
  assert(y.rows[1].match==="declared-setup-identical" && y.rows[2].match==="different","workflow-only comparison explicit");
  for(const bad of [{scope:"all"},{setupOnly:"yes"},{setupOnly:false,trackedInputs:[]}]) {
    let rejected=false;try{await fn({...opts,...bad},mock);}catch(e){rejected=true;}assert(rejected,"reject invalid setup mode");
  }
  return "PASS: setup-only exact caller/callee pins, changed proof inputs, zero/nonzero jobs, failed-only query, malformed/unavailable jobs, cache, explicit workflow-only mode";
}

if (typeof module !== "undefined") {
  module.exports = {matchingCiEvidence, testMatchingCiEvidence, testMatchingSetupEvidence};
  if (require.main === module) Promise.all([testMatchingCiEvidence(matchingCiEvidence), testMatchingSetupEvidence(matchingCiEvidence)]).then(rows=>rows.forEach(x=>console.log(x))).catch(e=>{console.error(e);process.exitCode=1;});
}
