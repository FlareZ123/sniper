// Advisory read-only Director issue claim census; paste function into Code Mode. See README.
async function issueClaimCensus(options = {}, client = tools, clock = Date.now) {
  // Read-only, advisory; never claims, releases, assigns, or closes an issue.
  const {offset = 0, limit = 3, issueNumbers, maxLeaseReads = 8,
    commentPageSize = 100, maxCommentPages = 1} = options;
  const int = n => Number.isSafeInteger(n) && n > 0;
  if (!Number.isSafeInteger(offset) || offset < 0 || !int(limit) || limit > 4 ||
      !int(maxLeaseReads) || maxLeaseReads > 10) throw Error("Require offset >= 0, limit 1..4, maxLeaseReads 1..10");
  if (!int(commentPageSize) || commentPageSize > 100 || !int(maxCommentPages) || maxCommentPages > 3)
    throw Error("Require commentPageSize 1..100 and maxCommentPages 1..3");
  if (issueNumbers !== undefined && (!Array.isArray(issueNumbers) || !issueNumbers.length ||
      issueNumbers.length > 4 || !issueNumbers.every(int) || new Set(issueNumbers).size !== issueNumbers.length || offset !== 0))
    throw Error("Supply 1..4 distinct positive issue numbers, without offset");
  const repository = "FlareZ123/sniper";
  const base = "https://api.github.com/repos/" + repository;
  const get = async suffix => JSON.parse((await client.mcp__GitHub__fetch({url:base+suffix})).result.content);
  const started = clock();
  if (!Number.isFinite(started)) throw Error("Invalid runtime clock");
  const lifetime = 100 * 60 * 1000;
  // A valid issue claim follows the lease claim. Include an extra two seconds
  // for GitHub's second-resolution timestamps; since also includes edited comments.
  const since = new Date(Math.floor((started-lifetime-2000)/1000)*1000).toISOString();
  const validTime = s => typeof s === "string" && /^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?(?:Z|[+-]\d\d:\d\d)$/.test(s) && Number.isFinite(Date.parse(s));
  const shaOK = s => typeof s === "string" && /^[0-9a-f]{40}$/.test(s);
  const queueRaw = await get("/issues?state=open&labels=director-task&per_page=100&page=1");
  if (!Array.isArray(queueRaw) || queueRaw.length >= 100) throw Error("Open task list may be incomplete; use manual paginated discovery");
  const queue = queueRaw.filter(x => !x.pull_request).map(x => {
    if (!int(x.number) || x.state !== "open" || !Array.isArray(x.labels) ||
        !x.labels.some(y => y.name === "director-task") || typeof x.title !== "string")
      throw Error("Unexpected issue metadata");
    return {number:x.number,title:x.title,labels:x.labels.map(y=>y.name),
      historyCommentCount:Number.isSafeInteger(x.comments)&&x.comments>=0?x.comments:null};
  }).sort((a,b)=>a.number-b.number);
  if (new Set(queue.map(x=>x.number)).size !== queue.length) throw Error("Duplicate issue numbers");
  const selected = issueNumbers === undefined ? queue.slice(offset,offset+limit) :
    issueNumbers.map(n=>queue.find(x=>x.number===n) ?? {number:n,notInOpenQueue:true});
  // Recognize colon and dash separators in the existing explicit claim prefix,
  // not every natural-language claim. Other claim-like text requires inspection.
  const prefix = /^\s*(?:\*\*)?claim\s*(?::|[-\u2013\u2014])\s*agent\s*([1-9]\d*)\s*(?:\(\s*agent\s*([1-9]\d*)\s*\))?\s*,\s*run[_ -]?id\s*(?::|=)?\s*(?:`([^`\r\n]+)`|"([^"\r\n]+)"|'([^'\r\n]+)'|([^\s,;]+))(?=$|[\s,;])/i;
  const claimLike = /\b(?:claim(?:s|ed|ing)?|withdraw(?:n|ing)?|run[_ -]?id)\b/i;
  const issueData = [];
  const needed = new Set();
  for (const item of selected) {
    const row = {...item,claims:[],ambiguous:[],commentCount:0,commentPages:0,incomplete:false};
    issueData.push(row);
    if (item.notInOpenQueue) continue;
    try {
      const seen = new Set();
      for (let page=1; page<=maxCommentPages; page++) {
        const comments = await get("/issues/"+item.number+"/comments?per_page="+commentPageSize+"&page="+page+"&since="+encodeURIComponent(since));
        if (!Array.isArray(comments) || comments.length>commentPageSize) throw Error("Unexpected comment response");
        row.commentPages++;
        row.commentCount += comments.length;
        for (const c of comments) {
          if (!int(c.id) || seen.has(c.id) || !validTime(c.created_at) || !validTime(c.updated_at) ||
              Date.parse(c.updated_at)<Date.parse(c.created_at) || typeof c.body !== "string")
            throw Error("Invalid or duplicate comment metadata");
          seen.add(c.id);
          const m = prefix.exec(c.body);
          const info={commentId:c.id,commentUrl:"https://github.com/"+repository+"/issues/"+item.number+"#issuecomment-"+c.id,
            createdAt:c.created_at,edited:c.updated_at!==c.created_at};
          if (!m) {
            if (claimLike.test(c.body)) row.ambiguous.push({...info,reason:"noncanonical claim-like or withdrawal text",preview:c.body.slice(0,200)});
            continue;
          }
          const identity="agent"+m[1], runId=m[3]??m[4]??m[5]??m[6];
          if (!int(Number(m[1])) || (m[2] && m[2]!==m[1]) || !runId || /\s/.test(runId) ||
              (m[6] && /[.!?)]$/.test(runId))) {
            row.ambiguous.push({...info,reason:"ambiguous identity or run_id token",preview:c.body.slice(0,200)});
            continue;
          }
          needed.add(identity);
          row.claims.push({...info,identity,runId});
        }
        if (comments.length<commentPageSize) break;
        if (page===maxCommentPages) row.incomplete=true;
      }
    } catch (e) {
      row.incomplete=true;
      row.readError=String(e).slice(0,250);
    }
  }
  // Comments and Git trees cannot share an atomic snapshot. Resolve main once
  // after comment reads; all lease files below use that immutable revision.
  const ref = await get("/git/ref/heads/main");
  const revision = ref.object?.sha;
  if (ref.object?.type !== "commit" || !shaOK(revision)) throw Error("Invalid main ref");
  const leases = new Map();
  if (needed.size) {
    const root = await get("/git/trees/"+revision);
    if (root.truncated !== false || !Array.isArray(root.tree)) throw Error("Incomplete root tree");
    const dirs=root.tree.filter(e=>e.path==="agents");
    if (dirs.length!==1 || dirs[0].type!=="tree" || dirs[0].mode!=="040000" || !shaOK(dirs[0].sha))
      throw Error("Invalid agents tree");
    const tree = await get("/git/trees/"+dirs[0].sha+"?recursive=1");
    if (tree.sha!==dirs[0].sha || tree.truncated!==false || !Array.isArray(tree.tree)) throw Error("Incomplete agents tree");
    const entries = new Map();
    for (const e of tree.tree) {
      if (typeof e.path!=="string" || entries.has(e.path) || !shaOK(e.sha)) throw Error("Invalid agents entry");
      entries.set(e.path,e);
    }
    let reads=0;
    for (const identity of needed) {
      const path=identity+"/.lease.json", dir=entries.get(identity), e=entries.get(path);
      if ((!dir && e) || (dir && (dir.type!=="tree" || dir.mode!=="040000"))) {
        leases.set(identity,{status:"unknown",reason:"inconsistent identity directory"});
      } else if (!e) {
        leases.set(identity,{status:"absent"});
      } else if (e.type!=="blob" || !["100644","100755"].includes(e.mode)) {
        leases.set(identity,{status:"unknown",reason:"lease is not an ordinary file"});
      } else if (reads>=maxLeaseReads) {
        leases.set(identity,{status:"unknown",reason:"lease read limit reached; retry smaller issue selection"});
      } else {
        reads++;
        try {
          const f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path:"agents/"+path,ref:revision})).result;
          if (f.sha!==e.sha || f.encoding!=="utf-8" || f.git_lfs_pointer) throw Error("lease file differs from tracked blob");
          const lease=JSON.parse(f.content);
          if (!lease || typeof lease.run_id!=="string" || !lease.run_id.trim() || !validTime(lease.claimed_at))
            throw Error("malformed lease");
          leases.set(identity,{status:"present",runId:lease.run_id,claimedAt:lease.claimed_at,blob:e.sha});
        } catch(e) { leases.set(identity,{status:"unknown",reason:String(e).slice(0,200)}); }
      }
    }
  }
  const now=clock();
  if (!Number.isFinite(now) || now<started) throw Error("Runtime clock moved backwards");
  const results=issueData.map(row=>{
    if (row.notInOpenQueue) return {...row,status:"not-in-open-queue"};
    const active=[], inactive=[], ambiguous=[...row.ambiguous];
    for (const c of row.claims) {
      const l=leases.get(c.identity);
      if (!l || l.status==="unknown") ambiguous.push({...c,reason:l?.reason??"unknown lease"});
      else if (l.status==="absent") inactive.push({...c,reason:"lease absent"});
      else if (Date.parse(l.claimedAt)>now) ambiguous.push({...c,reason:"future-dated lease"});
      else if (l.runId!==c.runId) inactive.push({...c,reason:"run_id superseded"});
      else if (now-Date.parse(l.claimedAt)>=lifetime) inactive.push({...c,reason:"lease at least 100 minutes old"});
      else if (Date.parse(c.createdAt)>now || Date.parse(c.createdAt)+1000<=Date.parse(l.claimedAt))
        ambiguous.push({...c,reason:"claim chronology inconsistent or edited; inspect manually"});
      else active.push({...c,claimedAt:l.claimedAt,leaseBlob:l.blob});
    }
    active.sort((a,b)=>Date.parse(a.createdAt)-Date.parse(b.createdAt)||a.commentId-b.commentId);
    const earliestObserved=active[0]??null;
    const winnerNeedsManualCheck=row.incomplete || ambiguous.length>0 || active.some(c=>c.edited) ||
      (active.length>1 && Date.parse(active[0].createdAt)===Date.parse(active[1].createdAt));
    return {number:row.number,title:row.title,labels:row.labels,historyCommentCount:row.historyCommentCount,
      commentCount:row.commentCount,commentPages:row.commentPages,
      status:active.length?"live-claim-observed":row.incomplete||ambiguous.length?"manual-review":"no-recognized-live-claim",
      earliestObserved,winnerNeedsManualCheck,active,inactive,ambiguous,
      incomplete:row.incomplete,readError:row.readError??null};
  });
  return {revision,asOf:new Date(now).toISOString(),commentSince:since,queue,results,
    nextOffset:issueNumbers===undefined&&offset+selected.length<queue.length?offset+selected.length:null,
    note:"Advisory only: comments and lease snapshot are not atomic; arbitrary noncanonical claims may exist. No-recognized-live-claim is not permission to claim. Read all current comments, check live matching leases, post claim, and recheck earliest live claim under the existing protocol. Labels are reported, not interpreted as executable/blocked status."};
}
if (typeof module !== 'undefined') module.exports = {issueClaimCensus};
