// Offline regression: node scripts/test_connector_index_session.js
async function testIndexSessionAndBacklinks({canonicalIndexSessionPaths,openCanonicalIndexSession,catalogBacklinks,canonicalIndexReader,gitTextBlobIdentity}){
  let checks=0;
  const check=(v,m)=>{if(!v)throw Error("Failed: "+m);checks++;};
  const rejects=async(fn,pattern)=>{let caught=false;try{await fn()}catch(e){if(!pattern.test(String(e)))throw e;caught=true;}check(caught,"expected "+pattern);};
  const rev="a".repeat(40),other="b".repeat(40),repository="FlareZ123/sniper", paths=canonicalIndexSessionPaths();
  const docs={
    [paths.portfolio]:"[one](../results/candidate-solutions.md#entry-x)\n[no](../results/candidate-solutions.md#entry-xy)\n```\n[hidden](../results/candidate-solutions.md#entry-x)\n```\n",
    [paths.root]:"[two](candidate-solutions.md#entry-x) [three](./candidate-solutions.md#entry%2Dx)\n[external](https://github.com/FlareZ123/sniper/blob/main/results/candidate-solutions.md#entry-x)\n",
    [paths.candidate]:'<a name="entry-x"></a>\n[self](#entry-x)\n<a name="entry-xy"></a>\n',
    [paths.complete]:"[different](partial-results.md#entry-x)\n",
    [paths.partial]:"[wrong path](../../results/candidate-solutions.md#entry-x)\n",
    [paths.extended]:"~~ unrelated ~~\n",
    [paths.current]:"[bad](candidate-solutions.md#entry-%ZZ)\n"
  };
  function fixture(){
    const calls=[];let fail=false;
    const client={
      calls,setFail(v){fail=v;},
      async mcp__GitHub__fetch({url}){
        calls.push(url);
        if(url.endsWith("/git/ref/heads/main"))return {result:{content:JSON.stringify({object:{sha:rev}})}};
        throw Error("Unexpected API "+url);
      },
      async mcp__GitHub__fetch_file(args){
        calls.push("file:"+args.path);
        if(fail){fail=false;throw Error("temporary fixture read failure");}
        const content=docs[args.path]??"local file";
        return {result:{content,sha:gitTextBlobIdentity(content).sha,encoding:"utf-8",display_title:args.path}};
      }
    };
    return client;
  }
  const f=fixture(), s=await openCanonicalIndexSession({},f,canonicalIndexReader);
  check(s.revision===rev&&f.calls.length===1,"resolve head once");
  const a=await catalogBacklinks({catalog:"candidate",anchor:"entry-x",limit:2},s);
  check(a.totals.matchedLines===3&&a.totals.occurrences===4,"exact relative, same-doc, encoded fragment; exclude fence, external and adjacent anchor");
  check(a.target.definitionCount===1&&a.target.definitions[0].attribute==="name","definition coverage");
  check(a.totals.malformedPercentEncodingSkipped===1,"malformed fragment reported");
  check(a.page.nextOffset===2&&a.matches.length===2&&a.coverage.length===7,"bounded page at coherent snapshot");
  check(s.stats().misses===7&&s.stats().cachedEntries===7&&s.stats().hits===0,"seven independent initial reads");
  const b=await catalogBacklinks({catalog:"candidate",anchor:"entry-x",offset:2},s);
  check(b.matches[0].source==="candidate"&&b.page.nextOffset===null,"same pinned continuation");
  const c=await catalogBacklinks({catalog:"candidate",anchor:"entry-xy",source:"portfolio"},s);
  check(c.totals.matchedLines===1&&c.target.definitionCount===null&&!c.target.definitionCoverage,"source scope and exact boundary");
  check(s.stats().hits===8&&f.calls.filter(x=>x.startsWith("file:")).length===7,"repeated lookups reuse verified bytes");
  await rejects(()=>catalogBacklinks({catalog:"candidate",anchor:"entry-x",revision:other},s),/mismatched/);
  await rejects(()=>catalogBacklinks({catalog:"candidate",anchor:"entry-x",offset:4},s),/Offset exceeds/);
  await rejects(()=>catalogBacklinks({catalog:"candidate",anchor:"entry-x",offset:1}),/Later pages/);
  await rejects(()=>catalogBacklinks({catalog:"candidate",anchor:"x"},s),/entry-/);
  const read=(ss,path,more={})=>ss.client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev,...more});
  const f2=fixture(), s2=await openCanonicalIndexSession({revision:rev},f2,canonicalIndexReader);
  const [x,y]=await Promise.all([read(s2,paths.root),read(s2,paths.root)]);
  check(x.result.content===y.result.content&&s2.stats().coalesced===1&&s2.stats().misses===1,"coalesce concurrent same-path reads");
  x.result.content="changed";x.result.sha=other;
  check((await read(s2,paths.root)).result.content===docs[paths.root],"returned metadata cannot alter cached record");
  await rejects(()=>read(s2,paths.root,{ref:other}),/exact pinned revision/);
  await rejects(()=>read(s2,paths.root,{ref:"main"}),/exact pinned revision/);
  await read(s2,paths.root,{start_line:1,end_line:1});
  await read(s2,"problems/x/README.md");
  check(s2.stats().bypasses===2,"range and noncanonical requests are not cached");
  check(!("mcp__GitHub__create_tree" in s2.client),"read-only adapter");
  const f3=fixture(), budget=Math.max(...[paths.root,paths.portfolio].map(p=>gitTextBlobIdentity(docs[p]).size));
  const s3=await openCanonicalIndexSession({revision:rev,cacheBytes:budget},f3,canonicalIndexReader);
  await read(s3,paths.root);await read(s3,paths.portfolio);await read(s3,paths.root);
  check(s3.stats().evictions===2&&s3.stats().cachedBytes<=budget&&s3.stats().misses===3,"byte-budget LRU eviction");
  const f4=fixture(), s4=await openCanonicalIndexSession({revision:rev,cacheBytes:0,transport:"contents"},f4,canonicalIndexReader);
  f4.setFail(true);
  await rejects(()=>read(s4,paths.root),/temporary fixture/);
  await read(s4,paths.root);await read(s4,paths.root);
  check(s4.stats().misses===3&&s4.stats().cachedEntries===0&&s4.stats().inFlight===0,"failed read evicted; zero budget disables completed cache");
  const f5=fixture(), original=f5.mcp__GitHub__fetch_file;
  f5.mcp__GitHub__fetch_file=async args=>{const r=await original(args);r.result.content=r.result.content.slice(0,-1);return r;};
  const s5=await openCanonicalIndexSession({revision:rev,transport:"contents"},f5,canonicalIndexReader);
  await rejects(()=>read(s5,paths.root),/hash mismatch/);
  check(s5.stats().cachedEntries===0,"unverified bytes never cached");
  const rangeSession=await openCanonicalIndexSession({revision:rev,transport:"ranges"},f,
    (client,opts)=>{check(client===f&&opts.transport==="ranges","session passes range transport");return canonicalIndexReader(client,{transport:"contents"});});
  check(rangeSession.stats().transport==="ranges","range session reports selected transport");
  await rejects(()=>openCanonicalIndexSession({revision:"main"},f,canonicalIndexReader),/full lowercase/);
  await rejects(()=>openCanonicalIndexSession({revision:rev,cacheBytes:17*1024*1024},f,canonicalIndexReader),/cacheBytes/);
  return checks;
}

const helpers=require('./connector_index_session.js');
const reader=require('./connector_index_snapshot.js');
testIndexSessionAndBacklinks({...helpers,...reader}).then(n=>console.log(`${n} checks passed`)).catch(e=>{console.error(e);process.exitCode=1;});
