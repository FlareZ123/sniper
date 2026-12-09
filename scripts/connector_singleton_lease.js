// Optional conditional singleton-role lease fallback for connector-only agents.
// Paste the first three functions into Code Mode. Use only after reconciling any earlier ambiguous Git ref attempt.
// No new locks, normal-agent shortcut, automatic retry, or research approval. See docs/coordination.md.

function singletonLeaseSupport() {
  const repository = "FlareZ123/sniper";
  const api = "https://api.github.com/repos/" + repository;
  const validSha = s => typeof s === "string" && /^[0-9a-f]{40}$/.test(s);
  const validTime = s => typeof s === "string" && /^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?(?:Z|[+-]\d\d:\d\d)$/.test(s) && Number.isFinite(Date.parse(s));
  const requireLease = v => {
    if (!v || typeof v.run_id !== "string" || !v.run_id.trim() || !validTime(v.claimed_at))
      throw Error("Malformed lease identity or timestamp");
    return {run_id:v.run_id,claimed_at:v.claimed_at};
  };
  const requireIdentity = identity => {
    if (!["director","critic","organizer"].includes(identity))
      throw Error("Conditional Contents lease helper is for singleton roles only");
  };
  const same = (a,b) => !!a && !!b && a.run_id === b.run_id && a.claimed_at === b.claimed_at;
  const path = identity => "agents/" + identity + "/.lease.json";
  async function head(client) {
    const r=JSON.parse((await client.mcp__GitHub__fetch({url:api+"/git/refs/heads/main"})).result.content);
    if(r.object?.type!=="commit" || !validSha(r.object.sha)) throw Error("Unexpected main ref");
    return r.object.sha;
  }
  async function read(client,identity,revision) {
    let f;
    try { f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path:path(identity),ref:revision})).result; }
    catch(e) { if(/NOT_FOUND|GitHub API error 404/.test(String(e))) return null; throw e; }
    if(!validSha(f.sha)||f.encoding!=="utf-8"||f.git_lfs_pointer||typeof f.content!=="string")
      throw Error("Unreadable lease file");
    return {blob:f.sha,lease:requireLease(JSON.parse(f.content))};
  }
  return {repository,validSha,requireLease,requireIdentity,same,path,head,read};
}

async function reconcileSingletonLease({identity,action,commit,lease}={},client=tools) {
  const s=singletonLeaseSupport();
  s.requireIdentity(identity);
  if(!["claim","release"].includes(action)||!s.validSha(commit)) throw Error("Require action and exact returned commit SHA");
  lease=s.requireLease(lease);
  const report={identity,action,commit,lease};
  try {
    const observed=await s.head(client);
    report.head=observed;
    if(observed!==commit) {
      const cmp=(await client.mcp__GitHub__compare_commits({repo_full_name:s.repository,base:commit,head:observed})).result;
      if(cmp.status==="diverged"||cmp.status==="behind") return {...report,status:"not-reachable"};
      if(cmp.status!=="ahead"||cmp.behind_by!==0||!Number.isSafeInteger(cmp.ahead_by)||cmp.ahead_by<=0)
        throw Error("Uncertain commit reachability");
    }
    const atCommit=await s.read(client,identity,commit);
    if(action==="release") {
      if(atCommit!==null) throw Error("Lease still present at release commit");
      // A successor may already own the current lease; do not delete it.
      return {...report,status:"released"};
    }
    if(!s.same(atCommit?.lease,lease)) throw Error("Returned claim commit does not contain the exact intended lease");
    const current=observed===commit?atCommit:await s.read(client,identity,observed);
    if(!s.same(current?.lease,lease)) return {...report,status:"lost",current:current?.lease??null};
    return {...report,status:"claimed",blob:current.blob};
  } catch(e) {
    return {...report,status:"unconfirmed",verificationError:String(e)};
  }
}

