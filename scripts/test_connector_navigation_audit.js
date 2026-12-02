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
  truncate=true;let failed=false;try{await canonicalNavigationAudit({source:"portfolio",revision:rev},mock)}catch(e){failed=String(e).includes("Incomplete tree");}eq(failed,true,"truncation must fail");
  eq(navigationPath("problems/README.md","../../outside"),"../outside","escape root not normalized into existing file");
  return "PASS: full and scoped tree scans, absent prefix, directory/encoded links, explicit anchors, malformed encoding, pagination, fenced examples, truncation";
}

testCanonicalNavigationAudit().then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
