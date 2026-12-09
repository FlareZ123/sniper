// Optional literal refresh of expanded root-owned detail accounts; no writes or mathematical verdicts.
function planRootExistingDetailRefresh({root,details,edits,maxShardBytes=131072,allowAnchoredOwners=false,allowAdjacentListItems=false}={}){
  // Literal inequalities (e.g. b<a and ...) are not HTML anchor markup.
  const anchorMarkup=/<a(?:\s+[\w:.-]+)*(?:\s+[\w:.-]+\s*=|\s*\/?>)/i;
 const sections={"## What has been achieved":"what-has-been-achieved","## Current cross-problem findings":"current-cross-problem-findings","## Important continuing research fronts":"important-continuing-research-fronts"};
 const bytes=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4}return n};
 const anchors=s=>[...s.matchAll(/<a (?:name|id)="(entry-[^"]+)"><\/a>/g)].map(m=>m[1]);
 const pins=s=>[...s.matchAll(/\b[0-9a-f]{40}\b/gi)].map(m=>m[0]);
 const links=s=>[...s.matchAll(/\[[^\]\r\n]+\]\(([^()\r\n]+)\)/g)].map(m=>({literal:m[0],target:m[1]}));
 const tokens=s=>[...s.matchAll(/\[[^\]\r\n]+\]\([^()\r\n]+\)|`[0-9a-f]{40}`|\b[0-9a-f]{40}\b/gi)].map(m=>m[0]);
 const eq=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
 function parse(f){if(!f||!/^[0-9a-f]{40}$/.test(f.sha)||typeof f.content!=="string"||/\r(?!\n)/.test(f.content)||(/\r\n/.test(f.content)&&/(?<!\r)\n/.test(f.content)))throw Error("Missing pinned ordinary text or mixed line endings");const nl=f.content.includes("\r\n")?"\r\n":"\n";return {sha:f.sha,original:f.content,nl,lines:f.content.split(nl)}}
 function visible(lines){let fence=null,comment=false;return lines.map(l=>{const m=l.match(/^ {0,3}(`{3,}|~{3,})/);if(fence){if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!l.slice(m[0].length).trim())fence=null;return false}if(comment||l.includes("<!--")){let start=comment?0:l.indexOf("<!--")+4;comment=l.indexOf("-->",start)<0;return false}if(m){fence=m[1];return false}return true})}
 if(typeof allowAnchoredOwners!=="boolean"||typeof allowAdjacentListItems!=="boolean"||allowAdjacentListItems&&!allowAnchoredOwners||!Array.isArray(edits)||!edits.length||!details||!Number.isSafeInteger(maxShardBytes)||maxShardBytes<1||maxShardBytes>131072)throw Error("Invalid refresh inputs");
 const r=parse(root),orig=r.lines.slice(),rv=visible(orig),work=new Map(),used=new Set(),changed=[],guards={"results/README.md":r.sha};
 for(const {oldLine,summary} of edits){
  if(typeof oldLine!=="string"||oldLine.length<601||/[\r\n]/.test(oldLine)||typeof summary!=="string"||!summary.trim()||anchorMarkup.test(summary)||/[\r\n]|<!--|\]\(|\b[0-9a-f]{40}\b/i.test(summary))throw Error("Invalid literal edit");
  const hits=orig.flatMap((l,i)=>l===oldLine?[i]:[]);if(hits.length!==1||!rv[hits[0]]||r.lines[hits[0]]!==oldLine)throw Error("Stale, ambiguous or hidden root line");
  const i=hits[0],leading=oldLine.match(/^(- )?(<a (?:name|id)="(entry-root-owner-[A-Za-z0-9._-]+)"><\/a>) /);
  // Only an exact, unique explicit owner may bypass the legacy three-section restriction.
  // Never copy that owner anchor into its linked detail body.
  const originalBody=leading?(leading[1]||"")+oldLine.slice(leading[0].length):oldLine;
  const bodyTitle=originalBody.match(leading?/^(?:- )?\*\*[^*\r\n]+\*\*(?:[.:])?\s*/:/^- \*\*[^*\r\n]+\*\*(?:[.:])?\s*/)?.[0];
  const title=leading&&bodyTitle?leading[0]+bodyTitle.slice((leading[1]||"").length):bodyTitle;
  if(!title||anchorMarkup.test(originalBody)||/<!--/.test(oldLine)||leading&&!allowAnchoredOwners)throw Error("Only unanchored standalone bold-title root bullets supported unless explicit owner mode is enabled");
  let heading=null;for(let j=0;j<i;j++)if(rv[j]&&/^ {0,3}#{1,6} /.test(orig[j]))heading=orig[j];
  let section;
  if(leading){
   // A top-level dash item can be a single-line record even when the next
   // sibling is not separated by a blank. Opt in only at unambiguous
   // visible dash-item boundaries; never accept an indented continuation,
   // lazy continuation, nested list, fenced/commented or raw block sibling.
   const separated=!orig[i-1]?.trim()&&!orig[i+1]?.trim();
   const siblingBoundary=j=>{
    if(j<0||j>=orig.length||!orig[j].trim())return true;
    if(!rv[j]||!orig[j].startsWith("- "))return false;
    const body=orig[j].slice(2).replace(/^<a (?:name|id)="entry-[A-Za-z0-9._-]+"><\/a> /,"");
    return !!body&&body.trim()===body&&!/^(?:#|>|<|\x60{3,}|~{3,}|[-*+] |\d+[.)] |\[[^\]]+\]:|\$\$|\|)/.test(body);
   };
   const adjacent=allowAdjacentListItems&&leading[1]==="- "&&siblingBoundary(i-1)&&siblingBoundary(i+1);
   // A continuation after blank lines may still belong to this list item.
   let following=i+1;while(following<orig.length&&!orig[following].trim())following++;
   const continuation=following>i+1&&following<orig.length&&/^[ \t]/.test(orig[following]);
   if(anchors(r.original).filter(a=>a===leading[3]).length!==1||!heading||(!separated&&!adjacent)||(!separated&&continuation))throw Error("Ambiguous or non-isolated explicit root owner");
   section=leading[3];
  }else{
   // Preserve the previous legacy scope semantics (nearest level-one/two heading).
   heading=null;for(let j=0;j<i;j++)if(rv[j]&&/^ {0,3}#{1,2} /.test(orig[j]))heading=orig[j];
   section=sections[heading];if(!section||orig.filter((l,j)=>rv[j]&&l===heading).length!==1)throw Error("Unsupported or ambiguous owning root section");
  }
  const ls=links(oldLine);if(ls.length!==(oldLine.match(/\]\(/g)||[]).length||!ls.some(l=>l.target.startsWith("../problems/")))throw Error("Complex or missing problem links");
  const refs=ls.filter(l=>/^catalog-details-/.test(l.target));if(refs.length!==1||!/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md#entry-root-[A-Za-z0-9_-]+$/.test(refs[0].target)||!oldLine.endsWith(refs[0].literal+"."))throw Error("Expected one terminal existing root detail link");
  const ref=refs[0],[name,anchor]=ref.target.split("#");
  if(used.has(ref.target)||orig.filter(l=>l.includes("]("+ref.target+")")).length!==1)throw Error("Overlapping or multiple root owners");used.add(ref.target);
  if(!work.has(name)){const d=parse(details[name]);if(bytes(d.original)>maxShardBytes)throw Error("Existing shard too large");work.set(name,d);guards["results/"+name]=d.sha}
  const d=work.get(name),dv=visible(d.lines),matches=d.lines.flatMap((l,j)=>anchors(l).includes(anchor)?[j]:[]);
  if(matches.length!==1||!dv[matches[0]]||!new RegExp('^<a (?:name|id)="'+anchor+'"></a>$').test(d.lines[matches[0]].trim())||anchors(d.lines.join(d.nl)).filter(a=>a===anchor).length!==1)throw Error("Missing or ambiguous standalone detail anchor");
  const di=matches[0];let end=d.lines.findIndex((l,j)=>j>di&&dv[j]&&anchors(l).length);if(end<0)end=d.lines.length;
  const body=d.lines.slice(di+1,end);if(body.some(l=>l.startsWith("**Current consolidated root account.**")||l.startsWith("**Earlier detailed evidence.**")))throw Error("Already refreshed; reconcile instead of stacking");
  const bt="README.md#"+section,back=body.findIndex(l=>links(l).some(x=>x.target===bt));
  if(back<0||!dv[di+1+back]||body.slice(0,back).some(l=>l.trim()&&!/^#{1,6} /.test(l))||links(body[back]).length!==1||links(body.join(d.nl)).filter(x=>x.target===bt).length!==1)throw Error("Missing unique leading reciprocal root backlink");
  const evidence=tokens(oldLine).filter(t=>t!==ref.literal);
  const replacement=title+summary.trim()+" Evidence and exact pins (original order; full associations in linked account): "+evidence.join("; ")+". "+ref.literal+".";
  if(!eq(pins(oldLine),pins(replacement))||!eq(links(oldLine).map(l=>l.literal),links(replacement).map(l=>l.literal))||bytes(replacement)>=bytes(oldLine))throw Error("Non-saving or evidence-changing replacement");
  const relocated=originalBody.slice(0,-(ref.literal.length+1)).trimEnd().replace(/(\[[^\]\r\n]+\]\()#([^()\r\n]+)\)/g,(_,p,f)=>p+"README.md#"+f+")")+" (Earlier detailed evidence below.)";
  d.lines.splice(di+2+back,0,"","**Current consolidated root account.**","",relocated,"","**Earlier detailed evidence.** This preserved earlier account supplies derivations and evidence; where its mathematical status or numerical frontier differs, the current account above governs.","");
  if(bytes(d.lines.join(d.nl))>maxShardBytes)throw Error("Refreshed shard exceeds byte budget");
  r.lines[i]=replacement;changed.push({title:title.trim(),detail:"results/"+name+"#"+anchor,savedBytes:bytes(oldLine)-bytes(replacement),links:ls.length,pins:pins(oldLine).length});
 }
 const files={"results/README.md":r.lines.join(r.nl)};
 for(const [name,d] of work){const content=d.lines.join(d.nl);if(!eq(anchors(d.original),anchors(content)))throw Error("Detail anchors changed");files["results/"+name]=content}
 if(!eq(anchors(r.original),anchors(files["results/README.md"])))throw Error("Root anchors changed");
 return {files,guards,changed,savedBytes:changed.reduce((n,x)=>n+x.savedBytes,0)}
}

function testRootExistingDetailRefresh(){
 const name="catalog-details-20261204-test.md",a="entry-root-test",pin="1234567890abcdef1234567890abcdef12345678",f=(content,n="1")=>({content,sha:n.repeat(40)});
 const line="- **Example (partial):** "+"α".repeat(1500)+" For b<a and s units, [Proof](../problems/example/proof.md) `"+pin+"`. [Other](#related). [Full account]("+name+"#"+a+").";
 const root=f("# Root\n\n**565 internally verified complete original-problem solutions**\n\n## Current cross-problem findings\n\n"+line+"\n\n- Unrelated.\n"),detail=f("# Accounts\n\n<a name=\""+a+"\"></a>\n\n### Example\n\n[Return](README.md#current-cross-problem-findings).\n\nEarlier proof text.\n","2");
 const e={oldLine:line,summary:"For b<a and s units, current partial result; independent review pending."},base={root,details:{[name]:detail},edits:[e]},p=planRootExistingDetailRefresh(base);
 if(p.savedBytes<1000||p.changed[0].pins!==1||!p.files["results/"+name].includes("Earlier proof text.")||!p.files["results/"+name].includes("](README.md#related)")||!p.files["results/README.md"].includes("565 internally")||!p.files["results/README.md"].endsWith("- Unrelated.\n")||p.guards["results/"+name]!==detail.sha)throw Error("Positive fixture failed");
 const invalid=[{...base,edits:[{...e,oldLine:line+" changed"}]},{...base,root:f(root.content+line+"\n")},{...base,root:f(root.content.replace("## Current cross-problem findings","## Other heading"))},{...base,root:f(root.content.replace(line,"```\n"+line+"\n```"))},{...base,root:f(root.content.replace(line,"<!--\n"+line+"\n-->"))},{...base,details:{[name]:f(detail.content.replace("#current-cross-problem-findings","#other"),"2")}},{...base,details:{[name]:f(detail.content.replace("Earlier proof text.","**Current consolidated root account.**"),"2")}},{...base,details:{[name]:f(detail.content+'\n<a name="'+a+'"></a>\n',"2")}},{...base,maxShardBytes:100},{...base,edits:[{...e,summary:"X".repeat(6000)}]},{...base,edits:[{...e,summary:"[Invalid](link)"}]},{...base,edits:[e,e]},{...base,root:f(root.content+"\n- Other [same]("+name+"#"+a+").\n")}];
 for(let i=0;i<invalid.length;i++){let refused=false;try{planRootExistingDetailRefresh(invalid[i])}catch(e){refused=true}if(!refused)throw Error("Unsafe fixture accepted: "+i)}
 
  // Fail closed on real markup while the positive fixture exercises literal b<a.
  for(const markup of ['<A ID = "entry-embedded"></A>','<a hidden href="x">','<a>','<a name=']){
    let rejected=false;try{planRootExistingDetailRefresh({...base,edits:[{...e,summary:"Candidate "+markup}]})}catch(e){rejected=/Invalid (?:literal|reviewed)/.test(String(e))}
    if(!rejected)throw Error("HTML anchor markup in summary accepted: "+markup);
  }
  const anchoredLine=line.replace("For b<a and s units,",'<A ID = "entry-embedded"></A>');
  let refusedAnchor=false;try{planRootExistingDetailRefresh({...base,root:f(root.content.replace(line,()=>anchoredLine)),edits:[{...e,oldLine:anchoredLine}]})}catch(e){refusedAnchor=String(e).includes("Only unanchored standalone")}
  if(!refusedAnchor)throw Error("HTML anchor markup in source record accepted");
  return "PASS: literal mathematical inequalities and real-anchor refusal; exact evidence and pins, earlier body, root count, link relocation, 13 fail-closed fixtures";
}


function testAnchoredRootExistingDetailRefresh(){
 const name="catalog-details-20261207-test.md",a="entry-root-test",owner="entry-root-owner-test",pin="1234567890abcdef1234567890abcdef12345678";
 const f=(content,n="1")=>({content,sha:n.repeat(40)});
 const marker='<a name="'+owner+'"></a>',original=marker+" **Example (partial):** "+"α".repeat(1500)+" [Proof](../problems/example/proof.md) "+String.fromCharCode(96)+pin+String.fromCharCode(96)+". [Other](#related). [Full account]("+name+"#"+a+").";
 const shard=f("# Accounts\n\n<a name=\""+a+"\"></a>\n\n### Example\n\n[Return](README.md#"+owner+").\n\nEarlier proof text.\n","2");
 const summary="The current theorem is partial; independent review remains pending.";
 for(const line of [original,"- "+original,original.replace("name=","id=")]){
  const root=f("# Root\n\n**676 internally verified complete original-problem solutions**\n\n## Existing heading\n\nEarlier sibling.\n\n"+line+"\n\nLater sibling.\n");
  const opts={root,details:{[name]:shard},edits:[{oldLine:line,summary}],allowAnchoredOwners:true};
  const p=planRootExistingDetailRefresh(opts),next=p.files["results/README.md"],detail=p.files["results/"+name];
  if(p.savedBytes<1000||p.changed[0].pins!==1||!next.includes(line.slice(0,line.indexOf(" **"))+" **Example")||!next.includes("Earlier sibling.\n\n")||!next.endsWith("Later sibling.\n")||!detail.includes("Earlier proof text.")||!detail.includes("](README.md#related)")||detail.includes(marker)||detail.includes(marker.replace("name=","id="))||!detail.includes("README.md#"+owner))throw Error("Explicit-owner positive fixture failed");
  const invalid=[
   {...opts,allowAnchoredOwners:false},
   {...opts,root:f(root.content+"\n"+marker+"\n")},
   {...opts,root:f(root.content.replace("\n\n"+line,"\n"+line))},
   {...opts,root:f(root.content.replace(line,()=> "<!--\n"+line+"\n-->"))},
   {...opts,details:{[name]:f(shard.content.replace("README.md#"+owner,"README.md#other"),"2")}},
   {...opts,details:{[name]:f(shard.content.replace("Earlier proof text.","**Current consolidated root account.**"),"2")}},
   {...opts,root:f(root.content+"\nOther [link]("+name+"#"+a+").\n")}
  ];
  for(const [i,bad] of invalid.entries()){let refused=false;try{planRootExistingDetailRefresh(bad)}catch(e){refused=true}if(!refused)throw Error("Unsafe explicit-owner fixture accepted "+i)}
 }
 return "PASS: explicit anchored paragraphs, bullets, id/name, isolated later siblings, exact owner preservation, duplicate/hidden/non-isolated/wrong-backlink/already-refreshed/multiple-reference rejection";
}
function testAdjacentRootExistingDetailRefresh(){
 const name="catalog-details-20261207-adjacent-fixture.md",a="entry-root-test",owner="entry-root-owner-test",pin="1234567890abcdef1234567890abcdef12345678",f=(content,n="1")=>({content,sha:n.repeat(40)});
 const line='- <a name="'+owner+'"></a> **Example:** '+ "α".repeat(1500)+" [Proof](../problems/example/im-results/proof.md) "+String.fromCharCode(96)+pin+String.fromCharCode(96)+". [Full account]("+name+"#"+a+").";
 const shard=f("# Accounts\n\n<a name=\""+a+"\"></a>\n\n### Example\n\n[Return](README.md#"+owner+").\n\nEarlier proof text.\n","2");
 const header="# Root\n\n**676 internally verified complete original-problem solutions**\n\n## Existing heading\n\n";
 const left="- **Unchanged sibling:** exact text.",right="- <a name=\"entry-root-owner-other\"></a> **Other sibling:** exact text.";
 function options(body){return {root:f(header+body+"\n"),details:{[name]:shard},edits:[{oldLine:line,summary:"Current partial result; independent review pending."}],allowAnchoredOwners:true,allowAdjacentListItems:true}}
 for(const body of [line+"\n"+right,left+"\n"+line,left+"\n"+line+"\n"+right]){
  const opts=options(body),p=planRootExistingDetailRefresh(opts),next=p.files["results/README.md"];
  if(p.savedBytes<1000||p.changed.length!==1||p.changed[0].pins!==1||!next.includes(pin)||!next.includes("**676 internally verified")||body.includes(left)&&!next.includes(left)||body.includes(right)&&!next.includes(right)||!p.files["results/"+name].includes("Earlier proof text."))throw Error("Adjacent sibling positive fixture failed");
  let refused=false;try{planRootExistingDetailRefresh({...opts,allowAdjacentListItems:false})}catch(e){refused=true}if(!refused)throw Error("Adjacent mode was not opt-in");
 }
 const invalid=[line+"\n  continuation",line+"\nlazy continuation",line+"\n  - nested item",line+"\n+ other marker",line+"\n- > quote",line+"\n- <div>",line+"\n- <!-- hidden -->",left+"\n"+line+"\n\n  continuation",left+"\n"+line+"\n- "+String.fromCharCode(96).repeat(3),"- paragraph\ntext\n"+line];
 for(const [i,body] of invalid.entries()){let refused=false;try{planRootExistingDetailRefresh(options(body))}catch(e){refused=true}if(!refused)throw Error("Unsafe adjacent fixture accepted "+i)}
 const para=line.slice(2),paraOpts=options(left+"\n"+para);paraOpts.edits[0].oldLine=para;
 let refused=false;try{planRootExistingDetailRefresh(paraOpts)}catch(e){refused=true}if(!refused)throw Error("Adjacent paragraph accepted");
 return "PASS: opt-in single-line anchored dash items adjacent to visible ordinary siblings; exact sibling/count/pin preservation and continuation/nested/block/paragraph refusal";
}
if(typeof module!=="undefined"){module.exports={planRootExistingDetailRefresh,testRootExistingDetailRefresh,testAnchoredRootExistingDetailRefresh,testAdjacentRootExistingDetailRefresh};if(require.main===module){console.log(testRootExistingDetailRefresh());console.log(testAnchoredRootExistingDetailRefresh());console.log(testAdjacentRootExistingDetailRefresh());}}
