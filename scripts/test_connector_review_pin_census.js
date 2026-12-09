const {reviewPinRecords,catalogReviewPins}=require('./connector_review_pin_census.js');

async function testCatalogReviewPins(){
  const rev="1".repeat(40),root="2".repeat(40),problems="3".repeat(40),results="4".repeat(40),demo="5".repeat(40),a="6".repeat(40),b="7".repeat(40),index="8".repeat(40);
  const md=`[good](../problems/demo/proof.md) blob ${a}\n[changed](../problems/demo/%70roof.md) at pinned blob \`${b}\`\n[missing](../problems/demo/no.md), blob ${a}\n[dir](../problems/demo) (blob ${a})\n[historical](https://github.com/FlareZ123/sniper/blob/${rev}/problems/demo/proof.md) blob ${a}\n[unrelated](https://example.com/abc) blob ${a}\n[bad](../problems/demo/%ZZ) blob ${a}\n[escape](../../../problems/demo/proof.md) blob ${a}\n\`\`\`md\n[ignored](../problems/demo/no.md) blob ${a}\n\`\`\`\n[duplicate](../problems/demo/proof.md) blob ${a}\n`;
  const e=(path,sha,type="blob",size=0)=>({path,sha,type,size});
  const trees={[root]:[e("problems",problems,"tree"),e("results",results,"tree")],[problems]:[e("demo",demo,"tree")],[results]:[e("candidate-solutions.md",index,"blob",md.length)],[demo]:[e("proof.md",a)]};
  let truncate=false, wrong=false, fail=false, calls=0;
  const mock={async mcp__GitHub__fetch({url}){
    const p=url.split("/git/")[1];let value;
    if(p==="ref/heads/main")value={object:{sha:rev}};
    else if(p==="commits/"+rev)value={sha:rev,tree:{sha:root}};
    else if(p.startsWith("trees/")&&trees[p.slice(6)]){calls++;const id=p.slice(6);if(fail&&id===demo)throw Error("API rate limit");value={sha:wrong&&id===demo?root:id,truncated:truncate&&id===demo,tree:trees[id]};}
    else throw Error("Unexpected "+url);
    return {result:{content:JSON.stringify(value)}};
  },async mcp__GitHub__fetch_file({path,ref}){if(path!=="results/candidate-solutions.md"||ref!==rev)throw Error("Wrong file");return {result:{sha:index,content:md,encoding:"utf-8"}};}};
  let checks=0;
  const eq=(got,want,label)=>{if(JSON.stringify(got)!==JSON.stringify(want))throw Error(label+": "+JSON.stringify(got));checks++;};
  const reject=async(fn,pattern,label)=>{let err;try{await fn();}catch(e){err=e;}eq(!!err&&pattern.test(String(err)),true,label);};
  const r=await catalogReviewPins({limit:2},mock);
  eq(r.counts,{match:2,different:1,missing:1,notBlob:1,historical:1},"all reference states");
  eq(r.malformedLocalPinPathsSkipped,2,"bad paths");eq(r.page.nextOffset,2,"pagination");
  eq(r.treeRequests,4,"coalesced direct trees");eq(calls,4,"observed request count");eq(r.uniqueLocalTargets,3,"distinct paths");
  const r2=await catalogReviewPins({revision:rev,offset:2,limit:2},mock);
  eq(r2.rows.map(x=>x.status),["notBlob"],"next page");
  const scoped=await catalogReviewPins({revision:rev,prefix:"problems/demo",status:"all"},mock);
  eq(scoped.historicalExcludedByPrefix,1,"historical scope");eq(scoped.rows.length,5,"scope local references");
  const empty=await catalogReviewPins({revision:rev,prefix:"problems/other",status:"all"},mock);
  eq(empty.rows.length,0,"absent prefix");eq(empty.treeRequests,2,"no unrelated tree reads");
  await reject(()=>catalogReviewPins({offset:1},mock),/Pagination/,"pagination pin");
  await reject(()=>catalogReviewPins({maxTreeRequests:2},mock),/budget exhausted/,"budget failure");
  truncate=true;await reject(()=>catalogReviewPins({},mock),/Incomplete/,"truncated tree fails");truncate=false;
  wrong=true;await reject(()=>catalogReviewPins({},mock),/Inconsistent|inconsistent/,"wrong tree identity fails");wrong=false;
  fail=true;await reject(()=>catalogReviewPins({},mock),/rate limit/,"rate error is not absence");fail=false;
  const short={...mock,mcp__GitHub__fetch_file:async()=>({result:{sha:index,content:md.slice(0,-1),encoding:"utf-8"}})};
  await reject(()=>catalogReviewPins({},short),/byte length mismatch/,"truncated text");
  const bad={...mock,mcp__GitHub__fetch_file:async()=>({result:{sha:b,content:md,encoding:"utf-8"}})};
  await reject(()=>catalogReviewPins({},bad),/inconsistent canonical/,"wrong source SHA");
  return checks;
}


