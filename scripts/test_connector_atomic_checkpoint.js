const {commitResearchFiles} = require('./connector_atomic_checkpoint.js');

async function runAtomicCheckpointTests(commitResearchFiles) {
  const a="a".repeat(40),b="b".repeat(40),c="c".repeat(40),d="d".repeat(40),e="e".repeat(40),f="f".repeat(40),g="1".repeat(40);
  const h="2".repeat(40),pTree="a1".repeat(20),qTree="b1".repeat(20),sTree="c1".repeat(20),pBlob="d1".repeat(20);
  const proof="problems/example/results/proof.md";
  const archive="problems/example/im-results/reviewed-blobs/"+pBlob+"/results/proof.md.blob";
  const files=[{path:"results",type:"tree",mode:"040000",sha:e},{path:"results/old.md",type:"blob",mode:"100644",sha:d},{path:"scripts",type:"tree",mode:"040000",sha:h},{path:"scripts/run",type:"blob",mode:"100755",sha:d},{path:"link",type:"blob",mode:"120000",sha:d},
    {path:"problems",type:"tree",mode:"040000",sha:pTree},
    {path:"problems/example",type:"tree",mode:"040000",sha:qTree},
    {path:"problems/example/results",type:"tree",mode:"040000",sha:sTree},
    {path:proof,type:"blob",mode:"100755",sha:pBlob}];
  const direct=new Map([
    [b,files.filter(x=>!x.path.includes("/"))],
    [e,files.filter(x=>x.path.startsWith("results/")).map(x=>({...x,path:x.path.slice(8)}))],
    [h,files.filter(x=>x.path.startsWith("scripts/")).map(x=>({...x,path:x.path.slice(8)}))],
    [pTree,[{path:"example",type:"tree",mode:"040000",sha:qTree}]],
    [qTree,[{path:"results",type:"tree",mode:"040000",sha:sTree}]],
    [sTree,[{path:"proof.md",type:"blob",mode:"100755",sha:pBlob}]]
  ]);
  const newRecordsTree="e1".repeat(20),rootBlob="f1".repeat(20),cardBlob="a2".repeat(20);
  const card=(status)=>"# A\n\n**Status:** "+status+"  \n**Dossier:** [Problem dossier](../../problems/example/README.md)  \n**Result:** solved\n**Proof:** pinned\n**Checks:** recorded\n";
  const scoreboard=(v,c)=>"**"+v+" internally verified complete original-problem solutions**\n| Complete candidates awaiting verification | "+c+" |\n| Internally verified solutions | "+v+" |\n";
  const modernFiles=[...files,{path:"results/records",type:"tree",mode:"040000",sha:newRecordsTree},
    {path:"results/README.md",type:"blob",mode:"100644",sha:rootBlob},
    {path:"results/records/a.md",type:"blob",mode:"100644",sha:cardBlob}];
  function mock(opts={}){
    let head=opts.head??a;const calls=[];let reads=0;
    const client={
      async mcp__GitHub__fetch_file({path,ref}) {
        if(path==="problems/README.md"&&ref===a&&opts.portfolioBefore!==undefined)
          return {result:{sha:opts.portfolioSnapshotSha??pBlob,encoding:"utf-8",content:opts.portfolioBefore}};
        if(!opts.modern||ref!==a)throw Error("Unexpected content snapshot");
        if(path==="results/README.md")return {result:{sha:opts.scoreSha??rootBlob,encoding:"utf-8",content:opts.scoreText??scoreboard(0,1)}};
        if(path==="results/records/a.md")return {result:{sha:cardBlob,encoding:"utf-8",content:card("Candidate")}};
        throw Error("Unexpected file "+path);
      },
      async mcp__GitHub__fetch({url}){
        calls.push(["fetch",url]);let o;
        if(url.includes("/git/refs/heads/")){reads++;if(opts.verifyFailure&&reads>1)throw Error("transport");o={object:{type:"commit",sha:head}}}
        else if(url.endsWith("/git/commits/"+a))o={sha:a,tree:{sha:b}};
        else if(url.endsWith("/git/trees/"+b+"?recursive=1"))o={sha:b,truncated:opts.truncated??false,tree:opts.modern?modernFiles:files};
        else if(url.includes("/git/trees/")){
          const sha=url.split("/").pop();
          let entries=direct.get(sha);
          if(opts.modern&&sha===e)entries=modernFiles.filter(x=>/^results\/[^/]+$/.test(x.path)).map(x=>({...x,path:x.path.slice(8)}));
          if(opts.modern&&sha===newRecordsTree)entries=[{path:"a.md",type:"blob",mode:"100644",sha:cardBlob}];
          if(opts.portfolioBefore!==undefined&&sha===pTree)entries=[...entries,{path:"README.md",type:"blob",mode:"100644",sha:pBlob}];
          if(!entries)throw Error("Unexpected tree "+sha);
          o={sha:opts.wrongTree===sha?g:sha,truncated:opts.truncated===true||opts.truncatedAt===sha,tree:entries};
        }
        else throw Error("Unexpected URL "+url);
        return {result:{content:JSON.stringify(o)}};
      },
      async mcp__GitHub__create_blob(args){calls.push(["blob",args]);if(opts.blobError)throw Error("blob creation failed");return {result:{sha:opts.badBlob?"invalid":g}}},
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
  const checkNoWrites=m=>assert(!m.calls.some(([k])=>["blob","tree","commit","update"].includes(k)),"Unexpected writes");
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
  {
    const header="# Portfolio\r\n\r\n| Problem | Status | Current result / next obligation |\r\n|---|---|---|\r\n";
    const row="| [X](x/README.md) | candidate | cardinality \\|C\\| |\r\n";
    const portfolio={path:"problems/README.md",expectedBlob:null,content:header+row};
    const m=mock(),r=await commitResearchFiles({...input,changes:[portfolio]},m.client);
    equal(r.status,"published","valid canonical portfolio");
    equal(m.calls.find(([k])=>k==="tree")[1].tree_elements[0].content,portfolio.content,"portfolio preserved literally");count++;
    for(const [content,pattern] of [
      [header+row.replaceAll("\\|","|"),/Malformed portfolio row at line 5: x\/README.md; 6 unescaped pipes/],
      [header+"| [X](x/README.md) | open | slack |C\\|\r\n",/misplaced table delimiter/],
      [header+row+"\r\n"+row,/detached canonical table/],
      [header,/empty or detached/],
      [header+row.replace("x/README.md","https://example.com"),/Malformed portfolio row/],
      [header.replace("|---|---|---|","|---|---|")+row,/header\/separator/]
    ])await expectError(mock(),{...input,changes:[{...portfolio,content}]},pattern);
  }
  {
    const marker="**2 open research dossiers · 0 complete candidates awaiting verification.**";
    const table="| Problem | Status | Current result / next obligation |\n|---|---|---|\n";
    const row="| [X](x/README.md) | Open for research | first |\n";
    const second="| [Y](y/README.md) | Open for research | second |\n";
    const compact=marker+"\n\n"+table+row+second;
    const portfolio={path:"problems/README.md",expectedBlob:null,content:compact};
    const m=mock(),r=await commitResearchFiles({...input,changes:[portfolio]},m.client);
    equal(r.status,"published","valid compact portfolio");count++;
    for(const [content,pattern] of [
      [compact+second.replace("[Y]","[Y companion]"),/Duplicate compact portfolio dossier y/],
      [compact.replace("y/README.md","y/im-results/proof.md"),/Noncanonical compact portfolio row/],
      [compact.replace("y/README.md","y/README.md#detail"),/Noncanonical compact portfolio row/],
      [compact.trimEnd(),/LF line ending/],
      [compact+ "\n"+marker+"\n",/one compact portfolio count line/],
      [compact.replace(marker+"\n\n","")+"\n"+marker+"\n",/before the table/],
      [null,/Cannot delete the canonical portfolio/]
    ])await expectError(mock(),{...input,changes:[{...portfolio,content,expectedBlob:content===null?pBlob:null}]},pattern);
    const legacy=table+row+row.replace("[X]","[X companion]");
    const l=mock(),lr=await commitResearchFiles({...input,changes:[{...portfolio,content:legacy}]},l.client);
    equal(lr.status,"published","legacy shared-dossier table remains supported");count++;
    await expectError(mock({portfolioBefore:compact}),{...input,changes:[{...portfolio,expectedBlob:pBlob,content:legacy}]},/Cannot remove the compact portfolio count line/);
    await expectError(mock({portfolioBefore:compact,portfolioSnapshotSha:g}),{...input,changes:[{...portfolio,expectedBlob:pBlob,content:legacy}]},/Incomplete UTF-8 portfolio snapshot/);
    const existingLegacy=mock({portfolioBefore:legacy}),ok=await commitResearchFiles({...input,changes:[{...portfolio,expectedBlob:pBlob,content:legacy.replace("first","revised")}]},existingLegacy.client);
    equal(ok.status,"published","pinned legacy revision remains editable");count++;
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

  const archiveChange={path:archive,expectedBlob:null,archiveFrom:{path:proof,expectedBlob:pBlob}};
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{path:proof,expectedBlob:pBlob,content:"revised proof"},archiveChange]},m.client);
    equal(r.status,"published","archive old proof atomically with edit");
    equal(m.calls.find(([k])=>k==="tree")[1].tree_elements,[
      {path:proof,mode:"100755",type:"blob",content:"revised proof"},
      {path:archive,mode:"100644",type:"blob",sha:pBlob}],"archive references exact old blob and drops executable mode");count++;
  }
  for(const treeMode of ["targeted","recursive"]){
    const m=mock(),r=await commitResearchFiles({...input,treeMode,changes:[archiveChange]},m.client);
    equal(r.status,"published","copy guarded unchanged source");
    equal(m.calls.find(([k])=>k==="tree")[1].tree_elements,[{path:archive,mode:"100644",type:"blob",sha:pBlob}],"no byte transport");count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{...archiveChange,path:archive.replace(pBlob,d),archiveFrom:{path:proof,expectedBlob:d}}]},m.client);
    equal([r.status,r.stage,r.path],["conflict","read-dependency",proof],"stale source rejected");checkNoWrites(m);count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,changes:[{path:proof,expectedBlob:pBlob,content:null},archiveChange]},m.client);
    equal(r.status,"published","archive old source while deleting it");
    equal(m.calls.find(([k])=>k==="tree")[1].tree_elements,[{path:proof,mode:"100755",type:"blob",sha:null},{path:archive,mode:"100644",type:"blob",sha:pBlob}],"source deletion retains reviewed bytes");count++;
  }
  await expectError(mock(),{...input,changes:[{...archiveChange,content:"bad"}]},/instead of content/);
  await expectError(mock(),{...input,changes:[{...archiveChange,expectedBlob:d}]},/new path/);
  await expectError(mock(),{...input,changes:[{...archiveChange,path:archive.replace("/example/","/other/")}]},/Archive destination/);
  await expectError(mock(),{...input,changes:[{...archiveChange,archiveFrom:{path:"results/old.md",expectedBlob:d}}]},/problem-local/);
  await expectError(mock(),{...input,changes:[{...archiveChange,archiveFrom:{path:archive,expectedBlob:pBlob}}]},/nonarchive/);
  await expectError(mock(),{...input,changes:[{path:proof,expectedBlob:d,content:"bad"},archiveChange]},/write precondition/);
  await expectError(mock(),{...input,changes:[archiveChange],readDependencies:[{path:proof,expectedBlob:d}]},/read precondition/);

  // A busy branch advances from a to g, but the result blob and declared
  // read dependency are unchanged unless explicitly varied in the fixture.
  function movingMock(opts={}){
    const t2="3".repeat(40),t3="4".repeat(40),r2="5".repeat(40),
          changed="6".repeat(40),newTree2="7".repeat(40),newCommit2="8".repeat(40),third="9".repeat(40);
    let head=opts.initialStale?g:a, attempts=0;
    const calls=[];
    const nextRoot=direct.get(b).map(x=>x.path==="scripts"?{...x,sha:t3}:x.path==="results"&&opts.changedWrite?{...x,sha:r2}:x.path==="problems"&&opts.changedArchive?{...x,sha:"a2".repeat(20)}:x);
    const trees=new Map([...direct,[t2,nextRoot],[t3,direct.get(h).map(x=>opts.changedRead?{...x,sha:changed}:x)],[r2,direct.get(e).map(x=>({...x,sha:changed}))],
      ["a2".repeat(20),[{path:"example",type:"tree",mode:"040000",sha:"b2".repeat(20)}]],
      ["b2".repeat(20),[{path:"results",type:"tree",mode:"040000",sha:"c2".repeat(20)}]],
      ["c2".repeat(20),[{path:"proof.md",type:"blob",mode:"100755",sha:changed}]]]);
    const client={
      async mcp__GitHub__fetch({url}){
        calls.push(["fetch",url]);let o;
        if(url.includes("/git/refs/heads/"))o={object:{type:"commit",sha:head}};
        else if(url.endsWith("/git/commits/"+a))o={sha:a,tree:{sha:b}};
        else if(url.endsWith("/git/commits/"+g))o={sha:g,tree:{sha:t2}};
        else if(url.includes("/git/trees/")){
          const sha=url.split("/").pop();
          if(!trees.has(sha))throw Error("Unexpected tree "+sha);
          o={sha,truncated:false,tree:trees.get(sha)};
        } else throw Error("Unexpected URL "+url);
        return {result:{content:JSON.stringify(o)}};
      },
      async mcp__GitHub__create_blob(args){calls.push(["blob",args]);return {result:{sha:h}}},
      async mcp__GitHub__create_tree(args){calls.push(["tree",args]);return {result:{sha:args.base_tree_sha===b?c:newTree2}}},
      async mcp__GitHub__create_commit(args){calls.push(["commit",args]);return {result:{sha:args.parent_sha===a?f:newCommit2}}},
      async mcp__GitHub__update_ref(args){
        calls.push(["update",args]);attempts++;
        if(opts.race && attempts===1){head=g;throw Error("non-fast-forward")}
        if(opts.raceTwice && attempts===2){head=third;throw Error("second non-fast-forward")}
        if(opts.denied)throw Error("denied");
        head=args.sha;
        return {result:{success:true}};
      },
      async mcp__GitHub__compare_commits(args){
        calls.push(["compare",args]);
        if(opts.compareFailure && args.base===f)throw Error("publication comparison unavailable");
        if(args.base===f||args.base===newCommit2)return {result:{status:"diverged",ahead_by:1,behind_by:1}};
        if(args.base===a&&args.head===g){
          if(opts.ancestryFailure)throw Error("ancestry unavailable");
          return {result:opts.rewritten?{status:"diverged",ahead_by:1,behind_by:1}:{status:"ahead",ahead_by:1,behind_by:0}};
        }
        throw Error("Unexpected compare");
      }
    };
    return {client,calls,t2,newCommit2};
  }
  {
    const m=movingMock({initialStale:true,changedArchive:true}),r=await commitResearchFiles({...input,maxRebases:1,readDependencies:[],changes:[archiveChange]},m.client);
    equal([r.status,r.stage,r.path],["conflict","read-dependency",proof],"archive source auto-guard survives rebase");checkNoWrites(m);count++;
  }
  {
    const m=movingMock({race:true,changedArchive:true}),r=await commitResearchFiles({...input,maxRebases:1,readDependencies:[],changes:[archiveChange]},m.client);
    equal([r.status,r.stage,r.path],["conflict","read-dependency",proof],"archive source change after CAS conflict blocks second publication");
    equal(m.calls.filter(([k])=>k==="update").length,1,"only one ref mutation attempt");count++;
  }
  const guarded={...input,maxRebases:1,readDependencies:[{path:"scripts/run",expectedBlob:d}]};
  for(const opts of [{initialStale:true},{race:true}]){
    const m=movingMock(opts),r=await commitResearchFiles(guarded,m.client);
    equal(r.status,"published","guarded disjoint rebase");
    equal([r.requestedRevision,r.revision,r.rebases,r.commit],[a,g,1,m.newCommit2],"explicit rebase provenance");
    const finalTree=m.calls.filter(([k])=>k==="tree").at(-1)[1];
    equal(finalTree.base_tree_sha,m.t2,"rebase preserves unrelated new root");
    const finalUpdate=m.calls.filter(([k])=>k==="update").at(-1)[1];
    equal([finalUpdate.force,finalUpdate.expected_sha,finalUpdate.sha],[false,g,m.newCommit2],"fresh non-force CAS");
    const readShas=m.calls.filter(([k,url])=>k==="fetch"&&url.includes("/git/trees/")).map(([,url])=>url.split("/").pop());
    if(opts.race)equal(readShas.filter(x=>x===e).length,1,"unchanged immutable results tree reused after CAS conflict");
    equal(readShas.filter(x=>x===m.t2).length,1,"new root tree fetched after branch advance");
    count++;
  }
  {
    const m=movingMock({initialStale:true,changedRead:true}),r=await commitResearchFiles(guarded,m.client);
    equal([r.status,r.stage,r.path],["conflict","read-dependency","scripts/run"],"changed read input refuses rebase");checkNoWrites(m);count++;
  }
  {
    const m=movingMock({initialStale:true,changedWrite:true}),r=await commitResearchFiles(guarded,m.client);
    equal([r.status,r.stage,r.path],["conflict","blob-precondition","results/old.md"],"changed write input refuses rebase");checkNoWrites(m);count++;
  }
  for(const [opts,stage,path] of [[{race:true,changedRead:true},"read-dependency","scripts/run"],[{race:true,changedWrite:true},"blob-precondition","results/old.md"]]){
    const m=movingMock(opts),r=await commitResearchFiles(guarded,m.client);
    equal([r.status,r.stage,r.path],["conflict",stage,path],"cached immutable trees cannot bypass changed path guards");
    equal(m.calls.filter(([k])=>k==="update").length,1,"changed input after conflict blocks second publication");
    count++;
  }
  for(const [opts,reason] of [[{initialStale:true,rewritten:true},"not-descendant"],[{initialStale:true,ancestryFailure:true},"ancestry-unavailable"]]){
    const m=movingMock(opts),r=await commitResearchFiles(guarded,m.client);
    equal([r.status,r.rebaseBlocked],["conflict",reason],"unproved ancestry refuses rebase");checkNoWrites(m);count++;
  }
  {
    const m=movingMock({race:true,compareFailure:true}),r=await commitResearchFiles(guarded,m.client);
    equal(r.status,"unconfirmed","ambiguous publication never retried");
    equal(m.calls.filter(([k])=>k==="update").length,1,"only one ref mutation attempt");count++;
  }
  {
    const m=movingMock({race:true,raceTwice:true}),r=await commitResearchFiles(guarded,m.client);
    equal([r.status,r.stage,r.rebases],["conflict","publication",1],"bounded rebase exhaustion");
    equal(m.calls.filter(([k])=>k==="update").length,2,"no third ref mutation");count++;
  }
  {
    const m=movingMock({denied:true}),r=await commitResearchFiles(guarded,m.client);
    equal(r.status,"not-published","denied publication never retried");
    equal(m.calls.filter(([k])=>k==="update").length,1,"only one denied attempt");count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,readDependencies:[{path:"scripts/absent",expectedBlob:null}]},m.client);
    equal(r.status,"published","explicit absent read dependency");count++;
  }
  await expectError(mock(),{...input,maxRebases:1},/Explicit readDependencies/);
  await expectError(mock(),{...input,maxRebases:3,readDependencies:[]},/maxRebases/);
  await expectError(mock(),{...input,readDependencies:[{path:"results/old.md",expectedBlob:d}]},/Duplicate read\/write/);
  await expectError(mock(),{...input,readDependencies:[{path:"link",expectedBlob:d}]},/ordinary files may be read/);
  {
    const m=mock({descendant:true}),r=await commitResearchFiles({...input,maxRebases:2,readDependencies:[]},m.client);
    equal([r.status,r.rebases],["published",0],"reachable commit never retried");
    equal(m.calls.filter(([k])=>k==="update").length,1,"one successful update");count++;
  }

  {
    const m=mock(),prepared=[];
    const r=await commitResearchFiles({...input,onPrepared:p=>{
      assert(m.calls.some(([k])=>k==="commit"),"callback after object creation");
      assert(!m.calls.some(([k])=>k==="update"),"callback before ref mutation");
      prepared.push(p);
    }},m.client);
    equal(r.status,"published","pre-publication diagnostic");
    equal(prepared,[{revision:a,commit:f,tree:c}],"candidate reconciliation record");
    count++;
  }
  {
    const m=movingMock({race:true}),prepared=[];
    const r=await commitResearchFiles({...guarded,onPrepared:p=>prepared.push(p)},m.client);
    equal(r.status,"published","rebase candidate diagnostics");
    equal(prepared.map(p=>[p.revision,p.commit]),[[a,f],[g,m.newCommit2]],"both attempt identifiers emitted");
    equal(prepared.map(p=>p.readDependencies),[{"scripts/run":d},{"scripts/run":d}],"same checked extra pins on both attempts");
    count++;
  }
  {
    const m=mock({sameTree:true}),prepared=[];
    const r=await commitResearchFiles({...input,onPrepared:p=>prepared.push(p)},m.client);
    equal([r.status,prepared.length],["no-change",0],"no candidate for unchanged tree");
    count++;
  }
  {
    const m=mock();
    let err;
    try{await commitResearchFiles({...input,onPrepared:()=>{throw Error("diagnostic failed")}},m.client)}catch(e){err=e}
    assert(String(err).includes("diagnostic failed"),"callback error propagated");
    assert(!m.calls.some(([k])=>k==="update"),"callback failure stops before ref mutation");
    count++;
  }
  {
    const m=mock(),prepared=[];
    const r=await commitResearchFiles({...input,changes:[archiveChange],
      readDependencies:[{path:"scripts/run",expectedBlob:d.toUpperCase()},{path:"scripts/absent",expectedBlob:null}],
      onPrepared:p=>prepared.push(p)},m.client);
    equal(r.status,"published","explicit handoff with archive");
    equal(prepared[0].readDependencies,{"scripts/run":d,"scripts/absent":null,[proof]:pBlob},"normalized exact pins including absence and implicit archive source");
    count++;
  }
  {
    const m=mock(),prepared=[];
    const r=await commitResearchFiles({...input,readDependencies:[],onPrepared:p=>prepared.push(p)},m.client);
    equal(r.status,"published","explicit empty handoff");
    equal(prepared[0].readDependencies,{},"empty explicit plan differs from omitted plan");
    count++;
  }
  await expectError(mock(),{...input,onPrepared:"not a function"},/onPrepared/);
  // Simulate multiple catalog-sized files and verify their exact UTF-8 text
  // stays out of the aggregate tree request without changing publication.
  {
    const large="é😀\\\n".repeat(90000), medium="m".repeat(200000);
    const m=mock(),r=await commitResearchFiles({...input,changes:[
      {path:"results/old.md",expectedBlob:d,content:large},
      {path:"results/new.md",expectedBlob:null,content:medium}
    ]},m.client);
    equal(r.status,"published","large automatic staged checkpoint");
    const blobs=m.calls.filter(([k])=>k==="blob");
    equal(blobs.length,1,"only enough largest entries staged");
    assert(blobs[0][1].content===large&&blobs[0][1].encoding==="utf-8","exact Unicode and backslash text staged");
    const tree=m.calls.find(([k])=>k==="tree")[1];
    equal(tree.tree_elements,[{path:"results/old.md",mode:"100644",type:"blob",sha:g},{path:"results/new.md",mode:"100644",type:"blob",content:medium}],"tree contains blob ID and remaining inline text");
    assert(JSON.stringify(tree).length<210000,"aggregate request substantially reduced");count++;
  }
  {
    const m=mock(),aText="é".repeat(150000),bText="x".repeat(300000);
    const r=await commitResearchFiles({...input,changes:[
      {path:"results/old.md",expectedBlob:d,content:aText},
      {path:"results/new.md",expectedBlob:null,content:bText}]},m.client);
    equal(r.status,"published","combined UTF-8 byte budget triggers staging");
    assert(m.calls.filter(([k])=>k==="blob").length===1,"aggregate byte count, not per-file or UTF-16 count");
    count++;
  }
  {
    const m=mock(),large="x".repeat(600000);
    const r=await commitResearchFiles({...input,blobMode:"inline",changes:[{path:"results/old.md",expectedBlob:d,content:large}]},m.client);
    equal(r.status,"published","explicit inline fallback");
    assert(!m.calls.some(([k])=>k==="blob"),"inline mode does not stage");
    assert(m.calls.find(([k])=>k==="tree")[1].tree_elements[0].content===large,"inline override preserves content");count++;
  }
  {
    const m=mock(),same="same text";
    const r=await commitResearchFiles({...input,blobMode:"staged",changes:[
      {path:"scripts/run",expectedBlob:d,content:same},
      {path:"results/new.md",expectedBlob:null,content:same},
      {path:"results/old.md",expectedBlob:d,content:null},archiveChange]},m.client);
    equal(r.status,"published","forced staging coexists with deletes and archives");
    equal(m.calls.filter(([k])=>k==="blob").length,1,"identical content staged once");
    equal(m.calls.find(([k])=>k==="tree")[1].tree_elements,[
      {path:"scripts/run",mode:"100755",type:"blob",sha:g},
      {path:"results/new.md",mode:"100644",type:"blob",sha:g},
      {path:"results/old.md",mode:"100644",type:"blob",sha:null},
      {path:archive,mode:"100644",type:"blob",sha:pBlob}],"mode, deletion and exact archive reference retained");count++;
  }
  {
    const m=mock(),r=await commitResearchFiles({...input,blobMode:"staged",changes:[{path:"results/old.md",expectedBlob:e,content:"wrong"}]},m.client);
    equal(r.stage,"blob-precondition","stale write checked before staging");checkNoWrites(m);count++;
  }
  for(const [opts,pattern] of [[{blobError:true},/blob creation failed/],[{badBlob:true},/Invalid staged blob SHA/]]){
    const m=mock(opts);let err;try{await commitResearchFiles({...input,blobMode:"staged"},m.client)}catch(e){err=e}
    assert(err&&pattern.test(String(err)),"staging error propagated");
    assert(!m.calls.some(([k])=>["tree","commit","update"].includes(k)),"staging failure cannot publish");count++;
  }
  {
    const m=movingMock({race:true}),r=await commitResearchFiles({...guarded,blobMode:"staged"},m.client);
    equal(r.status,"published","staged guarded rebase");
    equal(m.calls.filter(([k])=>k==="blob").length,2,"each exact content staged once across retry");
    equal(m.calls.filter(([k])=>k==="update").length,2,"same bounded CAS retry semantics");count++;
  }
  {
    const m=movingMock({race:true,changedWrite:true}),r=await commitResearchFiles({...guarded,blobMode:"staged"},m.client);
    equal([r.status,r.stage],["conflict","blob-precondition"],"staged rebase still refuses changed write");
    equal(m.calls.filter(([k])=>k==="update").length,1,"no second publication");count++;
  }
  await expectError(mock(),{...input,blobMode:"bad"},/blobMode/);
  await expectError(mock(),{...input,blobMode:"staged",changes:[{path:"results/new.md",expectedBlob:null,content:"\ud800"}]},/non-UTF-8/);
  {
    const dossier={path:"problems/example/review.md",expectedBlob:null,content:"exact review"};
    const cardChange={path:"results/records/a.md",expectedBlob:cardBlob,content:card("Verified")};
    const tally={path:"results/README.md",expectedBlob:rootBlob,content:scoreboard(1,0)};
    const changes=[dossier,cardChange,tally];
    for(const treeMode of ["targeted","recursive"]){
      const m=mock({modern:true}),r=await commitResearchFiles({...input,changes,treeMode},m.client);
      equal(r.status,"published","modern promotion and exact scoreboard");count++;
    }
    await expectError(mock({modern:true}),{...input,changes:[cardChange,tally]},/dossier and record status/);
    await expectError(mock({modern:true}),{...input,changes:[dossier,cardChange]},/exactly when/);
    await expectError(mock({modern:true}),{...input,changes:[dossier,cardChange,{...tally,content:scoreboard(2,0)}]},/matching record status/);
    await expectError(mock({modern:true}),{...input,changes:[{path:"results/complete-solutions.md",expectedBlob:null,content:"legacy"}]},/Retired or unsupported/);
    await expectError(mock({modern:true}),{...input,changes:[dossier,{...cardChange,content:card("Verified")+"**Status:** Candidate\n"},tally]},/Malformed result record/);
    const relabelled=card("Verified").replace("[Problem dossier]","[Problem dossier and scoped source/priority decision]");
    {
      const m=mock({modern:true}),r=await commitResearchFiles({...input,changes:[dossier,{...cardChange,content:relabelled},tally]},m.client);
      equal(r.status,"published","display-label-only variation preserves exact target");count++;
    }
    for(const bad of ["[]","[ ]","[nested [x]]","[bad\\]"]){
      await expectError(mock({modern:true}),{...input,changes:[dossier,{...cardChange,content:card("Verified").replace("[Problem dossier]",bad)},tally]},/Malformed result record/);
    }
    await expectError(mock({modern:true}),{...input,changes:[dossier,{...cardChange,content:relabelled+"**Dossier:** malformed duplicate\n"},tally]},/Malformed result record/);
    await expectError(mock({modern:true}),{...input,changes:[dossier,{...cardChange,content:relabelled.replace("problems/example/","problems/other/")},tally]},/Record cannot change dossier/);
  }
  // Counter refresh is opt-in for complete text, modifies only the marker,
  // and reads an unchanged scoreboard at the exact attempted revision.
  {
    const marker="**9 open research dossiers · 8 complete candidates awaiting verification.**";
    const source=marker+" Keep this prose.\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n| [X](x/README.md) | Open for research | cardinality \\|C\\| |\n| [Y](y/README.md) | Awaiting verification | exact proof |\n";
    const portfolio={path:"problems/README.md",expectedBlob:pBlob,content:source};
    const expected=source.replace(marker,"**1 open research dossiers · 1 complete candidates awaiting verification.**");
    {
      const m=mock({modern:true,portfolioBefore:source}),prepared=[];
      const r=await commitResearchFiles({...input,changes:[portfolio],refreshPortfolioCounts:true,onPrepared:p=>prepared.push(p)},m.client);
      equal(r.status,"published","refresh compact counters against pinned scoreboard");
      equal(m.calls.find(([k])=>k==="tree")[1].tree_elements[0].content,expected,"only exact counter spans rewritten");
      equal(r.portfolioCountRefresh.current,{openDossiers:"1",completeCandidates:"1"},"published counter diagnostic");
      equal(prepared[0].portfolioCountRefresh,r.portfolioCountRefresh,"prepared diagnostic matches actual content");
      equal(portfolio.content,source,"caller input unchanged");count++;
    }
    {
      const m=mock({modern:true,portfolioBefore:source}),r=await commitResearchFiles({...input,changes:[portfolio]},m.client);
      equal(r.status,"published","whole-file exact default");
      equal(m.calls.find(([k])=>k==="tree")[1].tree_elements[0].content,source,"exact default never rewrites caller text");count++;
    }
    {
      const m=mock({modern:true,portfolioBefore:source});
      const changes=[portfolio,{path:"problems/example/review.md",expectedBlob:null,content:"exact review"},
        {path:"results/records/a.md",expectedBlob:cardBlob,content:card("Verified")},
        {path:"results/README.md",expectedBlob:rootBlob,content:scoreboard(1,0)}];
      const r=await commitResearchFiles({...input,changes,refreshPortfolioCounts:true},m.client);
      equal(r.status,"published","same-checkpoint transition");
      equal(m.calls.find(([k])=>k==="tree")[1].tree_elements[0].content,source.replace(marker,"**1 open research dossiers · 0 complete candidates awaiting verification.**"),"use intended rather than old candidate count");
      equal(r.portfolioCountRefresh.scoreboardChangedInCheckpoint,true,"indicate intended scoreboard");count++;
    }
    await expectError(mock({modern:true,portfolioBefore:source,scoreSha:g}),{...input,changes:[portfolio],refreshPortfolioCounts:true},/Incomplete pinned scoreboard/);
    await expectError(mock({modern:true,portfolioBefore:source,scoreText:scoreboard(1,2).replace("Internally verified solutions | 1","Internally verified solutions | 0")}),{...input,changes:[portfolio],refreshPortfolioCounts:true},/malformed or mismatched/);
    // Rebase after a disjoint result-count change with the portfolio blob
    // unchanged. The second exact attempted tree must use the new count.
    {
      const rt2="b3".repeat(20),root2="c3".repeat(20),score2="d3".repeat(20),commit2="e3".repeat(20),tree2="f3".repeat(20);
      let head=a,attempts=0;const written=[],seen=[];
      const rootEntries=[{path:"problems",type:"tree",mode:"040000",sha:pTree},{path:"results",type:"tree",mode:"040000",sha:e}];
      const resultEntries=[{path:"records",type:"tree",mode:"040000",sha:newRecordsTree},{path:"README.md",type:"blob",mode:"100644",sha:rootBlob}];
      const trees=new Map([[b,rootEntries],[root2,rootEntries.map(x=>x.path==="results"?{...x,sha:rt2}:x)],
        [pTree,[{path:"README.md",type:"blob",mode:"100644",sha:pBlob}]],
        [e,resultEntries],[rt2,resultEntries.map(x=>x.path==="README.md"?{...x,sha:score2}:x)]]);
      const client={
        async mcp__GitHub__fetch({url}){const last=url.split("/").pop();let obj;
          if(url.includes("/git/refs/heads/"))obj={object:{type:"commit",sha:head}};
          else if(url.includes("/git/commits/"))obj={sha:last,tree:{sha:last===a?b:root2}};
          else if(trees.has(last))obj={sha:last,truncated:false,tree:trees.get(last)};
          else throw Error("unexpected tree "+url);return {result:{content:JSON.stringify(obj)}};},
        async mcp__GitHub__fetch_file({path,ref}){assert(path==="results/README.md","only scoreboard content read");seen.push(ref);return {result:{sha:ref===a?rootBlob:score2,encoding:"utf-8",content:ref===a?scoreboard(0,1):scoreboard(0,2)}};},
        async mcp__GitHub__create_tree(args){written.push(args.tree_elements[0].content);return {result:{sha:args.base_tree_sha===b?c:tree2}};},
        async mcp__GitHub__create_commit(args){return {result:{sha:args.parent_sha===a?f:commit2}};},
        async mcp__GitHub__update_ref(args){if(++attempts===1){head=g;throw Error("non-fast-forward");}head=args.sha;return {result:{success:true}};},
        async mcp__GitHub__compare_commits(args){return {result:args.base===f?{status:"diverged",ahead_by:1,behind_by:1}:{status:"ahead",ahead_by:1,behind_by:0}};}
      };
      const r=await commitResearchFiles({...input,changes:[portfolio],refreshPortfolioCounts:true,maxRebases:1,readDependencies:[]},client);
      equal([r.status,r.rebases],["published",1],"guarded rebase with changed derived scoreboard");
      equal(seen,[a,g],"scoreboard read at each actual base");
      equal(written,[expected,expected.replace("1 complete candidates","2 complete candidates")],"fresh candidate count, unchanged literal rows");count++;
    }
  }
  return count;
}

runAtomicCheckpointTests(commitResearchFiles).then(n=>console.log(`${n} atomic checkpoint tests passed`)).catch(e=>{console.error(e);process.exitCode=1;});
