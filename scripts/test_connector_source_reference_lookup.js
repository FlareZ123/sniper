const {sourceReferenceLookup}=require("./connector_source_reference_lookup.js");

async function runTests(lookup){
  const ok=(v,m)=>{if(!v)throw Error("Test failed: "+m);};
  const rejects=async(f,m)=>{let hit=false;try{await f()}catch{hit=true;}ok(hit,m);};
  const rev="a".repeat(40),sha="b".repeat(40);
  const portfolio=[
    "| [P](p/README.md) | arXiv:2404.05963v1 | [MO 515847](https://mathoverflow.net/questions/515847) |",
    "arXiv:2404.059630 arXiv:2404.05963v12x arXiv:2404.05963.1 2404.05963",
    "https://arxiv.org/pdf/2404.05963v3.pdf and arXiv 2404.05963.",
    "~~~js","arXiv:2404.05963v9","~~~",
    "MO 5158470 and AMO 515847 and https://mathoverflow.net/questions/5158470",
    "MathOverflow question #515847, [two](p2/README.md), [external](https://example.com/p3/README.md)",
    "arXiv:math.CO/0601234v2 and arXiv:math.CO/06012340",
    "🧮".repeat(300)+" [P](p/README.md) arXiv:2404.05963v2 "+ "β".repeat(300)
  ].join("\r\n");
  const result="## Other question\n- <a name=\"entry-x\"></a> <a id=\"entry-legacy\"></a> [X](../problems/x/README.md) arXiv:2404.05963v4\nMO #515847 [alias](../problems/y/README.md)";
  let reads=[];
  const mock={
    mcp__GitHub__fetch:async()=>({result:{content:JSON.stringify({object:{sha:rev}})}}),
    mcp__GitHub__fetch_file:async args=>{reads.push(args);return {result:{content:args.path==="problems/README.md"?portfolio:result,encoding:"utf-8",sha}};}
  };
  const a=await lookup({source:"https://arxiv.org/abs/2404.05963v2",limit:2},mock);
  ok(a.page.total===3&&a.page.nextOffset===2&&a.matches[0].line===1&&a.matches[1].line===3,"exact arXiv boundary, version grouping, fences, pagination");
  ok(a.matches[0].linkedSlugs.join()==="p"&&a.matches[1].referenceCount===2,"links and occurrence counts");
  const b=await lookup({source:"2404.05963",revision:rev,offset:2},mock);
  ok(b.matches.length===1&&b.matches[0].line===10&&b.matches[0].preview.includes("arXiv:2404.05963v2"),"Unicode centered preview and stable page");
  const c=await lookup({source:"arXiv:2404.05963",revision:rev,document:"portfolio",line:10,limit:10},mock);
  const d=await lookup({source:"arXiv:2404.05963",revision:rev,document:"portfolio",line:10,offset:c.page.nextOffset,limit:8000},mock);
  ok(c.text+d.text===portfolio.split("\r\n")[9]&&c.page.totalCodePoints===Array.from(c.text+d.text).length&&d.page.nextOffset===null,"lossless Unicode excerpt");
  const m=await lookup({source:"https://mathoverflow.net/q/515847/123",scope:"portfolio"},mock);
  ok(m.page.total===2&&m.matches[0].referenceCount===2&&m.matches[1].linkedSlugs.join()==="p2","MO explicit forms, numeric boundaries, external links excluded");
  const l=await lookup({source:"arXiv:math.CO/0601234v1"},mock);
  ok(l.page.total===1&&l.matches[0].referenceCount===1,"legacy arXiv case-insensitive identifier and boundary");
  reads=[];
  const r=await lookup({source:"arXiv:2404.05963",scope:"candidate",revision:rev},mock);
  ok(r.matches.length===1&&r.matches[0].lineAnchors.join()==="entry-x,entry-legacy"&&r.matches[0].noncanonicalLineAnchors.join()==="entry-legacy"&&r.matches[0].linkedSlugs[0]==="x"&&reads.length===1&&reads[0].ref===rev,"single pinned source and anchor");
  const all=await lookup({source:"MO 515847",scope:"all",revision:rev,limit:40},mock);
  ok(all.coverage.length===7&&all.page.total===8,"all-source coverage and stable ordering");
  const wowFixture=[
    "WOWII 184 and 185 [P](p/README.md)",
    "WOWII 1850, WOWII 185a, xWOWII 185, wowii-185-slug",
    "WOWII 382c/d and 382e",
    "WOWII 412a/b/d/e; WOWII 412ab; WOWII 412",
    "WOWII 258–261 and 263",
    "WOWII 259a; WOWII 2630",
    "Written on the Wall II #185, WOWII #185",
    "WOWII 185 — 190 vertices",
    "WOWII 185 and WOWII 185",
    "~~~","WOWII 185","~~~",
    "WOWII 412a and 412b, 412d, 412e",
    "WOWII 258-261"
  ].join("\n");
  const wowMock={...mock,mcp__GitHub__fetch_file:async()=>({result:{content:wowFixture,encoding:"utf-8",sha}})};
  const w185=await lookup({source:"WOWII 185"},wowMock);
  ok(w185.query.kind==="wowii"&&w185.matches.map(x=>x.line).join()==="1,7,8,9"&&w185.matches[1].referenceCount===2&&w185.matches[3].referenceCount===2,"WOWII grouped labels, exact numeric/letter boundaries, long source name, fences and repeated labels");
  const w382=await lookup({source:"WOWII #382D"},wowMock);
  ok(w382.page.total===1&&w382.matches[0].line===3,"slash-letter shorthand");
  const w412=await lookup({source:"WOWII 412e"},wowMock);
  ok(w412.matches.map(x=>x.line).join()==="4,13","slash shorthand and full identifiers in lists");
  const w412base=await lookup({source:"WOWII 412"},wowMock);
  ok(w412base.page.total===1&&w412base.matches[0].line===4&&w412base.matches[0].references[0]==="WOWII 412","base number distinct from lettered subproblem");
  const w259=await lookup({source:"WOWII 259"},wowMock);
  ok(w259.matches.map(x=>x.line).join()==="5,14","inclusive numeric range, not a lettered subproblem");
  const w190=await lookup({source:"WOWII 190"},wowMock);
  ok(w190.page.total===0,"em dash prose is not a numeric range");
  const wexcerpt=await lookup({source:"WOWII 185",revision:rev,document:"portfolio",line:1},wowMock);
  ok(wexcerpt.text===wowFixture.split("\n")[0]&&wexcerpt.linkedSlugs[0]==="p","WOWII pinned excerpt");
  await rejects(()=>lookup({source:"WOWII 258–261"},wowMock),"query requires one precise problem identifier");
  await rejects(()=>lookup({source:"515847"},mock),"ambiguous number rejected");
  await rejects(()=>lookup({source:"MO 515847",offset:1},mock),"unpinned pagination rejected");
  await rejects(()=>lookup({source:"MO 515847",revision:rev,line:2,document:"portfolio"},mock),"nonmatching excerpt rejected");
  await rejects(()=>lookup({source:"MO 515847",scope:"all",revision:rev},{...mock,mcp__GitHub__fetch_file:async()=>{throw Error("missing");}}),"failed document never reported as absence");
  return "PASS: exact source matching, WOWII grouped identifiers, version/ID boundaries, fences, relative paths, pinned pages, Unicode reconstruction, coverage and failure behavior";
}

runTests(sourceReferenceLookup).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
