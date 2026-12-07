// Optional pure planner for bounded catalog detail shards. No writes or mathematical review.
function planCatalogDetailShard({catalogs,edits,shardName,maxShardBytes=131072}){
  // Literal inequalities (e.g. b<a and ...) are not HTML anchor markup.
  const anchorMarkup=/<a(?:\s+[\w:.-]+)*(?:\s+[\w:.-]+\s*=|\s*\/?>)/i;
  const validCatalog=n=>n==="candidate-solutions.md"||n==="partial-results.md"||n==="current-findings-detail.md";
  const validAnchor=a=>typeof a==="string"&&/^entry-[A-Za-z0-9_-]+$/.test(a);
  const bytes=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4}return n};
  const anchors=s=>[...s.matchAll(/<a (?:name|id)="(entry-[^"]+)"><\/a>/g)].map(m=>m[1]);
  const links=s=>[...s.matchAll(/\[[^\]\n]+\]\([^()\n]+\)/g)].map(m=>m[0]);
  const pins=s=>[...s.matchAll(/\b[a-f0-9]{40}\b/g)].map(m=>m[0]);
  const tokens=s=>[...s.matchAll(/\[[^\]\n]+\]\([^()\n]+\)|`[a-f0-9]{40}`|\b[a-f0-9]{40}\b/g)].map(m=>m[0]);
  const eq=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
  // The target must be visible Markdown, not a quoted fenced-code example.
  function visible(lines){
    let fence=null;
    return lines.map(line=>{
      const marker=line.match(/^ {0,3}(`{3,}|~{3,})/);
      if(fence){if(marker&&marker[1][0]===fence[0]&&marker[1].length>=fence.length&&!line.slice(marker[0].length).trim())fence=null;return false;}
      if(marker){fence=marker[1];return false;}return true;
    });
  }
  if(!catalogs||!Array.isArray(edits)||!edits.length||typeof shardName!=="string"||
    !/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(shardName)||
    !Number.isSafeInteger(maxShardBytes)||maxShardBytes<1||maxShardBytes>131072)throw Error("Invalid catalogs, edits, or bounded shard filename/size");
  const work=new Map(), seen=new Set(), sections=[], changed=[];
  for(const e of edits){
    const {catalog,anchor,oldLine,summary}=e;
    if(!validCatalog(catalog)||!validAnchor(anchor)||typeof oldLine!=="string"||oldLine.length<=600||/[\r\n]/.test(oldLine)||
       typeof summary!=="string"||!summary.trim()||anchorMarkup.test(summary)||/[\r\n]|catalog-details-/.test(summary)||
       summary.includes("]("))throw Error("Invalid literal edit (summary is one line, without links or anchors)");
    const key=catalog+"#"+anchor;if(seen.has(key))throw Error("Duplicate catalog record: "+key);seen.add(key);
    if(!work.has(catalog)){
      const source=catalogs[catalog];if(typeof source!=="string"||/\r(?!\n)/.test(source)||(/\r\n/.test(source)&&/(?<!\r)\n/.test(source)))throw Error("Missing catalog or mixed line endings: "+catalog);
      const newline=source.includes("\r\n")?"\r\n":"\n";
      work.set(catalog,{source,newline,lines:source.split(newline)});
    }
    const w=work.get(catalog), orig=w.source.split(w.newline), marker='<a name="'+anchor+'"></a>';
    const positions=orig.flatMap((l,i)=>l===oldLine?[i]:[]);
    if(positions.length!==1||anchors(w.source).filter(a=>a===anchor).length!==1)throw Error("Stale or ambiguous record: "+key);
    const i=positions[0], visibleLines=visible(orig);
    if(!visibleLines[i])throw Error("Record lies inside a fenced example: "+key);
    if(w.lines[i]!==oldLine)throw Error("Overlapping edits: "+key);
    let prefix="", title=anchor.slice(6).replace(/-/g," ");
    if(oldLine.includes(marker)){
      if(anchors(oldLine).length!==1||!oldLine.startsWith("- "+marker+" "))throw Error("Unsupported inline anchor layout: "+key);
      const body=oldLine.slice(("- "+marker+" ").length);
      const heading=body.match(/^\*\*[^*\r\n]+\*\*(?:[.:])?\s*/);
      prefix="- "+marker+" "+(heading?.[0]??"");
      if(heading)title=heading[0].replace(/\*\*/g,"").trim();
    }else{
      let h=i-1;while(h>=0&&!orig[h].trim())h--;
      if(h<0||!visibleLines[h]||!/^#{1,6} /.test(orig[h]))throw Error("Record is not the first body line of its heading: "+key);
      let m=h-1;while(m>=0&&!orig[m].trim())m--;
      if(m<0||!visibleLines[m]||orig[m].trim()!==marker||anchors(oldLine).length)throw Error("Heading is not immediately owned by the requested unique anchor: "+key);
      title=orig[h].replace(/^#{1,6} /,"");
      prefix=oldLine.startsWith("- ")?"- ":"";
    }
    // Existing detail links must be consolidated explicitly, never nested in a new shard.
    if(oldLine.includes("catalog-details-")||/\]\(/g.test(summary))throw Error("Existing shard or unsupported summary: "+key);
    const oldLinks=links(oldLine), oldPins=pins(oldLine);
    if((oldLine.match(/\]\(/g)||[]).length!==oldLinks.length||
       !oldLinks.some(x=>x.includes("](../problems/")))throw Error("Unsupported or missing direct evidence links: "+key);
    const current=catalog==="current-findings-detail.md";
    // Current companion records have a standalone anchor: retain the entire body and bullet marker; rebase same-file fragment links for their new location.
    if(current&&oldLine.includes(marker))throw Error("Current companion forwarding requires a standalone heading anchor: "+key);
    const originalBody=current?oldLine:oldLine.replace(marker,"").replace(/^- /,"").trim();
    // A same-file fragment referred to the canonical catalog before the move.
    // Preserve the canonical link itself in the summary, but qualify its file in the shard.
    const body=originalBody.replace(/(\[[^\]\n]+\]\()#([^()\n]+)\)/g,(_,p,f)=>p+catalog+"#"+f+")");
    const detailAnchor="entry-overflow-"+(current?"companion-":catalog.startsWith("candidate")?"candidate-":"partial-")+anchor.slice(6);
    const tokenList=tokens(oldLine);
    const replacement=prefix+summary.trim()+" Evidence and exact pins (original order; full associations in linked account): "+tokenList.join("; ")+". [Full mathematical account and evidence]("+shardName+"#"+detailAnchor+").";
    if(!oldLinks.every(x=>links(replacement).includes(x))||!oldPins.every(x=>pins(replacement).includes(x))||
       !eq(anchors(oldLine),anchors(replacement))||bytes(replacement)>=bytes(oldLine))throw Error("Evidence/anchor preservation or positive savings failed: "+key);
    const section='<a name="'+detailAnchor+'"></a>\n### '+title+'\n\n['+(current?"Current companion record":"Canonical catalog record")+"]("+catalog+"#"+anchor+").\n\n"+body+"\n";
    sections.push(section);w.lines[i]=replacement;
    changed.push({catalog,anchor,detailAnchor,oldLine,replacement,savedBytes:bytes(oldLine)-bytes(replacement),evidenceLinks:oldLinks.length,pins:oldPins.length});
  }
  const shard="# Detailed current research records\n\nThese full mathematical accounts continue the linked catalog or current companion entries, not additional results or counts. Relative evidence targets remain unchanged; exact original text preserves proof/review pin associations. Update linked summaries and details together when evidence changes.\n\n"+sections.join("\n");
  if(bytes(shard)>maxShardBytes||new Set(anchors(shard)).size!==sections.length)throw Error("Shard exceeds byte budget or contains ambiguous anchors");
  const files={};
  for(const [catalog,w] of work){
    const result=w.lines.join(w.newline);
    if(!eq(anchors(w.source),anchors(result)))throw Error("Canonical anchor order changed: "+catalog);
    files["results/"+catalog]=result;
  }
  files["results/"+shardName]=shard;
  return {files,changed,shardBytes:bytes(shard),savedBytes:changed.reduce((n,x)=>n+x.savedBytes,0)};
}

function testPlanCatalogDetailShard(){
  const pin="1234567890abcdef1234567890abcdef12345678";
  const marker='<a name="entry-test"></a>',marker2='<a name="entry-second"></a>';
  const oldLine="[Proof](../problems/example/proof.md) blob `"+pin+"`: "+"α".repeat(900)+". [Review](../problems/example/review.md) ACCEPT.";
  const old2="- "+marker2+" **Second theorem.** [Proof](../problems/second/proof.md) "+"B".repeat(900)+"; priority pending.";
  const c=marker+"\r\n### Example theorem\r\n\r\n"+oldLine+"\r\n\r\n"+old2+"\r\nUnrelated text.\r\n";
  const opts={catalogs:{"candidate-solutions.md":c},edits:[{catalog:"candidate-solutions.md",anchor:"entry-test",oldLine,summary:"For b<a and s units, candidate theorem; ACCEPT, priority pending."},{catalog:"candidate-solutions.md",anchor:"entry-second",oldLine:old2,summary:"Partial result; priority pending."}],shardName:"catalog-details-20261204-test.md"};
  const r=planCatalogDetailShard(opts), out=r.files["results/candidate-solutions.md"],detail=r.files["results/"+opts.shardName];
  if(r.changed.length!==2||!out.includes(pin)||!out.includes("- "+marker2+" **Second theorem.**")||!out.endsWith("\r\nUnrelated text.\r\n")||!detail.includes(oldLine)||!detail.includes(old2.replace(marker2,"").replace(/^- /,"").trim())||r.savedBytes<1000||r.shardBytes<2700)throw Error("Positive regression failed");
  const currentName="current-findings-detail.md", currentAnchor="entry-current-example", currentMarker='<a name="entry-current-example"></a>';
  const currentLine="- **Current theorem.** "+oldLine;
  const currentText=currentMarker+"\n### Current theorem\n\n"+currentLine+"\n\n[Return to results synthesis](README.md).\n";
  const currentOpts={catalogs:{[currentName]:currentText},edits:[{catalog:currentName,anchor:currentAnchor,oldLine:currentLine,summary:"Current theorem; independent review pending."}],shardName:opts.shardName};
  const cur=planCatalogDetailShard(currentOpts);
  if(cur.changed[0].detailAnchor!=="entry-overflow-companion-current-example"||!cur.files["results/"+currentName].includes(currentMarker)||!cur.files["results/"+currentName].endsWith("[Return to results synthesis](README.md).\n")||!cur.files["results/"+opts.shardName].includes("\n"+currentLine+"\n")||!cur.files["results/"+opts.shardName].includes(currentName+"#"+currentAnchor)||!cur.files["results/"+currentName].includes(pin))throw Error("Current companion forwarding regression");
  // Same-file fragment links must continue to resolve to the original canonical file.
  const fragmentLine=oldLine+" [Related result](#entry-second)";
  const fragmentOpts={...opts,catalogs:{"candidate-solutions.md":c.replace(oldLine,fragmentLine)},edits:[{...opts.edits[0],oldLine:fragmentLine}]};
  const fragment=planCatalogDetailShard(fragmentOpts);
  if(!fragment.files["results/candidate-solutions.md"].includes("[Related result](#entry-second)")||!fragment.files["results/"+opts.shardName].includes("[Related result](candidate-solutions.md#entry-second)")||fragment.files["results/"+opts.shardName].includes("[Related result](#entry-second)"))throw Error("Same-file fragment relocation regression");
  const currentFragmentLine=currentLine+" [Related](#entry-other)";
  const currentFragment=planCatalogDetailShard({...currentOpts,catalogs:{[currentName]:currentText.replace(currentLine,currentFragmentLine)},edits:[{...currentOpts.edits[0],oldLine:currentFragmentLine}]});
  if(!currentFragment.files["results/"+opts.shardName].includes("[Related](current-findings-detail.md#entry-other)")||!currentFragment.files["results/"+currentName].includes("[Related](#entry-other)"))throw Error("Companion fragment relocation regression");
  const rejects=[
    {...opts,catalogs:{"candidate-solutions.md":c.replace(oldLine,oldLine+" concurrent")}},
    {...opts,catalogs:{"candidate-solutions.md":c+marker}},
    {...opts,catalogs:{"candidate-solutions.md":c+'<a id="entry-test"></a>'}},
    {...opts,catalogs:{"candidate-solutions.md":"```md\r\n"+c+"```\r\n"}},
    {...opts,catalogs:{"candidate-solutions.md":c.replace(old2,old2+'<a id="entry-extra"></a>')},edits:[{...opts.edits[1],oldLine:old2+'<a id="entry-extra"></a>'}]},
    {...opts,edits:[opts.edits[0],opts.edits[0]]},
    {...opts,edits:[{...opts.edits[0],summary:"X".repeat(3000)}]},
    {...opts,edits:[{...opts.edits[0],summary:"No [link](file.md)"}]},
    {...opts,maxShardBytes:100},
    {...currentOpts,catalogs:{[currentName]:"- "+currentMarker+" "+currentLine.slice(2)},edits:[{...currentOpts.edits[0],oldLine:"- "+currentMarker+" "+currentLine.slice(2)}]},
    {...opts,catalogs:{"candidate-solutions.md":c.replace("### Example theorem","### Example theorem\r\nUnrelated content.")}},
    {...opts,catalogs:{"candidate-solutions.md":c.replace(oldLine,oldLine+" [Existing](catalog-details-20261203-old.md#entry-old)")},edits:[{...opts.edits[0],oldLine:oldLine+" [Existing](catalog-details-20261203-old.md#entry-old)"}]},
    {...opts,catalogs:{"candidate-solutions.md":c.replace(oldLine,oldLine+" [Complex](https://example.org/a(b))")},edits:[{...opts.edits[0],oldLine:oldLine+" [Complex](https://example.org/a(b))"}]}
  ];
  for(const [i,bad] of rejects.entries()){let rejected=false;try{planCatalogDetailShard(bad)}catch(e){rejected=true}if(!rejected)throw Error("Unsafe plan accepted: "+i)}
  
  // Fail closed on real markup while the positive fixture exercises literal b<a.
  for(const markup of ['<A ID = "entry-embedded"></A>','<a hidden href="x">','<a>','<a name=']){
    let rejected=false;try{planCatalogDetailShard({...opts,edits:[{...opts.edits[0],summary:"Candidate "+markup}]})}catch(e){rejected=/Invalid (?:literal|reviewed)/.test(String(e))}
    if(!rejected)throw Error("HTML anchor markup in summary accepted: "+markup);
  }
  
  return "PASS: literal mathematical inequalities and real-anchor refusal; exact scoped lines, inline and heading anchors, current companion forwarding, same-file fragment relocation, UTF-8 bytes, CRLF, evidence links/pins, unrelated text, stale/ambiguous/overlapping/nested/complex/oversize/fenced/alternate-anchor rejection";
}

if(typeof module!=="undefined"){module.exports={planCatalogDetailShard,testPlanCatalogDetailShard};if(require.main===module)console.log(testPlanCatalogDetailShard());}
