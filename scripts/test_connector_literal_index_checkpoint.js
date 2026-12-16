// Offline regression tests for exact-line index checkpoints.
const {applyLiteralIndexPatches,commitLiteralIndexCheckpoint}=require('./connector_literal_index_checkpoint.js');
const {editPortfolioRow}=require('./connector_portfolio_edit.js');
const {canonicalIndexReader,gitTextBlobIdentity}=require('./connector_index_snapshot.js');
const {commitResearchFiles}=require('./connector_atomic_checkpoint.js');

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
  for(const explicit of [null,[]]){
    const r=await commit({...opts,maxRebases:0,readDependencies:explicit},client,async args=>{
      eq(args.readDependencies,explicit);return {status:"published"};
    });
    eq(r.status,"published");n++;
  }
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
    // Current compact literals opt in by default; exact legacy callers
    // and an explicit false retain literal-only behavior.
    const marker="**2 open research dossiers · 0 complete candidates awaiting verification.**\n\n";
    const modern={...pc,mcp__GitHub__fetch_file:async({ref})=>({result:{encoding:"utf-8",sha:ref===R?B:D,content:marker+header+a+"\n"+b+"\n"}})};
    for(const mode of [undefined,false,true]){
      const r=await commit({...opts,maxRebases:0,indexPatches:[pf],...(mode===undefined?{}:{refreshPortfolioCounts:mode})},modern,async args=>{
        eq(args.refreshPortfolioCounts,mode===false?undefined:true);
        eq(args.changes[0].content,marker+header+a2+"\n"+b+"\n");
        return {status:"published"};
      },portfolioEditor);
      eq(r.status,"published");n++;
    }
    await rejectAsync(()=>commit({...opts,indexPatches:[pf],refreshPortfolioCounts:"invalid"},modern,async()=>{throw Error("unexpected write");},portfolioEditor),"refreshPortfolioCounts");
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
  // Default auto mode (with the companion reader) must not use a partial
  // Contents response even when the edited/guarded lines remain present.
  const autoClient={...client,mcp__GitHub__fetch_file:async()=>({result:{
    content:before+"end\n",sha:B.sha,encoding:"utf-8"}})};
  const {indexReadMode:ignored,...defaultOpts}=opts;
  let autoWrites=0;
  const autoResult=await commit(defaultOpts,autoClient,async(args,writeClient)=>{
    autoWrites++;
    check(writeClient===autoClient,"auto keeps raw writer client");
    check(args.changes[0].content===original.replace(before,after),"auto retains omitted prefix");
    return {status:"published"};
  },null,indexReader);
  check(autoResult.status==="published"&&autoWrites===1,"auto fallback succeeds");
  await rejects(()=>commit({...opts,indexReadMode:"contents"},autoClient,noWrite,null,indexReader),"Contents index Git object hash mismatch");
  const fastClient={...client,mcp__GitHub__fetch_file:async()=>({result:{content:original,sha:B.sha,encoding:"utf-8"}}),
    mcp__GitHub__fetch:async()=>{throw Error("unexpected metadata fetch");},
    mcp__GitHub__fetch_blob:async()=>{throw Error("unexpected blob fetch");}};
  const fastResult=await commit(defaultOpts,fastClient,async args=>{
    check(args.changes[0].content===original.replace(before,after),"auto fast path exact edit");
    return {status:"published"};
  },null,indexReader);
  check(fastResult.status==="published","valid Contents fast path avoids metadata/blob calls");
  await rejects(()=>commit({...opts,indexPatches:[{...opts.indexPatches[0],expectedBlob:D.sha}]},client,noWrite,null,indexReader),"Original index blob mismatch");
  const corrupt={...client,mcp__GitHub__fetch_blob:async()=>({result:{content:before+"end\n"}})};
  await rejects(()=>commit(opts,corrupt,noWrite,null,indexReader),"Blob size or Git object hash mismatch");
  await rejects(()=>commit(opts,client,noWrite,null,null),"Blob mode requires");
  await rejects(()=>commit({...opts,indexReadMode:"ranges"},client,noWrite,null,null),"Ranges mode requires");
  const rangedClient={...client,
    async mcp__GitHub__fetch_blob(){throw Error("range mode must not read whole blobs");},
    async mcp__GitHub__fetch_file(args){
      const body=args.ref===R?original:args.ref===S?remote:null;
      if(body===null||args.path!==path||args.start_line!==1||args.end_line!==512)
        throw Error("unexpected range request");
      return {result:{content:body.slice(0,-1),sha:args.ref===R?B.sha:D.sha,encoding:"utf-8"}};
    }
  };
  let rangeWrites=0;
  const rangeResult=await commit({...opts,indexReadMode:"ranges"},rangedClient,async(args,writeClient)=>{
    const first=++rangeWrites===1;
    check(writeClient===rangedClient,"ranges keep raw writer client");
    check(args.changes[0].expectedBlob===(first?B.sha:D.sha),"range retry uses exact live pin");
    check(args.changes[0].content===(first?original:remote).replace(before,after),"range retry preserves unrelated text");
    return first?{status:"conflict",stage:"before-write",head:S}:{status:"published",revision:S};
  },null,indexReader);
  check(rangeResult.status==="published"&&rangeResult.rebases===1&&rangeWrites===2,"range literal retry uses unchanged writer guards");
  // Default auto uses the same range route when both whole-file transports
  // fail, including a rebase to a different verified immutable index blob.
  let fallbackWrites=0;
  const fallbackResult=await commit(defaultOpts,rangedClient,async(args,writeClient)=>{
    const first=++fallbackWrites===1;
    check(writeClient===rangedClient,"auto range fallback retains raw writer");
    check(args.changes[0].expectedBlob===(first?B.sha:D.sha),"auto range fallback uses per-attempt pin");
    check(args.changes[0].content===(first?original:remote).replace(before,after),"auto range fallback preserves unrelated bytes");
    return first?{status:"conflict",stage:"before-write",head:S}:{status:"published",revision:S};
  },null,indexReader);
  check(fallbackResult.status==="published"&&fallbackResult.rebases===1&&fallbackWrites===2,"default auto fallback on initial and retry reads");
  const badRange={...rangedClient,mcp__GitHub__fetch_file:async args=>{
    const f=await rangedClient.mcp__GitHub__fetch_file(args);
    return {result:{...f.result,content:f.result.content.replace("old π","bad π")}};
  }};
  await rejects(()=>commit(defaultOpts,badRange,noWrite,null,indexReader),"hash mismatch");
  await rejects(()=>commit({...opts,indexReadMode:"invalid"},client,noWrite,null,indexReader),"indexReadMode must");
  return n;
}

