// Optional read-only link-only portfolio compaction. See docs/portfolio-and-results.md.
function planPortfolioLinkForwarding({portfolio,dossiers,maxRowBytes=2048,minimumSavings=64}={}) {
  if(typeof portfolio!=="string"||!dossiers||typeof dossiers!=="object"||!Number.isSafeInteger(maxRowBytes)||maxRowBytes<256||!Number.isSafeInteger(minimumSavings)||minimumSavings<1)throw Error("Invalid link-forwarding input");
  const bytes=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4;}return n;};
  if(/\r(?!\n)/.test(portfolio)||(/\r\n/.test(portfolio)&&/(?<!\r)\n/.test(portfolio)))throw Error("Mixed or unsupported line endings");
  const nl=portfolio.includes("\r\n")?"\r\n":"\n",lines=portfolio.split(nl),header="| Problem | Status | Current result / next obligation |";
  const heads=lines.flatMap((l,i)=>l===header?[i]:[]);
  if(heads.length!==1||!/^\|(?:\s*:?-{3,}:?\s*\|){3}\s*$/.test(lines[heads[0]+1]??""))throw Error("Missing unique canonical table");
  function bars(s){return [...s.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);}
  function row(s){const p=bars(s);if(p.length!==4||p[0]!==0||p[3]!==s.length-1)throw Error("Malformed portfolio row");return {prefix:s.slice(0,p[2]+1),body:s.slice(p[2]+1,-1),slug:/^\|\s*\[[^\]\r\n]+\]\(([a-z0-9][a-z0-9-]*)\/README\.md\)\s*\|/.exec(s)?.[1]};}
  const start=heads[0]+2;let end=start;
  while(end<lines.length&&lines[end].startsWith("|")){row(lines[end]);end++;}
  if(end===start||lines.slice(end).some(l=>l.startsWith("|")))throw Error("Empty or detached portfolio rows");
  const linkRE=/\[([^\]\r\n]+)\]\(([^()\s]+)\)/g;
  const links=s=>[...s.matchAll(linkRE)].map(m=>({literal:m[0],label:m[1],target:m[2],index:m.index}));
  const plain=s=>s.replace(linkRE,"$1");
  const protectedEvidence=/proof|review|accept|dossier|source|original|ledger|theorem|independent|critic|priority|counterexample|manuscript|certificate|verified|verification|formal|lean|checker|replay|\/resources\/|\/README\.md(?:#|$)/i;
  const safeRelative=s=>/^(?:im-results|results|sims|formal)\/[A-Za-z0-9._/-]+(?:#[A-Za-z0-9._-]+)?$/.test(s)&&!s.split("#")[0].split("/").some(p=>!p||p==="."||p==="..");
  function visibleDossier(s){
    // Ignore comments, fenced/indented code and inline code (including unmatched
    // opening runs conservatively). No percent-decoding or inferred fragments.
    const raw=s.replace(/<!--[\s\S]*?(?:-->|$)/g,""),out=[];let fence=null;
    for(const l of raw.split(/\r\n|\n|\r/)){
      const fm=/^ {0,3}(`{3,}|~{3,})/.exec(l);
      if(fence){if(fm&&fm[1][0]===fence[0]&&fm[1].length>=fence.length&&!l.slice(fm[0].length).trim())fence=null;continue;}
      if(fm){fence=fm[1];continue;}
      if(/^(?: {4}|\t)/.test(l))continue;
      let clean="",i=0;
      while(i<l.length){if(l[i]!=="`"){clean+=l[i++];continue;}let j=i;while(l[j]==="`")j++;const n=j-i;let k=j,close=-1;while(k<l.length){if(l[k]!=="`"){k++;continue;}let q=k;while(l[q]==="`")q++;if(q-k===n){close=q;break;}k=q;}if(close<0)break;clean+=" ";i=close;}
      out.push(clean);
    }
    return out.join("\n");
  }
  const output=lines.slice(),changed=[],skipped=[],guards={},edits=[],seenRows=new Set();
  for(let i=start;i<end;i++){
    const old=lines[i],r=row(old);if(!r.slug||bytes(old)<=maxRowBytes)continue;
    const dossierPath="problems/"+r.slug+"/README.md",d=dossiers[dossierPath];if(!d)continue;
    if(typeof d.content!=="string"||!/^[0-9a-f]{40}$/.test(d.sha??"")||d.content.includes("\0")||d.content.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Missing ordinary pinned dossier: "+dossierPath);
    if(seenRows.has(old)||lines.slice(start,end).filter(l=>l===old).length!==1){skipped.push({slug:r.slug,reason:"ambiguous row"});continue;}seenRows.add(old);
    // Never touch exact Git pins, inline code, images, or complex links.
    if(/[0-9a-f]{40}|`|!\[/i.test(old)){skipped.push({slug:r.slug,reason:"pin/code/image"});continue;}
    const ls=links(r.body);if(ls.length!==[...r.body.matchAll(/\]\(/g)].length){skipped.push({slug:r.slug,reason:"complex links"});continue;}
    const local=ls.filter(m=>m.target.startsWith(r.slug+"/")&&safeRelative(m.target.slice(r.slug.length+1)));
    if(local.length<3){skipped.push({slug:r.slug,reason:"fewer than three direct local evidence links"});continue;}
    const principal=new Set(local.slice(0,2).map(m=>m.index)),available=new Set(links(visibleDossier(d.content)).map(m=>m.target.replace(/^\.\//,"")).filter(safeRelative));
    const remove=local.filter(m=>!principal.has(m.index)&&!protectedEvidence.test(m.literal)&&!/[*_\\<>!|\[\]`]/.test(m.label)&&available.has(m.target.slice(r.slug.length+1))&&r.body.indexOf(m.literal)===r.body.lastIndexOf(m.literal));
    if(!remove.length){skipped.push({slug:r.slug,reason:"no exact visible secondary link coverage"});continue;}
    let body=r.body;
    for(const m of [...remove].sort((a,b)=>b.index-a.index))body=body.slice(0,m.index)+m.label+body.slice(m.index+m.literal.length);
    const next=r.prefix+body+"|",after=bytes(next),saved=bytes(old)-after;
    if(after>maxRowBytes||saved<minimumSavings){skipped.push({slug:r.slug,reason:"row budget/no sufficient saving",before:bytes(old),after,availableSavings:saved});continue;}
    if(row(next).prefix!==r.prefix||plain(r.body)!==plain(body)||!local.slice(0,2).every(m=>body.includes(m.literal))||!ls.every(m=>body.includes(m.literal)||remove.some(x=>x.index===m.index))||output.slice(start,end).some((l,j)=>l===next&&j+start!==i))throw Error("Lossless row invariant failed: "+r.slug);
    output[i]=next;guards[dossierPath]=d.sha;edits.push({oldRow:old,summary:body.trim()});changed.push({slug:r.slug,line:i+1,before:bytes(old),after,savedBytes:saved,forwarded:remove.map(m=>({label:m.label,target:m.target}))});
  }
  return {content:output.join(nl),edits,changed,skipped,guards,bytesSaved:changed.reduce((n,x)=>n+x.savedBytes,0),rows:end-start};
}

function testPortfolioLinkForwarding(){
  const h="| Problem | Status | Current result / next obligation |\n|---|---|---|\n",sha="1234567890abcdef1234567890abcdef12345678";
  const p="[Principal](example/im-results/principal.md)",q="[Second](example/im-results/second.md)",a="[Detailed bound](example/im-results/auxiliary-extremely-long-secondary-bound-agent23.md#exact)",b="[Sparse classification](example/sims/secondary-extremely-long-sparse-calculation-agent23.py)",rev="[Independent review](example/im-results/review-b.md)",cross="[Other](elsewhere/im-results/other.md)",fenced="[Fenced](example/im-results/fenced.md)",wrong="[Wrong fragment](example/im-results/wrong.md#exact)";
  const old=`| [Example](example/README.md) | Partial; review pending | ${p}; ${q}; ${a} is sharp; ${b} holds; ${rev}; ${cross}; ${fenced}; ${wrong}. |`,other="| [Other](elsewhere/README.md) | Open | Other. |",portfolio=h+old+"\n"+other+"\n\nFooter.\n";
  const path="problems/example/README.md",dossier=`[Bound](im-results/auxiliary-extremely-long-secondary-bound-agent23.md#exact)\n[Same calculation](./sims/secondary-extremely-long-sparse-calculation-agent23.py)\n${rev.replace("example/","")}\n\`\`\`md\n${fenced.replace("example/","")}\n\`\`\`\n[Wrong](im-results/wrong.md#different)\n`;
  const opts={portfolio,dossiers:{[path]:{sha,content:dossier}},maxRowBytes:old.length-60,minimumSavings:1},r=planPortfolioLinkForwarding(opts);
  if(r.changed.length!==1||r.changed[0].forwarded.length!==2||r.content.includes(a)||r.content.includes(b)||![p,q,rev,cross,fenced,wrong,"Detailed bound is sharp","Sparse classification holds","| Partial; review pending |"].every(t=>r.content.includes(t))||r.guards[path]!==sha||!r.content.endsWith(other+"\n\nFooter.\n"))throw Error("Lossless forwarding regression");
  for(const [name,variant] of [
    ["pin",{...opts,portfolio:portfolio.replace("is sharp","is sharp "+sha)}],
    ["fenced",{...opts,dossiers:{[path]:{sha,content:"```md\n"+dossier+"\n```"}}}],
    ["inline code",{...opts,dossiers:{[path]:{sha,content:"`[Bound](im-results/auxiliary-extremely-long-secondary-bound-agent23.md#exact)`\n"}}}],
    ["comment",{...opts,dossiers:{[path]:{sha,content:"<!-- "+dossier+" -->"}}}],
    ["missing fragments",{...opts,dossiers:{[path]:{sha,content:dossier.replace("#exact","#different").replace("./sims/","./im-results/")}}}],
    ["budget",{...opts,maxRowBytes:256}],
    ["savings",{...opts,minimumSavings:999}]
  ])if(planPortfolioLinkForwarding(variant).changed.length)throw Error("Unsafe plan accepted: "+name);
  if(/(?<!\r)\n/.test(planPortfolioLinkForwarding({...opts,portfolio:portfolio.replaceAll("\n","\r\n")}).content))throw Error("CRLF changed");
  return "PASS: exact visible-text preservation, pinned dossier coverage and fragments, principal/review/cross-problem links, fenced/inline/comment exclusion, pin refusal, row budget and CRLF";
}

if(typeof module!=="undefined"){module.exports={planPortfolioLinkForwarding,testPortfolioLinkForwarding};if(require.main===module)console.log(testPortfolioLinkForwarding());}
