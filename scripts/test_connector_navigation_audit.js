const {navigationPath,canonicalNavigationAudit}=require("./connector_navigation_audit.js");

async function testCanonicalNavigationAudit(){
  const rev="1".repeat(40),root="2".repeat(40),problems="3".repeat(40),results="4".repeat(40),slug="5".repeat(40),b="6".repeat(40),c="7".repeat(40);
  const e=(path,sha,type="blob")=>({path,sha,type});
  const entries=[e("problems",problems,"tree"),e("problems/README.md",b),e("problems/demo",slug,"tree"),e("problems/demo/proof.md",c),e("results",results,"tree"),e("results/candidate-solutions.md",c)];
  const docs={"problems/README.md":`[good](demo/proof.md) [directory](demo) [bad](problems/demo/proof.md) [encoded](demo/%70roof.md) [wrong](../results/candidate-solutions.md#entry-bad) [good](../results/candidate-solutions.md#entry-good) [external](https://example.org/missing) [ordinary](#not-checked) [malformed](demo/%ZZ)\n\`\`\`\n[ignored](missing)\n\`\`\`\n`, "results/candidate-solutions.md":`<a name="entry-good"></a>\n<a id="entry-bad"></a>\n<a name="entry-good"></a>\n[bad](#entry-bad)\n`};
  let truncate=false;
  const mock={async mcp__GitHub__fetch({url}){
    const p=url.split("/git/")[1];let value;
    if(p==="ref/heads/main")value={object:{sha:rev}};
    else if(p==="commits/"+rev)value={sha:rev,tree:{sha:root}};
    else if(p==="trees/"+root+"?recursive=1")value={sha:root,truncated:truncate,tree:entries};
    else if(p==="trees/"+root)value={sha:root,truncated:false,tree:entries.filter(x=>!x.path.includes("/"))};
    else if(p==="trees/"+problems)value={sha:problems,truncated:false,tree:[e("README.md",b),e("demo",slug,"tree")]};
    else if(p==="trees/"+slug+"?recursive=1")value={sha:slug,truncated:false,tree:[e("proof.md",c)]};
    else throw Error("Unexpected URL "+url);
    return {result:{content:JSON.stringify(value)}};
  },async mcp__GitHub__fetch_file({ref,path}){if(ref!==rev||!(path in docs))throw Error("Unexpected file");return {result:{content:docs[path],encoding:"utf-8",sha:path.startsWith("problems")?b:c}};}};
  const eq=(got,want,msg)=>{if(JSON.stringify(got)!==JSON.stringify(want))throw Error(msg+": "+JSON.stringify(got));};
  const a=await canonicalNavigationAudit({source:"portfolio",limit:2},mock);
  eq(a.counts,{missingPath:1,missingAnchor:1,duplicateAnchor:0,noncanonicalAnchor:0,malformedEncoding:1},"portfolio counts");
  eq(a.page.nextOffset,2,"pagination");
  const next=await canonicalNavigationAudit({source:"portfolio",revision:a.revision,offset:2,limit:2},mock);
  eq(next.issues.length,1,"remaining issue");eq(next.page.nextOffset,null,"end page");
  const d=await canonicalNavigationAudit({source:"candidate",revision:rev},mock);
  eq(d.counts,{missingPath:0,missingAnchor:1,duplicateAnchor:1,noncanonicalAnchor:1,malformedEncoding:0},"anchor checks");
  const s=await canonicalNavigationAudit({source:"portfolio",revision:rev,prefix:"problems/demo"},mock);
  eq(s.linksInScope,3,"subtree selected links");eq(s.counts.missingPath,0,"subtree matches");eq(s.counts.malformedEncoding,1,"malformed remains reported");
  const missing=await canonicalNavigationAudit({source:"portfolio",revision:rev,prefix:"problems/problems"},mock);
  eq(missing.prefixExists,false,"missing prefix");eq(missing.counts.missingPath,1,"missing prefix target");
  truncate=true;let failed=false;try{await canonicalNavigationAudit({source:"portfolio",revision:rev,treeMode:"full"},mock)}catch(e){failed=String(e).includes("Incomplete tree");}eq(failed,true,"truncation must fail");
  eq(navigationPath("problems/README.md","../../outside"),"../outside","escape root not normalized into existing file");
  return "PASS: full and scoped tree scans, absent prefix, directory/encoded links, explicit anchors, malformed encoding, pagination, fenced examples, truncation";
}

