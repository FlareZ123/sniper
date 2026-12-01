const assert = require("node:assert/strict");
const {leanReplayBundle,problemSourceBundle} = require("./connector_lean_bundle.js");
const sha = n=>String(n).repeat(40), rev=sha(1), root=sha(2), problems=sha(3), problem=sha(4), blob=sha(5);
const path="problems/a/sims/check.lean";
const files=[{path,expectedBlob:blob}];
function fixture({mode="100644", content="YWJj\n", size=3, wrongSha=false, truncated=false, pointer=false, wrongCommit=false, sourcePath=path}={}) {
  const calls=[];
  const response = content=>({result:{content:JSON.stringify(content)}});
  const tree = (entries, cut=false)=>response({tree:entries,truncated:cut});
  const client={
    async mcp__GitHub__fetch({url}) {
      calls.push(url);
      if(url.endsWith("/git/ref/heads/main")) return response({object:{sha:rev}});
      if(url.endsWith("/git/commits/"+rev)) return response({sha:wrongCommit?sha(9):rev,tree:{sha:root}});
      if(url.endsWith("/git/trees/"+root)) return tree([{path:"problems",type:"tree",sha:problems}]);
      if(url.endsWith("/git/trees/"+problems)) return tree([{path:"a",type:"tree",sha:problem}]);
      if(url.endsWith("/git/trees/"+problem+"?recursive=1")) return tree([{path:sourcePath.slice("problems/a/".length),type:"blob",mode,sha:blob,size}],truncated);
      throw Error("unexpected URL "+url);
    },
    async mcp__GitHub__fetch_file(args) {
      calls.push(args);
      assert.deepEqual(args,{repository_full_name:"FlareZ123/sniper",path:sourcePath,ref:rev,encoding:"base64"});
      return {result:{sha:wrongSha?sha(9):blob,encoding:"base64",content,git_lfs_pointer:pointer}};
    }
  };
  return {client,calls};
}
(async()=> {
  const {client,calls}=fixture();
  assert.deepEqual(await leanReplayBundle({files},client),{schema:"sniper-lean-replay-bundle-v1",repository:"FlareZ123/sniper",revision:rev,files:[{path,blob_sha:blob,size:3,content_base64:"YWJj"}]});
  assert.equal(calls.length,6);
  for(const [options,pattern] of [[{files:[{path:"problems/a/../x.lean"}]},/exact/],[{files:[{path:path+"\n"}]},/exact/],[{files:[{path,expectedBlob:blob+"\n"}]},/exact/],[{files:[...files,...files]},/distinct/],[{files:[...files,{path:"problems/b/x.lean"}]},/one problem/],[{files,maxBytes:8001},/maxBytes/],[{files:[{path,expectedBlob:sha(9)}]},/pin differs/],[{files,maxBytes:2},/exceeds/],[{files,revision:rev+"\n"},/commit SHA/]]) {
    await assert.rejects(leanReplayBundle(options,fixture().client),pattern);
  }
  for(const [options,pattern] of [[{mode:"120000"},/ordinary/],[{content:"YQ=="},/truncated/],[{content:"####"},/base64/],[{wrongSha:true},/Inconsistent/],[{truncated:true},/Incomplete/],[{pointer:true},/unsupported/],[{wrongCommit:true},/commit response/]]) {
    await assert.rejects(leanReplayBundle({files},fixture(options).client),pattern);
  }
  const pinned=fixture();
  await leanReplayBundle({files,revision:rev},pinned.client);
  assert.equal(pinned.calls.length,5);
  const sourcePath="problems/a/sims/check.py", textFiles=[{path:sourcePath,expectedBlob:blob}];
  const general=fixture({sourcePath});
  assert.deepEqual(await problemSourceBundle({files:textFiles,revision:rev},general.client),{schema:"sniper-problem-source-bundle-v1",repository:"FlareZ123/sniper",revision:rev,files:[{path:sourcePath,blob_sha:blob,size:3,content_base64:"YWJj"}]});
  assert.equal(general.calls.length,5);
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
