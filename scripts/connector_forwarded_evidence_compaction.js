// Optional pure planner: forward only duplicate unpinned secondary link tokens to an existing full account.
// Does not judge mathematics, change proof pins, write files, or create a research gate.
function planForwardedEvidenceCompaction({catalog,markdown,details,minimumSavings=64}={}) {
  if(!["candidate-solutions.md","partial-results.md","current-findings-detail.md"].includes(catalog)||typeof markdown!=="string"||!details||!Number.isSafeInteger(minimumSavings)||minimumSavings<1)throw Error("Invalid canonical catalog, detail texts, or savings threshold");
  const byteSize=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4}return n};
  const lineEnding=s=>{if(/\r(?!\n)/.test(s)||(/\r\n/.test(s)&&/(?<!\r)\n/.test(s)))throw Error("Mixed or unsupported line endings");return s.includes("\r\n")?"\r\n":"\n"};
  function visible(lines){let fence=null;return lines.map(line=>{const m=line.match(/^ {0,3}(`{3,}|~{3,})/);if(fence){if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!line.slice(m[0].length).trim())fence=null;return "";}if(m){fence=m[1];return "";}return line;});}
  const anchors=s=>[...s.matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)].map(m=>m[1]);
  const links=s=>[...s.matchAll(/\[[^\]\r\n]+\]\(([^()\s]+)\)/g)].map(m=>({literal:m[0],target:m[1]}));
  const pins=s=>[...s.matchAll(/\b[0-9a-f]{40}\b/gi)].map(m=>m[0]);
  const pinPairs=s=>[...s.matchAll(/\]\(([^()\s]+)\)[ \t]*(?:[,;][ \t]*|\([ \t]*)?`?(?:at[ \t]+)?(?:(?:exact|pinned)[ \t]+)?blob[ \t]+`?([0-9a-f]{40})(?![0-9a-f])`?/gi)].map(m=>m[0]);
  const eq=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
  const shardRE=/\[[^\]\r\n]+\]\((catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#(entry-[A-Za-z0-9._-]+)\)/g;
  const markerRE=/ Evidence(?: and exact pins \(original order(?:; full associations in linked account)?\))?: /g;
  const pinToken=/^(?:(?:exact|pinned|author|reviewed|proof)\s+)*(?:(?:blob|commit)\s+)?`?[0-9a-f]{40}`?$/i;
  const pinTail=/^\s*(?:[,;]\s*|\(\s*)?(?:(?:exact|pinned|author|reviewed|proof|at)\s+)*(?:(?:blob|commit)\s+)?`?[0-9a-f]{40}`?\)?$/i;
  function tokenInfo(t){if(pinToken.test(t))return {pin:true,link:null};const m=t.match(/^(\[[^\]\r\n]+\]\(([^()\s]+)\))(.*)$/);if(!m||m[3]&&!pinTail.test(m[3]))return null;return {pin:!!m[3]||pins(t).length>0,link:m[1],target:m[2],plain:!m[3]};}
  const protectedEvidence=/proof|review|accept|dossier|source|original|ledger|theorem|independent|critic|priority|counterexample|manuscript|certificate|verified|verification|formal|lean|\/resources\/|\/README\.md(?:#|$)/i;
  const problemTarget=/^\.\.\/problems\/([a-z0-9][a-z0-9-]*)\/(?:im-results|results|sims|formal)\/[A-Za-z0-9_.\/-]+(?:#[A-Za-z0-9_.-]+)?$/;
  const detailCache=new Map();
  function sectionLinks(file,anchor,owner){
    const key=file+"#"+anchor+"@"+owner;if(detailCache.has(key))return detailCache.get(key);
    const s=details[file];let answer=null;
    if(typeof s==="string"&&byteSize(s)<=131072){
      const dl=visible(s.split(lineEnding(s))),markers=[];
      for(let i=0;i<dl.length;i++)for(const a of anchors(dl[i]))markers.push({a,i});
      const hits=markers.filter(x=>x.a===anchor);
      if(hits.length===1&&anchors(dl[hits[0].i]).length===1&&[`<a name="${anchor}"></a>`,`<a id="${anchor}"></a>`].includes(dl[hits[0].i].trim())){
        const h=hits[0],next=markers.find(x=>x.i>h.i),section=dl.slice(h.i,next?.i??dl.length).join("\n");
        const ls=links(section);if(ls.filter(x=>x.target===catalog+"#"+owner).length===1)answer=new Set(ls.map(x=>x.literal));
      }
    }
    detailCache.set(key,answer);return answer;
  }
  const nl=lineEnding(markdown),lines=markdown.split(nl),shown=visible(lines),ownerCounts=new Map();
  for(const l of shown)for(const a of anchors(l))ownerCounts.set(a,(ownerCounts.get(a)||0)+1);
  const output=lines.slice(),changed=[],guards=new Set();let owner=null;
  for(let i=0;i<lines.length;i++){
    const l=shown[i];if(!l)continue;
    const an=anchors(l);if(an.length)owner=an.length===1?an[0]:null;if(!owner||ownerCounts.get(owner)!==1)continue;
    const ms=[...l.matchAll(markerRE)],ds=[...l.matchAll(shardRE)];if(ms.length!==1||ds.length!==1)continue;
    const m=ms[0],d=ds[0],start=m.index+m[0].length,end=d.index-2;if(end<start||l.slice(end,d.index)!==". ")continue;
    const parts=l.slice(start,end).split("; "),info=parts.map(tokenInfo);
    if(info.some(x=>x===null)||parts.length<3)continue;
    const section=sectionLinks(d[1],d[2],owner);if(!section)continue;
    const direct=info.map((x,j)=>({j,match:x.target?.match(problemTarget)})).filter(x=>x.match);
    if(direct.length<3)continue;
    const slug=direct[0].match[1],principal=new Set(direct.slice(0,2).map(x=>x.j)),remove=new Set();
    for(let j=0;j<parts.length;j++){
      const x=info[j],local=x.target?.match(problemTarget);
      if(!x.plain||x.pin||info[j-1]?.pin||info[j+1]?.pin||principal.has(j)||!local||local[1]!==slug||protectedEvidence.test(parts[j])||!section.has(x.link))continue;
      remove.add(j);
    }
    if(!remove.size)continue;
    const kept=parts.filter((_,j)=>!remove.has(j)),label=" Selected direct evidence and exact pins (additional evidence in the linked full account): ";
    const newLine=l.slice(0,m.index)+label+kept.join("; ")+l.slice(end);
    const removed=parts.filter((_,j)=>remove.has(j)),oldLinks=links(l),newLinks=links(newLine),directAfter=new Set(newLinks.map(x=>x.literal));
    if(!oldLinks.every(x=>directAfter.has(x.literal)||removed.includes(x.literal)&&section.has(x.literal))||!eq(pins(l),pins(newLine))||!eq(pinPairs(l),pinPairs(newLine))||!eq(anchors(l),anchors(newLine))||!newLinks.some(x=>x.target.startsWith("../problems/"+slug+"/")))throw Error("Evidence/anchor invariant failed: "+owner);
    const savedBytes=byteSize(l)-byteSize(newLine);if(savedBytes<minimumSavings)continue;
    output[i]=newLine;guards.add(d[1]);changed.push({line:i+1,anchor:owner,detailFile:d[1],detailAnchor:d[2],oldLine:l,newLine,forwardedLinks:removed,savedBytes});
  }
  const content=output.join(nl);if(!eq(anchors(markdown),anchors(content)))throw Error("Canonical anchor order changed");
  return {catalog,content,changed,guards:[...guards].sort(),savedBytes:changed.reduce((n,x)=>n+x.savedBytes,0),forwardedLinkCount:changed.reduce((n,x)=>n+x.forwardedLinks.length,0)};
}

function testForwardedEvidenceCompaction(){
  const c="partial-results.md",f="catalog-details-20261204-test.md",a="entry-test",da="entry-detail-test",pin="1234567890abcdef1234567890abcdef12345678";
  const p="[Principal](../problems/example/im-results/principal.md)",q="[Second principal](../problems/example/im-results/second.md)";
  const aux="[Supplementary exact calculation](../problems/example/im-results/very-long-auxiliary-calculation-agent23.md)",aux2="[Auxiliary census](../problems/example/sims/large-computational-companion-census.py)";
  const pinLink="[Pinned result](../problems/example/im-results/pinned.md)",near="[Near pin](../problems/example/im-results/near-pin.md)";
  const review="[Independent check](../problems/example/im-results/review-b.md)",cross="[Other problem](../problems/other/im-results/other.md)",notInDetail="[Only in canonical](../problems/example/im-results/only.md)",link=`[Full mathematical account](${f}#${da})`;
  const line=`- <a name="${a}"></a> **Example theorem:** strongest result and review status unchanged. Evidence: ${p}; ${q}; ${aux}; ${aux2}; ${pinLink}; \`${pin}\`; ${near}; ${review}; ${cross}; ${notInDetail}. ${link}.`;
  const detail=`# Detail\n\n<a name="${da}"></a>\n### Example\n\n[Canonical record](${c}#${a}).\n\n${aux}; ${aux2}; ${pinLink}; ${near}; ${review}; ${cross}.\n\n<a name="entry-other"></a>\n${notInDetail}\n`;
  const opts={catalog:c,markdown:"Intro\r\n"+line+"\r\nUnrelated text.\r\n",details:{[f]:detail},minimumSavings:1},r=planForwardedEvidenceCompaction(opts);
  if(r.changed.length!==1||r.forwardedLinkCount!==2||r.content.includes(aux)||r.content.includes(aux2)||![p,q,pinLink,pin,near,review,cross,notInDetail,link].every(t=>r.content.includes(t))||!r.content.endsWith("\r\nUnrelated text.\r\n")||r.guards[0]!==f||r.savedBytes<=0)throw Error("Positive exact-forwarding regression");
  const wrong=[
    {...opts,details:{[f]:detail.replace(`${c}#${a}`,`${c}#entry-wrong`)}},
    {...opts,details:{[f]:detail.replace(`<a name="${da}"></a>`,`<a name="${da}"></a>\n<a id="${da}"></a>`)}},
    {...opts,markdown:opts.markdown+`<a id="${a}"></a>\r\n`},
    {...opts,markdown:"```md\r\n"+line+"\r\n```\r\n"},
    {...opts,markdown:opts.markdown.replace(aux,"A mathematical sentence "+aux)},
    {...opts,details:{[f]:detail.replace(`${aux}; ${aux2};`,"```md\n"+aux+"; "+aux2+"\n```\n")}},
    {...opts,minimumSavings:99999}
  ];
  for(const [i,t] of wrong.entries())if(planForwardedEvidenceCompaction(t).changed.length)throw Error("Unsafe or non-saving plan accepted: "+i);
  const protectedBlob=`${pinLink}, exact blob \`${pin}\``;
  if(!planForwardedEvidenceCompaction({...opts,markdown:line.replace(`${pinLink}; \`${pin}\``,protectedBlob)}).content.includes(protectedBlob))throw Error("Exact adjacent blob association changed");
  return "PASS: exact scoped tokens, unique visible owner/backlink, principal links, pin adjacency/associations, other-problem and review links, unrelated text, CRLF, fenced/ambiguous/mixed-prose rejection";
}

if(typeof module!=="undefined"){module.exports={planForwardedEvidenceCompaction,testForwardedEvidenceCompaction};if(require.main===module)console.log(testForwardedEvidenceCompaction());}
