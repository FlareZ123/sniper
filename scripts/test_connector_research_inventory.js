const {problemDossier} = require('./connector_research_inventory.js');

async function runTests(problemDossier) {
  const assert = (x,m) => {if(!x)throw Error(m)};
  const sha=c=>c.repeat(40);
  const rev=sha("a"), group=sha("b"), sub=sha("c"), actual=sha("d"), other=sha("e");
  const docs={
    "problems/README.md":`[p](demo/proof.md) blob ${actual}\n[p](demo-other/proof.md) blob ${actual}`,
    "results/README.md":"[extended](extended-synthesis.md) [current](current-findings-detail.md)",
    "results/complete-solutions.md":`[same](../problems/demo/proof.md) (exact blob \`${actual.toUpperCase()}\`); [same](../problems/demo/proof.md), pinned blob ${other}\n[missing](../problems/demo/missing.md) blob ${actual}\n[dir](../problems/demo/evidence) at blob ${actual}\n[external](https://github.com/FlareZ123/sniper/blob/${rev}/problems/demo/proof.md) blob ${actual}\n[encoded](../problems/demo/a%20b.md#fragment) blob ${actual}\n[detached](../problems/demo/proof.md) prose blob ${other}\n[too-long](../problems/demo/proof.md) blob ${actual}a\n~~~\n[fenced](../problems/demo/proof.md) blob ${other}\n~~~`,
    "results/candidate-solutions.md":"",
    "results/partial-results.md":"",
    "results/extended-synthesis.md":`[another](../problems/demo/proof.md) blob ${actual}`,
    "results/current-findings-detail.md":`[current](../problems/demo/proof.md) blob ${actual}`,
    "problems/demo/README.md":`[p](proof.md) at pinned blob ${actual}\n[p](bad%ZZ.md) blob ${actual}`
  };
  const entry=(path,type,sha)=>({path,type,sha,size:type==="blob"?12:undefined});
  const evidenceTree=sha("f");
  const trees={
    [rev]:[entry("problems","tree",group)],
    [group]:[entry("demo","tree",sub)],
    [sub+"?recursive=1"]:[entry("README.md","blob",other),entry("proof.md","blob",actual),entry("a b.md","blob",actual),entry("evidence","tree",evidenceTree),entry("unlinked.md","blob",other)]
  };
  trees[sub]=trees[sub+"?recursive=1"].slice();
  trees[evidenceTree]=[];
  let reads=0, recursiveTruncated=false, directTruncated=false, wrongDirectSha=false;
  const mock={
    async mcp__GitHub__fetch({url}) {
      reads++;
      if(url.endsWith("/git/refs/heads/main")) return {result:{content:JSON.stringify({object:{sha:rev}})}};
      const key=url.split("/git/trees/")[1];assert(key in trees,"unexpected tree read "+key);
      const recursive=key.endsWith("?recursive=1"), id=key.split("?")[0];
      const truncated=(recursive&&recursiveTruncated)||(!recursive&&key===evidenceTree&&directTruncated);
      return {result:{content:JSON.stringify({sha:wrongDirectSha&&key===evidenceTree?other:id,truncated,tree:truncated?[]:trees[key]})}};
    },
    async mcp__GitHub__fetch_file({path,ref}) {
      reads++;assert(ref===rev&&path in docs,"unexpected or unpinned document "+path);
      return {result:{content:docs[path],encoding:"utf-8",sha:actual}};
    }
  };
  const result=await problemDossier({slug:"demo",includeUnlinked:true},mock);
  const row=p=>result.rows.find(r=>r.path===p);
  const counts=result.summary.explicitLocalReviewPins;
  assert(reads===12,"unexpected number of reads "+reads);
  assert(counts.match===6&&counts.different===1&&counts.missing===1&&counts.notBlob===1,"bad pin counts "+JSON.stringify(counts));
  assert(row("proof.md").reviewPins.length===6,"proof references are not individually retained");
  assert(row("proof.md").reviewPins[2].status==="different"&&row("proof.md").reviewPins[2].expected===other,"same-line links paired incorrectly");
  assert(row("proof.md").reviewPins[1].expected===actual,"uppercase SHA not normalized");
  assert(row("missing.md").reviewPins[0].status==="missing","missing target not detected");
  assert(row("evidence").reviewPins[0].status==="notBlob","directory pin not detected");
  assert(row("a b.md").reviewPins[0].status==="match","encoded path failed");
  assert(row("unlinked.md")&&!row("unlinked.md").reviewPins,"unlinked file gained pin");
  assert(result.summary.malformedPercentEncodedLinksSkipped===1,"invalid percent encoding not counted");
  assert(result.sources[row("proof.md").reviewPins[5].source]==="problems/demo/README.md","problem README source missing");
  const page=await problemDossier({slug:"demo",revision:rev,limit:1},mock);
  assert(page.rows[0].path==="missing.md"&&page.page.nextOffset===1,"pagination or missing sort changed");
  assert(JSON.stringify(page.summary.explicitLocalReviewPins)===JSON.stringify(counts),"page count is not global");
  // A full scan and its two disjoint partitions must agree on every
  // source-labelled citation and review pin at the same pinned revision.
  const before = reads;
  const synthesis = await problemDossier({slug:"demo",revision:rev,scope:"synthesis",includeUnlinked:true},mock);
  assert(reads-before===8,"synthesis must not fetch the three catalogs");
  const middle = reads;
  const catalogs = await problemDossier({slug:"demo",revision:rev,scope:"catalogs",includeUnlinked:true},mock);
  assert(reads-middle===6,"catalogs must not fetch synthesis or the local README");
  assert(result.scope==="all"&&synthesis.scope==="synthesis"&&catalogs.scope==="catalogs","source scope must be explicit");
  assert(synthesis.readmeIncluded&&catalogs.problemReadmeTracked&&!catalogs.readmeIncluded,"local README coverage ambiguous");
  const sorted = xs => xs.sort().join("\\n");
  assert(sorted([...synthesis.sources,...catalogs.sources])===sorted([...result.sources]),"scope source partitions differ from full scan");
  const refs = d => d.rows.flatMap(r=>r.refs.flatMap(([i,lines])=>lines.map(n=>JSON.stringify([r.path,d.sources[i],n]))));
  const pins = d => d.rows.flatMap(r=>(r.reviewPins||[]).map(p=>JSON.stringify([r.path,d.sources[p.source],p.line,p.expected,p.status])));
  assert(sorted([...refs(synthesis),...refs(catalogs)])===sorted(refs(result)),"partitioned citation locations differ");
  assert(sorted([...pins(synthesis),...pins(catalogs)])===sorted(pins(result)),"partitioned review pins differ");
  for(const key of Object.keys(counts)) assert(counts[key]===synthesis.summary.explicitLocalReviewPins[key]+catalogs.summary.explicitLocalReviewPins[key],"partitioned pin count differs: "+key);
  assert(synthesis.rows.find(r=>r.path==="a b.md").refs.length===0,"catalog-only citation leaked into synthesis");
  assert(synthesis.revision===catalogs.revision&&synthesis.revision===result.revision,"snapshot changed");
  // Each individual source costs only its document plus the three pinned tree reads.
  const individualScopes=["portfolio","root","complete","candidate","partial","extended","current","local"];
  const individual=[];
  for(const scope of individualScopes){
    const start=reads;
    const d=await problemDossier({slug:"demo",revision:rev,scope,includeUnlinked:true},mock);
    assert(d.sources.length===1&&d.scope===scope&&reads-start===4,"single-source scope read unexpected documents: "+scope);
    assert(d.readmeIncluded===(scope==="local"),"single-source local README coverage ambiguous");
    individual.push(d);
  }
  assert(sorted(individual.flatMap(d=>d.sources))===sorted([...result.sources]),"single-source partition differs");
  assert(sorted(individual.flatMap(refs))===sorted(refs(result)),"single-source citations differ");
  assert(sorted(individual.flatMap(pins))===sorted(pins(result)),"single-source pins differ");
  for(const key of Object.keys(counts)) assert(counts[key]===individual.reduce((n,d)=>n+d.summary.explicitLocalReviewPins[key],0),"single-source pin count differs: "+key);
  const old=trees[sub+"?recursive=1"];
  trees[sub+"?recursive=1"]=old.filter(e=>e.path!=="README.md");
  const absent=await problemDossier({slug:"demo",revision:rev,scope:"local"},mock);
  assert(!absent.problemReadmeTracked&&!absent.readmeIncluded&&absent.sources.length===0,"missing local README must be explicit");
  trees[sub+"?recursive=1"]=old;
  let rejected=false; const prior=reads;
  try {await problemDossier({slug:"demo",scope:"unknown"},mock)} catch(e) {rejected=/scope/.test(String(e))}
  assert(rejected&&reads===prior,"invalid scope must fail before any repository reads");
  const reject=async (fn,pattern)=>{let error;try{await fn()}catch(e){error=e}assert(error&&pattern.test(String(error)),"expected rejection "+pattern+": "+error)};
  const beforePaging=reads;
  await reject(()=>problemDossier({slug:"demo",offset:1},mock),/immutable revision/);
  await reject(()=>problemDossier({slug:"demo",treeMode:"unknown"},mock),/treeMode/);
  assert(reads===beforePaging,"invalid paging or mode performed repository reads");
  await reject(()=>problemDossier({slug:"demo",revision:rev,offset:999},mock),/Offset exceeds/);
  const nested=entry("certificate.txt","blob",actual);
  trees[evidenceTree]=[nested];
  trees[sub+"?recursive=1"]=[...old,{...nested,path:"evidence/certificate.txt"}];
  const baseline=await problemDossier({slug:"demo",revision:rev,includeUnlinked:true},mock);
  assert(baseline.treeTraversal==="recursive","default recursive fast path changed");
  recursiveTruncated=true;
  const fallback=await problemDossier({slug:"demo",revision:rev,includeUnlinked:true},mock);
  assert(fallback.treeTraversal==="direct","truncated recursive tree did not fall back");
  assert(JSON.stringify(fallback.rows)===JSON.stringify(baseline.rows),"fallback changed evidence rows");
  assert(JSON.stringify(fallback.summary)===JSON.stringify(baseline.summary),"fallback changed evidence summary");
  const directStart=reads;
  const direct=await problemDossier({slug:"demo",revision:rev,includeUnlinked:true,treeMode:"direct"},mock);
  assert(direct.treeTraversal==="direct"&&reads===directStart+12,"explicit direct traversal should skip the recursive request");
  assert(JSON.stringify(direct.rows)===JSON.stringify(baseline.rows),"direct traversal changed evidence rows");
  directTruncated=true;
  await reject(()=>problemDossier({slug:"demo",revision:rev,treeMode:"direct"},mock),/Incomplete tree/);
  directTruncated=false;wrongDirectSha=true;
  await reject(()=>problemDossier({slug:"demo",revision:rev,treeMode:"direct"},mock),/Inconsistent tree identity/);
  wrongDirectSha=false;trees[evidenceTree]=[nested,nested];
  await reject(()=>problemDossier({slug:"demo",revision:rev,treeMode:"direct"},mock),/duplicate direct tree entry/);
  // A mixed shard contains multiple records for the same problem. Only the
  // exact linked sections enter a selected scope, not every record in the file.
  const shard="catalog-details-20261204-test.md", second="catalog-details-20261204-second.md";
  const shardPath="results/"+shard, secondPath="results/"+second;
  docs["results/candidate-solutions.md"]=[
    "[forward]("+shard+"#entry-candidate)",
    "[repeat](./"+shard+"#entry-candidate)",
    "~~~md",
    "~~~ not a closing fence",
    "[fenced]("+shard+"#entry-unrelated)",
    "~~~",
    "[second]("+second+"#entry-second)"
  ].join("\n");
  docs["results/partial-results.md"]="[partial]("+shard+"#entry-partial)";
  docs["results/README.md"]+="\n[root cross-reference]("+shard+"#entry-candidate)";
  docs[shardPath]=[
    "# Shard",
    '<a name="entry-candidate"></a>',
    "### Candidate",
    "[certificate](../problems/demo/hidden.md) blob "+actual,
    "~~~",
    "~~~ invalid closing suffix",
    "[fenced evidence](../problems/demo/false.md) blob "+other,
    '<a name="entry-candidate"></a>',
    "~~~",
    '<a name="entry-partial"></a>',
    "### Partial",
    "[partial only](../problems/demo/partial.md) blob "+other,
    '<a name="entry-unrelated"></a>',
    "[unrelated](../problems/demo/unrelated.md) blob "+actual
  ].join("\r\n");
  docs[secondPath]=['<a id="entry-second"></a>',"[second](../problems/demo/second.md) blob "+actual].join("\n");
  // Restore a complete fixture after earlier deliberately malformed tree tests.
  trees[evidenceTree]=[nested];
  recursiveTruncated=false;
  const baselineDetails=await problemDossier({slug:"demo",revision:rev,scope:"candidate"},mock);
  assert(!baselineDetails.includeDetails&&!baselineDetails.rows.length&&!baselineDetails.detailComplete,"default scope unexpectedly follows shards");
  const opts={slug:"demo",revision:rev,scope:"candidate",includeDetails:true};
  const discover=await problemDossier({...opts,detailFiles:[]},mock);
  assert(discover.linkedDetails.length===2&&!discover.detailComplete&&discover.detailCoverage.length===0,"discovery-only coverage wrong");
  const selected=await problemDossier({...opts,detailFiles:[shard]},mock);
  assert(!selected.detailComplete&&selected.detailCoverage.length===1&&selected.detailCoverage[0].blob===actual,"selected detail coverage wrong");
  const hidden=selected.rows.find(r=>r.path==="hidden.md");
  assert(hidden&&hidden.kind==="missing"&&hidden.refs.length===1&&hidden.refs[0][1][0]===4,"original detail line location lost");
  assert(selected.sources[hidden.reviewPins[0].source]===shardPath&&hidden.reviewPins[0].line===4&&hidden.reviewPins[0].expected===actual,"detail pin association lost");
  assert(selected.rows.length===1&&selected.detailCoverage[0].scannedSections===1,"unselected or fenced detail leaked");
  const complete=await problemDossier(opts,mock);
  assert(complete.detailComplete&&complete.rows.length===2&&complete.summary.explicitLocalReviewPins.missing===2,"complete detail scope omitted linked record");
  const paged=await problemDossier({...opts,offset:1,limit:1},mock);
  assert(paged.rows.length===1&&paged.page.total===2&&paged.page.nextOffset===null,"detail pagination failed");
  const combined=await problemDossier({slug:"demo",revision:rev,includeDetails:true},mock);
  assert(combined.detailComplete&&combined.detailCoverage.find(x=>x.path===shardPath).scannedSections===2,"combined scope failed to deduplicate shared link or include partial");
  assert(combined.rows.find(x=>x.path==="hidden.md").refs.length===1&&combined.rows.some(x=>x.path==="partial.md")&&!combined.rows.some(x=>x.path==="unrelated.md"||x.path==="false.md"),"mixed shard scope leakage or duplicate evidence");
  const partial=await problemDossier({slug:"demo",revision:rev,scope:"partial",includeDetails:true},mock);
  assert(partial.rows.length===1&&partial.rows[0].path==="partial.md","partial scope included candidate record");
  await reject(()=>problemDossier({...opts,maxDetailFiles:1},mock),/budget exhausted/);
  await reject(()=>problemDossier({...opts,detailFiles:["catalog-details-20261204-unlinked.md"]},mock),/not linked/);
  await reject(()=>problemDossier({...opts,includeDetails:false,detailFiles:[shard]},mock),/includeDetails is required/);
  await reject(()=>problemDossier({...opts,scope:"local"},mock),/selected results indexes/);
  const original=docs[shardPath];
  docs[shardPath]=original.replace('<a name="entry-candidate"></a>','<a name="entry-removed"></a>');
  await reject(()=>problemDossier(opts,mock),/Missing, ambiguous/);
  docs[shardPath]=original+'\n<a id="entry-candidate"></a>\n';
  await reject(()=>problemDossier(opts,mock),/Missing, ambiguous/);
  docs[shardPath]=original.replace('<a name="entry-candidate"></a>','- <a name="entry-candidate"></a> inline');
  await reject(()=>problemDossier(opts,mock),/non-standalone/);
  docs[shardPath]=original;

  // Problem-linked routing is an opt-in navigation shortcut. Even when every
  // linked file is fetched, skipped anchors in mixed shards make it incomplete.
  docs["results/candidate-solutions.md"]=[
    '<a name="entry-owner"></a>',
    "[target](../problems/demo/proof.md)",
    "[owned detail]("+shard+"#entry-candidate)",
    '<a name="entry-foreign"></a>',
    "[prefix collision](../problems/demo-other/proof.md)",
    "[foreign detail]("+shard+"#entry-unrelated)",
    '<a name="entry-duplicate"></a>',
    "[target](../problems/demo/proof.md)",
    "[duplicate detail]("+shard+"#entry-partial)",
    '<a name="entry-duplicate"></a>',
    "## Independent records",
    "[target](../problems/%64emo/proof.md) [same-line]("+second+"#entry-second)",
    "~~~",
    "[target](../problems/demo/proof.md) [fenced]("+shard+"#entry-partial)",
    "~~~"
  ].join("\n");
  const targeted=await problemDossier({...opts,detailSelection:"problem-linked"},mock);
  assert(targeted.detailSelection==="problem-linked"&&!targeted.detailComplete,"partially scanned mixed shard incorrectly complete");
  assert(targeted.linkedDetails.length===2&&targeted.detailCoverage.length===2,"targeted route should visit both matched files");
  assert(targeted.linkedDetails.find(x=>x.name===shard).linkedSections===3&&targeted.linkedDetails.find(x=>x.name===shard).routedSections===1,"exact owner/prefix/duplicate routing counts wrong");
  assert(targeted.detailCoverage.find(x=>x.path===shardPath).scannedSections===1,"unmatched shard sections were scanned");
  assert(targeted.rows.some(x=>x.path==="hidden.md")&&targeted.rows.some(x=>x.path==="second.md")&&!targeted.rows.some(x=>x.path==="unrelated.md"||x.path==="partial.md"||x.path==="false.md"),"targeted result leaked unrelated sections or omitted selected links");
  const exhaustive=await problemDossier(opts,mock);
  assert(exhaustive.detailComplete&&exhaustive.rows.some(x=>x.path==="unrelated.md")&&exhaustive.rows.some(x=>x.path==="partial.md"),"exhaustive fallback no longer sees unselected evidence");
  const targetRoot=await problemDossier({slug:"demo",revision:rev,scope:"root",includeDetails:true,detailSelection:"problem-linked"},mock);
  assert(!targetRoot.detailComplete&&targetRoot.detailCoverage.length===0,"root routing inferred unrelated ownership");
  await reject(()=>problemDossier({...opts,detailSelection:"problem-linked",detailFiles:[]},mock),/detailSelection/);
  await reject(()=>problemDossier({...opts,detailSelection:"problem-linked",includeDetails:false},mock),/detailSelection/);
  return "connector dossier: full scan, partition, pagination, complete-tree fallback, exact scoped detail sections and targeted-routing assertions passed";
}

runTests(problemDossier).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
