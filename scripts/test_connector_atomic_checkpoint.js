const {commitResearchFiles} = require('./connector_atomic_checkpoint.js');

async function runAtomicCheckpointTests(commitResearchFiles) {
  const a="a".repeat(40),b="b".repeat(40),c="c".repeat(40),d="d".repeat(40),e="e".repeat(40),f="f".repeat(40),g="1".repeat(40);
  const h="2".repeat(40);
  const files=[{path:"results",type:"tree",mode:"040000",sha:e},{path:"results/old.md",type:"blob",mode:"100644",sha:d},{path:"scripts",type:"tree",mode:"040000",sha:h},{path:"scripts/run",type:"blob",mode:"100755",sha:d},{path:"link",type:"blob",mode:"120000",sha:d}];
  const direct=new Map([
    [b,files.filter(x=>!x.path.includes("/"))],
    [e,files.filter(x=>x.path.startsWith("results/")).map(x=>({...x,path:x.path.slice(8)}))],
    [h,files.filter(x=>x.path.startsWith("scripts/")).map(x=>({...x,path:x.path.slice(8)}))]
  ]);
  function mock(opts={}){
    let head=opts.head??a;const calls=[];let reads=0;
    const client={
      async mcp__GitHub__fetch({url}){
        calls.push(["fetch",url]);let o;
        if(url.includes("/git/refs/heads/")){reads++;if(opts.verifyFailure&&reads>1)throw Error("transport");o={object:{type:"commit",sha:head}}}
        else if(url.endsWith("/git/commits/"+a))o={sha:a,tree:{sha:b}};
        else if(url.endsWith("/git/trees/"+b+"?recursive=1"))o={sha:b,truncated:opts.truncated??false,tree:files};
        else if(url.includes("/git/trees/")){
          const sha=url.split("/").pop();
          if(!direct.has(sha))throw Error("Unexpected tree "+sha);
          o={sha:opts.wrongTree===sha?g:sha,truncated:opts.truncated===true||opts.truncatedAt===sha,tree:direct.get(sha)};
        }
        else throw Error("Unexpected URL "+url);
        return {result:{content:JSON.stringify(o)}};
      },
      async mcp__GitHub__create_tree(args){calls.push(["tree",args]);return {result:{sha:opts.sameTree?b:c}}},
      async mcp__GitHub__create_commit(args){calls.push(["commit",args]);return {result:{sha:f}}},
      async mcp__GitHub__update_ref(args){
        calls.push(["update",args]);
        if(opts.race){head=g;throw Error("non-fast-forward")}
        if(opts.noPublish)throw Error("denied");
        head=opts.descendant?g:f;
        if(opts.timeout)throw Error("transport after write");
        return {result:{success:true}};
      },
      async mcp__GitHub__compare_commits(args){calls.push(["compare",args]);if(opts.compareFailure)throw Error("comparison unavailable");return {result:opts.race?{status:"diverged",ahead_by:1,behind_by:1}:{status:"ahead",ahead_by:1,behind_by:0}}}
    };return {client,calls};
  }
  const input={revision:a,message:"Agent 99: checkpoint",changes:[{path:"results/old.md",expectedBlob:d,content:"exact \\math\n"},{path:"results/new.md",expectedBlob:null,content:"new proof"}]};
  const assert=(cond,message)=>{if(!cond)throw Error(message)};
  const equal=(x,y,message)=>assert(JSON.stringify(x)===JSON.stringify(y),message+":"+JSON.stringify(x));
  const checkNoWrites=m=>assert(!m.calls.some(([k])=>["tree","commit","update"].includes(k)),"Unexpected writes");
  let count=0;
  async function expectError(m,args,pattern){let err;try{await commitResearchFiles(args,m.client)}catch(e){err=e}assert(err&&pattern.test(String(err)),"Expected "+pattern+" but got "+err);checkNoWrites(m);count++;}
  {
    const m=mock(),r=await commitResearchFiles(input,m.client);equal(r.status,"published","publish");
    const tree=m.calls.find(([k])=>k==="tree")[1];equal(tree.base_tree_sha,b,"base tree");equal(tree.tree_elements,[{path:"results/old.md",mode:"100644",type:"blob",content:"exact \\math\n"},{path:"results/new.md",mode:"100644",type:"blob",content:"new proof"}],"atomic contents");
    const commit=m.calls.find(([k])=>k==="commit")[1];equal(commit.parent_sha,a,"parent");equal(commit.tree_sha,c,"tree");
    const update=m.calls.find(([k])=>k==="update")[1];equal([update.force,update.expected_sha,update.sha],[false,a,f],"non-force CAS");
    equal(m.calls.filter(([k,url])=>k==="fetch"&&url.includes("/git/trees/")).map(([,url])=>url.split("/").pop()),[b,e],"shared parent read once; unrelated subtree not read");count++;
  }
  {
    const m=mock({head:g}),r=await commitResearchFiles(input,m.client);equal(r.stage,"before-write","stale branch");checkNoWrites(m);count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{path:"results/old.md",expectedBlob:e,content:"wrong"}]},m.client);equal(r.stage,"blob-precondition","stale blob");checkNoWrites(m);count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{path:"results/old.md",expectedBlob:null,content:"would overwrite"}]},m.client);equal(r.status,"conflict","exclusive create");checkNoWrites(m);count++;
  }
  await expectError(mock({truncated:true}),input,/Incomplete/);
  await expectError(mock({truncatedAt:e}),input,/Incomplete/);
  await expectError(mock({wrongTree:e}),input,/Incomplete/);
  await expectError(mock(),{...input,treeMode:"unknown"},/treeMode/);
  {
    const m=mock(),r=await commitResearchFiles({...input,treeMode:"recursive"},m.client);equal(r.status,"published","explicit recursive mode");
    equal(m.calls.filter(([k,url])=>k==="fetch"&&url.includes("/git/trees/")).map(([,url])=>url.split("/").pop()),[b+"?recursive=1"],"one recursive snapshot");count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{path:"new/deep/a.md",expectedBlob:null,content:"a"},{path:"new/deep/b.md",expectedBlob:null,content:"b"}]},m.client);
    equal(r.status,"published","new nested directories");
    equal(m.calls.filter(([k,url])=>k==="fetch"&&url.includes("/git/trees/")).map(([,url])=>url.split("/").pop()),[b],"absent parent stops descent");count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{path:"new/deep/a.md",expectedBlob:d,content:"stale"}]},m.client);equal(r.stage,"blob-precondition","absent ancestor conflicts with expected blob");checkNoWrites(m);count++;
  }
  await expectError(mock(),{...input,changes:[{path:"link",expectedBlob:d,content:"bad"}]},/ordinary tracked/);
  await expectError(mock(),{...input,changes:[{path:"results",expectedBlob:null,content:"bad"}]},/ordinary tracked/);
  await expectError(mock(),{...input,changes:[{path:"results/old.md/sub.md",expectedBlob:null,content:"bad"}]},/ancestor/);
  await expectError(mock(),{...input,changes:[input.changes[0],input.changes[0]]},/Duplicate/);
  await expectError(mock(),{...input,changes:[{path:"new",expectedBlob:null,content:"x"},{path:"new/child",expectedBlob:null,content:"y"}]},/collision/);
  await expectError(mock(),{...input,changes:[{path:"agents/agent9/.lease.json",expectedBlob:null,content:"x"}]},/lease protocol/);
  await expectError(mock(),{...input,changes:[{path:"../bad",expectedBlob:null,content:"x"}]},/Invalid repository/);
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{path:"scripts/run",expectedBlob:d,content:"new script"},{path:"results/old.md",expectedBlob:d,content:null}]},m.client);equal(r.status,"published","delete/edit");
    equal(m.calls.find(([k])=>k==="tree")[1].tree_elements,[{path:"scripts/run",mode:"100755",type:"blob",content:"new script"},{path:"results/old.md",mode:"100644",type:"blob",sha:null}],"mode and deletion");count++;
  }
  for(const [opts,status] of [[{sameTree:true},"no-change"],[{race:true},"conflict"],[{timeout:true},"published"],[{descendant:true},"published"],[{noPublish:true},"not-published"],[{verifyFailure:true},"unconfirmed"],[{descendant:true,compareFailure:true},"unconfirmed"]]){
    const m=mock(opts),r=await commitResearchFiles(input,m.client);equal(r.status,status,JSON.stringify(opts));if(opts.sameTree)assert(!m.calls.some(([k])=>k==="commit"||k==="update"),"No-op created commit");count++;
  }
  return count;
}

runAtomicCheckpointTests(commitResearchFiles).then(n=>console.log(`${n} atomic checkpoint tests passed`)).catch(e=>{console.error(e);process.exitCode=1;});
