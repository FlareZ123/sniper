const {setupFailureTriage} = require('./connector_ci_setup_triage.js');
async function testSetupFailureTriage(fn) {
  const H=n=>n.toString(16).padStart(40,"0"), path=".github/workflows/test.yml";
  const run=(id,head=H(1),branch="ci/agent1",extra={})=>({id,head_sha:head,head_branch:branch,path,event:"push",status:"completed",conclusion:"failure",...extra});
  let runs=[run(1),run(2,H(2)),run(3,H(3),"ci/agent2"),run(4,H(4),"ci/agent3"),run(5,H(5),"ci/agent4"),run(6),run(7),run(8,H(8),"main"),run(9,H(9),"ci/agent1",{conclusion:"success"}),run(10,H(10),"ci/agent1",{path:"unexpected"}),run(11,H(11),"ci/agent5"),run(1)];
  const calls=[];
  const mock={
    mcp__GitHub_Actions_MCP__actions_list:async q=>{
      calls.push(q);
      if(q.method==="list_workflow_runs")return {workflow_runs:{total_count:runs.length,workflow_runs:runs}};
      const n=Number(q.resource_id);
      if(n===6)return {workflow_jobs:{total_count:3,jobs:[{id:100}]}};
      if(n===7)return {workflow_jobs:{total_count:0,jobs:[{}]}};
      return {workflow_jobs:{total_count:0,jobs:[]}};
    },
    mcp__GitHub__fetch:async ({url})=>{
      calls.push({url});
      const b=url.split("/heads/")[1], n=Number(b.slice("ci/agent".length));
      if(n===4)throw Error("ref unavailable");
      return {result:{content:JSON.stringify({ref:"refs/heads/"+b,object:{type:"commit",sha:H(20+n)}})}};
    },
    mcp__GitHub__fetch_file:async q=>{
      calls.push(q);
      if(q.ref===H(11))throw Error("historical unavailable");
      if(q.ref===H(23))throw Error("NOT_FOUND: 404: file");
      const pin=q.ref===H(22)?91:90;
      return {result:{sha:H(pin),encoding:"utf-8",content:"workflow"}};
    }
  };
  function assert(x,msg){if(!x)throw Error(msg);}
  const x=await fn({limit:12},mock);
  assert(x.rows.map(r=>r.classification).join(",")==="same-workflow-blob,same-workflow-blob,changed-workflow-blob,current-workflow-not-found,current-ref-unavailable,jobs-present,jobs-unavailable,failed-workflow-unavailable","failure classification");
  assert(x.counts.zeroJobs===6 && x.counts.jobsPresent===1 && x.counts.jobsUnavailable===1 && x.counts.duplicates===1 && x.counts.otherConclusion===1 && x.counts.outsideLeaseBranches===1 && x.counts.invalidMetadata===1,"partition counts");
  assert(x.groups[0].runIds.join(",")==="1,2" && x.groups[0].observedRevision===H(21),"aggregate repeated blob");
  assert(x.calls.refs===4 && x.calls.files===9 && x.calls.jobs===8,"bounded cached requests");
  assert(calls.filter(q=>q.method==="list_workflow_jobs").every(q=>q.perPage===1 && q.workflow_jobs_filter.filter==="all"),"all attempts bounded");
  assert(calls.filter(q=>q.ref).every(q=>/^[0-9a-f]{40}$/.test(q.ref)),"exact revision file reads");
  runs=[run(20,H(21)),run(21,H(21))];
  const y=await fn({limit:2,branch:"ci/agent1",page:3},mock);
  assert(y.calls.refs===1 && y.calls.files===1 && y.groups[0].runIds.length===2,"reuse identical revision and blob reads");
  assert(calls.some(q=>q.method==="list_workflow_runs" && q.page===3 && q.workflow_runs_filter.branch==="ci/agent1"),"branch and page filters");
  for(const opt of [{limit:13},{page:0},{branch:"main"},{branch:"ci/agent01"}]){
    let bad=false;try{await fn(opt,mock)}catch(e){bad=String(e).includes("invalid bounded")}assert(bad,"invalid request");
  }
  runs=[run(23,H(1),"ci/agent2")];
  const z=await fn({branch:"ci/agent1",limit:1},mock);
  assert(z.rows.length===0 && z.counts.invalidMetadata===1,"reject unexpected branch");
  return "PASS: zero/nonzero jobs, unavailable/malformed metadata, same/changed/missing workflow pins, exact reads, repeated-run grouping, cache, pagination and bounds";
}

testSetupFailureTriage(setupFailureTriage).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
