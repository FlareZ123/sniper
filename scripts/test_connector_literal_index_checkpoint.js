// Offline regression tests for exact-line index checkpoints.
const {applyLiteralIndexPatches,commitLiteralIndexCheckpoint}=require('./connector_literal_index_checkpoint.js');
const {editPortfolioRow}=require('./connector_portfolio_edit.js');
const {canonicalIndexReader,gitTextBlobIdentity}=require('./connector_index_snapshot.js');

async function runLiteralIndexTests(apply, commit, portfolioEditor) {
  let n=0;
  const eq=(a,b)=>{if(a!==b)throw Error(`Assertion ${n}: ${JSON.stringify(a)} !== ${JSON.stringify(b)}`);};
  const rejects=(fn,part)=>{try{fn();}catch(e){if(!String(e).includes(part))throw e; n++;return;}throw Error("Expected rejection: "+part);};
  const rejectAsync=async(fn,part)=>{try{await fn();}catch(e){if(!String(e).includes(part))throw e;n++;return;}throw Error("Expected async rejection: "+part);};
  const mark='<a name="entry-one"></a>\n';
  const src="title\n"+mark+"old $& \\(x\\)\nother\n";
  const patch={before:mark+"old $& \\(x\\)\n",after:mark+"new $& \\(x\\)\n"};
  eq(apply(src,{patches:[patch]}),"title\n"+mark+"new $& \\(x\\)\nother\n");n++;
  eq(apply("unrelated\n"+src,{patches:[patch],guards:["other\n"]}),"unrelated\ntitle\n"+mark+"new $& \\(x\\)\nother\n");n++;
  eq(apply("a\r\nb\r\nc\r\n",{patches:[{before:"b\r\n",after:"B\r\n"}]}),"a\r\nB\r\nc\r\n");n++;
  eq(apply("a\nb\nc\n",{patches:[{before:"c\n",after:"C\n"},{before:"a\n",after:"A\n"}]}),"A\nb\nC\n");n++;
  eq(apply("a\nb\n",{patches:[{before:"a\nb\n",after:"a\ninserted\nb\n"}]}),"a\ninserted\nb\n");n++;
  rejects(()=>apply(src.replace("old","changed"),{patches:[patch]}),"missing");
  rejects(()=>apply(src+src,{patches:[patch]}),"not unique");
  rejects(()=>apply("xxa\n",{patches:[{before:"a\n",after:"A\n"}]}),"non-line-aligned");
  rejects(()=>apply("a\nb\n",{patches:[{before:"a\nb\n",after:"A\n"},{before:"b\n",after:"B\n"}]}),"Overlapping");
  rejects(()=>apply("a\n",{patches:[{before:"a\n",after:"a\nx\n"}]}),"repeatable");
  rejects(()=>apply(src,{patches:[{before:mark,after:""}]}),"anchor multiplicity");
  rejects(()=>apply(src,{patches:[{before:patch.before,after:"```\n"+mark+"```\n"}]}),"anchor multiplicity");
  eq(apply(src,{patches:[{before:"other\n",after:"```\n"+mark+"```\n"}]}),src.replace("other\n","```\n"+mark+"```\n"));n++;
  rejects(()=>apply(src,{patches:[{before:"other\n",after:mark+"more\n"}]}),"anchor multiplicity");
  rejects(()=>apply(src,{patches:[{before:"other\n",after:'<a name="entry-two"></a>\n<a name="entry-two"></a>\n'}]}),"New duplicate");
  rejects(()=>apply(src,{patches:[patch],guards:["wrong\n"]}),"Guard");
  rejects(()=>apply(src,{patches:[patch],guards:[mark+"old $& \\(x\\)\n"]}),"Post-edit guard");
  rejects(()=>apply(src,{patches:[{before:"other",after:"x"}]}),"complete");
  const R="a".repeat(40),S="b".repeat(40),B="c".repeat(40),D="d".repeat(40);
  const path="results/candidate-solutions.md";
  const spec={path,expectedBlob:B,patches:[patch],guards:[]};
  const snapshots={[R]:{content:src,sha:B},[S]:{content:"remote unrelated\n"+src,sha:D}};
  const client={mcp__GitHub__fetch_file:async({ref})=>({result:{...snapshots[ref],encoding:"utf-8"}}),
    mcp__GitHub__compare_commits:async()=>({result:{status:"ahead",ahead_by:1,behind_by:0}})};
  const calls=[];
  const opts={revision:R,message:"test",indexPatches:[spec],maxRebases:1,readDependencies:[]};
  const r=await commit(opts,client,async args=>{
    calls.push(args);
    return calls.length===1?{status:"conflict",stage:"before-write",head:S}:{status:"published",revision:S};
  });
  eq(r.status,"published");eq(r.rebases,1);eq(calls[1].changes[0].expectedBlob,D);
  eq(calls[1].changes[0].content,"remote unrelated\ntitle\n"+mark+"new $& \\(x\\)\nother\n");n++;
  eq(calls[0].blobMode,"auto");eq(calls[1].blobMode,"auto");n++;
  for(const blobMode of ["inline","staged"]){
    const r=await commit({...opts,blobMode},client,async args=>{
      eq(args.blobMode,blobMode);return {status:"published"};
    });
    eq(r.status,"published");n++;
  }
  await rejectAsync(()=>commit({...opts,blobMode:"invalid"},client,async()=>{throw Error("unexpected write");}),"blobMode");
  const changedClient={...client,mcp__GitHub__fetch_file:async({ref})=>({result:{...(ref===R?snapshots[R]:{content:src.replace("old","changed"),sha:D}),encoding:"utf-8"}})};
  let invocations=0;
  const stale=await commit(opts,changedClient,async()=>{invocations++;return{status:"conflict",stage:"publication",head:S};});
  eq(stale.stage,"literal-index-precondition");eq(invocations,1);n++;
  invocations=0;
  const uncertain=await commit(opts,client,async()=>{invocations++;return{status:"unconfirmed",head:S};});
  eq(uncertain.status,"unconfirmed");eq(invocations,1);n++;
  invocations=0;
  const dependent=await commit(opts,client,async()=>{invocations++;return{status:"conflict",stage:"read-dependency",head:S};});
  eq(dependent.stage,"read-dependency");eq(invocations,1);n++;
  const nonDesc={...client,mcp__GitHub__compare_commits:async()=>({result:{status:"diverged",ahead_by:1,behind_by:1}})};
  const nd=await commit(opts,nonDesc,async()=>({status:"conflict",stage:"before-write",head:S}));
  eq(nd.rebaseBlocked,"not-descendant");n++;
  await rejectAsync(()=>commit({...opts,indexPatches:[{...spec,expectedBlob:D}]},client,async()=>{throw Error("unexpected write");}),"Original index blob mismatch");
  await rejectAsync(()=>commit({...opts,readDependencies:null},client,async()=>{throw Error("unexpected write");}),"Explicit readDependencies");
  await rejectAsync(()=>commit({...opts,indexPatches:[{...spec,guards:undefined}]},client,async()=>{throw Error("unexpected write");}),"explicit guards");
  if(portfolioEditor){
    const header="| Problem | Status | Current result / next obligation |\n| --- | --- | --- |\n";
    const a="| [A](a/README.md) | active | old |", b="| [B](b/README.md) | active | old |", a2=a.replace("old","new"),b2=b.replace("old","remote");
    const pf={path:"problems/README.md",expectedBlob:B,rows:[{oldRow:a,newRow:a2}],guardRows:[]};
    const pc={...client,mcp__GitHub__fetch_file:async({ref})=>({result:{encoding:"utf-8",sha:ref===R?B:D,content:header+a+"\n"+(ref===R?b:b2)+"\n"}})};
    let times=0;
    const pr=await commit({...opts,indexPatches:[pf]},pc,async args=>{
      if(++times===1)return{status:"conflict",stage:"before-write",head:S};
      eq(args.changes[0].content,header+a2+"\n"+b2+"\n");return{status:"published"};
    },portfolioEditor);
    eq(pr.status,"published");eq(times,2);n++;
    times=0;
    const guarded=await commit({...opts,indexPatches:[{...pf,guardRows:[b]}]},pc,async()=>{
      times++;return{status:"conflict",stage:"before-write",head:S};
    },portfolioEditor);
    eq(guarded.stage,"literal-index-precondition");eq(times,1);n++;
  }
  return n;
}


