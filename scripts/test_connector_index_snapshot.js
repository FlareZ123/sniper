// Offline checks: node scripts/test_connector_index_snapshot.js
// Identity vectors generated independently with Python hashlib over Git blob header + UTF-8 bytes.
const api = require('./connector_index_snapshot.js');

async function testCanonicalIndexSnapshot(api) {
  const {gitTextBlobIdentity,canonicalIndexSnapshot,canonicalIndexReader}=api;
  let checks=0;
  function check(condition,message) { if(!condition) throw Error("Test failed: "+message); checks++; }
  async function rejects(action,pattern) { let caught=false;try{await action()}catch(e){if(!pattern.test(String(e)))throw e;caught=true}check(caught,"expected failure "+pattern); }
  const vectors=[
    ["",0,"e69de29bb2d1d6434b8b29ae775ad8c2e48c5391"],
    ["hello\n",6,"ce013625030ba8dba906f756967f9e9ca394464a"],
    ["π—😀\r\n",11,"2297600525d55dc85e0c8399cd2f8eee3741e466"],
    ["\ufeffstart\n",9,"f394c58a88aa59b0ef2c9a96cecc7cf0ef2ee2dc"],
    ["a".repeat(55),55,"d1985ddc2983785702b9a90effd5aff2f7cfdca4"],
    ["a".repeat(56),56,"1f973e890f52da1f22fa7e5620a628bc4ee74cb3"],
    ["a".repeat(64),64,"71b7a71962774fa5c721e1163f935cb61a0e09e6"]
  ];
  for (const [s,size,sha] of vectors) {
    const got=gitTextBlobIdentity(s);check(got.size===size&&got.sha===sha,"independent Git identity vector "+sha);
  }
  await rejects(()=>gitTextBlobIdentity("\ud800"),/surrogate/);
  const content="π—😀\r\n", id=gitTextBlobIdentity(content), revision="1".repeat(40),root="2".repeat(40),dir="3".repeat(40);
  function fixture({altered=content,truncated=false,size=id.size,mode="100644",wrongTree=false,duplicate=false,wrongCommit=false}={}) {
    const calls=[];
    return {calls,
      async mcp__GitHub__fetch({url}) {
        calls.push(url);let data;
        if(url.endsWith("/git/ref/heads/main")) data={object:{sha:revision}};
        else if(url.endsWith("/git/commits/"+revision)) data={sha:wrongCommit?"4".repeat(40):revision,tree:{sha:root}};
        else if(url.endsWith("/git/trees/"+root)) data={sha:root,truncated,tree:[{path:"results",type:"tree",mode:"040000",sha:dir}]};
        else if(url.endsWith("/git/trees/"+dir)) {
          const e={path:"README.md",type:"blob",mode,sha:id.sha,size};
          data={sha:wrongTree?root:dir,truncated:false,tree:duplicate?[e,e]:[e,{...e,path:"candidate-solutions.md"},{...e,path:"partial-results.md"}]};
        } else throw Error("Unexpected fixture URL "+url);
        return {result:{content:JSON.stringify(data)}};
      },
      async mcp__GitHub__fetch_blob({blob_sha}) {calls.push("blob:"+blob_sha);check(blob_sha===id.sha,"pinned blob call");return {result:{content:altered}};},
      async mcp__GitHub__fetch_file(args) {calls.push("file:"+args.path);return {result:{content:"passthrough"}};}
    };
  }
  const path="results/README.md", f=fixture();
  const got=await canonicalIndexSnapshot({path},f);
  check(got.sha===id.sha&&got.content===content&&got.revision===revision&&got.size===id.size,"full verified snapshot");
  check(!f.calls.some(c=>c.startsWith("file:")),"no Contents API dependence");
  const pinned=fixture();
  await canonicalIndexSnapshot({path,revision,expectedBlob:id.sha},pinned);
  check(!pinned.calls.some(c=>c.endsWith("/git/ref/heads/main")),"immutable read does not resolve main");
  await rejects(()=>canonicalIndexSnapshot({path:"agents/agent1/memory.md"},fixture()),/exact canonical/);
  await rejects(()=>canonicalIndexSnapshot({path,revision:"main"},fixture()),/full immutable/);
  const stale=fixture();
  await rejects(()=>canonicalIndexSnapshot({path,revision,expectedBlob:"4".repeat(40)},stale),/changed/);
  check(!stale.calls.some(c=>c.startsWith("blob:")),"stale pin rejected before reading bytes");
  for(const [options,pattern] of [
    [{altered:"ρ—😀\r\n"},/hash mismatch/],
    [{altered:"π—😀\n"},/size or Git/],
    [{size:4*1024*1024+1},/4 MiB/],
    [{mode:"120000"},/ordinary/],
    [{truncated:true},/Incomplete/],
    [{wrongTree:true},/inconsistent tree/],
    [{duplicate:true},/ambiguous/],
    [{wrongCommit:true},/Unexpected commit/],
    [{altered:"\ud800"},/surrogate/],
    [{altered:"version https://git-lfs.github.com/spec/v1"},/ordinary UTF-8/]
  ]) await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"blob"},fixture(options)),pattern);
  const large="x".repeat(1024*1024+1), largeId=gitTextBlobIdentity(large);
  check(largeId.size===1048577&&/^[0-9a-f]{40}$/.test(largeId.sha),"greater than Contents API size threshold");
  const adapter=canonicalIndexReader(fixture());
  const adapted=await adapter.mcp__GitHub__fetch_file({repository_full_name:"FlareZ123/sniper",path,ref:revision});
  check(adapted.result.content===content&&adapted.result.sha===id.sha,"existing lookup response shape");
  check((await adapter.mcp__GitHub__fetch_file({repository_full_name:"FlareZ123/sniper",path,ref:revision,start_line:1})).result.content==="passthrough","line-range passthrough");
  check((await adapter.mcp__GitHub__fetch_file({repository_full_name:"FlareZ123/sniper",path:"README.md",ref:revision})).result.content==="passthrough","noncanonical passthrough");
  check(!("mcp__GitHub__create_tree" in adapter),"adapter is read only");
  // A complete, pinned Contents read is a one-call hash-checked fast path.
  const fast=fixture();
  fast.mcp__GitHub__fetch_file=async args=>{
    fast.calls.push("file:"+args.ref);
    return {result:{content,sha:id.sha,encoding:"utf-8"}};
  };
  const args={repository_full_name:"FlareZ123/sniper",path,ref:revision};
  const automatic=canonicalIndexReader(fast,{transport:"auto"});
  check((await automatic.mcp__GitHub__fetch_file(args)).result.content===content,"auto verified Contents read");
  check(fast.calls.length===1&&fast.calls[0]==="file:"+revision,"valid Contents response needs no tree or blob");
  // A plausible partial response carrying the true blob SHA must not be used.
  const partial=fixture();
  partial.mcp__GitHub__fetch_file=async args=>{
    partial.calls.push("file:"+args.ref);
    return {result:{content:content.slice(0,-2),sha:id.sha,encoding:"utf-8"}};
  };
  check((await canonicalIndexReader(partial,{transport:"auto"}).mcp__GitHub__fetch_file(args)).result.content===content,"auto recovers exact bytes from immutable blob");
  check(partial.calls[0]==="file:"+revision&&partial.calls.at(-1)==="blob:"+id.sha,"fallback pinned to original revision");
  await rejects(()=>canonicalIndexReader(partial,{transport:"contents"}).mcp__GitHub__fetch_file(args),/Contents index Git object hash mismatch/);
  const unavailable=fixture();
  unavailable.mcp__GitHub__fetch_file=async()=>{throw Error("Contents response too large");};
  check((await canonicalIndexReader(unavailable,{transport:"auto"}).mcp__GitHub__fetch_file(args)).result.sha===id.sha,"transport error falls back to exact blob");
  const broken=fixture({altered:"partial"});
  await rejects(()=>canonicalIndexReader(broken,{transport:"auto"}).mcp__GitHub__fetch_file(args),/Blob size or Git object hash mismatch/);
  await rejects(()=>canonicalIndexReader(fast,{transport:"invalid"}),/transport must/);
  // Three concurrent full index reads share the same commit, root and results tree.
  const batchFixture=fixture(), batch=canonicalIndexReader(batchFixture);
  const read=(reader,path)=>reader.mcp__GitHub__fetch_file({repository_full_name:"FlareZ123/sniper",path,ref:revision});
  const names=[path,"results/candidate-solutions.md","results/partial-results.md"];
  const values=await Promise.all(names.map(p=>read(batch,p)));
  check(values.every(v=>v.result.sha===id.sha&&v.result.content===content),"batch retains independent blob checks");
  check(batchFixture.calls.filter(c=>c.includes("/git/")).length===3,"shared immutable metadata fetched only once");
  check(batchFixture.calls.filter(c=>c.startsWith("blob:")).length===3,"blob text not cached");
  await read(batch,path);
  check(batchFixture.calls.filter(c=>c.includes("/git/")).length===3&&batchFixture.calls.filter(c=>c.startsWith("blob:")).length===4,"later read reuses metadata but verifies blob again");
  const headURL="https://api.github.com/repos/FlareZ123/sniper/git/ref/heads/main";
  await batch.mcp__GitHub__fetch({url:headURL});
  await batch.mcp__GitHub__fetch({url:headURL});
  check(batchFixture.calls.filter(c=>c===headURL).length===2,"mutable head is never cached");
  // A transient incomplete tree must not poison later calls on the adapter.
  const retryFixture=fixture(), original=retryFixture.mcp__GitHub__fetch;
  let bad=true;
  retryFixture.mcp__GitHub__fetch=async args=>{
    const v=await original(args);
    if(bad&&args.url.endsWith("/git/trees/"+dir)){bad=false;return {result:{content:JSON.stringify({sha:dir,truncated:true,tree:[]})}};}
    return v;
  };
  const retry=canonicalIndexReader(retryFixture);
  await rejects(()=>read(retry,path),/Incomplete or inconsistent/);
  check((await read(retry,path)).result.sha===id.sha,"incomplete metadata can be retried");
  check(retryFixture.calls.filter(c=>c.endsWith("/git/trees/"+dir)).length===2,"failed cache entry evicted");
  return checks;
}