async function testNavigationLargeTree(){
  const rev="1".repeat(40),root="2".repeat(40),problems="3".repeat(40),results="4".repeat(40),slug="5".repeat(40),b="6".repeat(40),c="7".repeat(40),unrelated="8".repeat(40);
  const e=(path,sha,type="blob")=>({path,sha,type});
  const entries=[e("problems",problems,"tree"),e("problems/README.md",b),e("problems/demo",slug,"tree"),e("problems/demo/proof.md",c),e("results",results,"tree"),e("results/candidate-solutions.md",c),e("unrelated",unrelated,"tree"),e("unrelated/data",b)];
  const docs={"problems/README.md":"[good](demo/proof.md) [missing](demo/absent.md) [dir](demo) [anchor](../results/candidate-solutions.md#entry-good) [bad anchor](../results/candidate-solutions.md#entry-bad) [outside](../../escape.md)","results/candidate-solutions.md":'<a name="entry-good"></a>'};
  let rootBehavior="full",problemBehavior="full",directBehavior="full",badIdentity=false,calls=[];
  const data=(sha,tree,truncated=false)=>({sha,tree,truncated});
  const client={async mcp__GitHub__fetch({url}){
    const p=url.split("/git/")[1];calls.push(p);let x;
    if(p==="ref/heads/main")x={object:{sha:rev}};
    else if(p==="commits/"+rev)x={sha:rev,tree:{sha:root}};
    else if(p==="trees/"+root+"?recursive=1"){
      if(rootBehavior==="oversize")throw Error("Response too large");
      if(rootBehavior==="rate")throw Error("API rate limit exceeded");
      x=data(root,rootBehavior==="truncated"?entries.slice(0,3):entries,rootBehavior==="truncated");
    }else if(p==="trees/"+root)x=data(root,entries.filter(z=>!z.path.includes("/")));
    else if(p==="trees/"+problems+"?recursive=1"){
      if(problemBehavior==="oversize")throw Error("Payload size limit");
      x=data(badIdentity?unrelated:problems,problemBehavior==="truncated"?[e("README.md",b),e("demo",slug,"tree")]:[e("README.md",b),e("demo",slug,"tree"),e("demo/proof.md",c)],problemBehavior==="truncated");
    }else if(p==="trees/"+problems)x=data(problems,[e("README.md",b),e("demo",slug,"tree")],directBehavior==="truncated");
    else if(p==="trees/"+slug+"?recursive=1")x=data(slug,[e("proof.md",c)]);
    else if(p==="trees/"+results+"?recursive=1")x=data(results,[e("candidate-solutions.md",c)]);
    else throw Error("Unexpected URL "+url);
    return {result:{content:JSON.stringify(x)}};
  },async mcp__GitHub__fetch_file({ref,path}){if(ref!==rev||!(path in docs))throw Error("Unexpected file");return {result:{content:docs[path],encoding:"utf-8",sha:path.startsWith("problems")?b:c}};}};
  let checks=0;
  const eq=(got,want,msg)=>{if(JSON.stringify(got)!==JSON.stringify(want))throw Error(msg+": "+JSON.stringify(got));checks++;};
  const rejects=async(fn,pattern,msg)=>{let err;try{await fn();}catch(e){err=e;}eq(!!err&&pattern.test(String(err)),true,msg);};
  const full=await canonicalNavigationAudit({},client);
  eq(full.counts,{missingPath:2,missingAnchor:1,duplicateAnchor:0,noncanonicalAnchor:0,malformedEncoding:0},"baseline");
  calls=[];const linked=await canonicalNavigationAudit({treeMode:"linked"},client);
  eq(linked.issues,full.issues,"linked audit parity");
  eq(calls.some(p=>p==="trees/"+root+"?recursive=1"||p.includes(unrelated)),false,"does not read unrelated subtree or recursive root");
  eq(linked.treeLookup.used,"linked","coverage reported");
  rootBehavior="truncated";problemBehavior="truncated";
  const partial=await canonicalNavigationAudit({},client);
  eq(partial.issues,full.issues,"truncated presence plus exact resolution");
  eq(partial.treeLookup.initialRecursive,"truncated","initial truncation reported");
  eq(partial.treeLookup.linkedTruncated,1,"child truncation reported");
  rootBehavior="oversize";problemBehavior="oversize";
  const large=await canonicalNavigationAudit({},client);
  eq(large.issues,full.issues,"oversized recursive response fallback");
  eq(large.treeLookup.linkedOversized,1,"child oversize reported");
  await rejects(()=>canonicalNavigationAudit({treeMode:"linked",maxTreeRequests:1},client),/budget exhausted/,"budget failure is not a clean audit");
  directBehavior="truncated";
  await rejects(()=>canonicalNavigationAudit({treeMode:"linked"},client),/Incomplete/,"incomplete direct listing fails closed");
  directBehavior="full";problemBehavior="full";badIdentity=true;
  await rejects(()=>canonicalNavigationAudit({treeMode:"linked"},client),/Incomplete/,"wrong immutable tree identity fails closed");
  badIdentity=false;rootBehavior="rate";
  await rejects(()=>canonicalNavigationAudit({},client),/rate limit/,"rate limit not misclassified as oversized");
  rootBehavior="truncated";
  await rejects(()=>canonicalNavigationAudit({treeMode:"full"},client),/Incomplete/,"explicit full mode still rejects truncation");
  return checks;
}

