// Optional literal repair of root-owned detail accounts with nonterminal links. No writes or mathematical verdicts.
function planRootCompanionTail({root,details,edits,maxShardBytes=131072}={}){
  // Literal inequalities (e.g. b<a and ...) are not HTML anchor markup.
  const anchorMarkup=/<a(?:\s+[\w:.-]+)*(?:\s+[\w:.-]+\s*=|\s*\/?>)/i;
  const sections={"## What has been achieved":"what-has-been-achieved","## Current cross-problem findings":"current-cross-problem-findings","## Important continuing research fronts":"important-continuing-research-fronts"};
  const marker="**Current companion frontier.**";
  const detailMarker="**Detailed current companion findings and evidence.**";
  const priorMarker="**Supporting account for the original result and earlier companions.**";
  const size=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4;}return n;};
  const hash=/\b[0-9a-f]{40}\b/gi,link=/\[[^\]\r\n]+\]\(([^()\r\n]+)\)/g,anchor=/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g;
  const refs=s=>[...s.matchAll(link)],pins=s=>[...s.matchAll(hash)].map(m=>m[0]),anchors=s=>[...s.matchAll(anchor)].map(m=>m[1]);
  const equal=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
  function require(ok,why){if(!ok)throw Error(why);}
  function parse(f){
    require(f&&typeof f.content==="string"&&/^[0-9a-f]{40}$/.test(f.sha)&&!f.content.includes("\0")&&!/\r(?!\n)/.test(f.content)&&!(f.content.includes("\r\n")&&/(?<!\r)\n/.test(f.content)),"Expected pinned ordinary text with uniform line endings");
    const nl=f.content.includes("\r\n")?"\r\n":"\n";
    return {sha:f.sha,original:f.content,nl,lines:f.content.split(nl)};
  }
  function visible(lines){
    let fence=null,comment=false;
    return lines.map(l=>{
      const m=l.match(/^ {0,3}(`{3,}|~{3,})/);
      if(fence){if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!l.slice(m[0].length).trim())fence=null;return false;}
      if(!comment&&m){fence=m[1];return false;}
      const hidden=comment||/<!--|-->/.test(l);
      for(const token of l.matchAll(/<!--|-->/g))comment=token[0]==="<!--";
      return !hidden;
    });
  }
  // Retain every original simple inline link and exact hash, including repeats.
  // An adjacent pin retains its original literal punctuation and qualifiers;
  // an unattached hash is labelled, not assigned to a neighbouring link.
  function evidence(tail){
    const ls=refs(tail),hs=[...tail.matchAll(hash)],attached=new Set(),tokens=[];
    require(ls.length===(tail.match(/\]\(/g)||[]).length,"Complex Markdown link; use manual reconciliation");
    const gap=/^[ \t]*(?:[,;:][ \t]*)?(?:\([ \t]*)?(?:(?:exact|pinned|reviewed|author|proof|at|blob|commit)[ \t]+)*`?$/i;
    for(const l of ls){
      const end=l.index+l[0].length,p=hs.find(x=>x.index>=end&&gap.test(tail.slice(end,x.index)));
      let stop=end;
      if(p){stop=p.index+p[0].length;if(tail[stop]==="`")stop++;if(tail[stop]===")"&&tail.slice(end,p.index).includes("("))stop++;attached.add(p.index);}
      tokens.push({index:l.index,text:tail.slice(l.index,stop)});
    }
    for(const p of hs)if(!attached.has(p.index)&&!ls.some(l=>p.index>=l.index&&p.index<l.index+l[0].length))
      tokens.push({index:p.index,text:"Other original hash: `"+p[0]+"`"});
    tokens.sort((a,b)=>a.index-b.index);
    const result=tokens.map(t=>t.text).join("; ");
    require(equal(refs(result).map(x=>x[0]),ls.map(x=>x[0]))&&equal(pins(result),pins(tail)),"Tail link/hash preservation failed");
    return result;
  }
  require(Array.isArray(edits)&&edits.length>0&&details&&Number.isSafeInteger(maxShardBytes)&&maxShardBytes>0&&maxShardBytes<=131072,"Invalid inputs");
  const r=parse(root),orig=r.lines.slice(),rv=visible(orig),work=new Map(),used=new Set(),changed=[],guards={"results/README.md":r.sha};
  // Count each reference once rather than scanning the full large root for each edit.
  const ownership=new Map();
  for(const l of orig)for(const m of refs(l))if(m[1].startsWith("catalog-details-"))ownership.set(m[1],(ownership.get(m[1])??0)+1);
  for(const {oldLine,summary} of edits){
    require(typeof oldLine==="string"&&oldLine.startsWith("- **")&&!anchorMarkup.test(oldLine)&&!/[\r\n]|<!--|-->/.test(oldLine)&&typeof summary==="string"&&summary.trim()&&!anchorMarkup.test(summary)&&!/[\r\n]|<!--|-->|\]\(|\b[0-9a-f]{40}\b/i.test(summary),"Invalid literal record or editorial summary");
    const hits=orig.flatMap((l,i)=>l===oldLine?[i]:[]);
    require(hits.length===1&&rv[hits[0]]&&r.lines[hits[0]]===oldLine,"Stale, ambiguous, or hidden root record");
    const i=hits[0],title=oldLine.match(/^- \*\*[^*\r\n]+\*\*(?:[.:])?\s*/)?.[0];
    require(title,"Expected an unanchored bold-title root bullet");
    let heading=null;
    for(let j=0;j<i;j++)if(rv[j]&&/^ {0,3}#{1,2} /.test(orig[j]))heading=orig[j];
    const section=sections[heading];
    require(section&&orig.filter((l,j)=>rv[j]&&l===heading).length===1,"Unsupported or ambiguous owning section");
    const ls=refs(oldLine),ds=ls.filter(m=>m[1].startsWith("catalog-details-"));
    require(ls.length===(oldLine.match(/\]\(/g)||[]).length&&ls.some(m=>m[1].startsWith("../problems/"))&&ds.length===1,"Expected simple links and one existing detail account");
    const dref=ds[0],match=dref[1].match(/^(catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#(entry-root-[A-Za-z0-9_-]+)$/);
    require(match&&oldLine.slice(dref.index+dref[0].length,dref.index+dref[0].length+2)===". ","Expected a nonterminal root-owned detail link followed by a sentence");
    const [,name,detailAnchor]=match,prefix=oldLine.slice(0,dref.index).trimEnd(),tail=oldLine.slice(dref.index+dref[0].length+2);
    require(tail.trim()===tail&&tail.length>=601&&prefix.endsWith(".")&&!tail.includes("catalog-details-")&&!tail.includes(marker)&&!prefix.includes(marker),"Expected an unintegrated, substantial literal companion tail");
    require(!used.has(dref[1])&&ownership.get(dref[1])===1,"Overlapping or multiple owners");
    used.add(dref[1]);
    if(!work.has(name)){
      const d=parse(details[name]);
      require(size(d.original)<=maxShardBytes,"Existing detail shard exceeds bound");
      work.set(name,d);guards["results/"+name]=d.sha;
    }
    const d=work.get(name),dv=visible(d.lines),indexes=d.lines.flatMap((l,j)=>anchors(l).includes(detailAnchor)?[j]:[]);
    require(indexes.length===1&&dv[indexes[0]]&&anchors(d.lines.join(d.nl)).filter(a=>a===detailAnchor).length===1&&new RegExp('^<a (?:name|id)="'+detailAnchor+'"></a>$').test(d.lines[indexes[0]].trim()),"Missing or ambiguous visible standalone detail anchor");
    const di=indexes[0];
    let end=d.lines.findIndex((l,j)=>j>di&&dv[j]&&anchors(l).length);
    if(end<0)end=d.lines.length;
    const body=d.lines.slice(di+1,end),backlink="README.md#"+section;
    const backs=body.flatMap((l,j)=>refs(l).some(m=>m[1]===backlink)?[j]:[]);
    require(backs.length===1&&dv[di+1+backs[0]]&&refs(body[backs[0]]).length===1&&body.slice(0,backs[0]).every(l=>!l.trim()||/^#{1,6} /.test(l)),"Missing unique leading reciprocal root backlink");
    require(!body.some(l=>[marker,detailMarker,priorMarker,"**Current consolidated root account.**","**Current consolidated account.**","**Earlier detailed evidence.**"].some(m=>l.startsWith(m))),"Account already consolidated; reconcile existing account explicitly rather than stacking");
    const ev=evidence(tail);
    require(ev.length>0,"Tail has no literal evidence");
    const replacement=prefix+" "+marker+" "+summary.trim()+" Direct evidence and exact pins (full original associations in linked account): "+ev+". "+dref[0]+".";
    require(equal(ls.filter(m=>m!==dref).map(m=>m[0]),refs(replacement).filter(m=>m[1]!==dref[1]).map(m=>m[0]))&&equal(pins(oldLine),pins(replacement))&&size(replacement)<size(oldLine),"Non-saving or evidence-changing replacement");
    // Root and shard share a directory. Only fragment-only targets need
    // relocating; every other original tail character remains verbatim.
    const relocated=tail.replace(/(\[[^\]\r\n]+\]\()#([^()\r\n]+)\)/g,(_,p,f)=>p+"README.md#"+f+")");
    require(!body.join(d.nl).includes(relocated),"Exact tail already present; reconcile manually");
    d.lines.splice(di+2+backs[0],0,"",marker,"",summary.trim(),"",detailMarker,"",relocated,"",priorMarker+" The current companion frontier above governs where a result, bound or review status has changed; earlier derivations and exact evidence remain available below.","");
    require(size(d.lines.join(d.nl))<=maxShardBytes,"Refreshed shard exceeds byte budget");
    r.lines[i]=replacement;
    changed.push({title:title.trim(),detail:"results/"+name+"#"+detailAnchor,savedBytes:size(oldLine)-size(replacement),tailBytes:size(tail),links:refs(tail).length,pins:pins(tail).length});
  }
  const files={"results/README.md":r.lines.join(r.nl)};
  for(const [name,d] of work){
    const content=d.lines.join(d.nl);
    require(equal(anchors(d.original),anchors(content)),"Detail anchors changed");
    files["results/"+name]=content;
  }
  require(equal(anchors(r.original),anchors(files["results/README.md"])),"Root anchors changed");
  return {files,guards,changed,savedBytes:changed.reduce((n,x)=>n+x.savedBytes,0)};
}

function testRootCompanionTail(){
  const pin="1234567890abcdef1234567890abcdef12345678",other="abcdef1234567890abcdef1234567890abcdef12";
  const name="catalog-details-20261206-fixture.md",a="entry-root-example",ref="[Full account]("+name+"#"+a+")";
  const title="- **Example (partial):** ",prefix=title+"[Principal proof](../problems/example/proof.md) "+pin+".";
  const tail="[Companion](../problems/example/im-results/companion.md) (exact `"+other+"`): "+"α".repeat(900)+". For b<a and s units, [Same](#related). [Companion](../problems/example/im-results/companion.md). Other hash `"+pin+"`.";
  const line=prefix+" "+ref+". "+tail,doc="# Results\n\n**607 internally verified complete original-problem solutions**\n\n## Current cross-problem findings\n\n"+line+"\n\n- Unrelated.\n";
  const section='<a name="'+a+'"></a>\n\n### Example\n\n[Return](README.md#current-cross-problem-findings).\n\nPrior detailed evidence.\n';
  const f=(content,c="1")=>({content,sha:c.repeat(40)}),base={root:f(doc),details:{[name]:f(section,"2")},edits:[{oldLine:line,summary:"For b<a and s units, companion theorem; independent review pending."}]};
  const p=planRootCompanionTail(base),r=p.files["results/README.md"],d=p.files["results/"+name];
  if(p.savedBytes<1000||!r.includes(prefix)||!r.includes("607 internally")||!r.includes("[Same](#related)")||!r.includes("(exact `"+other+"`)")||!r.endsWith("- Unrelated.\n")||!r.includes(ref+".\n")||!d.includes(tail.replace("](#related)","](README.md#related)"))||!d.endsWith("Prior detailed evidence.\n")||p.changed[0].pins!==2||p.guards["results/"+name]!=="2".repeat(40))throw Error("Positive fixture failed");
  const bad=[
    {...base,root:f(doc.replace(tail,tail+" new"))},
    {...base,root:f(doc+line+"\n")},
    {...base,root:f(doc.replace(line,"```\n"+line+"\n```"))},
    {...base,root:f(doc.replace(line,"<!--\n"+line+"\n-->"))},
    {...base,root:f(doc.replace("## Current cross-problem findings","## Other"))},
    {...base,root:f(doc+"- Duplicate "+ref+".\n")},
    {...base,details:{[name]:f(section.replace("#current-cross-problem-findings","#other"),"2")}},
    {...base,details:{[name]:f(section+'<a name="'+a+'"></a>\n',"2")}},
    {...base,details:{[name]:f(section.replace("Prior detailed evidence.","**Current companion frontier.**"),"2")}},
    {...base,details:{[name]:f(section.replace("Prior detailed evidence.","**Current consolidated account.**"),"2")}},
    {...base,maxShardBytes:400},
    {...base,edits:[{oldLine:line,summary:"[Bad](link)"}]},
    {...base,edits:[{oldLine:line,summary:"Bad ".repeat(1000)}]},
    {...base,edits:[base.edits[0],base.edits[0]]}
  ];
  for(let i=0;i<bad.length;i++){let refused=false;try{planRootCompanionTail(bad[i]);}catch(e){refused=true;}if(!refused)throw Error("Unsafe fixture accepted: "+i);}
  // Exercise CRLF and two independent edits into one shard.
  const secondLine=line.replaceAll("Example","Second").replaceAll("example","second").replaceAll(a,"entry-root-second");
  const secondSection=section.replaceAll("Example","Second").replaceAll(a,"entry-root-second");
  const multi=planRootCompanionTail({root:f(doc.replace(line+"\n",line+"\n"+secondLine+"\n").replaceAll("\n","\r\n")),details:{[name]:f(section+secondSection,"2")},edits:[base.edits[0],{oldLine:secondLine,summary:"Second companion; review pending."}]});
  if(multi.changed.length!==2||/(?<!\r)\n/.test(multi.files["results/README.md"])||!multi.files["results/"+name].includes("entry-root-second"))throw Error("Shared shard / CRLF fixture failed");
  
  // Fail closed on real markup while the positive fixture exercises literal b<a.
  for(const markup of ['<A ID = "entry-embedded"></A>','<a hidden href="x">','<a>','<a name=']){
    let rejected=false;try{planRootCompanionTail({...base,edits:[{...base.edits[0],summary:"Candidate "+markup}]})}catch(e){rejected=/Invalid (?:literal|reviewed)/.test(String(e))}
    if(!rejected)throw Error("HTML anchor markup in summary accepted: "+markup);
  }
  const anchoredLine=line.replace("For b<a and s units,",'<A ID = "entry-embedded"></A>');
  let refusedAnchor=false;try{planRootCompanionTail({...base,root:f(doc.replace(line,()=>anchoredLine)),edits:[{...base.edits[0],oldLine:anchoredLine}]})}catch(e){refusedAnchor=String(e).includes("Invalid literal record")}
  if(!refusedAnchor)throw Error("HTML anchor markup in source record accepted");
  return "PASS: literal mathematical inequalities and real-anchor refusal; exact tail relocation, root link/hash order, adjacent pins, relative fragments, prior body, count, 14 rejection fixtures, CRLF and shared shard";
}

if(typeof module!=="undefined"){module.exports={planRootCompanionTail,testRootCompanionTail};if(require.main===module)console.log(testRootCompanionTail());}
