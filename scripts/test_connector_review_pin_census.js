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

testCatalogReviewPins().then(n=>console.log(`PASS: ${n} review-pin census assertions`)).catch(e=>{console.error(e);process.exitCode=1;});
