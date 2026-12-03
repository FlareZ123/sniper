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
  ]) await rejects(()=>canonicalIndexSnapshot({path,revision},fixture(options)),pattern);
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

Promise.all([testCanonicalIndexSnapshot(api),testPinnedTextBlobPage(api.pinnedTextBlobPage)]).then(([a,b])=>console.log(`${a+b} checks passed`)).catch(e=>{console.error(e);process.exitCode=1;});