async function testDetailReviewPins(){
  const rev="1".repeat(40),root="2".repeat(40),problems="3".repeat(40),results="4".repeat(40),demo="5".repeat(40),a="6".repeat(40),b="7".repeat(40),index="8".repeat(40),shardBlob="9".repeat(40);
  const name="catalog-details-20261204-test.md", shardPath="results/"+name, canonicalPath="results/candidate-solutions.md";
  const fwd="[Full account]("+name+"#entry-detail)";
  const md='<a name="entry-owner"></a>\n### Candidate\n\n'+fwd+" "+fwd+"\n[proof](../problems/demo/proof.md) blob "+a+"\n"
    +"\x60\x60\x60md\n[ignored]("+name+"#entry-nonexistent)\n\x60\x60\x60\n";
  const shard='<a name="entry-detail"></a>\n### Full account\n\n[Canonical](candidate-solutions.md#entry-owner).\n'
    +"[reviewed proof](../problems/demo/proof.md) blob "+b+"\n[certificate](../problems/demo/cert.md) blob "+a+"\n"
    +'<a name="entry-unrelated"></a>\n### Other catalog\n\n[Canonical](partial-results.md#entry-other).\n[unrelated](../problems/demo/unrelated.md) blob '+a+"\n";
  const e=(path,sha,type="blob",size=0)=>({path,sha,type,size});
  let current=md, detail=shard, detailReads=0;
  const mock={
    async mcp__GitHub__fetch({url}){
      const p=url.split("/git/")[1];let value;
      if(p==="ref/heads/main")value={object:{sha:rev}};
      else if(p==="commits/"+rev)value={sha:rev,tree:{sha:root}};
      else {
        const id=p.slice(6),trees={
          [root]:[e("results",results,"tree"),e("problems",problems,"tree")],
          [results]:[e("candidate-solutions.md",index,"blob",current.length),e(name,shardBlob,"blob",detail.length)],
          [problems]:[e("demo",demo,"tree")],[demo]:[e("proof.md",a),e("cert.md",a)]
        };
        if(!trees[id])throw Error("Unexpected "+url);
        value={sha:id,truncated:false,tree:trees[id]};
      }
      return {result:{content:JSON.stringify(value)}};
    },
    async mcp__GitHub__fetch_file({path,ref}){
      if(ref!==rev)throw Error("Mixed revision");
      if(path===canonicalPath)return {result:{sha:index,content:current,encoding:"utf-8"}};
      if(path===shardPath){detailReads++;return {result:{sha:shardBlob,content:detail,encoding:"utf-8"}};}
      throw Error("Unexpected read: "+path);
    }
  };
  let checks=0;
  const eq=(got,want,label)=>{if(JSON.stringify(got)!==JSON.stringify(want))throw Error(label+": "+JSON.stringify(got));checks++;};
  const reject=async(fn,pattern,label)=>{let err;try{await fn();}catch(e){err=e;}eq(!!err&&pattern.test(String(err)),true,label);};
  const run=(opts={})=>catalogReviewPins({revision:rev,status:"all",prefix:"problems/demo",includeDetails:true,...opts},mock);
  const baseline=await run({includeDetails:false});
  eq(baseline.counts.match,1,"legacy source-only behavior");eq(detailReads,0,"no implicit shard read");
  const r=await run();
  eq(r.counts,{match:2,different:1,missing:0,notBlob:0,historical:0},"exact linked section only");
  eq(r.detailCoverage,[{path:shardPath,blob:shardBlob,linkedSections:1,explicitReferences:2}],"deduplicated coverage");
  eq(r.detailRecordCount,2,"detail references");eq(r.primaryRecordCount,1,"canonical references");
  eq(r.rows[1].sourceUrl,"https://github.com/FlareZ123/sniper/blob/"+rev+"/"+shardPath+"#L5","exact detail line");
  eq(r.rows[1].canonicalAnchor,"entry-owner","canonical owner");eq(r.rows[1].detailAnchor,"entry-detail","detail anchor");
  eq(r.rows[1].sourceBlob,shardBlob,"detail blob");eq(detailReads,1,"one read for repeated link");
  const page=await run({limit:1,offset:1});eq(page.rows[0].status,"different","stable combined page");
  const direct=await run({source:name,includeDetails:false});eq(direct.counts.missing,1,"direct shard includes all its sections");
  detail=shard.replace("#entry-owner","#entry-wrong");await reject(()=>run(),/Missing exact canonical backlink/,"wrong backlink rejected");
  detail=shard.replace('name="entry-detail"','name="entry-missing"');await reject(()=>run(),/Missing, ambiguous/,"missing anchor rejected");
  detail=shard+'<a id="entry-detail"></a>\n';await reject(()=>run(),/Missing, ambiguous/,"duplicate anchor rejected");
  detail=shard;current=md+'<a name="entry-owner"></a>\n';await reject(()=>run(),/Ambiguous canonical owner/,"duplicate owner rejected");
  current=md+'<a name="entry-other"></a>\n'+fwd+"\n";await reject(()=>run(),/multiple canonical owners/,"conflicting owner rejected");
  current=md+'[extra](catalog-details-20261204-other.md#entry-second)\n';await reject(()=>run({maxDetailFiles:1}),/Detail-file budget/,"budget failure");
  current=md;
  const discovered=await run({detailFiles:[]});
  eq(discovered.linkedDetailFiles,[{name,linkedSections:1}],"discovery lists exact linked files");
  eq(discovered.detailComplete,false,"discovery does not imply full coverage");
  eq(discovered.detailRecordCount,0,"discovery omits detail pin occurrences");
  const selected=await run({detailFiles:[name]});
  eq(selected.detailComplete,true,"selected complete coverage");
  eq(selected.counts,r.counts,"selected exact file agrees with full scan");
  const detailBatch0=await run({targetLimit:1,detailFiles:[name]});
  const detailBatch1=await run({targetLimit:1,targetOffset:detailBatch0.targetPage.nextOffset,detailFiles:[name]});
  eq(detailBatch0.rows.map(x=>x.target),["problems/demo/cert.md"],"first detail target page");
  eq(detailBatch1.rows.map(x=>x.target),["problems/demo/proof.md","problems/demo/proof.md"],"canonical and detail occurrences of same target stay together");
  eq(detailBatch1.rows[1].detailAnchor,"entry-detail","detail anchor survives target paging");
  eq(detailBatch1.counts,{match:1,different:1,missing:0,notBlob:0,historical:0},"batch counts include both linked evidence occurrences");
  eq(detailBatch0.detailComplete,true,"detail-source coverage independent of target coverage");
  eq(detailBatch0.targetPage.complete,false,"source-complete batch may have partial target coverage");
  eq(detailBatch1.targetPage.nextOffset,null,"detail target traversal terminates");
  await reject(()=>run({detailFiles:[name,name]}),/unique array/,"duplicate selected filename");
  await reject(()=>run({detailFiles:["catalog-details-20261204-missing.md"]}),/not linked/,"unlinked file selection");
  await reject(()=>run({includeDetails:false,detailFiles:[]}),/includeDetails required/,"selection requires detail following");
  await reject(()=>run({source:name}),/includeDetails is for/,"no nested shard scanning");
  return checks;
}