async function testPinnedTextBlobPage(fn) {
  const sha="2297600525d55dc85e0c8399cd2f8eee3741e466", content="π—😀\r\n";
  let calls=0, checks=0;
  const check=(c,msg)=>{if(!c)throw Error(msg);checks++};
  const fixture=(value=content)=>({async mcp__GitHub__fetch_blob(args){calls++;check(args.repository_full_name==="FlareZ123/sniper"&&args.blob_sha===sha,"wrong blob request");return {result:{content:value}}}});
  const a=await fn({blob:sha,limit:2},fixture());
  check(a.text==="π—"&&a.size===11&&a.page.total===5&&a.page.nextOffset===2,"first Unicode page");
  const b=await fn({blob:sha,offset:2,limit:2},fixture());
  const c=await fn({blob:sha,offset:4,limit:2},fixture());
  check(a.text+b.text+c.text===content&&b.text==="😀\r"&&c.page.nextOffset===null,"exact Unicode and CRLF reconstruction");
  check((await fn({blob:sha,offset:5},fixture())).text==="","end boundary");
  for(const [args,value,pattern] of [
    [{blob:sha+"\n"},content,/exact lowercase/],
    [{blob:"main"},content,/exact lowercase/],
    [{blob:sha,limit:0},content,/limit/],
    [{blob:sha,limit:8001},content,/limit/],
    [{blob:sha,offset:-1},content,/offset/],
    [{blob:sha,offset:6},content,/Offset exceeds/],
    [{blob:sha},"π—😀\n",/hash mismatch/],
    [{blob:sha},"ρ—😀\r\n",/hash mismatch/],
    [{blob:sha},"\0",/ordinary UTF-8/],
    [{blob:sha},"\ud800",/surrogate/],
    [{blob:sha},"version https://git-lfs.github.com/spec/v1",/ordinary UTF-8/],
    [{blob:sha},123,/ordinary UTF-8/]
  ]) {
    let rejected=false;try{await fn(args,fixture(value))}catch(e){if(!pattern.test(String(e)))throw e;rejected=true;}
    check(rejected,"expected failure "+pattern);
  }
  check(calls===11,"invalid arguments do not fetch");
  const empty=await fn({blob:"e69de29bb2d1d6434b8b29ae775ad8c2e48c5391"},{async mcp__GitHub__fetch_blob(){return {result:{content:""}}}});
  check(empty.size===0&&empty.page.total===0&&empty.page.nextOffset===null,"empty blob");
  let failed=false;try{await fn({blob:sha},{async mcp__GitHub__fetch_blob(){throw Error("404 missing")}})}catch(e){failed=/404 missing/.test(String(e))}
  check(failed,"missing blob must not fall back to current path");
  return checks;
}

