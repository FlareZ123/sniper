const {mutateLease} = require('./connector_lease_mutation.js');

async function testLeaseMutation(mutateLease) {
  const a="a".repeat(40),b="b".repeat(40),c="c".repeat(40),d="d".repeat(40),e="e".repeat(40),f="f".repeat(40),g="1".repeat(40),h="2".repeat(40);
  const nc="3".repeat(40),nd="4".repeat(40),nl="5".repeat(40),mem="6".repeat(40),sibling="7".repeat(40),readme="8".repeat(40);
  const now=Date.parse("2026-12-01T11:00:00Z");
  const stamp=mins=>new Date(now-mins*60000).toISOString();
  const old=mins=>({run_id:"old-run",claimed_at:stamp(mins)});
  const entry=(path,type,sha)=>({path,type,mode:type==="tree"?"040000":"100644",sha});
  const claim={identity:"agent8",action:"claim",runId:"new-run"};
  const release={identity:"agent8",action:"release",runId:"old-run",claimedAt:stamp(70)};
  function mock(opts={}) {
    const identity=opts.identity??"agent8";
    let branch=a, element, reads=0, published=false;
    const root=[entry("agents","tree",c),entry("README.md","blob",readme)];
    const other=entry("agent99","tree",sibling);
    const previousChildren=opts.noFolder?[]:[entry("memory.md","blob",mem)];
    if(opts.previous!==undefined)previousChildren.push(entry(".lease.json","blob",e));
    const oldAgents=[...(opts.noFolder?[]:[entry(identity,"tree",d)]),other];
    const proposedChildren=()=>{
      const children=[...previousChildren.filter(x=>x.path!==".lease.json")];
      if(opts.dropMemory)children.splice(0,children.length);
      if(element?.content!==undefined||opts.releaseRetained)children.push(entry(".lease.json","blob",nl));
      return children;
    };
    const newAgents=()=>[entry(identity,"tree",nd),...(opts.dropSibling?[]:[other])];
    const recursive=(agents,children)=>[...agents,...children.map(x=>({...x,path:identity+"/"+x.path}))];
    const calls=[];
    const api={
      async mcp__GitHub__fetch({url}){
        calls.push(["fetch",url]);let o;
        if(url.endsWith("/git/ref/heads/main")){
          if(++reads>1&&opts.verifyFailure)throw Error("transport");
          o={object:{type:"commit",sha:branch}};
        } else if(url.endsWith("/git/commits/"+a))o={sha:a,tree:{sha:b}};
        else if(url.endsWith("/git/commits/"+g))o={sha:g,tree:{sha:opts.badCommitRoot?b:f},parents:[{sha:a}]};
        else if(url.endsWith("/git/trees/"+b))o={sha:b,truncated:!!opts.truncated,tree:root};
        else if(url.endsWith("/git/trees/"+f))o={sha:f,truncated:!!opts.preparedTruncated,tree:opts.badRoot?[entry(".lease.json","blob",nl),entry("memory.md","blob",mem)]:[entry("agents","tree",nc),entry("README.md","blob",readme)]};
        else if(url.endsWith("/git/trees/"+c+"?recursive=1"))o={sha:c,truncated:!!opts.agentsTruncated,tree:recursive(oldAgents,previousChildren)};
        else if(url.endsWith("/git/trees/"+c))o={sha:c,truncated:false,tree:oldAgents};
        else if(url.endsWith("/git/trees/"+d))o={sha:d,truncated:false,tree:previousChildren};
        else if(url.endsWith("/git/trees/"+nc+"?recursive=1"))o={sha:nc,truncated:!!opts.agentsTruncated,tree:recursive(newAgents(),proposedChildren())};
        else if(url.endsWith("/git/trees/"+nc))o={sha:nc,truncated:false,tree:newAgents()};
        else if(url.endsWith("/git/trees/"+nd))o={sha:nd,truncated:false,tree:proposedChildren()};
        else throw Error("Unexpected URL "+url);
        return {result:{content:JSON.stringify(o)}};
      },
      async mcp__GitHub__fetch_file({path,ref}){
        calls.push(["file",path,ref]);
        if(ref===a) {
          const val=opts.previous;
          if(val===undefined)throw Error("NOT_FOUND: GitHub API error 404");
          return {result:{sha:opts.badBlob?h:e,encoding:"utf-8",content:typeof val==="string"?val:JSON.stringify(val)}};
        }
        if(element?.content===undefined)throw Error("NOT_FOUND: GitHub API error 404");
        const content=published&&opts.lost?JSON.stringify(old(0)):!published&&opts.badPreparedBytes?"wrong bytes":element.content;
        return {result:{sha:nl,encoding:"utf-8",content}};
      },
      async mcp__GitHub__create_tree(args){calls.push(["tree",args]);element=args.tree_elements[0];return {result:{sha:f}}},
      async mcp__GitHub__create_commit(args){calls.push(["commit",args]);return {result:{sha:g}}},
      async mcp__GitHub__update_ref(args){
        calls.push(["update",args]);
        if(opts.conflict){branch=h;throw Error("CAS rejected")}
        if(opts.noPublish)throw Error("unknown transport");
        branch=opts.descendant?h:g;published=true;
        if(opts.timeout)throw Error("transport after write");
        return {result:{success:true}};
      },
      async mcp__GitHub__compare_commits(args){
        calls.push(["compare",args]);return {result:opts.conflict?{status:"diverged",ahead_by:1,behind_by:1}:{status:"ahead",ahead_by:1,behind_by:0}};
      }
    };
    return {api,calls};
  }
  let count=0;
  const assert=(cond,msg)=>{if(!cond)throw Error(msg)};
  async function check(opts,input,status,write=false) {
    const m=mock(opts),result=await mutateLease(input,m.api,()=>now);
    assert(result.status===status,`${status}: ${JSON.stringify(result)}`);
    assert(m.calls.some(([k])=>k==="update")===write,"Wrong write behavior: "+status);
    if(write){
      const update=m.calls.find(([k])=>k==="update")[1];
      assert(update.force===false&&update.expected_sha===a&&update.sha===g,"CAS not enforced");
      const commit=m.calls.find(([k])=>k==="commit")[1];
      assert(commit.parent_sha===a&&commit.tree_sha===f,"Wrong parent/tree");
      const tree=m.calls.find(([k])=>k==="tree")[1];
      assert(tree.base_tree_sha===b&&tree.tree_elements.length===1,"Must edit just lease");
      const element=tree.tree_elements[0];
      assert(element.path==="agents/"+input.identity+"/.lease.json","Wrong lease path");
      if(input.action==="claim")assert(JSON.parse(element.content).claimed_at===stamp(0),"Not runtime timestamp");
      else assert(element.sha===null,"Release must delete");
    }
    count++;return {result,m};
  }
  {
    const {m}=await check({},claim,"claimed",true);
    assert(m.calls.filter(([k,url])=>k==="fetch"&&url.includes("/git/trees/")).map(([,url])=>url.split("/").pop()).join(",")===[b,c+"?recursive=1",f,nc+"?recursive=1"].join(","),"Complete agents subtrees save identity-directory fetches");
  }
  {
    const {m}=await check({agentsTruncated:true,previous:old(100)},claim,"claimed",true);
    assert(m.calls.filter(([k,url])=>k==="fetch"&&url.includes("/git/trees/")).map(([,url])=>url.split("/").pop()).join(",")===[b,c+"?recursive=1",c,d,f,nc+"?recursive=1",nc,nd].join(","),"Truncated subtrees trigger exact targeted fallback");
  }
  {
    const m=mock(),prepared=[];
    const r=await mutateLease({...claim,onPrepared:p=>{
      assert(m.calls.some(([k])=>k==="commit")&&!m.calls.some(([k])=>k==="update"),"Diagnostic must precede ref mutation");
      prepared.push(p);
      assert(p.identity===claim.identity&&p.action==="claim"&&p.revision===a&&p.tree===f&&p.commit===g&&p.lease.run_id===claim.runId&&p.lease.claimed_at===stamp(0),"Incomplete reconciliation record");
      p.lease.run_id="callback-mutation";
    }},m.api,()=>now);
    assert(r.status==="claimed"&&r.lease.run_id===claim.runId&&prepared.length===1,"Diagnostic cannot alter owned lease");count++;
  }
  {
    const m=mock(),prepared=[];
    const r=await mutateLease({...claim,onPrepared:p=>prepared.push(p)},mock({previous:old(1)}).api,()=>now);
    assert(r.status==="occupied"&&prepared.length===0,"No prepared diagnostic for an occupied identity");count++;
  }
  {
    const m=mock();let failure;
    try{await mutateLease({...claim,onPrepared:()=>{throw Error("diagnostic failed")}},m.api,()=>now)}catch(e){failure=e}
    assert(String(failure).includes("diagnostic failed")&&!m.calls.some(([k])=>k==="update"),"Diagnostic failure must stop before ref mutation");count++;
  }
  await check({previous:old(99.999)},claim,"occupied");
  await check({previous:old(100)},claim,"claimed",true);
  await check({previous:old(-1)},claim,"unknown-future-lease");
  await check({previous:{run_id:"new-run",claimed_at:stamp(100)}},claim,"run-id-reused");
  await check({noFolder:true},claim,"new-identity-manual");
  await check({identity:"organizer",noFolder:true},{identity:"organizer",action:"claim",runId:"role-run"},"claimed",true);
  await check({previous:old(69.999)},{...release,claimedAt:stamp(69.999)},"too-early");
  await check({previous:old(70)},release,"released",true);
  await check({previous:old(70)},{...release,claimedAt:stamp(71)},"not-owner");
  await check({previous:old(70)},{...release,runId:"other"},"not-owner");
  await check({},release,"not-owner");
  await check({identity:"critic",previous:old(1)},{identity:"critic",action:"release",runId:"old-run",claimedAt:stamp(1)},"released",true);
  await check({conflict:true},claim,"conflict",true);
  await check({timeout:true},claim,"claimed",true);
  await check({descendant:true},claim,"claimed",true);
  await check({descendant:true,lost:true},claim,"lost",true);
  await check({previous:old(70),descendant:true},release,"released",true);
  await check({noPublish:true},claim,"unconfirmed",true);
  await check({verifyFailure:true},claim,"unconfirmed",true);
  for(const [opts,input,pattern] of [
    [{truncated:true},claim,/Incomplete/],
    [{noFolder:true,previous:old(100)},claim,/Inconsistent identity subtree/],
    [{},{...claim,onPrepared:"invalid"},/onPrepared/],
    [{previous:"not json"},claim,/Malformed/],
    [{previous:old(100),badBlob:true},claim,/Inconsistent lease file/],
    [{},{...claim,identity:"../agent8"},/identity/],
    [{},{...claim,claimedAt:stamp(100)},/generated/],
    [{},{...release,claimedAt:undefined},/original/]
  ]){
    const m=mock(opts);let failure;
    try{await mutateLease(input,m.api,()=>now)}catch(e){failure=e}
    assert(failure&&pattern.test(String(failure)),`Expected ${pattern}, got ${failure}`);
    assert(!m.calls.some(([k])=>["tree","commit","update"].includes(k)),"Invalid input caused write");count++;
  }
  for (const [opts,input,pattern] of [
    [{badRoot:true},claim,/unexpected change at README.md/],
    [{dropSibling:true},claim,/unexpected change at agents\/agent99/],
    [{dropMemory:true},claim,/unexpected change at agents\/agent8\/memory.md/],
    [{badCommitRoot:true},claim,/parent or root tree mismatch/],
    [{preparedTruncated:true},claim,/Incomplete or inconsistent tree/],
    [{badPreparedBytes:true},claim,/incorrect claim bytes/],
    [{previous:old(70),releaseRetained:true},release,/did not delete lease/]
  ]) {
    const m=mock(opts);let failure;
    try{await mutateLease(input,m.api,()=>now)}catch(e){failure=e}
    assert(failure&&pattern.test(String(failure)),"Expected "+pattern+", got "+failure);
    assert(m.calls.some(([k])=>k==="tree")&&!m.calls.some(([k])=>k==="update"),"Unsafe prepared object reached ref update");count++;
  }
  return count;
}

testLeaseMutation(mutateLease).then(n=>console.log(`${n} lease mutation tests passed`)).catch(e=>{console.error(e);process.exitCode=1;});