async function testRootDetailReviewPins(){
  const rev="1".repeat(40),root="2".repeat(40),problems="3".repeat(40),results="4".repeat(40),demo="5".repeat(40),a="6".repeat(40),b="7".repeat(40),index="8".repeat(40),shardBlob="9".repeat(40);
  const name="catalog-details-20261204-root-test.md",shardPath="results/"+name,rootPath="results/README.md";
  const forward="[Full]("+name+"#entry-root-first)",second="[Full]("+name+"#entry-root-second)";
  const other="[Other](catalog-details-20261204-candidate.md#entry-overflow-candidate-other)";
  const md="# Results\n\n## Current cross-problem findings\n\n- **First.** "+forward+" "+forward+" "+other+"\n- [proof](../problems/demo/proof.md) blob "+a+"\n\n## What has been achieved\n\n- **Second.** "+second+"\n\n```md\n- [Ignored]("+name+"#entry-root-ignored)\n```\n";
  const shard='<a name="entry-root-first"></a>\n### First\n\n[Return](README.md#current-cross-problem-findings).\n[reviewed proof](../problems/demo/proof.md) blob '+b+'\n<a name="entry-root-second"></a>\n### Second\n\n[Return](README.md#what-has-been-achieved).\n[certificate](../problems/demo/cert.md) blob '+a+'\n<a name="entry-root-unrelated"></a>\n### Unlinked\n[Return](README.md#what-has-been-achieved).\n[unrelated](../problems/demo/unrelated.md) blob '+a+'\n';
  const e=(path,sha,type="blob",size=0)=>({path,sha,type,size});
  let current=md,detail=shard,reads=0,checks=0;
  const mock={
    async mcp__GitHub__fetch({url}){
      const p=url.split("/git/")[1];let value;
      if(p==="ref/heads/main")value={object:{sha:rev}};
      else if(p==="commits/"+rev)value={sha:rev,tree:{sha:root}};
      else {
        const id=p.slice(6),trees={
          [root]:[e("results",results,"tree"),e("problems",problems,"tree")],
          [results]:[e("README.md",index,"blob",current.length),e(name,shardBlob,"blob",detail.length)],
          [problems]:[e("demo",demo,"tree")],[demo]:[e("proof.md",a),e("cert.md",a)]
        };
        if(!trees[id])throw Error("Unexpected "+url);
        value={sha:id,truncated:false,tree:trees[id]};
      }
      return {result:{content:JSON.stringify(value)}};
    },
    async mcp__GitHub__fetch_file({path,ref}){
      if(ref!==rev)throw Error("Mixed revision");
      if(path===rootPath)return {result:{sha:index,content:current,encoding:"utf-8"}};
      if(path===shardPath){reads++;return {result:{sha:shardBlob,content:detail,encoding:"utf-8"}};
      }
      throw Error("Unexpected read: "+path);
    }
  };
  const eq=(got,want,label)=>{if(JSON.stringify(got)!==JSON.stringify(want))throw Error(label+": "+JSON.stringify(got));checks++;};
  const reject=async(fn,pattern,label)=>{let err;try{await fn();}catch(e){err=e;}eq(!!err&&pattern.test(String(err)),true,label);};
  const run=(opts={})=>catalogReviewPins({source:"root",revision:rev,status:"all",prefix:"problems/demo",includeDetails:true,...opts},mock);
  const bare=await run({includeDetails:false});eq(bare.counts.match,1,"root source only");eq(reads,0,"no implicit shard read");
  const r=await run();eq(r.counts,{match:2,different:1,missing:0,notBlob:0,historical:0},"only exact root-owned sections");
  eq(r.detailCoverage,[{path:shardPath,blob:shardBlob,linkedSections:2,explicitReferences:2}],"two linked sections one read");
  eq(r.rows[1].canonicalAnchor,"current-cross-problem-findings","first heading backlink");eq(r.rows[1].canonicalLine,5,"exact owning root line");eq(r.rows[1].detailAnchor,"entry-root-first","exact detail anchor");
  eq(r.rows[2].canonicalAnchor,"what-has-been-achieved","second heading backlink");eq(r.rows[2].canonicalLine,10,"second root line");
  eq(r.otherDetailLinks,[{file:"catalog-details-20261204-candidate.md",anchor:"entry-overflow-candidate-other",line:5}],"cross-catalog reference explicitly reported");
  eq(r.detailComplete,true,"complete root-owned coverage only");eq(reads,1,"repeated link deduplicated");
  const discover=await run({detailFiles:[]});eq(discover.detailComplete,false,"discovery is not coverage");eq(discover.detailRecordCount,0,"no detail references in discovery");eq(discover.linkedDetailFiles,[{name,linkedSections:2}],"root inventory");
  const selected=await run({detailFiles:[name]});eq(selected.counts,r.counts,"selected root shard agrees");
  detail=shard.replace("#current-cross-problem-findings","#what-has-been-achieved");await reject(()=>run(),/Missing exact canonical backlink/,"incorrect root section backlink");
  detail=shard+'<a id="entry-root-first"></a>\n';await reject(()=>run(),/Missing, ambiguous/,"duplicate shard anchor");
  detail=shard;current=md.replace("- [proof]","- "+forward+" [proof]");await reject(()=>run(),/multiple root owners/,"multiple root owning lines");
  current=md+"\n## Current cross-problem findings\n";await reject(()=>run(),/Ambiguous root section/,"ambiguous section headings");
  current=md.replace("## Current cross-problem findings","## Unsupported");await reject(()=>run(),/no supported root bullet owner/,"unsupported heading");
  current=md.replace("- **First.**","Not a bullet.");await reject(()=>run(),/no supported root bullet owner/,"unsupported root link layout");
  current=md;await reject(()=>run({detailFiles:["catalog-details-20261204-candidate.md"]}),/not linked/,"cross-catalog file requires separate audit");
  for(const attr of ["name","id"]){
    current=md.replace("- **First.**",'- <a '+attr+'="entry-stable.v1"></a> **First.**');
    detail=shard.replace("#current-cross-problem-findings","#entry-stable.v1");
    const anchored=await run();
    eq(anchored.counts,r.counts,"anchored root counts unchanged");
    eq(anchored.rows[1].canonicalAnchor,"entry-stable.v1","explicit canonical backlink");
    eq(anchored.rows[1].canonicalLine,5,"anchored canonical line");
    detail=shard;await reject(()=>run(),/Missing exact canonical backlink/,"section backlink not sufficient for anchored root");
    detail=shard.replace("#current-cross-problem-findings","#entry-stable.v1");
    current+='\n<a id="entry-stable.v1"></a>\n';await reject(()=>run(),/Ambiguous root record anchor/,"duplicate explicit root owner");
  }
  for(const marker of ['<a name="entry-root-owner-topic"></a> **First.**','- <a id="entry-root-owner-topic"></a> **First.**']){
    current=md.replace("## Current cross-problem findings","## Topic-specific heading").replace("- **First.**",marker);
    detail=shard.replace("#current-cross-problem-findings","#entry-root-owner-topic");
    const owned=await run();
    eq(owned.counts,r.counts,"heading-owned record counts unchanged");
    eq(owned.rows[1].canonicalAnchor,"entry-root-owner-topic","exact heading-owned backlink");
    eq(owned.rows[1].canonicalLine,5,"heading-owned line");
    detail=shard;await reject(()=>run(),/Missing exact canonical backlink/,"heading slug cannot replace exact owner");
    detail=shard.replace("#current-cross-problem-findings","#entry-root-owner-topic");
    current+='\n<a id="entry-root-owner-topic"></a>\n';await reject(()=>run(),/Ambiguous root record anchor/,"duplicate heading-owned owner");
  }
  return checks;
}