async function testDetailShardNavigation(){
  const rev="1".repeat(40),root="2".repeat(40),results="3".repeat(40),b="4".repeat(40),d="5".repeat(40);
  const name="catalog-details-20261204-organizer-test.md", main="results/partial-results.md", shard="results/"+name;
  const docs={
    [main]:`<a name="entry-main"></a>\n[Good](${name}#entry-detail) [Bad](${name}#entry-missing) [Not tracked](catalog-details-20261204-absent.md#entry-detail)`,
    [shard]:'<a name="entry-detail"></a>\n[Back](partial-results.md#entry-main) [Wrong](partial-results.md#entry-missing)\n<a name="entry-detail"></a>'
  };
  const entry=(path,sha,type="blob")=>({path,sha,type});
  const children=[entry("partial-results.md",b),entry(name,d)];
  const reads=[];
  const mock={async mcp__GitHub__fetch({url}){
    const p=url.split("/git/")[1];let x;
    if(p==="commits/"+rev)x={sha:rev,tree:{sha:root}};
    else if(p==="trees/"+root+"?recursive=1")x={sha:root,truncated:false,tree:[entry("results",results,"tree"),...children.map(e=>({...e,path:"results/"+e.path}))]};
    else if(p==="trees/"+root)x={sha:root,truncated:false,tree:[entry("results",results,"tree")]};
    else if(p==="trees/"+results||p==="trees/"+results+"?recursive=1")x={sha:results,truncated:false,tree:children};
    else throw Error("Unexpected request "+url);
    return {result:{content:JSON.stringify(x)}};
  },async mcp__GitHub__fetch_file({ref,path}){if(ref!==rev||!(path in docs))throw Error("Unexpected file");reads.push(path);return {result:{content:docs[path],encoding:"utf-8",sha:path===main?b:d}};}};
  const check=(v,m)=>{if(!v)throw Error(m);};
  const a=await canonicalNavigationAudit({source:"partial",revision:rev},mock);
  check(a.counts.missingAnchor===1&&a.counts.missingPath===1&&a.catalogBlobs[shard]===d&&a.issues.some(x=>x.target===shard+"#entry-missing"),"detail fragment checked, missing file distinguished");
  const linked=await canonicalNavigationAudit({source:"partial",revision:rev,treeMode:"linked"},mock);
  check(JSON.stringify(linked.issues)===JSON.stringify(a.issues),"linked tree detail audit parity");
  reads.length=0;const only=await canonicalNavigationAudit({source:"partial",revision:rev,checkAnchors:false},mock);
  check(only.counts.missingAnchor===0&&reads.length===1,"path-only audit avoids shard reads");
  const detail=await canonicalNavigationAudit({source:name,revision:rev},mock);
  check(detail.path===shard&&detail.counts.duplicateAnchor===1&&detail.counts.missingAnchor===1,"explicit shard source and backlink audit");
  let rejected=false;try{await canonicalNavigationAudit({source:"../"+name,revision:rev},mock);}catch{rejected=true;}
  check(rejected,"reject path traversal selector");
  return "PASS: exact detail link, missing fragment/path, linked traversal, path-only scan, shard source and backlink";
}


