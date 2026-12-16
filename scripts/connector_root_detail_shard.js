// Optional pure root-owned detail-shard planner. No repository writes or mathematical review.
function planRootDetailShard({root,edits,shardName,maxShardBytes=131072}={}){
  // Literal inequalities (e.g. b<a and ...) are not HTML anchor markup.
  const anchorMarkup=/<a(?:\s+[\w:.-]+)*(?:\s+[\w:.-]+\s*=|\s*\/?>)/i;
  const require=(ok,msg)=>{if(!ok)throw Error(msg)};
  const bytes=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4;}return n};
  const owners=new Map([["## Current cross-problem findings","current-cross-problem-findings"],["## What has been achieved","what-has-been-achieved"],["## Important continuing research fronts","important-continuing-research-fronts"]]);
  const linkRE=/\[[^\]\r\n]+\]\(([^()\r\n]+)\)/g, pinRE=/[0-9a-f]{40}/g, titleRE=/^- \*\*[^*\r\n]+\*\*(?:[.:])?/;
  require(typeof root==="string"&&Array.isArray(edits)&&edits.length>0&&/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(shardName??"")&&Number.isSafeInteger(maxShardBytes)&&maxShardBytes>0&&maxShardBytes<=131072,"Invalid root, edit list or bounded shard name");
  require(!/\r(?!\n)/.test(root)&&!(root.includes("\r\n")&&/(?<!\r)\n/.test(root)),"Mixed or unsupported line endings");
  require(!root.includes(shardName),"Shard already referenced");
  const nl=root.includes("\r\n")?"\r\n":"\n",lines=root.split(nl),out=lines.slice(),metadata=[];let owner=null,fence=null,comment=false;
  for(const line of lines){
    const wasComment=comment;
    const fm=/^ {0,3}(`{3,}|~{3,})/.exec(line);
    if(fence){metadata.push(null);if(fm&&fm[1][0]===fence[0]&&fm[1].length>=fence.length&&!line.slice(fm[0].length).trim())fence=null;continue;}
    for(const m of line.matchAll(/<!--|-->/g)){if(m[0]==="<!--")comment=true;else comment=false;}
    if(wasComment||comment||line.includes("<!--")||line.includes("-->")){metadata.push(null);continue;}
    if(fm){fence=fm[1];metadata.push(null);continue;}
    if(line.startsWith("## "))owner=owners.get(line)||null;
    metadata.push(owner);
  }
  const leadingAnchor=/^- (<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>) /;
  const allRootAnchors=[...root.matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)].map(m=>m[1]);
  const changed=[],skipped=[],seenLines=new Set(),seenAnchors=new Set(),sections=[];
  for(const e of edits){
    const {oldLine,summary,detailAnchor}=e??{};
    require(typeof oldLine==="string"&&!/[\r\n]/.test(oldLine)&&oldLine.startsWith("- ")&&typeof summary==="string"&&summary.trim()&&!anchorMarkup.test(summary)&&!/[\r\n]|catalog-details-|\]\(|[0-9a-f]{40}/.test(summary)&&/^entry-root-[A-Za-z0-9_-]+$/.test(detailAnchor??""),"Invalid literal root edit; summary must be single-line prose without links or pins");
    require(!seenLines.has(oldLine)&&!seenAnchors.has(detailAnchor),"Duplicate literal record or detail anchor");
    seenLines.add(oldLine);seenAnchors.add(detailAnchor);
    require(!root.includes(detailAnchor),"Detail anchor already present in root");
    const hits=lines.flatMap((l,i)=>l===oldLine?[i]:[]);
    if(hits.length!==1||!metadata[hits[0]]){skipped.push({detailAnchor,reason:"stale, ambiguous, fenced, or outside supported sections"});continue;}
    const i=hits[0],section=metadata[i],leading=oldLine.match(leadingAnchor);
    const originalBody=leading?"- "+oldLine.slice(leading[0].length):oldLine;
    const title=originalBody.match(titleRE)?.[0];
    if(!title||anchorMarkup.test(originalBody)||/catalog-details-|current-findings-detail\.md#|<!--|-->/.test(originalBody)||
       (leading&&allRootAnchors.filter(a=>a===leading[2]).length!==1)){skipped.push({detailAnchor,reason:"unsupported title, duplicate/embedded anchor, comment or existing detail account"});continue;}
    const owner=leading?leading[2]:section;
    const canonicalTitle=leading?"- "+leading[1]+" "+title.slice(2):title;
    const matches=[...oldLine.matchAll(linkRE)],pins=[...oldLine.matchAll(pinRE)];
    if(matches.length!==(oldLine.match(/\]\(/g)||[]).length||matches.some(m=>/\s/.test(m[1]))){skipped.push({detailAnchor,reason:"complex inline link"});continue;}
    const local=matches.filter(m=>m[1].startsWith("../problems/")),proof=local.find(m=>/\/(?:im-results|results)\//.test(m[1]));
    if(local.length<1||!proof){skipped.push({detailAnchor,reason:"no direct problem-local result"});continue;}
    const slug=local[0][1].split("/")[2],keep=new Set([...local.slice(0,2),proof]);
    for(const m of matches){
      if(!m[1].startsWith("../problems/"+slug+"/")||/proof|review|priority|source|audit|certificate|\.lean(?:#|$)|dossier|original|ledger|independent|critic|accept|counterexample|manuscript|verified|verification|formal|\/README\.md(?:#|$)|\/resources\//i.test(m[0]))keep.add(m);
    }
    for(const p of pins){const prev=matches.filter(m=>m.index<=p.index).at(-1),next=matches.find(m=>m.index>p.index);if(prev)keep.add(prev);if(next)keep.add(next);}
    const literals=new Set([...keep].map(m=>m[0]));
    const tokens=matches.filter(m=>literals.has(m[0])).map(m=>({index:m.index,text:m[0]}));
    for(const p of pins)if(!matches.some(m=>m.index<=p.index&&p.index<m.index+m[0].length))tokens.push({index:p.index,text:"`"+p[0]+"`"});
    tokens.sort((a,b)=>a.index-b.index);
    const detailLink="[Full mathematical account and evidence]("+shardName+"#"+detailAnchor+").";
    const next=canonicalTitle+" "+summary.trim()+" Selected direct evidence and exact pins (full original associations in linked account): "+tokens.map(t=>t.text).join("; ")+". "+detailLink;
    const nextPins=[...next.matchAll(pinRE)].map(m=>m[0]),oldPins=pins.map(m=>m[0]);
    require(nextPins.length===oldPins.length&&nextPins.every((x,j)=>x===oldPins[j]),"Exact pin occurrence/order invariant failed: "+detailAnchor);
    require([...literals].every(x=>next.includes(x)),"Protected direct evidence missing: "+detailAnchor);
    const saved=bytes(oldLine)-bytes(next);
    if(saved<=0){skipped.push({detailAnchor,reason:"no byte saving"});continue;}
    const body=originalBody.replace(/(\[[^\]\r\n]+\]\()#([^()\r\n]+)\)/g,"$1README.md#$2)");
    const detail='<a name="'+detailAnchor+'"></a>\n\n### '+title.slice(2).replaceAll("**","").trim()+"\n\n[Return to owning results section](README.md#"+owner+").\n\n"+body+"\n\n";
    require(!body.includes("#"+detailAnchor),"Unsupported inter-section reference");
    sections.push(detail);out[i]=next;changed.push({line:i+1,detailAnchor,section,owner,oldLine,newLine:next,savedBytes:saved,protectedLinks:literals.size,pins:pins.length});
  }
  require(changed.length>0,"No eligible saving records");
  const shard="# Detailed current mathematical accounts\n\nThese full accounts continue the linked root synthesis, not additional results or counts. Update linked summaries and accounts together when evidence changes. Exact original records and proof/review pin associations are retained; only same-file fragment links are qualified to their original file.\n\n"+sections.join("");
  require(bytes(shard)<=maxShardBytes,"Detail shard exceeds byte budget");
  const content=out.join(nl);
  require(bytes(root)-bytes(content)===changed.reduce((n,x)=>n+x.savedBytes,0),"Unexpected root byte change");
  return {files:{"results/README.md":content,["results/"+shardName]:shard},changed,skipped,bytesSaved:bytes(root)-bytes(content),shardBytes:bytes(shard)};
}

function testRootDetailShard(){
 const p="1234567890abcdef1234567890abcdef12345678",q="abcdef1234567890abcdef1234567890abcdef12";
 const old="- **Example (candidate):** [Dossier](../problems/example/README.md), [Proof](../problems/example/im-results/proof.md) `"+p+"`: "+"α".repeat(900)+". [Secondary](../problems/example/sims/secondary.py); [Review](../problems/example/im-results/review.md) `"+q+"`. [Other](../problems/other/im-results/companion.md). [Record](#entry-old).";
 const root="# Mathematical Research Results\r\n\r\n**17 internally verified complete original-problem solutions**\r\n\r\n## Current cross-problem findings\r\n\r\n"+old+"\r\n\r\nUnrelated.\r\n";
 const e={oldLine:old,summary:"For b<a and s units, candidate theorem; independent review pending.",detailAnchor:"entry-root-example"};
 const shardName="catalog-details-20261204-test.md", opts={root,edits:[e],shardName};
 const r=planRootDetailShard(opts),next=r.files["results/README.md"],detail=r.files["results/"+shardName];
 const checks={count:r.changed.length===1,savings:r.bytesSaved>1000,header:next.includes("**17 internally"),end:next.endsWith("\r\n\r\nUnrelated.\r\n"),crlf:!/(?<!\r)\n/.test(next),p:next.includes(p),q:next.includes(q),review:next.includes("[Review]"),cross:next.includes("[Other]"),fragment:next.includes("[Record](#entry-old)"),detail:detail.includes(old.replace("[Record](#entry-old)","[Record](README.md#entry-old)")),back:detail.includes("README.md#current-cross-problem-findings")};
 if(Object.values(checks).some(x=>!x))throw Error("Positive regression failed: "+JSON.stringify(checks));
 for(const bad of [
 {...opts,root:root.replace(old,old+" changed")},{...opts,root:root.replace(old,"```md\r\n"+old+"\r\n```")},{...opts,root:root.replace(old,"<!--\r\n"+old+"\r\n-->")},{...opts,root:root+old+"\r\n"},{...opts,root:root.replace("## Current cross-problem findings","## Other")},{...opts,edits:[e,e]},{...opts,maxShardBytes:100},{...opts,edits:[{...e,summary:"[New](new.md)"}]},{...opts,root:root.replace(old,old+" <a name=\"entry-x\"></a>"),edits:[{...e,oldLine:old+" <a name=\"entry-x\"></a>"}]},{...opts,root:root.replace(old,old+" [Existing](catalog-details-20261203-x.md#entry-root-x)"),edits:[{...e,oldLine:old+" [Existing](catalog-details-20261203-x.md#entry-root-x)"}]}
 ]){let rejected=false;try{planRootDetailShard(bad)}catch(e){rejected=true}if(!rejected)throw Error("Unsafe fixture accepted");}
 for(const attr of ["id","name"]){
   const marker='<a '+attr+'="entry-stable"></a>', anchored="- "+marker+" "+old.slice(2);
   const ar=root.replace(old,anchored), ae={...e,oldLine:anchored};
   const arun=planRootDetailShard({...opts,root:ar,edits:[ae]});
   const nr=arun.files["results/README.md"],dr=arun.files["results/"+shardName];
   if(!nr.includes("- "+marker+" **Example")||nr.split(marker).length!==2||dr.includes(marker)||!dr.includes("README.md#entry-stable")||!dr.includes(old.replace("[Record](#entry-old)","[Record](README.md#entry-old)")))throw Error("Leading anchor preservation failed");
   let rejected=false;try{planRootDetailShard({...opts,root:ar+'\n<a name="entry-stable"></a>\n',edits:[ae]});}catch(e){rejected=true}
   if(!rejected)throw Error("Duplicate leading anchor accepted");
 }
 
  // Fail closed on real markup while the positive fixture exercises literal b<a.
  for(const markup of ['<A ID = "entry-embedded"></A>','<a hidden href="x">','<a>','<a name=']){
    let rejected=false;try{planRootDetailShard({...opts,edits:[{...e,summary:"Candidate "+markup}]})}catch(e){rejected=/Invalid (?:literal|reviewed)/.test(String(e))}
    if(!rejected)throw Error("HTML anchor markup in summary accepted: "+markup);
  }
  
  return "PASS: literal mathematical inequalities and real-anchor refusal; exact title, count, scope, complete relocated record, protected links, pin order, CRLF, stable leading name/id anchors and duplicate/embedded/fenced/comment/stale/size refusal";
}

if(typeof module!=="undefined"){module.exports={planRootDetailShard,testRootDetailShard};if(require.main===module)console.log(testRootDetailShard());}

// Optional first-time manual atomic compaction of an isolated heading-owned record.
// This does not broaden the guarded CI workflow's accepted legacy bullet scope.
function planHeadingOwnedRootDetailShard({root,edits,shardName,maxShardBytes=131072,allowLaterRecords=false}={}){
  const require=(ok,msg)=>{if(!ok)throw Error(msg)};
  // Distinguish HTML anchor markup from mathematical comparisons such as b<a and s units.
  // Reject actual opening tags and attribute-assignment prefixes (including incomplete tags).
  const anchorMarkup=/<a(?:\s+[\w:.-]+)*(?:\s+[\w:.-]+\s*=|\s*\/?>)/i;
  const bytes=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4;}return n};
  const linkRE=/\[[^\]\r\n]+\]\(([^()\s]+)\)/g,pinRE=/[0-9a-f]{40}/gi;
  const eq=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
  require(typeof allowLaterRecords==="boolean"&&typeof root==="string"&&Array.isArray(edits)&&edits.length>0&&edits.length<=16&&/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(shardName??"")&&Number.isSafeInteger(maxShardBytes)&&maxShardBytes>0&&maxShardBytes<=131072,"Invalid root, edit list or bounded shard name");
  require(!/\r(?!\n)/.test(root)&&!(root.includes("\r\n")&&/(?<!\r)\n/.test(root)),"Mixed or unsupported line endings");
  require(!root.includes(shardName),"Shard already referenced");
  const nl=root.includes("\r\n")?"\r\n":"\n",lines=root.split(nl),out=lines.slice(),shown=[];
  let fence=null,comment=false;
  for(const line of lines){
    const fm=/^ {0,3}(`{3,}|~{3,})/.exec(line);
    if(fence){shown.push(false);if(fm&&fm[1][0]===fence[0]&&fm[1].length>=fence.length&&!line.slice(fm[0].length).trim())fence=null;continue}
    const was=comment;
    for(const t of line.matchAll(/<!--|-->/g))comment=t[0]==="<!--";
    if(was||comment||line.includes("<!--")||line.includes("-->")){shown.push(false);continue}
    if(fm){fence=fm[1];shown.push(false);continue}
    shown.push(true);
  }
  const changed=[],skipped=[],sections=[],seenLines=new Set(),seenAnchors=new Set();
  for(const edit of edits){
    const {heading,oldLine,summary,ownerAnchor,detailAnchor}=edit??{};
    const hm=typeof heading==="string"&&/^(#{2,6}) ([^*#\[\]<>`\r\n]+)$/.exec(heading);
    require(hm&&hm[2].trim()===hm[2]&&typeof oldLine==="string"&&oldLine.trim()===oldLine&&oldLine.length>0&&!/[\r\n]/.test(oldLine)&&typeof summary==="string"&&summary.trim()&&!anchorMarkup.test(summary)&&!/[\r\n]|catalog-details-|\]\(|[0-9a-f]{40}/i.test(summary)&&/^entry-root-owner-[A-Za-z0-9_-]+$/.test(ownerAnchor??"")&&/^entry-root-(?!owner-)[A-Za-z0-9_-]+$/.test(detailAnchor??""),"Invalid exact heading, single-line record, summary or anchors");
    require(!seenLines.has(oldLine)&&!seenAnchors.has(ownerAnchor)&&!seenAnchors.has(detailAnchor)&&!root.includes(ownerAnchor)&&!root.includes(detailAnchor),"Duplicate or existing line/anchor");
    seenLines.add(oldLine);seenAnchors.add(ownerAnchor);seenAnchors.add(detailAnchor);
    const skip=reason=>skipped.push({ownerAnchor,detailAnchor,reason});
    const hits=lines.flatMap((l,i)=>l===oldLine?[i]:[]),hs=lines.flatMap((l,i)=>l===heading&&shown[i]?[i]:[]);
    if(hits.length!==1||hs.length!==1||!shown[hits[0]]){skip("stale, hidden or ambiguous heading/record");continue}
    const i=hits[0];let prev=i-1;while(prev>=0&&lines[prev]==="")prev--;
    const separated=prev!==i-1&&(i+1===lines.length||lines[i+1]==="");
    // Opt in only for a later isolated record in a run of ordinary one-line
    // sibling blocks. Never infer ownership across a heading, multiline block,
    // table, raw HTML block, fenced/commented passage or reference definition.
    const simpleSibling=line=>{
      if(!line||line.trim()!==line)return false;
      const body=line.replace(/^- /,"").replace(/^<a (?:name|id)="entry-[A-Za-z0-9._-]+"><\/a> /,"");
      return !!body&&!/^(?:#|>|[|<]|[-*+](?: |$)|\d+[.)](?: |$)|\[[^\]]+\]:|\$\$|\\\[|(?:=+|-+)$|(?:[*_-] *){3,}$)/.test(body);
    };
    let later=false;
    if(allowLaterRecords&&separated&&prev>hs[0]&&simpleSibling(oldLine)){
      later=true;
      for(let j=hs[0]+1;j<i;j++){
        if(!shown[j]||(lines[j]!==""&&(lines[j-1]!==""||!simpleSibling(lines[j])))){
          later=false;break;
        }
      }
    }
    if(!separated||(prev!==hs[0]&&!later)){skip("record is not an isolated eligible body line of exact heading");continue}
    if(anchorMarkup.test(oldLine)||/catalog-details-|current-findings-detail\.md#|<!--|-->/.test(oldLine)||/^(?:#|>| {1,3}|[-*+]$|\d+[.)] )/.test(oldLine)){skip("unsupported existing owner/detail, comment or block layout");continue}
    const links=[...oldLine.matchAll(linkRE)],pins=[...oldLine.matchAll(pinRE)];
    if(links.length!==(oldLine.match(/\]\(/g)||[]).length||links.some(m=>m[1].startsWith("#"))){skip("complex or context-sensitive link");continue}
    if(!links.some(m=>m[1].startsWith("../problems/")&&/\/(?:im-results|results)\//.test(m[1]))){skip("no direct problem-local result");continue}
    const tokens=[],attached=new Set(),gap=/^[ \t]*(?:[,;:][ \t]*)?(?:\([ \t]*)?(?:(?:exact|pinned|reviewed|author|proof|at|blob|commit)[ \t]+)*`?$/i;
    for(const l of links){
      const end=l.index+l[0].length,p=pins.find(x=>x.index>=end&&gap.test(oldLine.slice(end,x.index)));
      let stop=end;
      if(p){stop=p.index+p[0].length;if(oldLine[stop]==="`")stop++;if(oldLine[stop]===")"&&oldLine.slice(end,p.index).includes("("))stop++;attached.add(p.index)}
      tokens.push({index:l.index,text:oldLine.slice(l.index,stop)});
    }
    for(const p of pins)if(!attached.has(p.index)&&!links.some(l=>p.index>=l.index&&p.index<l.index+l[0].length))tokens.push({index:p.index,text:"Other original hash: `"+p[0]+"`"});
    tokens.sort((a,b)=>a.index-b.index);
    const bullet=oldLine.startsWith("- ")?"- ":"";
    if(/^[*+] /.test(oldLine)){skip("only dash bullets and ordinary paragraphs supported");continue}
    const lead=oldLine.slice(bullet.length).match(/^\*\*[^*\r\n]+\*\*(?:[.:])?/)?.[0]??"**"+hm[2]+":**";
    const next=bullet+'<a name="'+ownerAnchor+'"></a> '+lead+" "+summary.trim()+" Direct evidence and exact pins (full original associations in linked account): "+tokens.map(t=>t.text).join("; ")+". [Full mathematical account and evidence]("+shardName+"#"+detailAnchor+").";
    require(eq([...next.matchAll(pinRE)].map(m=>m[0]),pins.map(m=>m[0]))&&eq([...next.matchAll(linkRE)].slice(0,-1).map(m=>m[0]),links.map(m=>m[0])),"Evidence link/hash sequence invariant failed: "+ownerAnchor);
    const saved=bytes(oldLine)-bytes(next);if(saved<=0){skip("no byte saving");continue}
    sections.push('<a name="'+detailAnchor+'"></a>\n\n### '+hm[2]+'\n\n[Return to owning root record](README.md#'+ownerAnchor+').\n\n'+oldLine+'\n\n');
    out[i]=next;changed.push({line:i+1,heading,ownerAnchor,detailAnchor,oldLine,newLine:next,savedBytes:saved,links:links.length,pins:pins.length});
  }
  require(changed.length>0,"No eligible saving records");
  const shard="# Detailed current mathematical accounts\n\nThese full accounts continue the linked root synthesis, not additional results or counts. Update linked summaries and accounts together when evidence changes. Exact original records and proof/review pin associations are retained.\n\n"+sections.join("");
  require(bytes(shard)<=maxShardBytes,"Detail shard exceeds byte budget");
  const content=out.join(nl),saved=bytes(root)-bytes(content);
  require(saved===changed.reduce((n,x)=>n+x.savedBytes,0),"Unexpected root byte change");
  return {files:{"results/README.md":content,["results/"+shardName]:shard},changed,skipped,bytesSaved:saved,shardBytes:bytes(shard)};
}

function testHeadingOwnedRootDetailShard(){
  const p="1234567890abcdef1234567890abcdef12345678",q="abcdef1234567890abcdef1234567890abcdef12";
  const heading="## Example — complete candidate",old="[Proof](../problems/example/im-results/proof.md) (exact blob `"+p+"`): "+"α".repeat(900)+". [Review](../problems/example/im-results/review.md) `"+q+"`. Other object "+p+". [Source](https://example.org/paper).";
  const root="# Mathematical Research Results\r\n\r\n**17 internally verified complete original-problem solutions**\r\n\r\n"+heading+"\r\n\r\n"+old+"\r\n\r\n### Other\r\n\r\nUnrelated.\r\n";
  const e={heading,oldLine:old,summary:"Complete candidate; review pending.",ownerAnchor:"entry-root-owner-example",detailAnchor:"entry-root-example"};
  const shardName="catalog-details-20261206-test.md",opts={root,edits:[e],shardName};
  const r=planHeadingOwnedRootDetailShard(opts),next=r.files["results/README.md"],detail=r.files["results/"+shardName];
  if(r.changed.length!==1||r.changed[0].links!==3||r.changed[0].pins!==3||r.bytesSaved<1000||!next.includes(heading+"\r\n\r\n<a name=\"entry-root-owner-example\"></a> **Example — complete candidate:**")||!next.includes("(exact blob `"+p+"`)")||!next.includes("Other original hash: `"+p+"`")||!next.includes("**17 internally")||!next.endsWith("Unrelated.\r\n")||/(?<!\r)\n/.test(next)||!detail.includes(old)||!detail.includes("README.md#entry-root-owner-example"))throw Error("Positive heading-owned regression");
  // The literal comparisons that blocked a 33 KiB reconstruction account are prose, not anchors.
  const compared=old+" For b<a and s units, for b<a with bp≥2a(b−1), and for b=3<a exact full exchange.";
  const comparisonSummary="For b<a and s units, the exact classification remains a candidate.";
  const compare=planHeadingOwnedRootDetailShard({...opts,root:root.replace(old,()=>compared),edits:[{...e,oldLine:compared,summary:comparisonSummary}]});
  if(!compare.files["results/README.md"].includes(comparisonSummary)||!compare.files["results/"+shardName].includes(compared))throw Error("Mathematical inequality mistaken for HTML");
  for(const anchor of ['<a name="entry-root-owner-old"></a>','<A ID = "entry-root-owner-old"></A>','<a hidden href="x">','<a>','<a name=']){
    let rejected=false;try{const anchored=old+" "+anchor;planHeadingOwnedRootDetailShard({...opts,root:root.replace(old,()=>anchored),edits:[{...e,oldLine:anchored}]})}catch(e){rejected=true}
    if(!rejected)throw Error("HTML anchor markup accepted: "+anchor);
    rejected=false;try{planHeadingOwnedRootDetailShard({...opts,edits:[{...e,summary:"Candidate "+anchor}]})}catch(e){rejected=true}
    if(!rejected)throw Error("HTML anchor in editorial summary accepted: "+anchor);
  }
  const bullet="- **Original title:** "+old;
  const b=planHeadingOwnedRootDetailShard({...opts,root:root.replace(old,bullet),edits:[{...e,oldLine:bullet}]});
  if(!b.files["results/README.md"].includes('- <a name="entry-root-owner-example"></a> **Original title:**')||!b.files["results/"+shardName].includes(bullet))throw Error("Bullet title not preserved");
  // Later records are opt-in. The first sibling and every other record remain exact.
  const earlier="Earlier ordinary evidence paragraph.";
  const laterRoot=root.replace(old,()=>earlier+"\r\n\r\n"+old);
  const laterOpts={...opts,root:laterRoot,allowLaterRecords:true};
  const later=planHeadingOwnedRootDetailShard(laterOpts);
  if(later.changed.length!==1||!later.files["results/README.md"].includes(earlier+"\r\n\r\n<a name=\"entry-root-owner-example\"></a>")||!later.files["results/"+shardName].includes(old)||later.files["results/"+shardName].includes(earlier))throw Error("Later sibling not relocated losslessly");
  const sibling2=old.replace("Proof","Proof two").replace("Review","Review two");
  const multiple=planHeadingOwnedRootDetailShard({...laterOpts,root:laterRoot.replace(old,()=>old+"\r\n\r\n"+sibling2),edits:[e,{...e,oldLine:sibling2,ownerAnchor:"entry-root-owner-sibling2",detailAnchor:"entry-root-sibling2"}]});
  if(multiple.changed.length!==2||!multiple.files["results/"+shardName].includes(sibling2)||!multiple.files["results/README.md"].includes(earlier))throw Error("Multiple sibling relocation");
  const priorAnchor='<a name="entry-root-owner-earlier"></a> **Existing owner:** '+earlier;
  if(planHeadingOwnedRootDetailShard({...laterOpts,root:laterRoot.replace(earlier,()=>priorAnchor)}).changed.length!==1)throw Error("Previously anchored sibling refused");
  const badSiblings=["### Subheading","First line\r\ncontinuation","| table |","<div>","[ref]: https://example.org","    indented","1. numbered","---","* * *","$$","<!-- hidden -->","~~~\r\nexample\r\n~~~"];
  for(const block of badSiblings){
    let rejected=false;try{planHeadingOwnedRootDetailShard({...laterOpts,root:laterRoot.replace(earlier,()=>block)})}catch(e){rejected=true}
    if(!rejected)throw Error("Unsafe intervening block accepted: "+block);
  }
  let invalidOption=false;try{planHeadingOwnedRootDetailShard({...laterOpts,allowLaterRecords:"true"})}catch(e){invalidOption=true}
  if(!invalidOption)throw Error("Nonboolean opt-in accepted");
  const refused=[
    {...opts,root:root.replace(old,old+" changed")},
    {...opts,root:root.replace(old,"```md\r\n"+old+"\r\n```")},
    {...opts,root:root.replace(old,"<!--\r\n"+old+"\r\n-->")},
    {...opts,root:root+"\r\n"+heading+"\r\n"},
    {...opts,root:root.replace(old,old+"\r\ncontinuation")},
    {...opts,root:root.replace(old,"Earlier paragraph.\r\n\r\n"+old)},
    {...opts,root:root.replace(old,old+" [Local](#fragment)"),edits:[{...e,oldLine:old+" [Local](#fragment)"}]},
    {...opts,root:root.replace(old,old+" [Complex](https://example.org/a(b))"),edits:[{...e,oldLine:old+" [Complex](https://example.org/a(b))"}]},
    {...opts,root:root.replace(old,'<a name="entry-root-owner-old"></a> '+old),edits:[{...e,oldLine:'<a name="entry-root-owner-old"></a> '+old}]},
    {...opts,root:root.replace(old,old+" [Detail](catalog-details-20261205-old.md#entry-root-old)"),edits:[{...e,oldLine:old+" [Detail](catalog-details-20261205-old.md#entry-root-old)"}]},
    {...opts,root:root+"\r\n"+old+"\r\n"},
    {...opts,maxShardBytes:100},
    {...opts,edits:[e,e]},
    {...opts,edits:[{...e,summary:"[New](new.md)"}]},
    {...opts,edits:[{...e,summary:"a".repeat(10000)}]}
  ];
  for(let i=0;i<refused.length;i++){let failed=false;try{planHeadingOwnedRootDetailShard(refused[i])}catch(e){failed=true}if(!failed)throw Error("Unsafe fixture accepted: "+i)}
  return "PASS: exact visible heading/isolated record, CRLF and Unicode, paragraph/dash-bullet title, complete source record, reciprocal anchors, literal ordered links/hash occurrences, adjacent pin syntax, count and unrelated text, literal mathematical inequalities and real-anchor refusal; 15 original refusal cases; opt-in later siblings, multiple siblings, existing sibling owner and 13 new refusal cases";
}

if(typeof module!=="undefined"){module.exports.planHeadingOwnedRootDetailShard=planHeadingOwnedRootDetailShard;module.exports.testHeadingOwnedRootDetailShard=testHeadingOwnedRootDetailShard;if(require.main===module)console.log(testHeadingOwnedRootDetailShard());}
