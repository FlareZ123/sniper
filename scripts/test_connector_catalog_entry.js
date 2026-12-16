const {catalogEntry}=require('./connector_catalog_entry.js');
const assert=(condition,label)=>{if(!condition)throw Error(label);};

async function runTests(assert, catalogEntry){
  const rev="a".repeat(40),sha="b".repeat(40);
  const marker=x=>`<a name="entry-${x}"></a>`;
  const legacy=x=>`<a id="entry-${x}"></a>`;
  const mock=(content,calls=[])=>({
    mcp__GitHub__fetch:async a=>{assert(a.url==="https://api.github.com/repos/FlareZ123/sniper/git/ref/heads/main","exact lightweight main ref endpoint");calls.push(["ref",a.url]);return {result:{content:JSON.stringify({object:{sha:rev}})}};},
    mcp__GitHub__fetch_file:async a=>{calls.push(["file",a.path,a.ref]);return {result:{content,encoding:"utf-8",sha}};}
  });
  const doc=["# Catalog",`- ${marker("one")} first 😀 [moved](complete-solutions.md#entry-one)`, "  continuation","",`- ${marker("two")} second`,"", "### Before",marker("three"),"", "body","#### Subheading","- detail","",marker("four"),"### After","","after body","", "### Unanchored", "other"].join("\n");
  let currentCalls=[];
  await catalogEntry({catalog:"current",anchor:"entry-one",revision:rev},mock(doc,currentCalls));
  assert(currentCalls.some(c=>c[0]==="file"&&c[1]==="results/current-findings-detail.md"),"current detail selector");
  let calls=[];
  const one=await catalogEntry({catalog:"candidate",anchor:"entry-one"},mock(doc,calls));
  assert(one.range.startLine===2&&one.range.endLine===3,"bullet boundary");
  assert(one.catalogLinks[0]==="complete-solutions.md#entry-one","redirect link");
  assert(calls.length===2&&calls[0][0]==="ref"&&calls[1][2]===rev,"fresh main ref then immutable read");
  assert(currentCalls.length===1&&currentCalls[0][0]==="file","explicit revision avoids head lookup");
  const three=await catalogEntry({catalog:"candidate",anchor:"entry-three",revision:rev},mock(doc,calls));
  assert(three.range.startLine===7&&three.range.endLine===12&&three.text.includes("- detail"),"heading before and nested subsection");
  const four=await catalogEntry({catalog:"extended",anchor:"entry-four",revision:rev},mock(doc));
  assert(four.range.startLine===14&&four.range.endLine===17,"heading after");
  const p=Array.from(one.text).indexOf("😀");
  const unicode=await catalogEntry({catalog:"candidate",anchor:"entry-one",revision:rev,offset:p,limit:1},mock(doc));
  assert(unicode.text==="😀"&&unicode.page.nextOffset===p+1,"code point pagination");
  const chunks=[];let offset=0;
  while(offset!==null){const x=await catalogEntry({catalog:"candidate",anchor:"entry-one",revision:rev,offset,limit:7},mock(doc));chunks.push(x.text);offset=x.page.nextOffset;}
  assert(chunks.join("")===one.text,"lossless paging");
  const fenced=["```md",marker("one"),"```",`- ${marker("one")} visible`].join("\n");
  assert((await catalogEntry({catalog:"partial",anchor:"entry-one",revision:rev},mock(fenced))).anchorLine===4,"ignore fenced markers");
  for(const [d,a] of [[`${marker("one")}\n${marker("one")}`,"entry-one"],[`${marker("one")} ${marker("two")}`,"entry-one"],["none","entry-one"]]){
    let rejected=false;try{await catalogEntry({catalog:"partial",anchor:a,revision:rev},mock(d));}catch(e){rejected=true;}
    assert(rejected,"reject ambiguous or absent anchor");
  }
  let rejected=false;try{await catalogEntry({catalog:"other",anchor:"entry-one",revision:rev},mock(doc));}catch(e){rejected=true;}assert(rejected,"reject noncatalog paths");
  const searchDoc=["# Catalog","[intro](../problems/exact/intro.md)",`- ${marker("a")} [proof](../problems/exact/proof.md#theorem) [alias](../problems/exact-other/proof.md)`,`  [review](../problems/%65xact/review.md)`,`- ${marker("b")} [other](../problems/exact-other/no.md)`,`- ${marker("c")} [external](https://example.test/problems/exact/no.md)`,`- ${marker("d")} [root](../problems/exact)`,`- ${marker("dupe")} [proof](../problems/exact/dup.md)`,`- ${marker("dupe")} [second](../problems/exact/dup2.md)`,"```md",`- ${marker("fenced")} [hidden](../problems/exact/hidden.md)`,"```", "## Other", "[unanchored](../problems/exact/other.md)","[bad](../problems/%ZZ/file)"].join("\n");
  calls=[];
  const search=await catalogEntry({catalog:"candidate",slug:"exact",limit:1},mock(searchDoc,calls));
  assert(search.page.total===2&&search.entries[0].anchor==="entry-a"&&search.entries[0].matchingLineCount===2&&search.page.nextOffset===1,"exact slug, decoded path, bounded page");
  assert(search.matchingLineCount===7&&search.unassignedMatchingLineCount===4&&search.ambiguousMatchingAnchorCount===1&&search.ambiguousMatchingAnchors[0]==="entry-dupe","unanchored and duplicate matches reported, not selectable");
  assert(search.malformedPercentEncodedLinksSkipped===1&&calls.length===2&&calls[1][2]===rev,"malformed link and immutable revision");
  assert(search.unassignedPage.total===4&&search.unassignedMatches.length===4&&search.unassignedMatches[0].line===2&&search.unassignedMatches[0].reason==="no-recognized-record","unanchored lines have direct discovery records");
  assert(search.unassignedMatches.filter(x=>x.reason==="ambiguous-anchor").length===2&&search.unassignedMatches[0].url.endsWith("#L2"),"ambiguous lines remain discoverable without assigning a unique anchor");
  const leftover1=await catalogEntry({catalog:"candidate",slug:"exact",revision:rev,unassignedLimit:2},mock(searchDoc));
  const leftover2=await catalogEntry({catalog:"candidate",slug:"exact",expectedBlob:sha,unassignedOffset:leftover1.unassignedPage.nextOffset,unassignedLimit:2},mock(searchDoc));
  assert(leftover1.unassignedPage.nextOffset===2&&leftover2.unassignedPage.nextOffset===null&&[...leftover1.unassignedMatches,...leftover2.unassignedMatches].map(x=>x.line).join(",")===search.unassignedMatchingLines.join(","),"independent, lossless unassigned pagination and identical-blob resume");
  const longDoc="# Catalog\n"+"😀".repeat(300)+" [proof](../problems/exact/p.md) "+"x".repeat(300);
  const longHit=(await catalogEntry({catalog:"partial",slug:"exact",revision:rev},mock(longDoc))).unassignedMatches[0];
  assert(longHit.preview.includes("proof")&&Array.from(longHit.preview).length<=242&&longHit.preview.startsWith("…"),"bounded Unicode preview around actual matching link");
  for(const opts of [{unassignedOffset:1},{revision:rev,unassignedOffset:5},{revision:rev,unassignedLimit:21},{revision:rev,unassignedOffset:-1},{expectedBlob:"d".repeat(40),unassignedOffset:2}]){
    let rejected=false;try{await catalogEntry({catalog:"candidate",slug:"exact",...opts},mock(searchDoc));}catch{rejected=true;}assert(rejected,"reject invalid, unpinned or changed-blob unassigned pagination");
  }
  const next=await catalogEntry({catalog:"candidate",slug:"exact",revision:rev,offset:search.page.nextOffset,limit:1},mock(searchDoc));
  assert(next.entries[0].anchor==="entry-d"&&next.page.nextOffset===null,"second page and problem-directory link");
  const exact=await catalogEntry({catalog:"candidate",anchor:search.entries[0].anchor,revision:search.revision},mock(searchDoc));
  assert(exact.range.startLine===search.entries[0].range.startLine&&exact.range.endLine===search.entries[0].range.endLine,"same discovery and excerpt boundaries");
  const none=await catalogEntry({catalog:"candidate",slug:"nonexistent",revision:rev},mock(searchDoc));
  assert(none.page.total===0&&none.matchingLineCount===0,"empty results distinguished from unanchored hits");
  for(const opts of [{slug:"exact",anchor:"entry-a"},{slug:"../exact"},{slug:"exact",limit:41},{slug:"exact",offset:3}]){
    let bad=false;try{await catalogEntry({catalog:"candidate",revision:rev,...opts},mock(searchDoc));}catch(e){bad=true;}
    assert(bad,"reject invalid slug discovery arguments");
  }
  const historical=["# Catalog",legacy("old"),"## Old title","", "[proof](../problems/exact/p.md)","",`- ${legacy("inline")} [review](../problems/exact/r.md)`,"~~~md",legacy("inline"),"~~~"].join("\n");
  const old=await catalogEntry({catalog:"candidate",anchor:"entry-old",revision:rev},mock(historical));
  assert(old.anchorAttribute==="id"&&old.range.kind==="heading-after-anchor"&&old.range.startLine===2&&old.text.includes("proof"),"legacy standalone anchor preserves exact heading boundary");
  const legacySearch=await catalogEntry({catalog:"candidate",slug:"exact",revision:rev},mock(historical));
  assert(legacySearch.page.total===2&&legacySearch.entries.every(e=>e.anchorAttribute==="id")&&!legacySearch.entries[1].title.includes("<a id"),"legacy slug discovery and clean title, fenced marker ignored");
  for(const d of [`${marker("mixed")}\n${legacy("mixed")}`,`${marker("mixed")} ${legacy("other")}`]){
    let bad=false;try{await catalogEntry({catalog:"candidate",anchor:"entry-mixed",revision:rev},mock(d));}catch{bad=true;}
    assert(bad,"mixed anchor spellings remain ambiguous");
  }
  calls=[];
  const combined=await catalogEntry({catalog:"all",slug:"exact",limit:1},mock(searchDoc,calls));
  assert(combined.revision===rev&&combined.summary.catalogCount===5&&combined.summary.matchingEntries===10&&combined.summary.returnedEntries===5&&combined.summary.catalogsWithMore.length===5,"all-catalog scan has bounded first page per catalog and structural totals");
  assert(calls.length===6&&calls[0][0]==="ref"&&calls.slice(1).every(c=>c[0]==="file"&&c[2]===rev)&&new Set(calls.slice(1).map(c=>c[1])).size===5,"all catalogs read once at one pinned revision");
  assert(combined.catalogs.every(c=>c.blob===sha&&c.entries[0].anchor==="entry-a"&&c.page.nextOffset===1&&c.unassignedMatches.length===2&&c.unassignedPage.nextOffset===2)&&combined.summary.catalogsWithMoreUnassigned.length===5,"per-catalog continuation metadata for both independent cursors");
  const resumedCatalog=combined.catalogs.find(c=>c.catalog==="partial");
  const page2=await catalogEntry({catalog:resumedCatalog.catalog,slug:"exact",revision:combined.revision,offset:resumedCatalog.page.nextOffset,limit:1},mock(searchDoc));
  assert(page2.entries[0].anchor==="entry-d","resume one catalog without rescanning the others");
  for(const opts of [{anchor:"entry-a"},{slug:"exact",offset:1},{slug:"exact",expectedBlob:sha},{slug:"exact",limit:9},{slug:"exact",unassignedOffset:1},{slug:"exact",unassignedLimit:5}]){
    let bad=false;try{await catalogEntry({catalog:"all",revision:rev,...opts},mock(searchDoc));}catch{bad=true;}assert(bad,"reject ambiguous/unbounded all-catalog request");
  }
  let missing=false;try{await catalogEntry({catalog:"all",slug:"exact",revision:rev},{...mock(searchDoc),mcp__GitHub__fetch_file:async a=>{if(a.path.endsWith("partial-results.md"))throw Error("NOT_FOUND");return {result:{content:searchDoc,encoding:"utf-8",sha}};}});}catch{missing=true;}
  assert(missing,"missing catalog cannot imply absence");
  const nextRev="c".repeat(40);
  let headReads=0;
  const recovery={mcp__GitHub__fetch:async a=>{assert(a.url==="https://api.github.com/repos/FlareZ123/sniper/git/ref/heads/main","retry uses ref endpoint");return {result:{content:JSON.stringify({object:{sha:++headReads===1?rev:nextRev}})}};},mcp__GitHub__fetch_file:async a=>{if(a.ref===rev)throw Error("NOT_FOUND: pruned");return {result:{content:doc,encoding:"utf-8",sha}};}};
  const resumed=await catalogEntry({catalog:"candidate",anchor:"entry-one",expectedBlob:sha,offset:7,limit:8},recovery);
  assert(resumed.revision===nextRev&&resumed.text===Array.from(one.text).slice(7,15).join("")&&headReads===2,"fresh head retry and identical blob resume");
  for(const opts of [{expectedBlob:"d".repeat(40),offset:7},{offset:7},{revision:rev,expectedBlob:sha,offset:7}]){
    let rejected=false;try{await catalogEntry({catalog:"candidate",anchor:"entry-one",...opts},recovery);}catch(e){rejected=true;}
    assert(rejected,"reject changed blob, unpinned continuation, and missing explicit revision");
  }
  let allHeadReads=0;const attempted=[];
  const combinedRecovery={mcp__GitHub__fetch:async()=>({result:{content:JSON.stringify({object:{sha:++allHeadReads===1?rev:nextRev}})}}),mcp__GitHub__fetch_file:async a=>{attempted.push([a.ref,a.path]);if(a.ref===rev&&a.path.endsWith("candidate-solutions.md"))throw Error("NOT_FOUND: pruned");return {result:{content:searchDoc,encoding:"utf-8",sha}};}};
  const retryCombined=await catalogEntry({catalog:"all",slug:"exact",limit:1},combinedRecovery);
  assert(retryCombined.revision===nextRev&&allHeadReads===2&&attempted.filter(a=>a[0]===nextRev).length===5&&attempted.length===7,"pruned head retries entire coherent scan");
  // Explicit detail continuations are navigable without inflating the five-catalog scan.
  const shard="catalog-details-20261204-organizer-test.md";
  const detailDoc=["# Details",marker("detail"),"### Detail","", "[Back](partial-results.md#entry-main) [Proof](../problems/exact/proof.md)","",marker("other"),"### Other","","Separate."].join("\n");
  const mainDoc=`- ${marker("main")} [Full account](${shard}#entry-detail) [unrelated](../${shard}#entry-detail)`;
  const forward=await catalogEntry({catalog:"partial",anchor:"entry-main",revision:rev},mock(mainDoc));
  assert(forward.catalogLinks.length===1&&forward.catalogLinks[0]===shard+"#entry-detail","exact same-directory detail link surfaced");
  const shardCalls=[];
  const selected=await catalogEntry({catalog:shard,anchor:"entry-detail",revision:rev},mock(detailDoc,shardCalls));
  assert(selected.path==="results/"+shard&&selected.catalogLinks[0]==="partial-results.md#entry-main"&&selected.text.includes("Proof")&&!selected.text.includes("Separate"),"pinned detail excerpt and canonical backlink");
  assert(shardCalls.length===1&&shardCalls[0][2]===rev,"no extra head scan for detail continuation");
  const discovered=await catalogEntry({catalog:shard,slug:"exact",revision:rev},mock(detailDoc));
  assert(discovered.entries.length===1&&discovered.entries[0].anchor==="entry-detail","explicit shard slug discovery");
  const page=await catalogEntry({catalog:shard,anchor:"entry-detail",revision:rev,offset:8,limit:10},mock(detailDoc));
  assert(page.text===Array.from(selected.text).slice(8,18).join(""),"detail paging");
  for(const name of ["../"+shard,"results/"+shard,"catalog-details-20261204-.md","catalog-details-20261204-a.md/other"]){
    let rejected=false;try{await catalogEntry({catalog:name,anchor:"entry-detail",revision:rev},mock(detailDoc));}catch{rejected=true;}
    assert(rejected,"reject noncanonical detail selector");
  }
  return "Catalog excerpt, legacy anchor, cross-catalog discovery, detail-shard navigation and snapshot recovery checks passed";
}

runTests(assert,catalogEntry).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