async function runRegistrationTests(commit, editor) {
  let n=0;
  const check=(v,m)=>{if(!v)throw Error("Registration test failed: "+m);n++;};
  const rejects=async(fn,part)=>{try{await fn();}catch(e){check(String(e).includes(part),part);return;}throw Error("Expected rejection: "+part);};
  const R="a".repeat(40),S="b".repeat(40),B="c".repeat(40),D="d".repeat(40);
  const header="| Problem | Status | Current result / next obligation |\r\n| --- | --- | --- |\r\n";
  const a="| [A](a/README.md) | active | old |", b="| [B](b/README.md) | proposed | distinct |";
  const c="| [C](c/README.md) | proposed | evidence $& and \\|x\\| |";
  const footer="\r\nCurrent footer.\r\n";
  const original=header+a+"\r\n"+footer;
  const remote=header+a+"\r\n"+b+"\r\n"+footer;
  const path="problems/README.md", newPath="problems/c/README.md";
  const registration={slug:"c",newRow:c};
  const spec={path,expectedBlob:B,registrations:[registration],guardRows:[a]};
  const change={path:newPath,expectedBlob:null,content:"# C\n\nExact problem and evidence.\n"};
  const opts={revision:R,message:"register C",indexPatches:[spec],changes:[change],readDependencies:[],maxRebases:1};
  const mock=(later=remote,initial=original)=>({
    async mcp__GitHub__fetch_file({ref}){return{result:{content:ref===R?initial:later,encoding:"utf-8",sha:ref===R?B:D}};},
    async mcp__GitHub__compare_commits(){return{result:{status:"ahead",ahead_by:1,behind_by:0}};}
  });
  const calls=[];
  const result=await commit(opts,mock(),async args=>{
    calls.push(args);
    return calls.length===1?{status:"conflict",stage:"before-write",head:S}:{status:"published",revision:S};
  },editor);
  check(result.status==="published"&&result.rebases===1&&calls.length===2,"retry across a different registration");
  check(calls[0].changes.find(x=>x.path===path).content===header+a+"\r\n"+c+"\r\n"+footer,"insert before footer with exact CRLF and mathematical text");
  check(calls[1].changes.find(x=>x.path===path).content===header+a+"\r\n"+b+"\r\n"+c+"\r\n"+footer,"preserve concurrent registration");
  check(calls[1].changes.find(x=>x.path===path).expectedBlob===D&&calls[1].changes.find(x=>x.path===newPath).expectedBlob===null,"fresh index pin and strict new README pin");
  for(const other of [
    "| [Alternative C](c/README.md) | active | competing registration |",
    "| [Alternative C](c/results/proof.md#section) | active | same directory |",
    "| [Alternative C](%63/README.md) | active | encoded slug |",
    c
  ]){
    let writes=0;
    const r=await commit(opts,mock(header+a+"\r\n"+other+"\r\n"+footer),async()=>{
      writes++;return{status:"conflict",stage:"publication",head:S};
    },editor);
    check(r.stage==="literal-index-precondition"&&writes===1,"same-slug conflict on retry: "+other);
  }
  let writes=0;
  const stale=await commit(opts,mock(remote.replace(a,a.replace("old","changed"))),async()=>{
    writes++;return{status:"conflict",stage:"before-write",head:S};
  },editor);
  check(stale.stage==="literal-index-precondition"&&writes===1,"unchanged related portfolio guard enforced");
  const noWrite=async()=>{throw Error("unexpected writer call");};
  const already=await commit(opts,mock(remote,header+a+"\r\n"+c+"\r\n"+footer),noWrite,editor);
  check(already.stage==="literal-index-precondition","reject duplicate in original snapshot");
  const wrong=await commit({...opts,indexPatches:[{...spec,registrations:[{slug:"c",newRow:c.replace("c/README.md","d/README.md")}]}]},mock(),noWrite,editor);
  check(wrong.stage==="literal-index-precondition"&&wrong.error.includes("exactly"),"reject mismatched canonical first link");
  await rejects(()=>commit({...opts,changes:[]},mock(),noWrite,editor),"new problem README");
  await rejects(()=>commit({...opts,changes:[{...change,expectedBlob:B}]},mock(),noWrite,editor),"new problem README");
  await rejects(()=>commit({...opts,changes:[{...change,content:" "}]},mock(),noWrite,editor),"new problem README");
  await rejects(()=>commit({...opts,indexPatches:[{...spec,registrations:[registration,registration]}]},mock(),noWrite,editor),"unique exact slug");
  await rejects(()=>commit({...opts,indexPatches:[{...spec,registrations:[{slug:"../c",newRow:c}]}]},mock(),noWrite,editor),"unique exact slug");
  await rejects(()=>commit({...opts,indexPatches:[{...spec,guardRows:undefined}]},mock(),noWrite,editor),"explicit guardRows");
  await rejects(()=>commit({...opts,indexPatches:[{path:"results/candidate-solutions.md",expectedBlob:B,registrations:[registration],guards:[]}]},mock(),noWrite,editor),"literal patches");
  const d="| [D](d/README.md) | proposed | distinct |", a2=a.replace("old","new");
  const mixed=await commit({...opts,indexPatches:[{...spec,guardRows:[],rows:[{oldRow:a,newRow:a2}],registrations:[registration,{slug:"d",newRow:d}]}],
    changes:[change,{path:"problems/d/README.md",expectedBlob:null,content:"# D\n"}]},mock(),async args=>{
    check(args.changes.find(x=>x.path===path).content===header+a2+"\r\n"+c+"\r\n"+d+"\r\n"+footer,"replacement and multiple registrations in one atomic checkpoint");
    return{status:"published"};
  },editor);
  check(mixed.status==="published","mixed operation published");
  writes=0;
  const dep=await commit(opts,mock(),async()=>{writes++;return{status:"conflict",stage:"blob-precondition",path:newPath,head:S};},editor);
  check(dep.stage==="blob-precondition"&&writes===1,"competing new README creation does not retry");
  writes=0;
  const unknown=await commit(opts,mock(),async()=>{writes++;return{status:"unconfirmed",head:S};},editor);
  check(unknown.status==="unconfirmed"&&writes===1,"ambiguous publication never retried");
  return n;
}

