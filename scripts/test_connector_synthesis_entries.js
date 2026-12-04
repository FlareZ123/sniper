const {synthesisEntries}=require('./connector_synthesis_entries.js');

async function testSynthesisEntries(fn){
  const rev="a".repeat(40),sha="b".repeat(40);
  const fixture=["# Results","","- **Alpha 😀** [proof](../problems/alpha/proof.md)","  [review](../problems/alpha/review.md) [record](candidate-solutions.md#entry-alpha) [full](catalog-details-20261204-organizer-test.md#entry-detail)","","- [prefix only](../problems/alpha-other/proof.md)","","```md","- [fake](../problems/alpha/fake.md)","```","","## Current","","A paragraph [source](../problems/%61lpha/README.md).","","- [again](../problems/alpha)","","- [bad encoding](../problems/%zz/x.md)"].join("\n");
  let reads=0;
  const mock={mcp__GitHub__fetch:async()=>({result:{content:JSON.stringify({object:{sha:rev}})}}),mcp__GitHub__fetch_file:async args=>{if(args.ref!==rev||args.path!=="results/README.md")throw Error("unpinned");reads++;return {result:{content:fixture,encoding:"utf-8",sha}};}};
  const check=(v,m)=>{if(!v)throw Error(m);};
  async function rejects(args){let failed=false;try{await fn(args,mock);}catch{failed=true;}check(failed,"expected rejection "+JSON.stringify(args));}
  const a=await fn({slug:"alpha",limit:1},mock);
  check(a.revision===rev&&a.blob===sha&&a.page.total===3&&a.matchingLineCount===4&&a.page.nextOffset===1,"discovery totals");
  check(a.entries[0].line===3&&a.entries[0].endLine===4&&a.entries[0].matchingLineCount===2,"continuation");
  check(a.malformedPercentEncodedLinksSkipped===1,"malformed link");
  const b=await fn({slug:"alpha",revision:rev,offset:1},mock);
  check(b.entries.map(x=>x.line).join(",")==="14,16"&&b.entries[0].heading==="## Current","paging/heading");
  const p=await fn({slug:"alpha",revision:rev,line:3,limit:13},mock);
  const q=await fn({slug:"alpha",revision:rev,line:3,offset:p.page.nextOffset,limit:8000},mock);
  check(p.text+q.text===fixture.split("\n").slice(2,4).join("\n")&&q.page.nextOffset===null,"code-point reconstruction");
  check(p.catalogLinks[0]==="candidate-solutions.md#entry-alpha"&&p.catalogLinks[1]==="catalog-details-20261204-organizer-test.md#entry-detail","canonical and detail catalog anchors");
  const n=await fn({slug:"missing"},mock);
  check(n.page.total===0&&n.entries.length===0,"no match");
  await rejects({slug:"alpha",line:3});
  await rejects({slug:"alpha",revision:rev,line:4});
  await rejects({slug:"alpha",revision:rev,offset:4});
  await rejects({slug:"../alpha"});
  await rejects({slug:"alpha",revision:"main"});
  await rejects({slug:"alpha",revision:rev,line:3,offset:9999});
  const nextRev="c".repeat(40);let headReads=0;
  const recovery={mcp__GitHub__fetch:async()=>({result:{content:JSON.stringify({object:{sha:++headReads===1?rev:nextRev}})}}),mcp__GitHub__fetch_file:async a=>{if(a.ref===rev)throw Error("404 pruned");return {result:{content:fixture,encoding:"utf-8",sha}};}};
  const resumed=await fn({slug:"alpha",expectedBlob:sha,line:3,offset:13},recovery);
  check(resumed.revision===nextRev&&p.text+resumed.text===p.text+q.text&&headReads===2,"fresh head retry and identical blob resume");
  await rejects({slug:"alpha",line:3,expectedBlob:"d".repeat(40)});
  await rejects({slug:"alpha",offset:1});
  let failed=false;try{await fn({slug:"alpha",revision:rev,expectedBlob:sha,line:3},recovery);}catch{failed=true;}
  check(failed,"never silently replace explicit missing revision");
  return {passed:16,mockFileReads:reads};
}

testSynthesisEntries(synthesisEntries).then(x=>console.log(JSON.stringify(x))).catch(e=>{console.error(e);process.exitCode=1;});