async function runAtomicWriterReuseTests(commit, writer, identity) {
  let n=0;
  const check=(ok,msg)=>{if(!ok)throw Error("Atomic reuse: "+msg);n++;};
  const H=c=>c.repeat(40);
  const R=H("a"),S=H("b"),T=H("c"), roots=[H("1"),H("2"),H("3")],
    dirs=[H("4"),H("5"),H("6")], trees=[H("7"),H("8"),H("9")],
    candidates=[H("d"),H("e"),H("f")];
  const path="results/partial-results.md", proof="proof.md";
  const before="old π\n",after="new π\n";
  const original="x".repeat(600000)+"\n"+before+"end\n";
  const proofId=identity("unchanged proof\n").sha;
  const changedProof=identity("changed proof\n").sha;
  function fixture({indexChanged=false,relevantChanged=false,dependencyChanged=false,strictChanged=false,
    secondRace=false,rewritten=false,uncertain=false,missing=false}={}){
    const remote=relevantChanged?original.replace(before,"different π\n"):
      indexChanged?"remote unrelated\n"+original:original;
    const texts=[original,remote,remote], ids=texts.map(identity);
    const revs=[R,S,T];
    let head=R, attempts=0;
    const counts={reads:0,uploads:0,updates:0,compares:0};
    const published=[];
    const data={};
    for(let i=0;i<3;i++){
      data[revs[i]]={sha:revs[i],tree:{sha:roots[i]}};
      data[roots[i]]={sha:roots[i],truncated:false,tree:[
        {path:"results",type:"tree",mode:"040000",sha:dirs[i]},
        {path:proof,type:"blob",mode:"100644",sha:i>0&&(dependencyChanged||strictChanged)?changedProof:proofId}]};
      data[dirs[i]]={sha:dirs[i],truncated:false,tree:i>0&&missing?[]:[
        {path:"partial-results.md",type:"blob",mode:"100644",...ids[i]}]};
    }
    const blobs=new Map();
    const client={
      async mcp__GitHub__fetch({url}){
        if(url.includes("/git/refs/heads/")){
          if(uncertain&&attempts>0)throw Error("verification transport error");
          return {result:{content:JSON.stringify({object:{type:"commit",sha:head}})}};
        }
        const obj=data[url.split("/").pop()];
        if(!obj)throw Error("Unexpected immutable fetch "+url);
        return {result:{content:JSON.stringify(obj)}};
      },
      async mcp__GitHub__fetch_file({ref,path:p}){
        counts.reads++;
        const i=revs.indexOf(ref);
        if(i<0||p!==path||i>0&&missing)throw Error("Unexpected index read");
        return {result:{content:texts[i],encoding:"utf-8",sha:ids[i].sha}};
      },
      async mcp__GitHub__create_blob({content,encoding}){
        check(encoding==="utf-8","staged UTF-8");
        counts.uploads++;
        const sha=identity(content).sha;blobs.set(sha,content);
        return {result:{sha}};
      },
      async mcp__GitHub__create_tree({base_tree_sha,tree_elements}){
        const i=roots.indexOf(base_tree_sha);
        check(i>=0,"correct base tree");
        const e=tree_elements.find(e=>e.path===path);
        check(e&&e.type==="blob"&&blobs.get(e.sha)===texts[i].replace(before,after),"exact patched staged content");
        published.push({base:revs[i],text:blobs.get(e.sha)});
        return {result:{sha:trees[i]}};
      },
      async mcp__GitHub__create_commit({parent_sha,tree_sha}){
        const i=revs.indexOf(parent_sha);
        check(i>=0&&tree_sha===trees[i],"matching parent/tree");
        return {result:{sha:candidates[i]}};
      },
      async mcp__GitHub__update_ref({sha,force,expected_sha}){
        check(force===false&&expected_sha===head,"non-force CAS");
        counts.updates++;attempts++;
        if(attempts===1){head=S;throw Error("non-fast-forward");}
        if(secondRace&&attempts===2){head=T;throw Error("second non-fast-forward");}
        head=sha;return {result:{success:true}};
      },
      async mcp__GitHub__compare_commits({base,head:h}){
        counts.compares++;
        if(candidates.includes(base))return {result:{status:"diverged",ahead_by:1,behind_by:1}};
        if((base===R&&h===S)||(base===S&&h===T))
          return {result:rewritten?{status:"diverged",ahead_by:1,behind_by:1}:{status:"ahead",ahead_by:1,behind_by:0}};
        throw Error("Unexpected ancestry comparison "+base+" "+h);
      }
    };
    return {client,counts,published,remote,ids};
  }
  async function run(options={},budget=1){
    const f=fixture(options);
    const args={revision:R,message:"test",indexPatches:[{path,expectedBlob:f.ids[0].sha,
      patches:[{before,after}],guards:["end\n"]}],maxRebases:budget,blobMode:"staged",
      readDependencies:options.dependencyChanged?[{path:proof,expectedBlob:proofId}]:[],
      changes:options.strictChanged?[{path:proof,expectedBlob:proofId,content:"replacement\n"}]:[]};
    return {...f,result:await commit(args,f.client,writer)};
  }
  let f=await run();
  check(f.result.status==="published"&&f.result.rebases===1&&f.result.revision===S,"unchanged descendant published");
  check(f.counts.reads===1&&f.counts.uploads===1&&f.counts.updates===2,"unchanged large index downloaded and staged once");
  f=await run({indexChanged:true});
  check(f.result.status==="published"&&f.result.rebases===1&&f.result.revision===S,"changed index rebuilt at same consumed descendant");
  check(f.counts.reads===2&&f.counts.uploads===2&&f.counts.updates===2&&f.published.at(-1).text===f.remote.replace(before,after),"concurrent disjoint text retained");
  f=await run({relevantChanged:true});
  check(f.result.status==="conflict"&&f.result.stage==="literal-index-precondition"&&f.result.rebases===1&&f.counts.updates===1,"changed literal guard never published");
  f=await run({dependencyChanged:true});
  check(f.result.status==="conflict"&&f.result.stage==="read-dependency"&&f.counts.reads===1&&f.counts.updates===1,"strict read guard never relaxed");
  f=await run({strictChanged:true});
  check(f.result.status==="conflict"&&f.result.stage==="blob-precondition"&&f.result.path===proof&&f.counts.reads===1&&f.counts.updates===1,"strict non-index write never rebuilt");
  f=await run({missing:true});
  check(f.result.status==="conflict"&&f.result.stage==="blob-precondition"&&f.result.actualBlob===null&&f.counts.reads===1,"deleted index not recreated");
  f=await run({rewritten:true});
  check(f.result.rebaseBlocked==="not-descendant"&&f.counts.compares===2&&f.counts.updates===1,"non-descendant not compared or retried again");
  f=await run({uncertain:true});
  check(f.result.status==="unconfirmed"&&f.counts.updates===1&&f.counts.reads===1,"ambiguous publication never retried");
  f=await run({indexChanged:true,secondRace:true},1);
  check(f.result.status==="conflict"&&f.result.rebases===1&&f.counts.updates===2,"shared rebase budget exhausted after second race");
  f=await run({indexChanged:true,secondRace:true},2);
  check(f.result.status==="published"&&f.result.rebases===2&&f.result.revision===T&&f.counts.reads===2&&f.counts.uploads===2&&f.counts.updates===3,"remaining rebase reused after rebuilding changed index");
  return n;
}

runLiteralIndexTests(applyLiteralIndexPatches,commitLiteralIndexCheckpoint,editPortfolioRow)
  .then(async n=>n+await runRegistrationTests(commitLiteralIndexCheckpoint,editPortfolioRow))
  .then(async n=>n+await runBlobIndexTests(commitLiteralIndexCheckpoint,canonicalIndexReader,gitTextBlobIdentity))
  .then(async n=>n+await runAtomicWriterReuseTests(commitLiteralIndexCheckpoint,commitResearchFiles,gitTextBlobIdentity))
  .then(n=>console.log(n+' tests passed')).catch(e=>{console.error(e);process.exitCode=1;});
