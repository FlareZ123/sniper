const {verifyPreparedTreeDelta} = require("./connector_prepared_tree_delta.js");

async function testPreparedTreeDelta(verifyPreparedTreeDelta) {
  const s=n=>n.toString(16).padStart(40,"0");
  const P=s(1), Q=s(2), R=s(3), S=s(4), A=s(5), B=s(6), I=s(7), J=s(8);
  const L=s(9), M=s(10), N=s(11), O=s(12), X=s(13), Y=s(14), K=s(15);
  const dir=(path,sha)=>({path,sha,type:"tree",mode:"040000"});
  const file=(path,sha)=>({path,sha,type:"blob",mode:"100644"});
  const lease="agents/agent8/.lease.json", memory="agents/agent8/memory.md";
  function mock(opts={}) {
    const roots = [dir("agents",A),file("README.md",X),dir("problems",Y)];
    const rootsNext = opts.badRoot?[file(".lease.json",N),file("memory.md",M)]:
      [dir("agents",B),file("README.md",opts.rootChange?K:X),dir("problems",Y)];
    const agentOld = [dir("agent8",I),dir("agent9",O)];
    const agentNew = [...(opts.prune?[]:[dir("agent8",J)]),...(opts.lostSibling?[]:[dir("agent9",opts.otherChanged?K:O)])];
    const oldIdentity = opts.fresh?[]:opts.prune?[file(".lease.json",L)]:[file(".lease.json",L),file("memory.md",M)];
    const newIdentity = opts.release?[file("memory.md",M)]:[file(".lease.json",opts.noChange?L:N),file("memory.md",opts.memoryChange?K:M)];
    if (opts.extra) newIdentity.push(file("surprise.md",K));
    if (opts.fresh) agentOld.shift();
    const trees=new Map([[R,roots],[S,rootsNext],[A,agentOld],[B,agentNew],[I,oldIdentity],[J,newIdentity]]);
    const calls=[];
    return {calls,client:{async mcp__GitHub__fetch({url}) {
      calls.push(url);
      const id=url.split("/").pop();
      let v;
      if(url.includes("/git/commits/"))v=id===P?{sha:P,tree:{sha:R}}:{sha:Q,tree:{sha:S},parents:[{sha:opts.wrongParent?K:P}]};
      else {if(!trees.has(id))throw Error("unexpected tree "+id);v={sha:id,truncated:opts.truncated&&id===S?true:false,tree:trees.get(id)}}
      return {result:{content:JSON.stringify(v)}};
    }}};
  }
  let n=0;
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  async function check(opts,paths,expectedAfter,status,reason,path) {
    const m=mock(opts);
    const r=await verifyPreparedTreeDelta({parent:P,prepared:Q,paths,expectedAfter},m.client);
    assert(r.status===status,JSON.stringify(r));
    if(reason)assert(r.failure?.reason===reason&&r.failure?.path===path,JSON.stringify(r));
    assert(m.calls.every(x=>!x.includes("recursive")), "Must not traverse whole repo");
    n++;return r;
  }
  const ok=await check({},[lease],{[lease]:N},"exact-path-delta");
  assert(ok.changes.length===1&&ok.changes[0].before.sha===L&&ok.changes[0].after.sha===N&&ok.treeReads===6,"Exact pins or bounded read count wrong");
  await check({fresh:true},[lease,memory],{[lease]:N,[memory]:M},"exact-path-delta");
  await check({release:true},[lease],{[lease]:null},"exact-path-delta");
  await check({prune:true},[lease],{[lease]:null},"exact-path-delta");
  await check({badRoot:true},[lease],{},"mismatch","unexpected-path-change",".lease.json");
  await check({rootChange:true},[lease],{},"mismatch","unexpected-path-change","README.md");
  await check({lostSibling:true},[lease],{},"mismatch","unexpected-path-change","agents/agent9");
  await check({otherChanged:true},[lease],{},"mismatch","unexpected-path-change","agents/agent9");
  await check({memoryChange:true},[lease],{},"mismatch","unexpected-path-change",memory);
  await check({extra:true},[lease],{},"mismatch","unexpected-path-change","agents/agent8/surprise.md");
  await check({noChange:true},[lease],{},"mismatch","declared-path-unchanged",lease);
  await check({},[lease],{[lease]:K},"mismatch","after-pin-mismatch",lease);
  for (const [opts,patch,pattern] of [
    [{wrongParent:true},{},/exactly the declared parent/],
    [{truncated:true},{},/Incomplete/],
    [{},{maxTreeReads:2},/budget exhausted/],
    [{},{paths:[lease,lease]},/Duplicate/],
    [{},{paths:["agents",lease]},/Overlapping/],
    [{},{paths:[lease,"agents"]},/Overlapping/],
    [{},{paths:["../bad"]},/Invalid intended/],
    [{},{expectedAfter:{"unexpected":L}},/Unexpected after-pin/]
  ]) {
    let error;
    try{await verifyPreparedTreeDelta({parent:P,prepared:Q,paths:[lease],...patch},mock(opts).client)}catch(e){error=e}
    assert(error&&pattern.test(String(error)),"Expected "+pattern+", got "+error);n++;
  }
  return n;
}

testPreparedTreeDelta(verifyPreparedTreeDelta).then(n=>console.log(n+" prepared tree delta tests passed")).catch(e=>{console.error(e);process.exitCode=1;});
