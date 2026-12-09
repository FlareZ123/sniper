const assert = require("node:assert/strict");
const {sourceChunk,sourceChunkContinuation,pinnedSourceChunkContinuation} = require("./connector_source_chunks.js");
const {gitTextBlobIdentity}=require("./connector_index_snapshot.js");
async function testSourceChunkContinuation(sourceChunkContinuation,assert) {
  const sha=n=>String(n).repeat(40),rev=sha(1),head=sha(2),blob=sha(3),path="problems/a/sims/check.lean";
  const prefix="QUFB".repeat(1500),suffix="Yg==",all=prefix+suffix;
  const firstPage={schema:"sniper-problem-source-chunk-v1",repository:"FlareZ123/sniper",revision:rev,path,blob_sha:blob,size:4501,chunk_bytes:4500,index:0,total_chunks:2,content_base64:prefix};
  function fixture({originalError=null,changed=false,content=all,encoding="base64",pointer=false}={}) {
    const calls=[];
    return {calls,client:{
      async mcp__GitHub__fetch_file(args){calls.push(args.ref);if(args.ref===rev&&originalError)throw Error(originalError);return {result:{sha:changed?sha(4):blob,encoding,content,git_lfs_pointer:pointer}};},
      async mcp__GitHub__fetch({url}){calls.push(url);return {result:{content:JSON.stringify({object:{sha:head}})}};}
    }};
  }
  const f=fixture(),page=await sourceChunkContinuation({firstPage,index:1},f.client);
  assert.deepEqual(page,{...firstPage,index:1,content_base64:suffix});
  assert.deepEqual(f.calls,[rev]);
  const pruned=fixture({originalError:"404 NOT_FOUND"});
  assert.deepEqual(await sourceChunkContinuation({firstPage,index:1,allowEquivalentHead:true},pruned.client),page);
  assert.deepEqual(pruned.calls,[rev,"https://api.github.com/repos/FlareZ123/sniper/git/ref/heads/main",head]);
  const cases=[
    [{firstPage:{...firstPage,index:1},index:1},{},/index-0/],
    [{firstPage:{...firstPage,path:"problems/a/../x"},index:1},{},/index-0/],
    [{firstPage:{...firstPage,content_base64:"A".repeat(5999)},index:1},{},/index-0/],
    [{firstPage,index:0},{},/index/],
    [{firstPage,index:2},{},/index/],
    [{firstPage,index:1},{changed:true},/differs/],
    [{firstPage,index:1},{pointer:true},/unsupported/],
    [{firstPage,index:1},{encoding:"utf-8"},/unsupported/],
    [{firstPage,index:1},{content:"QUJC"+all.slice(4)},/prefix/],
    [{firstPage,index:1},{content:all.slice(0,-4)},/size/],
    [{firstPage,index:1},{content:prefix+"Yh=="},/padding/],
    [{firstPage,index:1},{originalError:"404 NOT_FOUND"},/404/],
    [{firstPage,index:1,allowEquivalentHead:true},{originalError:"403 Forbidden"},/403/],
    [{firstPage,index:1,allowEquivalentHead:true},{originalError:"404 NOT_FOUND",changed:true},/differs/]
  ];
  for(const [args,opts,pattern] of cases)await assert.rejects(sourceChunkContinuation(args,fixture(opts).client),pattern);
}
const sha = n=>String(n).repeat(40), rev=sha(1), root=sha(2), problems=sha(3), problem=sha(4), blob=sha(5), sims=sha(6);
const path="problems/a/sims/check.lean";
const bytes=Buffer.concat([Buffer.alloc(4499,65),Buffer.from("\u03bb"),Buffer.alloc(4499,66),Buffer.from("!")]);
function fixture({data=bytes, mode="100644", content, size=data.length, wrongSha=false, truncated=false, pointer=false, wrongTree=false, duplicate=false, wrongParent=false}={}) {
  const calls=[];
  const response = content=>({result:{content:JSON.stringify(content)}});
  const tree = (id, entries, cut=false)=>response({sha:wrongTree?sha(9):id,tree:entries,truncated:cut});
  const entry={path:"check.lean",type:"blob",mode,sha:blob,size};
  return {calls,client:{
    async mcp__GitHub__fetch({url}) {
      calls.push(url);
      if(url.endsWith("/git/ref/heads/main")) return response({object:{sha:rev}});
      if(url.endsWith("/git/commits/"+rev)) return response({sha:rev,tree:{sha:root}});
      if(url.endsWith("/git/trees/"+root)) return tree(root,[{path:"problems",type:"tree",mode:"040000",sha:problems}]);
      if(url.endsWith("/git/trees/"+problems)) return tree(problems,[{path:"a",type:"tree",mode:"040000",sha:problem}]);
      if(url.endsWith("/git/trees/"+problem)) return tree(problem,[{path:"sims",type:"tree",mode:wrongParent?"160000":"040000",sha:sims}]);
      if(url.endsWith("/git/trees/"+sims)) return tree(sims,duplicate?[entry,entry]:[entry],truncated);
      throw Error("unexpected URL "+url);
    },
    async mcp__GitHub__fetch_file(args) {
      calls.push(args);
      assert.deepEqual(args,{repository_full_name:"FlareZ123/sniper",path,ref:rev,encoding:"base64"});
      return {result:{sha:wrongSha?sha(9):blob,encoding:"base64",content:content??data.toString("base64").replace(/.{60}/g,"$&\n"),git_lfs_pointer:pointer}};
    }
  }};
}
(async()=> {
  const first=fixture(), page=await sourceChunk({path},first.client);
  assert.equal(first.calls.length,7);
  assert.deepEqual({...page,content_base64:""},{schema:"sniper-problem-source-chunk-v1",repository:"FlareZ123/sniper",revision:rev,path,blob_sha:blob,size:9001,chunk_bytes:4500,index:0,total_chunks:3,content_base64:""});
  const all=[page];
  for(let index=1;index<page.total_chunks;index++) {
    const f=fixture();
    all.push(await sourceChunk({path,index,revision:rev,expectedBlob:blob},f.client));
    assert.equal(f.calls.length,6);
  }
  assert.deepEqual(Buffer.concat(all.map(p=>Buffer.from(p.content_base64,"base64"))),bytes);
  const empty=await sourceChunk({path},fixture({data:Buffer.alloc(0)}).client);
  assert.equal(empty.total_chunks,1); assert.equal(empty.content_base64,"");
  const large=await sourceChunk({path,index:116,revision:rev,expectedBlob:blob},fixture({data:Buffer.alloc(524288,65)}).client);
  assert.equal(Buffer.from(large.content_base64,"base64").length,2288);
  for(const [options,pattern] of [[{path:"problems/a/../x"},/ordinary/],[{path:path+"\n"},/ordinary/],[{path,index:1},/Continuation/],[{path,index:1,revision:rev},/Continuation/],[{path,index:3,revision:rev,expectedBlob:blob},/outside/],[{path,index:-1},/index/],[{path,expectedBlob:sha(9)},/pin differs/],[{path,revision:rev+"\n"},/SHAs/]]) await assert.rejects(sourceChunk(options,fixture().client),pattern);
  for(const [options,pattern] of [[{mode:"120000"},/ordinary/],[{size:524289},/exceeds/],[{content:"YQ=="},/base64/],[{content:"####"},/base64/],[{wrongSha:true},/Inconsistent/],[{truncated:true},/Incomplete/],[{pointer:true},/unsupported/],[{wrongTree:true},/inconsistent/],[{duplicate:true},/ambiguous/],[{wrongParent:true},/tracked directory/],[{data:Buffer.from("b"),content:"Yh=="},/padding/]]) await assert.rejects(sourceChunk({path},fixture(options).client),pattern);
  await testSourceChunkContinuation(sourceChunkContinuation,assert);
  // Historical blob survives even when neither old revision nor current path is readable.
  const source="A".repeat(4499)+"λ"+"🙂"+"é"+"z";
  const raw=Buffer.from(source,"utf8"), pin=gitTextBlobIdentity(source);
  const old={schema:"sniper-problem-source-chunk-v1",repository:"FlareZ123/sniper",
    revision:rev,path,blob_sha:pin.sha,size:raw.length,chunk_bytes:4500,index:0,
    total_chunks:2,content_base64:raw.subarray(0,4500).toString("base64")};
  let calls=0;
  const client={async mcp__GitHub__fetch_blob(args){
    calls++;assert.deepEqual(args,{repository_full_name:"FlareZ123/sniper",blob_sha:pin.sha});
    return {result:{content:source}};
  }};
  const fromBlob=opts=>pinnedSourceChunkContinuation(opts,client,gitTextBlobIdentity,sourceChunkContinuation);
  const last=await fromBlob({firstPage:old,index:1});
  assert.deepEqual(last,{...old,index:1,content_base64:raw.subarray(4500).toString("base64")});
  assert.equal(calls,1);
  await assert.rejects(fromBlob({firstPage:old,index:0}),/index/);
  assert.equal(calls,1);
  await assert.rejects(fromBlob({firstPage:{...old,content_base64:"QUJC"+old.content_base64.slice(4)},index:1}),/prefix/);
  await assert.rejects(pinnedSourceChunkContinuation({firstPage:old,index:1},
    {async mcp__GitHub__fetch_blob(){return {result:{content:source.slice(0,-1)+"q"}}}},
    gitTextBlobIdentity,sourceChunkContinuation),/hash or size/);
  console.log("Connector source chunk regression tests passed.");
})().catch(err=>{console.error(err);process.exitCode=1;});