async function testExactTargetAndRootAnchors(){
  const rev="1".repeat(40),root="2".repeat(40),results="3".repeat(40),a="4".repeat(40),b="5".repeat(40);
  const name="catalog-details-20261206-organizer-test.md", main="results/README.md", shard="results/"+name;
  const docs={
    [main]: '<a id="entry-root-id"></a>\n<a name="entry-root-name"></a>\n<a id="entry-root-name"></a>\n[Good](#entry-root-id) [Missing](#entry-root-absent) [Shard]('+name+'#entry-detail) [Unrelated](../problems/unrelated/README.md)',
    [shard]:'<a name="entry-detail"></a>\n[Name](README.md#entry-root-name) [Id](README.md#entry-root-id) [Missing](README.md#entry-root-absent) [Other](unrelated.md)'
  };
  const entry=(path,sha,type="blob")=>({path,sha,type});
  let calls=[], reads=[], truncated=false;
  const mock={async mcp__GitHub__fetch({url}){
    const p=url.split("/git/")[1];calls.push(p);let x;
    if(p==="commits/"+rev)x={sha:rev,tree:{sha:root}};
    else if(p==="trees/"+root)x={sha:root,truncated:false,tree:[entry("results",results,"tree")]};
    else if(p==="trees/"+results)x={sha:results,truncated,tree:[entry("README.md",a),entry(name,b)]};
    else throw Error("Unexpected recursive or unrelated request "+url);
    return {result:{content:JSON.stringify(x)}};
  },async mcp__GitHub__fetch_file({ref,path}){if(ref!==rev||!(path in docs))throw Error("Unexpected file "+path);reads.push(path);return {result:{content:docs[path],encoding:"utf-8",sha:path===main?a:b}};}};
  const check=(v,m)=>{if(!v)throw Error(m);};
  const q=await canonicalNavigationAudit({source:name,revision:rev,targetPath:main},mock);
  check(q.targetExists===true&&q.treeLookup.used==="exact-target"&&q.linksInScope===3&&q.counts.missingAnchor===1&&q.counts.missingPath===0&&q.catalogBlobs[main]===a&&q.issues[0].target===main+"#entry-root-absent","root-owned shard backlinks, root id/name semantics");
  check(calls.length===3&&reads.join(",")===shard+","+main,"exact target uses two direct trees and only source/target bodies");
  calls=[];reads=[];
  const own=await canonicalNavigationAudit({source:"root",revision:rev,targetPath:main},mock);
  check(own.counts.duplicateAnchor===1&&own.counts.noncanonicalAnchor===0&&own.counts.missingAnchor===1&&own.linksInScope===2&&reads.length===1,"root same-file fragments, duplicate across id and name, no reread");
  const absent=await canonicalNavigationAudit({source:name,revision:rev,targetPath:"results/unrelated.md"},mock);
  check(absent.targetExists===false&&absent.linksInScope===1&&absent.counts.missingPath===1&&absent.counts.missingAnchor===0,"exact missing path is distinct from missing anchor");
  const unlinked=await canonicalNavigationAudit({source:name,revision:rev,targetPath:shard},mock);
  check(unlinked.targetExists===true&&unlinked.linksInScope===0,"existence does not imply a backlink");
  reads=[];
  const pathOnly=await canonicalNavigationAudit({source:name,revision:rev,targetPath:main,checkAnchors:false},mock);
  check(pathOnly.counts.missingAnchor===0&&reads.length===1,"path-only exact audit avoids target body");
  for(const opts of [{targetPath:"../README.md"},{targetPath:main,prefix:"results"},{targetPath:main,treeMode:"full"},{targetPath:"results//README.md"}]){
    let rejected=false;try{await canonicalNavigationAudit({source:name,revision:rev,...opts},mock);}catch(e){rejected=String(e).includes("targetPath");}check(rejected,"reject ambiguous target scope");
  }
  truncated=true;let rejected=false;try{await canonicalNavigationAudit({source:name,revision:rev,targetPath:main},mock);}catch(e){rejected=String(e).includes("Incomplete");}check(rejected,"truncated direct tree cannot certify absence");
  return "PASS: exact-file scope, root-owned name/id anchors, duplicate root definitions, missing path/fragment, bounded reads, invalid scopes and fail-closed traversal";
}

testCanonicalNavigationAudit().then(async msg=>{console.log(msg);console.log(`PASS: ${await testNavigationLargeTree()} large-tree regression assertions`);console.log(await testDetailShardNavigation());console.log(await testExactTargetAndRootAnchors());}).catch(e=>{console.error(e);process.exitCode=1;});