async function testAdjacentCodeHashLeads(){
  const rev="1".repeat(40),root="2".repeat(40),problems="3".repeat(40),results="4".repeat(40),demo="5".repeat(40),a="6".repeat(40),b="7".repeat(40),index="8".repeat(40),shardBlob="9".repeat(40);
  const name="catalog-details-20261204-adjacent-test.md",path="results/candidate-solutions.md",shardPath="results/"+name;
  const q=s=>"\x60"+s+"\x60", link=(p,h)=>"[evidence](../problems/demo/"+p+") "+q(h);
  const md=[
    '<a name="entry-owner"></a>',"### Candidate","[Full]("+name+"#entry-detail)",
    link("proof.md",a),link("proof.md",b),link("no.md",a),
    "[explicit](../problems/demo/proof.md) blob "+a,
    "[detached](../problems/demo/proof.md); other text "+q(a),
    "[short](../problems/demo/proof.md) "+q(a.slice(1)),
    "[double](../problems/demo/proof.md) \x60\x60"+a+"\x60\x60",
    "[long](../problems/demo/proof.md) "+q(a+"a"),
    "[external](https://example.org/x) "+q(a),
    "[historical](https://github.com/FlareZ123/sniper/blob/"+rev+"/problems/demo/proof.md) "+q(a),
    link("%ZZ",a),link("proof.md",a),
    "\x60\x60\x60md",link("no.md",b),"\x60\x60\x60",""
  ].join("\r\n");
  const uppercase=reviewPinRecords(path,link("proof.md","ABCDEF".repeat(6)+"ABCD"),"adjacent-code");
  const shard=['<a name="entry-detail"></a>',"### Full","[Return](candidate-solutions.md#entry-owner)",link("proof.md",b),
    '<a name="entry-unlinked"></a>',"### Other",link("no.md",b),""].join("\n");
  const e=(path,sha,type="blob",size=0)=>({path,sha,type,size});
  const trees={[root]:[e("problems",problems,"tree"),e("results",results,"tree")],[problems]:[e("demo",demo,"tree")],
    [results]:[e("candidate-solutions.md",index,"blob",md.length),e(name,shardBlob,"blob",shard.length)],[demo]:[e("proof.md",a)]};
  const mock={async mcp__GitHub__fetch({url}){
    const p=url.split("/git/")[1];let value;
    if(p==="ref/heads/main")value={object:{sha:rev}};
    else if(p==="commits/"+rev)value={sha:rev,tree:{sha:root}};
    else if(p.startsWith("trees/")&&trees[p.slice(6)])value={sha:p.slice(6),truncated:false,tree:trees[p.slice(6)]};
    else throw Error("Unexpected "+url);
    return {result:{content:JSON.stringify(value)}};
  },async mcp__GitHub__fetch_file({path:p,ref}){
    if(ref!==rev)throw Error("Mixed revision");
    if(p===path)return {result:{sha:index,content:md,encoding:"utf-8"}};
    if(p===shardPath)return {result:{sha:shardBlob,content:shard,encoding:"utf-8"}};
    throw Error("Unexpected source "+p);
  }};
  let checks=0;
  const eq=(got,want,label)=>{if(JSON.stringify(got)!==JSON.stringify(want))throw Error(label+": "+JSON.stringify(got));checks++;};
  const run=opts=>catalogReviewPins({revision:rev,status:"all",...opts},mock);
  eq(uppercase.records[0].expected,"abcdef".repeat(6)+"abcd","uppercase full hash normalized");
  const literal=reviewPinRecords(path,md,"adjacent-code");
  eq(literal.records.map(r=>r.line),[4,5,6,13,15],"strict adjacency excludes detached, malformed, fenced and external text");
  eq(literal.malformed,1,"malformed local path");
  eq(literal.records.every(r=>r.hashSyntax==="adjacent-code"),true,"lead rows tagged");
  const original=await run({});
  eq(original.hashSyntax,"explicit","default syntax unchanged");
  eq(original.counts,{match:1,different:0,missing:0,notBlob:0,historical:0},"legacy explicit scan excludes leads");
  const leads=await run({hashSyntax:"adjacent-code",includeDetails:true});
  eq(leads.hashSyntax,"adjacent-code","separate syntax result");
  eq(leads.counts,{match:2,different:2,missing:1,notBlob:0,historical:1},"primary and exact detail lead comparisons");
  eq(leads.primaryRecordCount,5,"primary lead count");
  eq(leads.detailRecordCount,1,"unlinked detail section excluded");
  eq(leads.detailCoverage,[{path:shardPath,blob:shardBlob,linkedSections:1,adjacentCodeReferences:1}],"coverage does not label leads explicit pins");
  eq(leads.rows[5].detailAnchor,"entry-detail","detail owner retained");
  eq(leads.rows[5].line,4,"exact shard line");
  eq(leads.note.includes("does not establish a stale review"),true,"nonverdict warning");
  const attention=await run({hashSyntax:"adjacent-code",status:"attention",prefix:"problems/demo",includeDetails:true});
  eq(attention.rows.map(r=>r.status),["different","missing","different"],"scoped attention leads only");
  let refused=false;try{await run({hashSyntax:"guess"});}catch(e){refused=/hashSyntax/.test(String(e));}eq(refused,true,"unsupported syntax rejected");
  return checks;
}


