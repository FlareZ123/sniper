const {problemDossier} = require('./connector_research_inventory.js');

async function runTests(problemDossier) {
  const assert = (x,m) => {if(!x)throw Error(m)};
  const sha=c=>c.repeat(40);
  const rev=sha("a"), group=sha("b"), sub=sha("c"), actual=sha("d"), other=sha("e");
  const docs={
    "problems/README.md":`[p](demo/proof.md) blob ${actual}\n[p](demo-other/proof.md) blob ${actual}`,
    "results/README.md":"[extended](extended-synthesis.md)",
    "results/complete-solutions.md":`[same](../problems/demo/proof.md) (exact blob \`${actual.toUpperCase()}\`); [same](../problems/demo/proof.md), pinned blob ${other}\n[missing](../problems/demo/missing.md) blob ${actual}\n[dir](../problems/demo/evidence) at blob ${actual}\n[external](https://github.com/FlareZ123/sniper/blob/${rev}/problems/demo/proof.md) blob ${actual}\n[encoded](../problems/demo/a%20b.md#fragment) blob ${actual}\n[detached](../problems/demo/proof.md) prose blob ${other}\n[too-long](../problems/demo/proof.md) blob ${actual}a\n~~~\n[fenced](../problems/demo/proof.md) blob ${other}\n~~~`,
    "results/candidate-solutions.md":"",
    "results/partial-results.md":"",
    "results/extended-synthesis.md":`[another](../problems/demo/proof.md) blob ${actual}`,
    "problems/demo/README.md":`[p](proof.md) at pinned blob ${actual}\n[p](bad%ZZ.md) blob ${actual}`
  };
  const entry=(path,type,sha)=>({path,type,sha,size:type==="blob"?12:undefined});
  const trees={
    [rev]:[entry("problems","tree",group)],
    [group]:[entry("demo","tree",sub)],
    [sub+"?recursive=1"]:[entry("README.md","blob",other),entry("proof.md","blob",actual),entry("a b.md","blob",actual),entry("evidence","tree",other),entry("unlinked.md","blob",other)]
  };
  let reads=0;
  const mock={
    async mcp__GitHub__fetch({url}) {
      reads++;
      if(url.endsWith("/git/refs/heads/main")) return {result:{content:JSON.stringify({object:{sha:rev}})}};
      const key=url.split("/git/trees/")[1];assert(key in trees,"unexpected tree read "+key);
      return {result:{content:JSON.stringify({truncated:false,tree:trees[key]})}};
    },
    async mcp__GitHub__fetch_file({path,ref}) {
      reads++;assert(ref===rev&&path in docs,"unexpected or unpinned document "+path);
      return {result:{content:docs[path],encoding:"utf-8"}};
    }
  };
  const result=await problemDossier({slug:"demo",includeUnlinked:true},mock);
  const row=p=>result.rows.find(r=>r.path===p);
  const counts=result.summary.explicitLocalReviewPins;
  assert(reads===11,"unexpected number of reads "+reads);
  assert(counts.match===5&&counts.different===1&&counts.missing===1&&counts.notBlob===1,"bad pin counts "+JSON.stringify(counts));
  assert(row("proof.md").reviewPins.length===5,"proof references are not individually retained");
  assert(row("proof.md").reviewPins[2].status==="different"&&row("proof.md").reviewPins[2].expected===other,"same-line links paired incorrectly");
  assert(row("proof.md").reviewPins[1].expected===actual,"uppercase SHA not normalized");
  assert(row("missing.md").reviewPins[0].status==="missing","missing target not detected");
  assert(row("evidence").reviewPins[0].status==="notBlob","directory pin not detected");
  assert(row("a b.md").reviewPins[0].status==="match","encoded path failed");
  assert(row("unlinked.md")&&!row("unlinked.md").reviewPins,"unlinked file gained pin");
  assert(result.summary.malformedPercentEncodedLinksSkipped===1,"invalid percent encoding not counted");
  assert(result.sources[row("proof.md").reviewPins[4].source]==="problems/demo/README.md","problem README source missing");
  const page=await problemDossier({slug:"demo",revision:rev,limit:1},mock);
  assert(page.rows[0].path==="missing.md"&&page.page.nextOffset===1,"pagination or missing sort changed");
  assert(JSON.stringify(page.summary.explicitLocalReviewPins)===JSON.stringify(counts),"page count is not global");
  return "connector dossier: all fixture assertions passed";
}

runTests(problemDossier).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
