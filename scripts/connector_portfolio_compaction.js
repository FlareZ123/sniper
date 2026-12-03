// Optional read-only portfolio compaction planner. Paste the function into Code Mode; see docs/portfolio-and-results.md. No network access, writes, status changes or new research gates.

function planPortfolioCompaction({portfolio,edits,dossiers,maxRowBytes=2048}){
  if(typeof portfolio!=="string"||!Array.isArray(edits)||!dossiers||!Number.isSafeInteger(maxRowBytes)||maxRowBytes<256)throw Error("Invalid compaction input");
  const bytes=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4}return n};
  const pieces=portfolio.split(/(\r\n|\n|\r)/),lines=[];
  for(let i=0;i<pieces.length;i+=2)lines.push({text:pieces[i],eol:pieces[i+1]||""});
  const hs=lines.flatMap((x,i)=>x.text==="| Problem | Status | Current result / next obligation |"?[i]:[]);
  if(hs.length!==1||!/^\|(?:\s*:?-{3,}:?\s*\|){3}\s*$/.test(lines[hs[0]+1]?.text??""))throw Error("Missing canonical table");
  function row(s){
    if(typeof s!=="string"||/[\r\n]/.test(s))throw Error("Expected single-line row");
    const p=[...s.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
    if(p.length!==4||p[0]!==0||p[3]!==s.length-1)throw Error("Expected four unescaped delimiters");
    const first=/^\|\s*\[[^\]]+\]\(([^()\s]+)\)/.exec(s);
    if(!first)throw Error("Expected first problem-relative link");
    const path=decodeURIComponent(first[1].split(/[?#]/,1)[0]),parts=path.split("/");
    if(/^(\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(path)||parts.length<2||parts.some(x=>!x||x==="."||x==="..")||/\\/.test(path))throw Error("Invalid problem-relative link");
    return {prefix:s.slice(0,p[2]+1),first:first[1],slug:parts[0]};
  }
  const start=hs[0]+2;let end=start;
  while(end<lines.length&&lines[end].text.startsWith("|")){try{row(lines[end].text)}catch(e){throw Error("Portfolio line "+(end+1)+": "+e.message)}end++}
  if(end===start||lines.slice(end).some(x=>x.text.startsWith("|")))throw Error("Empty or detached portfolio rows");
  function normalize(source,raw){
    if(/^(?:[A-Za-z][A-Za-z0-9+.-]*:|\/)/.test(raw))return "external:"+raw;
    const m=/^([^?#]*)(.*)$/.exec(raw),target=decodeURIComponent(m[1]);
    if(/[\0\\]/.test(target))throw Error("Unsupported local link");
    if(!target)return source+m[2];
    const parts=source.split("/").slice(0,-1);
    for(const p of target.split("/")){if(!p||p===".")continue;if(p===".."){if(!parts.length)throw Error("Link escapes repository");parts.pop()}else parts.push(p)}
    return parts.join("/")+m[2];
  }
  function links(s,source,strict=false){
    const hits=[];let fence=null;
    for(const l of s.split(/\r\n|\n|\r/)){
      const fm=/^ {0,3}(`{3,}|~{3,})/.exec(l);
      if(fm){if(!fence)fence=fm[1];else if(fm[1][0]===fence[0]&&fm[1].length>=fence.length&&l.slice(fm[0].length).trim()==="")fence=null;continue}
      if(fence)continue;
      const ms=[...l.matchAll(/\[[^\]\n]+\]\(([^()\s]+)\)/g)];
      if(strict&&ms.length!==[...l.matchAll(/\]\(/g)].length)throw Error("Complex inline link syntax; compact manually");
      for(const m of ms){try{hits.push({literal:m[0],target:normalize(source,m[1])})}catch(e){if(strict)throw e}}
    }
    return hits;
  }
  const applied=[],skipped=[],seen=new Set(),guards={};
  for(const e of edits){
    if(typeof e.oldRow!=="string"||typeof e.summary!=="string"||!e.summary.trim()||/[\r\n]/.test(e.summary)||seen.has(e.oldRow))throw Error("Invalid/duplicate compaction");
    seen.add(e.oldRow);
    const old=row(e.oldRow),matches=lines.slice(start,end).flatMap((x,i)=>x.text===e.oldRow?[start+i]:[]);
    if(matches.length!==1){skipped.push({slug:old.slug,reason:"exact row changed or ambiguous"});continue}
    if(old.first!==old.slug+"/README.md"){skipped.push({slug:old.slug,reason:"first link is not exact dossier"});continue}
    if(/\b[0-9a-f]{40}\b/i.test(e.oldRow)){skipped.push({slug:old.slug,reason:"explicit Git pin: compact manually"});continue}
    const path="problems/"+old.first,dossier=dossiers[path];
    if(!dossier||typeof dossier.content!=="string"||!/^[0-9a-f]{40}$/.test(dossier.sha??"")||dossier.content.includes("\0")||dossier.content.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Missing ordinary pinned dossier: "+path);
    const source="problems/README.md", prior=links(e.oldRow,source,true), d=new Set(links(dossier.content,path).map(x=>x.target)), local="problems/"+old.slug+"/";
    let next=old.prefix+" "+e.summary.trim()+" |";row(next);
    const selected=new Set(links(next,source,true).map(x=>x.target));
    const proof=x=>x.startsWith(local+"im-results/")||x.startsWith(local+"results/");
    if(prior.some(x=>proof(x.target))&&![...selected].some(proof))throw Error("Keep direct principal result link: "+old.slug);
    const preserve=[],covered=new Set();
    for(const x of prior){
      if(selected.has(x.target)||covered.has(x.target))continue;
      if(x.target.startsWith(local)&&d.has(x.target)){covered.add(x.target);continue}
      preserve.push(x.literal);selected.add(x.target);
    }
    if(preserve.length)next=old.prefix+" "+e.summary.trim()+" Additional direct evidence: "+preserve.join("; ")+". |";
    if(row(next).prefix!==old.prefix)throw Error("Title/status changed");
    const now=new Set(links(next,source,true).map(x=>x.target));
    if(prior.some(x=>!now.has(x.target)&&!(x.target.startsWith(local)&&d.has(x.target))))throw Error("Unreachable old evidence");
    if(bytes(next)>maxRowBytes||bytes(next)>=bytes(e.oldRow)){skipped.push({slug:old.slug,reason:"byte budget/no saving",before:bytes(e.oldRow),after:bytes(next)});continue}
    if(lines.slice(start,end).some((x,i)=>i+start!==matches[0]&&x.text===next))throw Error("Duplicate replacement");
    lines[matches[0]].text=next;guards[path]=dossier.sha;
    applied.push({slug:old.slug,line:matches[0]+1,before:bytes(e.oldRow),after:bytes(next),dossierEvidenceLinks:covered.size,retainedExtraLinks:preserve.length});
  }
  const content=lines.map(x=>x.text+x.eol).join("");
  return {content,applied,skipped,guards,bytesSaved:bytes(portfolio)-bytes(content),rows:end-start};
}

function testPortfolioCompaction(){
  const h="| Problem | Status | Current result / next obligation |\n|---|---|---|\n",sha="1234567890abcdef1234567890abcdef12345678";
  const old="| [Example](example/README.md) | Partial; review pending | [Main](example/im-results/proof.md); "+("detail ".repeat(120))+"[Second](example/im-results/second.md#theorem); [Missing](example/im-results/third.md); [Catalog](../results/partial-results.md#entry-example); [Source](https://arxiv.org/abs/1234.56789). |";
  const other="| [Other](other/im-results/companion.md#result) | Open | Other. |",portfolio=h+old+"\n"+other+"\n\nFooter.\n";
  const path="problems/example/README.md",dossiers={[path]:{sha,content:"[Second](im-results/second.md#theorem)\n[Catalog](../../results/partial-results.md#entry-example)\n```\n[Missing](im-results/third.md)\n```\n"}},summary="[Main](example/im-results/proof.md): theorem, review pending; open full case.";
  const args={portfolio,edits:[{oldRow:old,summary}],dossiers},a=planPortfolioCompaction(args);
  if(a.applied.length!==1||a.rows!==2||a.guards[path]!==sha||a.bytesSaved<400||!a.content.includes("| Partial; review pending |")||!a.content.includes("[Missing](example/im-results/third.md)")||!a.content.includes("[Catalog](../results/partial-results.md#entry-example)")||!a.content.includes("[Source](https://arxiv.org/abs/1234.56789)")||a.content.includes("[Second](example/")||!a.content.endsWith(other+"\n\nFooter.\n"))throw Error("Preservation regression");
  if(planPortfolioCompaction({...args,portfolio:portfolio.replace("detail","changed")}).applied.length)throw Error("Stale row accepted");
  const pinned=old.replace("detail",sha);
  if(planPortfolioCompaction({...args,portfolio:portfolio.replace(old,pinned),edits:[{oldRow:pinned,summary}]}).applied.length)throw Error("Pin dropped");
  for(const bad of ["no direct proof","[Main](example/im-results/proof.md) | unescaped"]){
    let rejected=false;try{planPortfolioCompaction({...args,edits:[{oldRow:old,summary:bad}]})}catch{rejected=true}
    if(!rejected)throw Error("Unsafe summary accepted");
  }
  if(!planPortfolioCompaction({...args,dossiers:{[path]:{sha,content:"[Second](im-results/second.md#different)\n"}}}).content.includes("[Second](example/im-results/second.md#theorem)"))throw Error("Fragment mismatch discarded");
  if(/(?<!\r)\n/.test(planPortfolioCompaction({...args,portfolio:portfolio.replaceAll("\n","\r\n")}).content))throw Error("CRLF changed");
  return "PASS: exact title/status, stale-row guard, dossier link/fragment coverage, cross-catalog/source links, fenced examples, pin refusal, malformed summary, unrelated companion row and CRLF";
}

if(typeof module!=="undefined"){module.exports={planPortfolioCompaction,testPortfolioCompaction};if(require.main===module)console.log(testPortfolioCompaction());}
