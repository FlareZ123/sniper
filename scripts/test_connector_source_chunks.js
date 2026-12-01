const assert = require("node:assert/strict");
const {sourceChunk} = require("./connector_source_chunks.js");
const sha = n=>String(n).repeat(40), rev=sha(1), root=sha(2), problems=sha(3), problem=sha(4), blob=sha(5);
const path="problems/a/sims/check.lean";
const bytes=Buffer.concat([Buffer.alloc(4499,65),Buffer.from("\u03bb"),Buffer.alloc(4499,66),Buffer.from("!")]);
function fixture({data=bytes, mode="100644", content, size=data.length, wrongSha=false, truncated=false, pointer=false, wrongTree=false, duplicate=false}={}) {
  const calls=[];
  const response = content=>({result:{content:JSON.stringify(content)}});
  const tree = (id, entries, cut=false)=>response({sha:wrongTree?sha(9):id,tree:entries,truncated:cut});
  const entry={path:"sims/check.lean",type:"blob",mode,sha:blob,size};
  return {calls,client:{
    async mcp__GitHub__fetch({url}) {
      calls.push(url);
      if(url.endsWith("/git/ref/heads/main")) return response({object:{sha:rev}});
      if(url.endsWith("/git/commits/"+rev)) return response({sha:rev,tree:{sha:root}});
      if(url.endsWith("/git/trees/"+root)) return tree(root,[{path:"problems",type:"tree",sha:problems}]);
      if(url.endsWith("/git/trees/"+problems)) return tree(problems,[{path:"a",type:"tree",sha:problem}]);
      if(url.endsWith("/git/trees/"+problem+"?recursive=1")) return tree(problem,duplicate?[entry,entry]:[entry],truncated);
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
  assert.equal(first.calls.length,6);
  assert.deepEqual({...page,content_base64:""},{schema:"sniper-problem-source-chunk-v1",repository:"FlareZ123/sniper",revision:rev,path,blob_sha:blob,size:9001,chunk_bytes:4500,index:0,total_chunks:3,content_base64:""});
  const all=[page];
  for(let index=1;index<page.total_chunks;index++) {
    const f=fixture();
    all.push(await sourceChunk({path,index,revision:rev,expectedBlob:blob},f.client));
    assert.equal(f.calls.length,5);
  }
  assert.deepEqual(Buffer.concat(all.map(p=>Buffer.from(p.content_base64,"base64"))),bytes);
  const empty=await sourceChunk({path},fixture({data:Buffer.alloc(0)}).client);
  assert.equal(empty.total_chunks,1); assert.equal(empty.content_base64,"");
  const large=await sourceChunk({path,index:116,revision:rev,expectedBlob:blob},fixture({data:Buffer.alloc(524288,65)}).client);
  assert.equal(Buffer.from(large.content_base64,"base64").length,2288);
  for(const [options,pattern] of [[{path:"problems/a/../x"},/ordinary/],[{path:path+"\n"},/ordinary/],[{path,index:1},/Continuation/],[{path,index:1,revision:rev},/Continuation/],[{path,index:3,revision:rev,expectedBlob:blob},/outside/],[{path,index:-1},/index/],[{path,expectedBlob:sha(9)},/pin differs/],[{path,revision:rev+"\n"},/SHAs/]]) await assert.rejects(sourceChunk(options,fixture().client),pattern);
  for(const [options,pattern] of [[{mode:"120000"},/ordinary/],[{size:524289},/exceeds/],[{content:"YQ=="},/base64/],[{content:"####"},/base64/],[{wrongSha:true},/Inconsistent/],[{truncated:true},/Incomplete/],[{pointer:true},/unsupported/],[{wrongTree:true},/inconsistent/],[{duplicate:true},/ambiguous/]]) await assert.rejects(sourceChunk({path},fixture(options).client),pattern);
  console.log("Connector source chunk regression tests passed.");
})().catch(err=>{console.error(err);process.exitCode=1;});