async function testRangeIndexSnapshot(api) {
  const {gitTextBlobIdentity,canonicalIndexSnapshot,canonicalIndexReader}=api;
  const path="results/README.md",revision="1".repeat(40),root="2".repeat(40),dir="3".repeat(40);
  let checks=0;
  const check=(condition,label)=>{if(!condition)throw Error("Range test failed: "+label);checks++};
  async function rejects(action,pattern){
    let rejected=false;try{await action()}catch(e){if(!pattern.test(String(e)))throw e;rejected=true}
    check(rejected,"expected failure "+pattern);
  }
  function fixture(s,{size=null,alter=null,badSha=false,mode="100644",short=false}={}){
    const id=gitTextBlobIdentity(s,{maxBytes:16*1024*1024});
    // Model the measured endpoint: split LF lines and omit the terminal separator.
    const lines=s===""?[]:(s.endsWith("\n")?s.slice(0,-1):s).split("\n"), calls=[];
    return {id,calls,
      async mcp__GitHub__fetch({url}){
        let data;
        if(url.endsWith("/git/commits/"+revision))data={sha:revision,tree:{sha:root}};
        else if(url.endsWith("/git/trees/"+root))data={sha:root,truncated:false,tree:[{path:"results",type:"tree",mode:"040000",sha:dir}]};
        else if(url.endsWith("/git/trees/"+dir))data={sha:dir,truncated:false,tree:[{path:"README.md",type:"blob",mode,sha:id.sha,size:size??id.size}]};
        else throw Error("Unexpected immutable metadata URL "+url);
        return {result:{content:JSON.stringify(data)}};
      },
      async mcp__GitHub__fetch_file(args){
        check(args.ref===revision&&args.path===path&&args.encoding==="utf-8","range fixed to requested commit/path");
        calls.push([args.start_line,args.end_line]);
        let chunk=lines.slice(args.start_line-1,args.end_line).join("\n");
        if(short&&calls.length===1)chunk=chunk.split("\n")[0];
        if(alter&&calls.length===1)chunk=alter(chunk);
        return {result:{content:chunk,encoding:"utf-8",sha:badSha?"f".repeat(40):id.sha}};
      },
      async mcp__GitHub__fetch_blob(){throw Error("range transport must not read whole blob")}
    };
  }
  for(const s of ["","x","x\n","\n","\n\n","\n\n\n","a\n\nb\n","a\nb","a\nb\n","a\nb\n\n","π—😀\n\nβ\n終","a\r\nb\r\n"]){
    const f=fixture(s);
    // For fixture CRLF the literal CR is retained in each returned line.
    const got=await canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:2},f);
    check(got.content===s&&got.sha===f.id.sha&&got.size===f.id.size,"exact reconstruction "+JSON.stringify(s));
  }
  const large=("π".repeat(3000)+"\n").repeat(720);
  const largeF=fixture(large);
  check(largeF.id.size===4320720&&largeF.id.sha==="5fa053c62af422db9fba65a768d233a125de004c","independent Python hashlib identity of >4 MiB fixture");
  await rejects(()=>gitTextBlobIdentity(large),/4 MiB/);
  const result=await canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:128},largeF);
  check(result.content===large&&result.sha===largeF.id.sha&&largeF.calls.length===6,"large fixture exact reconstruction in six pinned pages");
  const adapted=fixture("a\nb\nc\n");
  const reader=canonicalIndexReader(adapted,{transport:"ranges",rangeLines:2});
  const adapterArgs={repository_full_name:"FlareZ123/sniper",path,ref:revision};
  const adaptedResult=await reader.mcp__GitHub__fetch_file(adapterArgs);
  check(adaptedResult.result.content==="a\nb\nc\n"&&adaptedResult.result.sha===adapted.id.sha&&adapted.calls.length===2,"adapter uses verified range route");
  check(!("mcp__GitHub__create_tree" in reader),"range adapter remains read-only");
  const tooLarge=fixture("x",{size:16*1024*1024+1});
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges"},tooLarge),/16 MiB/);
  check(tooLarge.calls.length===0,"over-limit tree rejected before transport");
  const stale=fixture("a\nb");
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",expectedBlob:"f".repeat(40)},stale),/changed/);
  check(stale.calls.length===0,"stale pin rejected before transport");
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:2},fixture("a\nb\nc\n",{short:true})),/Short range/);
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:2},fixture("a\nb",{badSha:true})),/wrong-blob/);
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:2},fixture("a\nb",{alter:x=>x.replace("a","c")})),/hash mismatch/);
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:2},fixture("a\nb",{alter:x=>x+"\n"})),/too many lines/);
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:2},fixture("a\nb",{alter:x=>x+"x"})),/exceeds pinned/);
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:2},fixture("x\n".repeat(260))),/page budget/);
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"ranges",rangeLines:1},fixture("a")),/rangeLines/);
  await rejects(()=>gitTextBlobIdentity("a",{maxBytes:16*1024*1024+1}),/Invalid/);
  // Auto is tree-pinned blob-first, then independently verified ranges.
  const small=fixture("a\nπ\nc\n");
  let blobCalls=0;
  small.mcp__GitHub__fetch_blob=async({blob_sha})=>{
    blobCalls++;check(blob_sha===small.id.sha,"auto exact blob pin");throw Error("whole blob transport unavailable");
  };
  const recovered=await canonicalIndexSnapshot({path,revision,rangeLines:2},small);
  check(recovered.content==="a\nπ\nc\n"&&recovered.sha===small.id.sha&&blobCalls===1&&small.calls.length===2,"auto recovers from transport failure");
  const fast=fixture("a\nb");
  fast.mcp__GitHub__fetch_blob=async()=>({result:{content:"a\nb"}});
  check((await canonicalIndexSnapshot({path,revision,transport:"auto"},fast)).content==="a\nb"&&fast.calls.length===0,"auto valid blob needs no ranges");
  const corrupt=fixture("a\nb\n");
  corrupt.mcp__GitHub__fetch_blob=async()=>({result:{content:"a\nc\n"}});
  check((await canonicalIndexSnapshot({path,revision,transport:"auto",rangeLines:2},corrupt)).content==="a\nb\n","auto discards corrupted blob and independently verifies ranges");
  const bothBad=fixture("a\nb",{badSha:true});
  bothBad.mcp__GitHub__fetch_blob=async()=>({result:{content:"wrong"}});
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"auto",rangeLines:2},bothBad),/Immutable blob read failed .*hash mismatch.*pinned range reconstruction failed .*wrong-blob/);
  const largeAuto=fixture(large);
  let largeBlobCalls=0;
  largeAuto.mcp__GitHub__fetch_blob=async()=>{largeBlobCalls++;throw Error("unexpected whole blob");};
  const autoLarge=await canonicalIndexSnapshot({path,revision,expectedBlob:largeAuto.id.sha,rangeLines:128},largeAuto);
  check(autoLarge.content===large&&autoLarge.sha===largeAuto.id.sha&&largeAuto.calls.length===6&&largeBlobCalls===0,"auto bypasses whole blob above 4 MiB");
  // Default adapter must bypass full Contents and blob requests above 4 MiB.
  const defaultLarge=fixture(large);
  let largeWholeCalls=0,largeContentsCalls=0;
  defaultLarge.mcp__GitHub__fetch_blob=async()=>{largeWholeCalls++;throw Error("unexpected whole blob");};
  const getLargeRange=defaultLarge.mcp__GitHub__fetch_file;
  defaultLarge.mcp__GitHub__fetch_file=async args=>{
    if(args.start_line==null){largeContentsCalls++;throw Error("unexpected whole Contents");}
    return getLargeRange(args);
  };
  const defaultReader=canonicalIndexReader(defaultLarge,{rangeLines:128});
  const largeAdapted=await defaultReader.mcp__GitHub__fetch_file(adapterArgs);
  check(largeAdapted.result.content===large&&largeAdapted.result.sha===defaultLarge.id.sha&&defaultLarge.calls.length===6&&largeWholeCalls===0&&largeContentsCalls===0,"default adapter reconstructs >4 MiB from pinned ranges without whole-file attempts");
  await rejects(()=>canonicalIndexReader(defaultLarge,{transport:"blob"}).mcp__GitHub__fetch_file(adapterArgs),/4 MiB/);
  const automatic=fixture("one\n\ntwo\n");
  let fullCalls=0;
  const fetchRange=automatic.mcp__GitHub__fetch_file;
  automatic.mcp__GitHub__fetch_file=async args=>{
    if(args.start_line==null){fullCalls++;throw Error("Contents transport unavailable");}
    return fetchRange(args);
  };
  const autoReader=canonicalIndexReader(automatic,{transport:"auto",rangeLines:2});
  const fromAdapter=await autoReader.mcp__GitHub__fetch_file(adapterArgs);
  check(fromAdapter.result.content==="one\n\ntwo\n"&&fromAdapter.result.sha===automatic.id.sha&&fullCalls===1&&automatic.calls.length===2,"auto adapter falls through both whole-file failures");
  const overAuto=fixture("x",{size:16*1024*1024+1});
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"auto"},overAuto),/16 MiB/);
  check(overAuto.calls.length===0,"auto rejects out-of-bound object before range requests");
  await rejects(()=>canonicalIndexSnapshot({path,revision,transport:"auto",expectedBlob:"f".repeat(40)},fixture("a")),/changed/);
  return checks;
}

Promise.all([testCanonicalIndexSnapshot(api),testPinnedTextBlobPage(api.pinnedTextBlobPage),testRangeIndexSnapshot(api)]).then(([a,b,c])=>console.log(`${a+b+c} checks passed`)).catch(e=>{console.error(e);process.exitCode=1;});
