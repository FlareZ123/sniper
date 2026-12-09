// Optional pure, read-only exact-suffix compaction planner. No repository writes. See docs/portfolio-and-results.md.
function compactSynthesis({root, catalogs, edits}) {
  if(typeof root!=="string"||!catalogs||!Array.isArray(edits))throw Error("Expected root text, catalog texts, edits");
  const names=["candidate-solutions.md","partial-results.md","complete-solutions.md","extended-synthesis.md","current-findings-detail.md"];
  const bytes=s=>{let b=0;for(const c of s){const n=c.codePointAt(0);b+=n<128?1:n<2048?2:n<65536?3:4}return b};
  const newline=s=>{if(/\r(?!\n)/.test(s)||(/\r\n/.test(s)&&/(?<!\r)\n/.test(s)))throw Error("Mixed or unsupported line endings");return s.includes("\r\n")?"\r\n":"\n";};
  const linkRE=/\[[^\]\r\n]+\]\(([^()\s]+)\)/g;
  const pinRE=/\b[0-9a-f]{40}\b/gi;
  const anchorRE=/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g;
  const equal=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
  function visible(lines){
    let fence=null,comment=false;
    return lines.map(l=>{
      const m=l.match(/^ {0,3}(`{3,}|~{3,})/);
      if(fence){if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!l.slice(m[0].length).trim())fence=null;return false;}
      const before=comment;
      for(const token of l.matchAll(/<!--|-->/g))comment=token[0]==="<!--";
      if(before||comment||l.includes("<!--")||l.includes("-->"))return false;
      if(m){fence=m[1];return false;}return true;
    });
  }
  const lines=root.split(newline(root)),shown=visible(lines),changed=[],skipped=[],seen=new Set(),parsed=new Map();
  function record(catalog,anchor){
    if(!parsed.has(catalog)){
      const text=catalogs[catalog];
      if(typeof text!=="string")throw Error("Missing pinned catalog "+catalog);
      const ls=text.split(newline(text)),v=visible(ls),markers=[];
      for(let i=0;i<ls.length;i++)for(const a of ls[i].matchAll(anchorRE))markers.push({anchor:a[1],line:i,start:a.index,end:a.index+a[0].length,visible:v[i]});
      parsed.set(catalog,{ls,v,markers});
    }
    const {ls,v,markers}=parsed.get(catalog),hits=markers.filter(a=>a.anchor===anchor);
    if(hits.length!==1||!hits[0].visible)return null;
    const a=hits[0],next=markers.find(m=>m.visible&&(m.line>a.line||m.line===a.line&&m.start>a.start));
    return ls.slice(a.line,(next?.line??ls.length-1)+1).map((l,i)=>{
      const n=a.line+i;if(!v[n])return "";
      return l.slice(n===a.line?a.end:0,n===next?.line?next.start:undefined);
    });
  }
  function evidence(tail){
    const links=[...tail.matchAll(linkRE)],pins=[...tail.matchAll(pinRE)];
    if(links.length!==(tail.match(/\]\(/g)||[]).length||links.some(m=>m[1].startsWith("#")))return null;
    const tokens=[],attached=new Set();
    // Preserve the literal adjacent link/hash substring, including its label,
    // punctuation and code-span delimiters. Nonadjacent hashes are explicitly
    // labeled so an inventory separator cannot invent a link/pin association.
    const gap=/^[ \t]*(?:[,;:][ \t]*)?(?:\([ \t]*)?(?:(?:exact|pinned|reviewed|author|proof|at|blob|commit)[ \t]+)*`?$/i;
    for(const l of links){
      const end=l.index+l[0].length;
      const p=pins.find(x=>x.index>=end&&gap.test(tail.slice(end,x.index)));
      let stop=end;
      if(p){stop=p.index+p[0].length;if(tail[stop]==="`")stop++;if(tail[stop]===")"&&tail.slice(end,p.index).includes("("))stop++;attached.add(p.index);}
      tokens.push({index:l.index,text:tail.slice(l.index,stop)});
    }
    for(const p of pins)if(!attached.has(p.index)&&!links.some(l=>p.index>=l.index&&p.index<l.index+l[0].length))
      tokens.push({index:p.index,text:"Other original hash: `"+p[0]+"`"});
    tokens.sort((a,b)=>a.index-b.index);
    const text=tokens.map(t=>t.text).join("; ");
    if(!equal([...text.matchAll(linkRE)].map(m=>m[0]),links.map(m=>m[0]))||!equal([...text.matchAll(pinRE)].map(m=>m[0]),pins.map(m=>m[0])))return null;
    return {text,links:links.length,pins:pins.length};
  }
  for(const e of edits){
    const {oldLine,catalog,anchor,summary}=e;
    if(typeof oldLine!=="string"||!oldLine.startsWith("- ")||/[\r\n]/.test(oldLine)||seen.has(oldLine)||!names.includes(catalog)||!/^entry-[A-Za-z0-9._-]+$/.test(anchor)||typeof summary!=="string"||!summary.trim()||/[\r\n]|<a\s|\]\(|[0-9a-f]{40}/i.test(summary))throw Error("Invalid or duplicate compaction edit");
    seen.add(oldLine);
    const indexes=lines.flatMap((l,i)=>l===oldLine?[i]:[]);
    if(indexes.length!==1||!shown[indexes[0]]){skipped.push({anchor,reason:"root line changed, ambiguous or hidden"});continue}
    const body=record(catalog,anchor);
    if(!body){skipped.push({anchor,reason:"anchor absent, hidden or ambiguous"});continue}
    let cut=-1,tail="";
    for(let i=450;i<oldLine.length-600;i++){
      if(oldLine[i]!==" "||!/[.!?]/.test(oldLine[i-1])||!/^ (?:\[|\*\*)/.test(oldLine.slice(i)))continue;
      const t=oldLine.slice(i+1);
      const hits=body.reduce((n,l)=>{let p=l.indexOf(t);while(p>=0){n++;p=l.indexOf(t,p+1)}return n;},0);
      if(hits===1){cut=i;tail=t;break;}
    }
    if(cut<0||/<a\s+(?:name|id)=|<!--|-->/.test(tail)){skipped.push({anchor,reason:"no exact long suffix wholly within unique visible anchor"});continue}
    const lead=oldLine.slice(0,cut);
    if(!/\]\(\.\.\/problems\/[^)]+\)/.test(lead)){skipped.push({anchor,reason:"no retained direct problem link"});continue}
    const ev=evidence(tail);
    if(!ev){skipped.push({anchor,reason:"complex links or unverifiable pin/link preservation"});continue;}
    const target=catalog+"#"+anchor;
    const replacement=lead+" "+summary.trim()+(ev.text?" Direct evidence and exact hashes (full original associations in linked catalog): "+ev.text+".":"")+" [Full companion evidence]("+target+").";
    if(!equal([...replacement.matchAll(pinRE)].map(m=>m[0]),[...oldLine.matchAll(pinRE)].map(m=>m[0]))||
       !equal([...replacement.matchAll(linkRE)].slice(0,-1).map(m=>m[0]),[...oldLine.matchAll(linkRE)].map(m=>m[0]))) {
      skipped.push({anchor,reason:"whole-line link/hash preservation failed"});continue;
    }
    if(bytes(replacement)>=bytes(oldLine)){skipped.push({anchor,reason:"no byte saving"});continue}
    lines[indexes[0]]=replacement;
    changed.push({anchor,catalog,oldLine,newLine:replacement,removedBytes:bytes(tail),savedBytes:bytes(oldLine)-bytes(replacement),preservedTailLinks:ev.links,preservedTailPins:ev.pins});
  }
  return {content:lines.join(newline(root)),changed,skipped,bytesSaved:changed.reduce((a,x)=>a+x.savedBytes,0)};
}

function testCompactSynthesis(){
  const lead="- **Example; partial:** [Proof](../problems/example/proof.md). "+"A".repeat(450)+".";
  const pin="1234567890abcdef1234567890abcdef12345678", other="abcdef1234567890abcdef1234567890abcdef12";
  const tail="[Companion](../problems/example/companion.md) (exact blob `"+pin+"`): "+"B".repeat(700)+". [Review](../problems/example/review.md) `"+pin+"`. Another historical object "+other+".";
  const oldLine=lead+" "+tail,anchor="entry-example",catalog="partial-results.md",marker='<a name="entry-example"></a>';
  const edits=[{oldLine,catalog,anchor,summary:"Companion theorem, review pending."}];
  const root="# Mathematical Research Results\r\n\r\n**17 internally verified complete original-problem solutions**\r\n"+oldLine+"\r\nUnrelated.\r\n";
  const r=compactSynthesis({root,catalogs:{[catalog]:marker+"\n"+tail+"\n"},edits});
  if(r.changed.length!==1||r.changed[0].preservedTailPins!==3||!r.content.includes("[Companion](../problems/example/companion.md) (exact blob `"+pin+"`)")||!r.content.includes("[Review](../problems/example/review.md) `"+pin+"`")||!r.content.includes("Other original hash: `"+other+"`")||!r.content.includes(catalog+"#"+anchor)||!r.content.endsWith("Unrelated.\r\n")||!r.content.includes("**17 internally")||/(?<!\r)\n/.test(r.content))throw Error("positive regression failed");
  const idMarker='<a id="entry-example"></a>';
  if(compactSynthesis({root,catalogs:{[catalog]:idMarker+"\n"+tail},edits}).changed.length!==1)throw Error("id anchor unsupported");
  for(const bad of [marker+"\n"+tail.replace("BBB","XXB"),marker+"\n"+idMarker+"\n"+tail,marker+"\n"+'<a id="entry-other"></a>'+"\n"+tail,marker+"\n```md\n"+tail+"\n```",marker+"\n<!--\n"+tail+"\n-->",marker+"\n"+tail+"\n"+tail]){
    const s=compactSynthesis({root,catalogs:{[catalog]:bad},edits});
    if(s.changed.length||s.content!==root)throw Error("unsafe source accepted");
  }
  const fragment=tail.replace("companion.md)","companion.md#x)").replace("../problems/example/companion.md#x","#x");
  if(compactSynthesis({root:root.replace(tail,fragment),catalogs:{[catalog]:marker+"\n"+fragment},edits:[{...edits[0],oldLine:lead+" "+fragment}]}).changed.length)throw Error("context-sensitive fragment forwarded");
  if(compactSynthesis({root:root.replace(oldLine,oldLine+" New finding."),catalogs:{[catalog]:marker+"\n"+tail},edits}).changed.length)throw Error("stale root accepted");
  if(compactSynthesis({root:root.replace(oldLine,"```md\r\n"+oldLine+"\r\n```"),catalogs:{[catalog]:marker+"\n"+tail},edits}).changed.length)throw Error("hidden root accepted");
  return "PASS: exact visible suffix and anchor scope (name/id), every direct link and repeated hash, literal adjacent pins, nonadjacent hash labeling, CRLF, unrelated bytes and stale/hidden/ambiguous/context-sensitive-source rejection";
}


// Optional read-only locator for existing exact shared tails. It uses the
// publication planner as its final eligibility check, not as a writer.
function discoverSharedSynthesisTails({root,catalogs,offset=0,limit=20}={}){
  const names=["candidate-solutions.md","partial-results.md","complete-solutions.md","extended-synthesis.md","current-findings-detail.md"];
  if(typeof root!=="string"||!catalogs||typeof catalogs!=="object"||!Number.isSafeInteger(offset)||offset<0||
     !Number.isSafeInteger(limit)||limit<1||limit>50)throw Error("Supply pinned root/catalog texts, offset >= 0 and limit 1..50");
  const supplied=names.filter(name=>typeof catalogs[name]==="string");
  if(!supplied.length)throw Error("Supply at least one pinned catalog");
  const lines=root.split(/\r\n|\n|\r/),positions=new Map(),pending=[];
  for(let i=0;i<lines.length;i++){
    const l=lines[i];
    positions.set(l,positions.has(l)?null:i+1);
  }
  for(const [oldLine,line] of positions){
    if(line===null||!oldLine.startsWith("- ")||oldLine.length<=1050)continue;
    const refs=new Map(),prefilter=new Map();
    for(const m of oldLine.matchAll(/\]\(([^()#\s]+\.md)#(entry-[A-Za-z0-9._-]+)\)/g)){
      const [,catalog,anchor]=m;
      if(!supplied.includes(catalog))continue;
      // Cheap conservative prefilter; the planner checks exact anchor scope,
      // visibility, suffix uniqueness, link and pin invariants.
      if(!prefilter.has(catalog))prefilter.set(catalog,catalogs[catalog].includes(oldLine.slice(-600)));
      if(!prefilter.get(catalog))continue;
      refs.set(catalog+"#"+anchor,{oldLine,catalog,anchor,summary:"Editorial summary required."});
    }
    if(refs.size)pending.push({line,refs:[...refs.values()]});
  }
  const best=new Map();
  // One choice per literal root line per round; a wrong first anchor must
  // not prevent testing a later matching linked anchor.
  while(pending.some(p=>p.refs.length)){
    const edits=pending.filter(p=>p.refs.length).map(p=>p.refs.shift());
    const plan=compactSynthesis({root,catalogs,edits});
    for(const c of plan.changed){
      const line=positions.get(c.oldLine),prior=best.get(line);
      const candidate={line,catalog:c.catalog,anchor:c.anchor,duplicatedTailBytes:c.removedBytes,
        estimatedSavedBytesWithPlaceholder:c.savedBytes,preservedTailLinks:c.preservedTailLinks,
        preservedTailPins:c.preservedTailPins,preview:Array.from(c.oldLine).slice(0,200).join("")};
      if(!prior||candidate.estimatedSavedBytesWithPlaceholder>prior.estimatedSavedBytesWithPlaceholder)
        best.set(line,candidate);
    }
  }
  const rows=[...best.values()].sort((a,b)=>b.estimatedSavedBytesWithPlaceholder-a.estimatedSavedBytesWithPlaceholder||a.line-b.line);
  return {total:rows.length,offset,limit,nextOffset:offset+limit<rows.length?offset+limit:null,
    rows:rows.slice(offset,offset+limit),scope:"Already linked explicit catalog anchors only; exact planner-eligible suffixes. Placeholder savings are estimates, not an editorial proposal or permission to write."};
}

function testDiscoverSharedSynthesisTails(){
  const cat="partial-results.md",anchor="entry-example",wrong="entry-wrong";
  const tail="[Companion](../problems/example/companion.md): "+"B".repeat(900)+". [Review](../problems/example/review.md) "+ "1234567890abcdef1234567890abcdef12345678"+".";
  const lead="- **Example; partial:** [Proof](../problems/example/proof.md). [Wrong]("+cat+"#"+wrong+"). [Right]("+cat+"#"+anchor+"). "+"A".repeat(500)+".";
  const old=lead+" "+tail;
  const marker='<a name="'+anchor+'"></a>',other='<a name="'+wrong+'"></a>';
  const catalogs={[cat]:other+"\nUnrelated.\n"+marker+"\n"+tail+"\n"};
  const root="# Results\n\n"+old+"\n";
  const r=discoverSharedSynthesisTails({root,catalogs});
  if(r.total!==1||r.rows[0].line!==3||r.rows[0].anchor!==anchor||r.rows[0].preservedTailPins!==1||r.rows[0].duplicatedTailBytes<900||r.nextOffset!==null)throw Error("Live candidate fixture failed");
  const doubled=root+old.replace("Example; partial","Example two; partial")+"\n";
  const p1=discoverSharedSynthesisTails({root:doubled,catalogs,limit:1}),p2=discoverSharedSynthesisTails({root:doubled,catalogs,offset:1,limit:1});
  if(p1.total!==2||p1.nextOffset!==1||p2.nextOffset!==null||p1.rows[0].line===p2.rows[0].line)throw Error("Pagination failed");
  if(discoverSharedSynthesisTails({root,catalogs,offset:1,limit:1}).rows.length)throw Error("Empty page failed");
  const bads=[
    [ "duplicate anchor",marker+"\n"+tail+"\n"+marker ],
    [ "duplicate suffix",marker+"\n"+tail+"\n"+tail ],
    [ "unlinked scope",marker+"\n"+'<a name="entry-unlinked"></a>'+"\n"+tail ],
    [ "fenced tail",marker+"\n"+'~~~md\n'+tail+"\n~~~" ],
    [ "commented tail",marker+"\n<!--\n"+tail+"\n-->" ]
  ];
  for(const [label,body] of bads)if(discoverSharedSynthesisTails({root,catalogs:{[cat]:body}}).total)throw Error("Unsafe discovery accepted: "+label);
  if(discoverSharedSynthesisTails({root:root+old+"\n",catalogs}).total)throw Error("Duplicate root accepted");
  if(discoverSharedSynthesisTails({root:"# R\n~~~\n"+old+"\n~~~",catalogs}).total)throw Error("Hidden root accepted");
  return "PASS: exact planner eligibility, later linked anchor, duplicate/hidden/wrong-scope rejection, bounded pagination";
}

if(typeof module!=="undefined"){module.exports={compactSynthesis,testCompactSynthesis,discoverSharedSynthesisTails,testDiscoverSharedSynthesisTails};if(require.main===module){console.log(testCompactSynthesis());console.log(testDiscoverSharedSynthesisTails());}}
