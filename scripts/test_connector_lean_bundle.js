const assert = require("node:assert/strict");
const {leanReplayBundle,problemSourceBundle} = require("./connector_lean_bundle.js");
const sha = n=>String(n).repeat(40), rev=sha(1), root=sha(2), problems=sha(3), problem=sha(4), blob=sha(5), sims=sha(6);
const path="problems/a/sims/check.lean";
const files=[{path,expectedBlob:blob}];
function fixture({mode="100644", content="YWJj\n", size=3, wrongSha=false, truncated=false, pointer=false, wrongCommit=false, wrongTree=false, duplicate=false, wrongParent=false, sourcePath=path, sibling=false}={}) {
  const calls=[];
  const response = content=>({result:{content:JSON.stringify(content)}});
  const tree = (id, entries, cut=false)=>response({sha:wrongTree?sha(9):id,tree:entries,truncated:cut});
  const client={
    async mcp__GitHub__fetch({url}) {
      calls.push(url);
      if(url.endsWith("/git/ref/heads/main")) return response({object:{sha:rev}});
      if(url.endsWith("/git/commits/"+rev)) return response({sha:wrongCommit?sha(9):rev,tree:{sha:root}});
      if(url.endsWith("/git/trees/"+root)) return tree(root,[{path:"problems",type:"tree",mode:"040000",sha:problems}]);
      if(url.endsWith("/git/trees/"+problems)) return tree(problems,[{path:"a",type:"tree",mode:"040000",sha:problem}]);
      if(url.endsWith("/git/trees/"+problem)) return tree(problem,[{path:"sims",type:"tree",mode:wrongParent?"160000":"040000",sha:sims}]);
      if(url.endsWith("/git/trees/"+sims)) {
        const e={path:sourcePath.split("/").pop(),type:"blob",mode,sha:blob,size};
        return tree(sims,duplicate?[e,e]:sibling?[e,{...e,path:"second.lean"}]:[e],truncated);
      }
      throw Error("unexpected URL "+url);
    },
    async mcp__GitHub__fetch_file(args) {
      calls.push(args);
      assert.deepEqual(args,{repository_full_name:"FlareZ123/sniper",path:sibling&&args.path.endsWith("/second.lean")?"problems/a/sims/second.lean":sourcePath,ref:rev,encoding:"base64"});
      return {result:{sha:wrongSha?sha(9):blob,encoding:"base64",content,git_lfs_pointer:pointer}};
    }
  };
  return {client,calls};
}
(async()=> {
  const {client,calls}=fixture();
  assert.deepEqual(await leanReplayBundle({files},client),{schema:"sniper-lean-replay-bundle-v1",repository:"FlareZ123/sniper",revision:rev,files:[{path,blob_sha:blob,size:3,content_base64:"YWJj"}]});
  assert.equal(calls.length,7);
  for(const [options,pattern] of [[{files:[{path:"problems/a/../x.lean"}]},/exact/],[{files:[{path:path+"\n"}]},/exact/],[{files:[{path,expectedBlob:blob+"\n"}]},/exact/],[{files:[...files,...files]},/distinct/],[{files:[...files,{path:"problems/b/x.lean"}]},/one problem/],[{files,maxBytes:8001},/maxBytes/],[{files:[{path,expectedBlob:sha(9)}]},/pin differs/],[{files,maxBytes:2},/exceeds/],[{files,revision:rev+"\n"},/commit SHA/]]) {
    await assert.rejects(leanReplayBundle(options,fixture().client),pattern);
  }
  for(const [options,pattern] of [[{mode:"120000"},/ordinary/],[{content:"YQ=="},/truncated/],[{content:"####"},/base64/],[{wrongSha:true},/Inconsistent/],[{truncated:true},/Incomplete/],[{pointer:true},/unsupported/],[{wrongCommit:true},/commit response/],[{wrongTree:true},/inconsistent/],[{duplicate:true},/ambiguous/],[{wrongParent:true},/tracked directory/],[{content:"Yh==",size:1},/padding/]]) {
    await assert.rejects(leanReplayBundle({files},fixture(options).client),pattern);
  }
  // Both sources use one cached direct tree per directory; recursive requests are absent from the fixture.
  const siblings=fixture({sibling:true});
  const combined=await leanReplayBundle({files:[...files,{path:"problems/a/sims/second.lean",expectedBlob:blob}],revision:rev},siblings.client);
  assert.equal(combined.files.length,2);
  assert.equal(siblings.calls.filter(x=>typeof x==="string"&&x.includes("/git/trees/")).length,4);
  assert.equal(siblings.calls.length,7);
  const pinned=fixture();
  await leanReplayBundle({files,revision:rev},pinned.client);
  assert.equal(pinned.calls.length,6);
  const sourcePath="problems/a/sims/check.py", textFiles=[{path:sourcePath,expectedBlob:blob}];
  const general=fixture({sourcePath});
  assert.deepEqual(await problemSourceBundle({files:textFiles,revision:rev},general.client),{schema:"sniper-problem-source-bundle-v1",repository:"FlareZ123/sniper",revision:rev,files:[{path:sourcePath,blob_sha:blob,size:3,content_base64:"YWJj"}]});
  assert.equal(general.calls.length,6);
  await assert.rejects(leanReplayBundle({files:textFiles},general.client),/exact/);
  for(const suffix of ["\n","\r","\u2028","\u2029"]){
    await assert.rejects(problemSourceBundle({files:[{path:sourcePath+suffix}]},general.client),/exact/);
  }
  for(const [options,pattern] of [[{files:[{path:"problems/a/../x.py"}]},/exact/],[{files:[...textFiles,{path:"problems/b/x.py"}]},/one problem/],[{files:textFiles,maxBytes:2},/exceeds/],[{files:[{path:sourcePath,expectedBlob:sha(9)}]},/pin differs/]]) {
    await assert.rejects(problemSourceBundle(options,fixture({sourcePath}).client),pattern);
  }
  await assert.rejects(problemSourceBundle({files:textFiles},fixture({sourcePath,mode:"120000"}).client),/ordinary/);
  console.log("Connector Lean and generic source bundle regression tests passed.");
})().catch(err=>{console.error(err);process.exitCode=1;});
