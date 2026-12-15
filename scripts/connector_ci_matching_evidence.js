// Read-only, bounded exact-input comparison; paste matchingCiEvidence into Code Mode.
async function matchingCiEvidence(options, client = tools) {
  const {revision, branch, workflowPath, trackedInputs, page = 1, limit = 8, scope = "completed"} = options;
  const repo = "FlareZ123/sniper", api = `https://api.github.com/repos/${repo}`;
  const shaOK = s => typeof s === "string" && /^[0-9a-f]{40}$/.test(s);
  const pathOK = s => typeof s === "string" && s.length <= 512 &&
    s.split("/").every(p => p && p !== "." && p !== ".." && !/[\u0000-\u001f\\*?[\]{}]/.test(p));
  if (!shaOK(revision) || typeof branch !== "string" || !branch || branch.length > 200 ||
      !/^\.github\/workflows\/[^/]+\.ya?ml$/.test(workflowPath) || !pathOK(workflowPath) ||
      !Array.isArray(trackedInputs) || trackedInputs.length < 1 || trackedInputs.length > 12 ||
      !trackedInputs.every(pathOK) || !Number.isInteger(page) || page < 1 || page > 100 ||
      !Number.isInteger(limit) || limit < 1 || limit > 12 || !["completed","all"].includes(scope))
    throw new Error("invalid bounded CI evidence request");
  const paths = [...new Set([workflowPath, ...trackedInputs])];
  if (paths.length < 2) throw new Error("declare at least one tracked non-workflow input");
  let reads = 0;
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
      rows.push({...row,match:different.length?"different":"declared-inputs-identical",different});
    } catch (e) {
      rows.push({...row,match:"unavailable",reason:String(e).slice(0,240)});
    }
  }
  return {revision,branch,workflowPath,scope,page,limit,totalReported:data.total_count??null,
    target,reads,rows,note:"Exact tracked Git modes/blob pins only; no inferred dependency closure, external environment equivalence, proof verdict, or scheduling guarantee."};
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

if (typeof module !== "undefined") {
  module.exports = {matchingCiEvidence, testMatchingCiEvidence};
  if (require.main === module) testMatchingCiEvidence(matchingCiEvidence).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
}
