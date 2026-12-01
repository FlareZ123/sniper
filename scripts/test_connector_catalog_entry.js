const {catalogEntry}=require('./connector_catalog_entry.js');
const assert=(condition,label)=>{if(!condition)throw Error(label);};

async function runTests(assert, catalogEntry){
  const rev="a".repeat(40),sha="b".repeat(40);
  const marker=x=>`<a name="entry-${x}"></a>`;
  const mock=(content, calls=[])=>({
    mcp__GitHub__fetch_commit:async a=>{calls.push(["commit",a.commit_sha]);return {result:{commit:{sha:rev}}};},
    mcp__GitHub__fetch_file:async a=>{calls.push(["file",a.path,a.ref]);return {result:{content,encoding:"utf-8",sha}};}
  });
  const doc=["# Catalog",`- ${marker("one")} first 😀 [moved](complete-solutions.md#entry-one)`, "  continuation","",`- ${marker("two")} second`,"", "### Before",marker("three"),"", "body","#### Subheading","- detail","",marker("four"),"### After","","after body","", "### Unanchored", "other"].join("\n");
  let calls=[];
  const one=await catalogEntry({catalog:"candidate",anchor:"entry-one"},mock(doc,calls));
  assert(one.range.startLine===2&&one.range.endLine===3,"bullet boundary");
  assert(one.catalogLinks[0]==="complete-solutions.md#entry-one","redirect link");
  assert(calls.length===2&&calls[1][2]===rev,"immutable read");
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
  return "11 regression checks passed";
}

runTests(assert,catalogEntry).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