async function testTargetPagination(){
  const rev="1".repeat(40),root="2".repeat(40),results="3".repeat(40),problems="4".repeat(40),a="5".repeat(40),b="6".repeat(40),c="7".repeat(40),proof="8".repeat(40),index="9".repeat(40),other="a".repeat(40);
  const md=[
    "[C](../problems/c/proof.md) blob "+proof,
    "[A](../problems/a/proof.md) blob "+proof,
    "[A changed](../problems/a/proof.md) blob "+other,
    "[history](https://github.com/FlareZ123/sniper/blob/"+rev+"/problems/a/proof.md) blob "+proof,
    "[B missing](../problems/b/no.md) blob "+proof,
    "[C duplicate](../problems/c/proof.md) blob "+proof,
    ""
  ].join("\n");
  const e=(path,sha,type="blob",size=0)=>({path,sha,type,size});
  const trees={[root]:[e("results",results,"tree"),e("problems",problems,"tree")],
    [results]:[e("complete-solutions.md",index,"blob",md.length)],
    [problems]:[e("c",c,"tree"),e("a",a,"tree"),e("b",b,"tree")],
    [a]:[e("proof.md",proof)],[b]:[],[c]:[e("proof.md",proof)]};
  let queried=[];
  const mock={async mcp__GitHub__fetch({url}){
    const p=url.split("/git/")[1];let value;
    if(p==="ref/heads/main")value={object:{sha:rev}};
    else if(p==="commits/"+rev)value={sha:rev,tree:{sha:root}};
    else if(p.startsWith("trees/")&&trees[p.slice(6)]){const id=p.slice(6);queried.push(id);value={sha:id,truncated:false,tree:trees[id]};}
    else throw Error("Unexpected "+url);
    return {result:{content:JSON.stringify(value)}};
  },async mcp__GitHub__fetch_file({path,ref}){
    if(path!=="results/complete-solutions.md"||ref!==rev)throw Error("Wrong file or revision");
    return {result:{sha:index,content:md,encoding:"utf-8"}};
  }};
  let checks=0;
  const eq=(got,want,label)=>{if(JSON.stringify(got)!==JSON.stringify(want))throw Error(label+": "+JSON.stringify(got));checks++;};
  const reject=async(fn,pattern,label)=>{let err;try{await fn();}catch(e){err=e;}eq(!!err&&pattern.test(String(err)),true,label);};
  const run=opts=>catalogReviewPins({source:"complete",revision:rev,status:"all",...opts},mock);
  const full=await run({});
  eq(full.uniqueLocalTargets,3,"legacy whole scope");
  eq("targetPage" in full,false,"legacy schema unchanged");
  await reject(()=>run({maxTreeRequests:4}),/budget exhausted/,"whole scope exceeds small tree budget");
  const parts=[];
  for(let i=0;i<3;i++){
    queried=[];
    const p=await run({targetLimit:1,targetOffset:i,maxTreeRequests:4});
    parts.push(p);
    eq(p.treeRequests,4,"only one selected target directory");
    eq(queried.filter(x=>[a,b,c].includes(x)),[[a,b,c][i]],"other target subtrees untouched");
    eq(p.uniqueLocalTargets,1,"batch local target count");
    eq(p.targetPage.total,3,"scope unique count");
    eq(p.targetPage.nextOffset,i===2?null:i+1,"next target page");
    eq(p.targetPage.scopeLocalReferences,5,"scope local occurrences");
    eq(p.targetPage.scopeHistoricalReferences,1,"scope historical occurrences");
    eq(p.targetPage.includedHistoricalReferences,i===0?1:0,"history only on first target page");
    eq(p.targetPage.complete,false,"partial target coverage");
  }
  const keys=Object.keys(full.counts);
  const summed=Object.fromEntries(keys.map(k=>[k,parts.reduce((s,p)=>s+p.counts[k],0)]));
  eq(summed,full.counts,"disjoint target pages partition every occurrence");
  eq(parts.flatMap(p=>p.rows.map(r=>r.line)).sort((x,y)=>x-y),full.rows.map(r=>r.line),"no omitted or duplicate source lines");
  eq(parts[0].rows.map(r=>r.status),["match","different","historical"],"same target duplicates retained in source order");
  eq(parts[2].rows.map(r=>r.line),[1,6],"source order inside last target page");
  const row=await run({targetLimit:1,targetOffset:0,limit:1,offset:1,maxTreeRequests:4});
  eq(row.rows.map(r=>r.status),["different"],"independent row pagination");
  eq(row.page.nextOffset,2,"next row offset");
  eq(row.targetPage.nextOffset,1,"next target offset unaffected by row limit");
  const attention=await run({targetLimit:1,targetOffset:1,status:"attention",maxTreeRequests:4});
  eq(attention.rows.map(r=>r.status),["missing"],"status filter inside target page");
  const single=await run({targetLimit:10});
  eq(single.targetPage.complete,true,"one page covers all targets");
  eq(single.counts,full.counts,"single target page agrees with legacy");
  const empty=await run({targetLimit:1,prefix:"problems/absent",maxTreeRequests:2});
  eq(empty.targetPage.complete,true,"empty target scope complete");
  eq(empty.targetPage.total,0,"empty scope");
  await reject(()=>run({targetOffset:1}),/targetOffset requires/,"offset without target limit");
  await reject(()=>run({targetLimit:51}),/targetOffset requires/,"target cap");
  await reject(()=>run({targetLimit:1,targetOffset:4}),/Target offset exceeds/,"out of range target offset");
  await reject(()=>catalogReviewPins({source:"complete",targetLimit:1,targetOffset:1},mock),/Pagination/,"target continuation needs revision");
  return checks;
}

Promise.all([testCatalogReviewPins(),testDetailReviewPins(),testRootDetailReviewPins(),testAdjacentCodeHashLeads(),testTargetPagination()]).then(ns=>console.log(`PASS: ${ns.reduce((a,b)=>a+b,0)} review-pin census assertions`)).catch(e=>{console.error(e);process.exitCode=1;});
