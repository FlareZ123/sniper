// Optional pure, read-only exact-suffix compaction planner. No repository writes. See docs/portfolio-and-results.md.
function compactSynthesis({root, catalogs, edits}) {
  if(typeof root!=="string"||!catalogs||!Array.isArray(edits))throw Error("Expected root text, catalog texts, edits");
  const names=["candidate-solutions.md","partial-results.md","complete-solutions.md","extended-synthesis.md","current-findings-detail.md"];
  const lines=root.split("\n"), changed=[], skipped=[], seen=new Set();
  const bytes=s=>{let b=0;for(const c of s){const n=c.codePointAt(0);b+=n<128?1:n<2048?2:n<65536?3:4}return b};
  for(const e of edits) {
    const {oldLine,catalog,anchor,summary}=e;
    if(typeof oldLine!=="string"||!oldLine.startsWith("- ")||oldLine.includes("\n")||seen.has(oldLine)||!names.includes(catalog)||!/^entry-[A-Za-z0-9_-]+$/.test(anchor)||typeof summary!=="string"||!summary.trim()||/[\r\n]/.test(summary))throw Error("Invalid or duplicate compaction edit");
    seen.add(oldLine);
    const indexes=lines.flatMap((l,i)=>l===oldLine?[i]:[]);
    if(indexes.length!==1){skipped.push({anchor,reason:"root line changed or ambiguous"});continue}
    const text=catalogs[catalog];
    if(typeof text!=="string")throw Error("Missing pinned catalog "+catalog);
    const marker=`<a name="${anchor}"></a>`;
    const p=text.indexOf(marker);
    if(p<0||text.indexOf(marker,p+marker.length)>=0){skipped.push({anchor,reason:"anchor absent or ambiguous"});continue}
    const next=text.indexOf('<a name="',p+marker.length);
    const body=text.slice(p+marker.length,next<0?undefined:next);
    let cut=-1,tail="";
    for(let i=450;i<oldLine.length-600;i++) {
      if(oldLine[i]!==" "||!/[.!?]/.test(oldLine[i-1])||!(/^\s+(?:\[|\*\*)/.test(oldLine.slice(i,i+10))))continue;
      const t=oldLine.slice(i+1);
      if(body.includes(t)){cut=i;tail=t;break}
    }
    if(cut<0||/<a\s+(?:name|id)=/.test(tail)){skipped.push({anchor,reason:"no exact long suffix wholly within unique anchor"});continue}
    const lead=oldLine.slice(0,cut);
    if(!/\]\(\.\.\/problems\/[^)]+\)/.test(lead)){skipped.push({anchor,reason:"no retained direct problem link"});continue}
    // An explicit root review pin remains visible in the root as well as in the catalog.
    const pins=[...new Set(tail.match(/\b[0-9a-f]{40}\b/g)||[])].filter(x=>!lead.includes(x)&&!summary.includes(x));
    const replacement=lead+" "+summary.trim()+(pins.length?" Exact pins: "+pins.map(x=>"`"+x+"`").join(", ")+".":"")+" [Full companion evidence]("+catalog+"#"+anchor+").";
    if(bytes(replacement)>=bytes(oldLine)){skipped.push({anchor,reason:"no byte saving"});continue}
    lines[indexes[0]]=replacement;
    changed.push({anchor,catalog,removedBytes:bytes(tail),savedBytes:bytes(oldLine)-bytes(replacement)});
  }
  return {content:lines.join("\n"),changed,skipped,bytesSaved:changed.reduce((a,x)=>a+x.savedBytes,0)};
}

function testCompactSynthesis(){
  const lead="- **Example; partial:** [Proof](../problems/example/proof.md). "+ "A".repeat(450)+".";
  const pin="1234567890abcdef1234567890abcdef12345678";
  const tail="[Companion](../problems/example/companion.md): "+ "B".repeat(700)+" "+pin+".";
  const oldLine=lead+" "+tail;
  const anchor="entry-example", catalog="partial-results.md", marker='<a name="entry-example"></a>';
  const edits=[{oldLine,catalog,anchor,summary:"Companion theorem, review pending."}];
  const root="# Mathematical Research Results\n\n**17 internally verified complete original-problem solutions**\n"+oldLine+"\nUnrelated.\n";
  const r=compactSynthesis({root,catalogs:{[catalog]:marker+"\n"+tail+"\n"},edits});
  if(r.changed.length!==1||!r.content.includes(pin)||!r.content.includes(catalog+"#"+anchor)||!r.content.endsWith("Unrelated.\n")||!r.content.includes("**17 internally"))throw Error("positive regression failed");
  for(const bad of [marker+"\n"+tail.replace("BBB","XXB"),marker+"\n"+marker+"\n"+tail,marker+"\n"+'<a name="entry-other"></a>'+"\n"+tail]){
    const s=compactSynthesis({root,catalogs:{[catalog]:bad},edits});
    if(s.changed.length||s.content!==root)throw Error("unsafe source accepted");
  }
  if(compactSynthesis({root:root.replace(oldLine,oldLine+" New finding."),catalogs:{[catalog]:marker+"\n"+tail},edits}).changed.length)throw Error("stale root accepted");
  return "PASS: exact suffix, stable anchor, retained explicit pin, unrelated bytes, changed/ambiguous catalog and stale-root rejection";
}

if(typeof module!=="undefined"){module.exports={compactSynthesis,testCompactSynthesis};if(require.main===module)console.log(testCompactSynthesis());}