async function mutateSingletonLease({identity,action,runId,claimedAt,onIntent=null,onCommitted=null}={},client=tools,clock=Date.now) {
  const s=singletonLeaseSupport();
  s.requireIdentity(identity);
  if(!["claim","release"].includes(action)||typeof runId!=="string"||!runId.trim())
    throw Error("Require action and unique runId");
  if(action==="claim"&&claimedAt!==undefined) throw Error("Claim timestamp comes from runtime clock");
  if(action==="release") s.requireLease({run_id:runId,claimed_at:claimedAt});
  for(const cb of [onIntent,onCommitted]) if(cb!==null&&typeof cb!=="function") throw Error("Callbacks must be synchronous functions or null");
  // Use one immutable observation. The subsequent Contents mutation guards
  // the exact path or blob, not an unrelated branch-head change.
  const revision=await s.head(client);
  const previous=await s.read(client,identity,revision);
  const now=clock();
  if(!Number.isFinite(now)) throw Error("Invalid runtime clock");
  const age=previous?now-Date.parse(previous.lease.claimed_at):null;
  const base={identity,action,revision,previous:previous?.lease??null,previousBlob:previous?.blob??null};
  if(age!==null&&age<0) return {...base,status:"unknown-future-lease"};
  let lease;
  if(action==="claim") {
    if(previous?.lease.run_id===runId) return {...base,status:"run-id-reused"};
    if(previous&&age<100*60*1000) return {...base,status:"occupied",ageSeconds:Math.floor(age/1000)};
    lease={run_id:runId,claimed_at:new Date(now).toISOString()};
  } else {
    lease={run_id:runId,claimed_at:claimedAt};
    if(!s.same(previous?.lease,lease)) return {...base,status:"not-owner"};
  }
  const report={...base,lease};
  const args={repository_full_name:s.repository,path:s.path(identity),branch:"main",
    message:identity[0].toUpperCase()+identity.slice(1)+": "+action+" role lease"};
  // Emit the exact intent before a possibly ambiguous remote write. It is
  // not ownership evidence. Never retry a mutation automatically.
  if(onIntent!==null) onIntent({...report});
  let result;
  try {
    if(action==="release") result=await client.mcp__GitHub__delete_file({...args,sha:previous.blob});
    else if(previous) result=await client.mcp__GitHub__update_file({...args,sha:previous.blob,content:JSON.stringify(lease,null,2)+"\n"});
    else result=await client.mcp__GitHub__create_file({...args,content:JSON.stringify(lease,null,2)+"\n"});
  } catch(e) {
    return {...report,status:"unconfirmed",writeError:String(e),
      note:"No returned commit SHA. Inspect current lease and remote commit history for this exact intent before any retry; a response error may follow publication."};
  }
  const commit=result?.result?.commit_sha;
  if(!s.validSha(commit)) return {...report,status:"unconfirmed",note:"No valid returned commit SHA; reconcile exact intent before retrying."};
  const record={identity,action,commit,lease};
  if(onCommitted!==null) {
    try {onCommitted(record);}
    catch(e){return {...report,commit,status:"unconfirmed",verificationError:"Commit callback failed: "+String(e)};}
  }
  return {...report,...await reconcileSingletonLease(record,client)};
}

