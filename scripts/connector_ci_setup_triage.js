// Optional read-only triage across completed push runs on canonical lease CI branches.
async function setupFailureTriage(options = {}, client = tools) {
  const {page = 1, limit = 8, branch} = options;
  const repo = "FlareZ123/sniper", api = "https://api.github.com/repos/" + repo;
  const isBranch = b => typeof b === "string" && /^ci\/(?:agent[1-9][0-9]*|director|critic|organizer)$/.test(b);
  const isSha = s => typeof s === "string" && /^[0-9a-f]{40}$/.test(s);
  const isPath = p => typeof p === "string" && /^\.github\/workflows\/[A-Za-z0-9._-]+\.ya?ml$/.test(p);
  const reason = e => String(e).slice(0, 240);
  if (!Number.isInteger(page) || page < 1 || page > 100 ||
      !Number.isInteger(limit) || limit < 1 || limit > 12 ||
      (branch !== undefined && !isBranch(branch))) throw Error("invalid bounded CI triage request");
  const counts = {listed:0, failedInScope:0, otherConclusion:0, outsideLeaseBranches:0, invalidMetadata:0, duplicates:0,
                  jobsPresent:0, zeroJobs:0, jobsUnavailable:0};
  const calls = {jobs:0, refs:0, files:0};
  const branches = new Map(), blobs = new Map(), seen = new Set(), rows = [];
  async function currentHead(b) {
    if (!branches.has(b)) {
      ++calls.refs;
      branches.set(b, (async () => {
        try {
          const r = JSON.parse((await client.mcp__GitHub__fetch({url:api+"/git/ref/heads/"+b})).result.content);
          if (r.ref !== "refs/heads/"+b || r.object?.type !== "commit" || !isSha(r.object.sha))
            throw Error("unexpected branch ref metadata");
          return {revision:r.object.sha};
        } catch(e) { return {error:reason(e)}; }
      })());
    }
    return branches.get(b);
  }
  async function workflowPin(revision, path) {
    const key = revision + ":" + path;
    if (!blobs.has(key)) {
      ++calls.files;
      blobs.set(key, (async () => {
        try {
          const r = (await client.mcp__GitHub__fetch_file({repository_full_name:repo,path,ref:revision})).result;
          if (!isSha(r?.sha) || r.encoding !== "utf-8" || r.git_lfs_pointer === true || typeof r.content !== "string")
            throw Error("unexpected workflow blob metadata");
          return {blob:r.sha};
        } catch(e) {
          return {error:reason(e),notFound:/NOT_FOUND|404:/.test(String(e))};
        }
      })());
    }
    return blobs.get(key);
  }
  const response = await client.mcp__GitHub_Actions_MCP__actions_list({
    method:"list_workflow_runs",owner:"FlareZ123",repo:"sniper",page,perPage:limit,
    workflow_runs_filter:{event:"push",status:"completed",...(branch===undefined?{}:{branch})}
  });
  const data = response.workflow_runs;
  if (!data || !Array.isArray(data.workflow_runs) || data.workflow_runs.length > limit)
    throw Error("invalid bounded Actions runs page");
  counts.listed = data.workflow_runs.length;
  for (const r of data.workflow_runs) {
    if (!r || r.event !== "push" || r.status !== "completed" ||
        !Number.isSafeInteger(r.id) || r.id <= 0 || !isSha(r.head_sha) ||
        typeof r.conclusion !== "string" || (branch !== undefined && r.head_branch !== branch)) {
      ++counts.invalidMetadata; continue;
    }
    if (seen.has(r.id)) { ++counts.duplicates; continue; }
    seen.add(r.id);
    if (r.conclusion !== "failure") { ++counts.otherConclusion; continue; }
    if (!isBranch(r.head_branch)) { ++counts.outsideLeaseBranches; continue; }
    if (!isPath(r.path)) { ++counts.invalidMetadata; continue; }
    ++counts.failedInScope;
    const row = {id:r.id,url:"https://github.com/"+repo+"/actions/runs/"+r.id,
                 branch:r.head_branch,path:r.path,failedRevision:r.head_sha};
    try {
      ++calls.jobs;
      const j = (await client.mcp__GitHub_Actions_MCP__actions_list({
        method:"list_workflow_jobs",owner:"FlareZ123",repo:"sniper",resource_id:String(r.id),
        page:1,perPage:1,workflow_jobs_filter:{filter:"all"}
      })).workflow_jobs;
      if (!j || !Number.isSafeInteger(j.total_count) || j.total_count < 0 ||
          !Array.isArray(j.jobs) || j.jobs.length !== Math.min(j.total_count,1))
        throw Error("invalid all-attempt jobs page");
      row.jobs = j.total_count;
      if (j.total_count > 0) { ++counts.jobsPresent; rows.push({...row,classification:"jobs-present"}); continue; }
    } catch(e) {
      ++counts.jobsUnavailable; rows.push({...row,classification:"jobs-unavailable",reason:reason(e)}); continue;
    }
    ++counts.zeroJobs;
    const old = await workflowPin(row.failedRevision,row.path);
    if (!old.blob) { rows.push({...row,classification:"failed-workflow-unavailable",reason:old.error}); continue; }
    row.failedBlob = old.blob;
    const head = await currentHead(row.branch);
    if (!head.revision) { rows.push({...row,classification:"current-ref-unavailable",reason:head.error}); continue; }
    row.observedRevision = head.revision;
    const current = await workflowPin(head.revision,row.path);
    if (!current.blob) {
      rows.push({...row,classification:current.notFound?"current-workflow-not-found":"current-workflow-unavailable",reason:current.error}); continue;
    }
    row.observedBlob = current.blob;
    rows.push({...row,classification:old.blob===current.blob?"same-workflow-blob":"changed-workflow-blob"});
  }
  // Aggregate repeated setup failures without treating one unchanged YAML blob as
  // a complete dependency closure, or a changed blob as a successful repair.
  const groups = new Map();
  for (const r of rows.filter(r=>r.failedBlob)) {
    const key = [r.branch,r.path,r.failedBlob,r.classification,r.observedRevision??"",r.observedBlob??""].join("|");
    if (!groups.has(key)) groups.set(key,{branch:r.branch,path:r.path,failedBlob:r.failedBlob,
      classification:r.classification,observedRevision:r.observedRevision??null,observedBlob:r.observedBlob??null,runIds:[]});
    groups.get(key).runIds.push(r.id);
  }
  return {page,limit,branch:branch??null,totalReported:data.total_count??null,counts,calls,rows,
    groups:[...groups.values()].sort((a,b)=>Number(b.classification==="same-workflow-blob")-Number(a.classification==="same-workflow-blob")),
    note:"Bounded completed-push page, not an exhaustive failure census. Branch heads are observed once per branch, then workflow blobs are read at exact revisions. Zero jobs is a setup lead. Same workflow bytes do not imply identical callees, source inputs or environment; changed or missing workflow bytes do not establish a repair. No log retrieval, writes, dispatches or mathematical verdicts."};
}

if (typeof module !== "undefined") module.exports = {setupFailureTriage};
