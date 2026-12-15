const {atomicCiPush} = require('./connector_atomic_ci_push.js');
async function testAtomicCiPush() {
  const assert=(ok,msg)=>{if(!ok)throw Error(msg)};
  const eq=(a,b,msg)=>assert(JSON.stringify(a)===JSON.stringify(b),msg+" "+JSON.stringify(a));
  const s=n=>n.toString(16).padStart(40,"0");
  const root=s(1), scriptTree=s(2), base=s(3), original=s(4), dependency=s(5), prepared=s(6);
  const opts={leasePath:"agents/organizer/.lease.json",runId:"fixture",claimedAt:"2026-12-15T00:00:00Z",baseRevision:base,message:"Organizer: atomic fixture",workflow:{path:".github/workflows/test.yml",before:null,name:"Fixture",body:"permissions:\n  contents: read\njobs: {}"},edits:[{path:"scripts/test.sh",before:original,content:"echo ready\n"}],dependencies:{"scripts/input.txt":dependency}};
  function fixture({head=base,failDependency=false,badDelta=false,move=false,lostLease=false,lostResponse=false,noChanges=false,branchCreatedWrong=false}={}) {
    const calls=[], staged=[]; let ref=head, leases=0;
    const rootEntries=[{path:"scripts",type:"tree",mode:"040000",sha:scriptTree}];
    if(noChanges)rootEntries.push({path:".github",type:"tree",mode:"040000",sha:s(11)});
    const tree=(id,entries)=>({sha:id,truncated:false,tree:entries});
    const response=content=>({result:{content:JSON.stringify(content)}});
    const client={
      mcp__GitHub__fetch:async({url})=>{
        if(url.includes("/git/ref/heads/")){if(ref===null)throw Error("NOT_FOUND: 404: missing");return response({ref:"refs/heads/ci/organizer",object:{sha:ref,type:"commit"}})}
        if(url.endsWith("/git/commits/"+base))return response({sha:base,tree:{sha:root}});
        if(url.endsWith("/git/trees/"+root))return response(tree(root,rootEntries));
        if(url.endsWith("/git/trees/"+scriptTree))return response(tree(scriptTree,[{path:"test.sh",type:"blob",mode:"100755",sha:original},{path:"input.txt",type:"blob",mode:"100644",sha:failDependency?s(99):dependency}]));
        if(url.endsWith("/git/trees/"+s(11)))return response(tree(s(11),[{path:"workflows",type:"tree",mode:"040000",sha:s(12)}]));
        if(url.endsWith("/git/trees/"+s(12)))return response(tree(s(12),[{path:"test.yml",type:"blob",mode:"100644",sha:s(13)}]));
        throw Error("unexpected fetch "+url);
      },
      mcp__GitHub__create_blob:async a=>{calls.push("blob");staged.push(a.content);return {result:{sha:noChanges?(staged.length===1?s(13):original):s(20+staged.length)}}},
      mcp__GitHub__create_tree:async a=>{calls.push("tree");eq(a.tree_elements.map(x=>[x.path,x.mode]),[[".github/workflows/test.yml","100644"],["scripts/test.sh","100755"]],"preserve executable mode");return {result:{sha:s(30)}}},
      mcp__GitHub__create_commit:async a=>{calls.push("commit");eq(a.parent_sha,base,"exact parent");return {result:{sha:prepared}}},
      mcp__GitHub__create_branch:async a=>{calls.push("create-branch");eq(a.sha,base,"new branch base");ref=branchCreatedWrong?s(100):base;return {result:{branch:a.branch_name}}},
      mcp__GitHub__update_ref:async a=>{calls.push("update");eq(a,{repository_full_name:"FlareZ123/sniper",branch_name:"ci/organizer",sha:prepared,force:false,expected_sha:base},"single nonforce CAS");ref=prepared;if(lostResponse)throw Error("response lost");return {result:{success:true}}}
    };
    return {calls,staged,helpers:{client,leaseScope:async a=>{leases++;if(lostLease&&leases===2)throw Error("lease lost");eq(a.trackedInputs,["scripts/test.sh","scripts/input.txt"],"complete declared path filter");if(move&&leases===2)ref=s(101);return {branch:"ci/organizer",trigger:"on:\n  push:\n    branches: ['ci/organizer']\n    paths:\n      - '.github/workflows/test.yml'\n      - 'scripts/test.sh'\n      - 'scripts/input.txt'\n"}},verifyDelta:async a=>{calls.push("delta");eq(a.expectedAfter,{".github/workflows/test.yml":s(21),"scripts/test.sh":s(22)},"exact staged blob pins");return {status:badDelta?"mismatch":"exact-path-delta"}}}};
  }
  let f=fixture(), r=await atomicCiPush(opts,f.helpers);
  eq(r.status,"published","publish");
  eq(f.calls,["blob","blob","tree","commit","delta","update"],"one atomic ref update");
  assert(f.staged[0].includes("scripts/test.sh")&&f.staged[0].includes("scripts/input.txt"),"workflow dependency filters missing");
  f=fixture({head:null});r=await atomicCiPush(opts,f.helpers);eq(f.calls.slice(-2),["create-branch","update"],"create then atomic push");
  f=fixture({lostResponse:true});r=await atomicCiPush(opts,f.helpers);eq(r.status,"published","reconcile lost response");assert(r.updateError,"ambiguity not disclosed");
  f=fixture({noChanges:true});r=await atomicCiPush({...opts,workflow:{...opts.workflow,before:s(13)}},f.helpers);eq(r.status,"no-changes","no-op");assert(!f.calls.includes("update"),"no-op pushed");
  for (const [config,pattern] of [[{failDependency:true},"required input"],[{badDelta:true},"delta rejected"],[{move:true},"changed during staging"],[{lostLease:true},"lease lost"],[{head:s(98)},"base differs"],[{head:null,branchCreatedWrong:true},"does not match base"]]){
    f=fixture(config);let err;try{await atomicCiPush(opts,f.helpers)}catch(e){err=String(e)}
    assert(err?.includes(pattern),"expected failure "+pattern+" got "+err);assert(!f.calls.includes("update"),"unexpected ref update "+pattern);
    if(config.failDependency||config.head===s(98))assert(!f.calls.includes("blob"),"preflight staged invalid input");
  }
  for(const [patch,pattern] of [[{message:"wrong"},"title"],[{edits:[{path:"agents/agent50/.lease.json",before:null,content:"x"}]},"edit path"],[{dependencies:{"scripts/test.sh":dependency}},"overlapping"],[{workflow:{...opts.workflow,body:"jobs: {}\non: push"}},"without name/on"],[{edits:[{path:"scripts/test.sh",before:null,content:"x"}]},"before pin mismatch"]]){
    f=fixture();let err;try{await atomicCiPush({...opts,...patch},f.helpers)}catch(e){err=String(e)}assert(err?.includes(pattern),"expected "+pattern+" got "+err);assert(!f.calls.includes("update"),"invalid plan pushed");
  }
  return "PASS: atomic publication, absent branch, exact pins, mode preservation, no-op, lost response, stale lease, branch race, bad delta, missing input and malformed plans";
}

testAtomicCiPush().then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