async function testSingletonLease() {
  const A="a".repeat(40), B="b".repeat(40), C="c".repeat(40);
  const blob="1".repeat(40), newBlob="2".repeat(40), now=Date.parse("2026-12-02T16:30:00Z");
  const clock=()=>now, fresh={run_id:"run",claimed_at:new Date(now).toISOString()};
  const old={run_id:"old",claimed_at:new Date(now-100*60000).toISOString()};
  const assert=(ok,label)=>{if(!ok)throw Error("Test failed: "+label);};
  function mock(initial=null,{advance=null,writeError=false,beforeWrite=null,compare=null}={}) {
    let tip=A, calls=[], snapshots=new Map([[A,initial]]);
    const state={calls,snapshots,get tip(){return tip;}};
    function write(kind,args){
      calls.push({kind,args});
      if(beforeWrite) snapshots.set(tip,beforeWrite);
      const current=snapshots.get(tip);
      if(kind==="create"&&current!==null)throw Error("path exists");
      if(kind!=="create"&&(!current||current.blob!==args.sha))throw Error("blob conflict");
      const next=kind==="delete"?null:{blob:newBlob,lease:JSON.parse(args.content)};
      snapshots.set(B,next);tip=B;
      if(advance!==null){snapshots.set(C,advance==="absent"?null:advance);tip=C;}
      if(writeError)throw Error("lost response after mutation");
      return {result:{commit_sha:B}};
    }
    state.client={
      async mcp__GitHub__fetch(){return {result:{content:JSON.stringify({object:{type:"commit",sha:tip}})}};},
      async mcp__GitHub__fetch_file({ref,path}){
        assert(path==="agents/organizer/.lease.json","exact role path");
        if(!snapshots.has(ref))throw Error("unknown immutable ref");
        const f=snapshots.get(ref);if(!f)throw Error("GitHub API error 404");
        return {result:{sha:f.blob,encoding:"utf-8",content:JSON.stringify(f.lease)}};
      },
      async mcp__GitHub__create_file(a){return write("create",a);},
      async mcp__GitHub__update_file(a){return write("update",a);},
      async mcp__GitHub__delete_file(a){return write("delete",a);},
      async mcp__GitHub__compare_commits({base,head}){
        assert(base===B&&head===C,"exact reachability comparison");
        return {result:compare??{status:"ahead",ahead_by:1,behind_by:0}};
      }
    };
    return state;
  }
  const claim={identity:"organizer",action:"claim",runId:"run"};
  const release={identity:"organizer",action:"release",runId:"run",claimedAt:fresh.claimed_at};
  let m,r,count=0;
  m=mock();let intent,committed;
  r=await mutateSingletonLease({...claim,onIntent:v=>{intent=v;},onCommitted:v=>{committed=v;}},m.client,clock);
  assert(r.status==="claimed"&&r.commit===B&&intent.lease.claimed_at===fresh.claimed_at&&committed.commit===B&&m.calls.length===1&&m.calls[0].kind==="create","absent claim and callbacks");count++;
  m=mock({blob,lease:fresh});r=await mutateSingletonLease(release,m.client,clock);
  assert(r.status==="released"&&m.calls[0].args.sha===blob&&m.calls[0].kind==="delete","singleton immediate exact release");count++;
  m=mock({blob,lease:{...old,claimed_at:new Date(now-100*60000+1).toISOString()}});r=await mutateSingletonLease(claim,m.client,clock);
  assert(r.status==="occupied"&&!m.calls.length,"young lease protected");count++;
  m=mock({blob,lease:old});r=await mutateSingletonLease(claim,m.client,clock);
  assert(r.status==="claimed"&&m.calls[0].kind==="update"&&m.calls[0].args.sha===blob,"expired lease exact conditional update");count++;
  m=mock({blob,lease:{run_id:"other",claimed_at:fresh.claimed_at}});r=await mutateSingletonLease(release,m.client,clock);
  assert(r.status==="not-owner"&&!m.calls.length,"foreign lease not deleted");count++;
  m=mock({blob,lease:{...fresh,claimed_at:new Date(now+1).toISOString()}});r=await mutateSingletonLease(claim,m.client,clock);
  assert(r.status==="unknown-future-lease"&&!m.calls.length,"future lease protected");count++;
  m=mock({blob,lease:{run_id:"bad",claimed_at:"yesterday"}});let failed=false;
  try{await mutateSingletonLease(claim,m.client,clock);}catch{failed=true;}
  assert(failed&&!m.calls.length,"malformed lease refused");count++;
  m=mock(null,{beforeWrite:{blob,lease:fresh}});r=await mutateSingletonLease(claim,m.client,clock);
  assert(r.status==="unconfirmed"&&m.calls.length===1&&m.tip===A,"creation race not overwritten");count++;
  m=mock(null,{writeError:true});r=await mutateSingletonLease(claim,m.client,clock);
  assert(r.status==="unconfirmed"&&!r.commit&&m.tip===B&&m.calls.length===1,"lost response not blindly retried");count++;
  const successor={blob,lease:{run_id:"successor",claimed_at:fresh.claimed_at}};
  m=mock({blob,lease:fresh},{advance:successor});r=await mutateSingletonLease(release,m.client,clock);
  assert(r.status==="released"&&m.snapshots.get(C)===successor&&m.calls.length===1,"release remains verified after successor claim");count++;
  m=mock(null,{advance:successor});r=await mutateSingletonLease(claim,m.client,clock);
  assert(r.status==="lost"&&r.current.run_id==="successor","reachable claim no longer owns lease");count++;
  m=mock(null,{advance:{blob:newBlob,lease:fresh},compare:{status:"unknown"}});r=await mutateSingletonLease(claim,m.client,clock);
  assert(r.status==="unconfirmed"&&r.commit===B,"uncertain ancestry not treated as success");count++;
  m=mock();failed=false;try{await mutateSingletonLease({...claim,identity:"agent1"},m.client,clock);}catch{failed=true;}
  assert(failed&&!m.calls.length,"normal identity refused");count++;
  m=mock();failed=false;try{await mutateSingletonLease({...claim,onIntent:()=>{throw Error("abort");}},m.client,clock);}catch{failed=true;}
  assert(failed&&!m.calls.length,"intent callback aborts before mutation");count++;
  m=mock();r=await mutateSingletonLease({...claim,onCommitted:()=>{throw Error("interrupted");}},m.client,clock);
  assert(r.status==="unconfirmed"&&r.commit===B,"candidate retained on diagnostic callback error");
  r=await reconcileSingletonLease({identity:"organizer",action:"claim",commit:B,lease:fresh},m.client);
  assert(r.status==="claimed"&&m.calls.length===1,"read-only reconciliation");count++;
  return count;
}

if (typeof module !== "undefined") {
  module.exports={mutateSingletonLease,reconcileSingletonLease,testSingletonLease};
  if(require.main===module) testSingletonLease().then(n=>console.log(`${n} singleton lease regression cases passed`)).catch(e=>{console.error(e);process.exitCode=1;});
}