async function runBlobIndexTests(commit, indexReader, identity) {
  let n=0;
  const check=(v,m)=>{if(!v)throw Error("Blob-mode test failed: "+m);n++;};
  const rejects=async(fn,part)=>{try{await fn();}catch(e){check(String(e).includes(part),part);return;}throw Error("Expected rejection: "+part);};
  const R="a".repeat(40),S="b".repeat(40),rootR="1".repeat(40),rootS="2".repeat(40),dirR="3".repeat(40),dirS="4".repeat(40);
  const path="results/partial-results.md";
  const prefix="x".repeat(1024*1024+1)+"\n", before="old π\n", after="new π\n";
  const original=prefix+before+"end\n", remote="remote unrelated\n"+original;
  const B=identity(original), D=identity(remote);
  const calls=[];
  const data={
    [R]:{sha:R,tree:{sha:rootR}},[S]:{sha:S,tree:{sha:rootS}},
    [rootR]:{sha:rootR,truncated:false,tree:[{path:"results",type:"tree",mode:"040000",sha:dirR}]},
    [rootS]:{sha:rootS,truncated:false,tree:[{path:"results",type:"tree",mode:"040000",sha:dirS}]},
    [dirR]:{sha:dirR,truncated:false,tree:[{path:"partial-results.md",type:"blob",mode:"100644",...B}]},
    [dirS]:{sha:dirS,truncated:false,tree:[{path:"partial-results.md",type:"blob",mode:"100644",...D}]}
  };
  const client={
    async mcp__GitHub__fetch({url}) {
      calls.push(url);const value=data[url.split("/").pop()];
      if(!value)throw Error("Unexpected immutable metadata request "+url);
      return {result:{content:JSON.stringify(value)}};
    },
    async mcp__GitHub__fetch_blob({blob_sha}) {
      calls.push("blob:"+blob_sha);
      if(blob_sha!==B.sha&&blob_sha!==D.sha)throw Error("Unexpected blob");
      return {result:{content:blob_sha===B.sha?original:remote}};
    },
    async mcp__GitHub__fetch_file(){throw Error("Inline Contents path should not be used in blob mode");},
    async mcp__GitHub__compare_commits(){return {result:{status:"ahead",ahead_by:1,behind_by:0}};}
  };
  const opts={revision:R,message:"test",indexReadMode:"blob",indexPatches:[{
    path,expectedBlob:B.sha,patches:[{before,after}],guards:["end\n"]
  }],maxRebases:1,readDependencies:[]};
  let writes=0;
  const r=await commit(opts,client,async(args,writeClient)=>{
    check(writeClient===client,"raw writer client retained");
    const c=args.changes[0], first=++writes===1;
    check(c.expectedBlob===(first?B.sha:D.sha),"per-attempt exact blob pin");
    check(c.content===(first?original:remote).replace(before,after),"large text preserved byte-for-byte outside edit");
    return first?{status:"conflict",stage:"before-write",head:S}:{status:"published",revision:S};
  },null,indexReader);
  check(r.status==="published"&&r.rebases===1&&writes===2,"guarded retry succeeds");
  check(B.size>1024*1024&&calls.filter(x=>x.startsWith("blob:")).length===2,"greater-than-1-MiB reads use exact blobs");
  const noWrite=async()=>{throw Error("unexpected writer call");};
  await rejects(()=>commit({...opts,indexPatches:[{...opts.indexPatches[0],expectedBlob:D.sha}]},client,noWrite,null,indexReader),"Original index blob mismatch");
  const corrupt={...client,mcp__GitHub__fetch_blob:async()=>({result:{content:before+"end\n"}})};
  await rejects(()=>commit(opts,corrupt,noWrite,null,indexReader),"Blob size or Git object hash mismatch");
  await rejects(()=>commit(opts,client,noWrite,null,null),"Blob mode requires");
  await rejects(()=>commit({...opts,indexReadMode:"invalid"},client,noWrite,null,indexReader),"indexReadMode must");
  return n;
}

runLiteralIndexTests(applyLiteralIndexPatches,commitLiteralIndexCheckpoint,editPortfolioRow)
  .then(async n=>n+await runRegistrationTests(commitLiteralIndexCheckpoint,editPortfolioRow))
  .then(async n=>n+await runBlobIndexTests(commitLiteralIndexCheckpoint,canonicalIndexReader,gitTextBlobIdentity))
  .then(n=>console.log(n+' tests passed')).catch(e=>{console.error(e);process.exitCode=1;});
