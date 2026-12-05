// Optional pure root-owned detail-shard planner. No repository writes or mathematical review.
function planRootDetailShard({root,edits,shardName,maxShardBytes=131072}={}){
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
    require(typeof oldLine==="string"&&!/[\r\n]/.test(oldLine)&&oldLine.startsWith("- ")&&typeof summary==="string"&&summary.trim()&&!/[\r\n]|<a\s|catalog-details-|\]\(|[0-9a-f]{40}/.test(summary)&&/^entry-root-[A-Za-z0-9_-]+$/.test(detailAnchor??""),"Invalid literal root edit; summary must be single-line prose without links or pins");
    require(!seenLines.has(oldLine)&&!seenAnchors.has(detailAnchor),"Duplicate literal record or detail anchor");
    seenLines.add(oldLine);seenAnchors.add(detailAnchor);
    require(!root.includes(detailAnchor),"Detail anchor already present in root");
    const hits=lines.flatMap((l,i)=>l===oldLine?[i]:[]);
    if(hits.length!==1||!metadata[hits[0]]){skipped.push({detailAnchor,reason:"stale, ambiguous, fenced, or outside supported sections"});continue;}
    const i=hits[0],section=metadata[i],leading=oldLine.match(leadingAnchor);
    const originalBody=leading?"- "+oldLine.slice(leading[0].length):oldLine;
    const title=originalBody.match(titleRE)?.[0];
    if(!title||/<a\s+(?:name|id)=|catalog-details-|current-findings-detail\.md#|<!--|-->/.test(originalBody)||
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
 const e={oldLine:old,summary:"Candidate theorem; independent review pending.",detailAnchor:"entry-root-example"};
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
 return "PASS: exact title, count, scope, complete relocated record, protected links, pin order, CRLF, stable leading name/id anchors and duplicate/embedded/fenced/comment/stale/size refusal";
}

if(typeof module!=="undefined"){module.exports={planRootDetailShard,testRootDetailShard};if(require.main===module)console.log(testRootDetailShard());}
