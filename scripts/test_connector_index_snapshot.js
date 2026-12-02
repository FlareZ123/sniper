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
          data={sha:wrongTree?root:dir,truncated:false,tree:duplicate?[e,e]:[e]};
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
  return checks;
}

testCanonicalIndexSnapshot(api).then(n=>console.log(`${n} checks passed`)).catch(e=>{console.error(e);process.exitCode=1;});
