// Read-only batch navigation from literal portfolio statuses to exact candidate-catalog evidence links.
// Paste the first two functions with connector_index_session.js and connector_index_snapshot.js.
// No mathematics/status inference, assignment, review verdict, writes, or count change.

function candidatePortfolioNavigation(portfolio,catalog,{statusTerms=["candidate","complete"],statusExclude=[],linkFilter="all",offset=0,limit=15,maxRecords=6,maxEvidence=4}={}){
  const valid=s=>typeof s==="string"&&!s.includes("\0")&&!s.startsWith("version https://git-lfs.github.com/spec/v1");
  const terms=a=>Array.isArray(a)&&a.length<=8&&a.every(s=>typeof s==="string"&&s.trim()&&s.length<=160);
  if(!valid(portfolio)||!valid(catalog)||!terms(statusTerms)||!statusTerms.length||!terms(statusExclude)||!["all","linked","unlinked","multiple"].includes(linkFilter)||!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>30||!Number.isSafeInteger(maxRecords)||maxRecords<1||maxRecords>12||!Number.isSafeInteger(maxEvidence)||maxEvidence<1||maxEvidence>8)throw Error("Supply ordinary pinned text, 1..8 literal status terms, optional exclusions, a link filter, offset >= 0, limit 1..30, maxRecords 1..12 and maxEvidence 1..8");
  const normalize=s=>s.replace(/\\\|/g,"|").normalize("NFC").toLowerCase();
  const want=statusTerms.map(s=>normalize(s.trim())),not=statusExclude.map(s=>normalize(s.trim()));
  const clip=(s,n)=>{const a=Array.from(s);return a.slice(0,n).join("")+(a.length>n?"…":"")};
  // Keep original line numbers while hiding fenced examples and HTML comments.
  function visible(text){
    let fence=null,comment=false;
    return text.split(/\r\n|\n|\r/).map(line=>{
      const mark=/^ {0,3}(`{3,}|~{3,})/.exec(line);
      if(fence){if(mark&&mark[1][0]===fence[0]&&mark[1].length>=fence.length&&!line.slice(mark[0].length).trim())fence=null;return ""}
      if(mark&&!comment){fence=mark[1];return ""}
      let out="",i=0;
      while(i<line.length){if(comment){const j=line.indexOf("-->",i);if(j<0)return out;comment=false;i=j+3}else{const j=line.indexOf("<!--",i);if(j<0){out+=line.slice(i);break}out+=line.slice(i,j);comment=true;i=j+4}}
      return out;
    });
  }
  // Accept only simple relative links. Normalize path and ignore fragments for file identity.
  const linkRE=/\[[^\]\r\n]+\]\(([^()\s]+)\)/g;
  function local(raw,source){
    const hash=raw.indexOf("#"), before=hash<0?raw:raw.slice(0,hash);
    let path;try{path=decodeURIComponent(before)}catch{return null}
    if(!path||path.startsWith("/")||/[\\\0?]/.test(path)||/^[A-Za-z][A-Za-z0-9+.-]*:/.test(path))return null;
    const pieces=[source];
    for(const s of path.split("/")){if(s===".")continue;if(!s)return null;if(s===".."){if(!pieces.length)return null;pieces.pop()}else pieces.push(s)}
    return pieces.join("/");
  }
  const slugRE=/^problems\/([A-Za-z0-9][A-Za-z0-9_.-]*)\/([^/].*)$/;
  function evidence(raw,source,slug=null){
    const p=local(raw,source),m=p&&slugRE.exec(p);
    if(!m||(slug!==null&&m[1]!==slug)||/(?:^|\/)README\.md$/i.test(m[2])||m[2].startsWith("resources/"))return null;
    return {path:p,slug:m[1]};
  }
  const p=visible(portfolio),header="| Problem | Status | Current result / next obligation |";
  const heads=p.flatMap((s,i)=>s===header?[i]:[]);
  if(heads.length!==1||!/^\|(?:\s*:?-{3,}:?\s*\|){3}\s*$/.test(p[heads[0]+1]??""))throw Error("Canonical portfolio table missing or ambiguous");
  let end=heads[0]+2;while(end<p.length&&p[end].startsWith("|"))end++;
  const rows=[],bad=[],matching=[];
  for(let i=heads[0]+2;i<end;i++){
    const raw=p[i],d=[...raw.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
    if(d.length!==4||d[0]!==0||d[3]!==raw.length-1){bad.push(i+1);continue}
    const [title,status,summary]=[0,1,2].map(j=>raw.slice(d[j]+1,d[j+1]).trim());
    const m=/^\[([^\]]+)\]\(([^()\s]+)\)/.exec(title), path=m&&local(m[2],"problems"), sm=path&&slugRE.exec(path);
    if(!sm){bad.push(i+1);continue}
    const slug=sm[1],paths=new Set(),explicit=new Set();
    for(const l of summary.matchAll(linkRE)){
      const e=evidence(l[1],"problems",slug);if(e)paths.add(e.path);
      if(local(l[1],"problems")==="results/candidate-solutions.md"){
        let a;try{a=decodeURIComponent(l[1].slice(l[1].indexOf("#")+1))}catch{}
        if(l[1].includes("#")&&/^entry-[A-Za-z0-9._-]+$/.test(a??""))explicit.add(a)
      }
    }
    const row={line:i+1,slug,title:m[1],status,summary,paths,explicit};
    rows.push(row);
    const n=normalize(status);
    if(want.every(t=>n.includes(t))&&!not.some(t=>n.includes(t)))matching.push(row);
  }
  const detached=p.slice(end).flatMap((s,i)=>s.startsWith("|")?[end+i+1]:[]);
  const c=visible(catalog),markers=[],counts=new Map(),positions=new Map();
  for(let i=0;i<c.length;i++)for(const a of c[i].matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)){markers.push({anchor:a[1],literal:a[0],i});counts.set(a[1],(counts.get(a[1])??0)+1);positions.set(i,(positions.get(i)??0)+1)}
  const heading=s=>/^ {0,3}(#{1,6})[ \t]+(.+)$/.exec(s);
  const next=(a,b)=>{for(let k=a;k<b;k++)if(c[k].trim())return k;return -1};
  const records=new Map(),byPath=new Map(),skips=[];
  for(let j=0;j<markers.length;j++){
    const m=markers[j],i=m.i;
    if(counts.get(m.anchor)!==1||positions.get(i)!==1){skips.push(m.anchor);continue}
    let end=markers[j+1]?.i??c.length,body=i,level=0,title="";
    const unmark=c[i].replace(m.literal,"").trim();
    if(!unmark){
      const k=next(i+1,end);if(k<0){skips.push(m.anchor);continue}
      const h=heading(c[k]);
      if(h){level=h[1].length;title=h[2];body=next(k+1,end)}
      else{let prev=i-1;while(prev>=0&&!c[prev].trim())prev--;const h=prev>=0?heading(c[prev]):null;if(h){title=h[2];level=h[1].length}body=k}
    }else{
      const h=heading(unmark);if(h){title=h[2];level=h[1].length;body=next(i+1,end)}
    }
    if(body<0||body>=end||heading(c[body])&&body!==i){skips.push(m.anchor);continue}
    // Avoid borrowing links from the next equal/higher heading or unanchored bullet.
    for(let k=body+1;k<end;k++){const h=heading(c[k]);if((h&&(!level||h[1].length<=level))||(!level&&/^[-*+] +/.test(c[k]))){end=k;break}}
    const paths=new Map();
    for(let k=body;k<end;k++)for(const l of c[k].matchAll(linkRE)){const e=evidence(l[1],"results");if(e&&!paths.has(e.path))paths.set(e.path,k+1)}
    const r={anchor:m.anchor,anchorLine:i+1,bodyLine:body+1,endLine:end,title,opening:c[body].replace(m.literal,"").trim(),paths};
    records.set(r.anchor,r);
    for(const path of paths.keys()){if(!byPath.has(path))byPath.set(path,[]);byPath.get(path).push(r)}
  }
  const rowsPerSlug=new Map();for(const r of rows)rowsPerSlug.set(r.slug,(rowsPerSlug.get(r.slug)??0)+1);
  // Only exact row-to-catalog fragment links and shared same-problem file paths.
  // Never infer identity from slug, a title, an author, a status phrase, or an adjacent hash.
  const joined=matching.map(row=>{
    const found=new Map(),missingExplicit=[];
    const get=r=>{if(!found.has(r.anchor))found.set(r.anchor,{record:r,explicit:false,shared:[]});return found.get(r.anchor)};
    for(const a of row.explicit){const r=records.get(a);if(r)get(r).explicit=true;else missingExplicit.push(a)}
    for(const path of row.paths)for(const r of byPath.get(path)??[])get(r).shared.push({path,catalogLine:r.paths.get(path)});
    const hits=[...found.values()].sort((a,b)=>Number(b.explicit)-Number(a.explicit)||b.shared.length-a.shared.length||a.record.anchorLine-b.record.anchorLine);
    return {row,hits,missingExplicit};
  });
  const selected=joined.filter(j=>linkFilter==="all"||linkFilter==="linked"&&j.hits.length>0||linkFilter==="unlinked"&&!j.hits.length||linkFilter==="multiple"&&j.hits.length>1);
  if(offset>selected.length)throw Error("Offset exceeds matching rows");
  return {query:{statusTerms,statusExclude,linkFilter},structure:{portfolioRows:rows.length,malformedRows:bad.length,malformedExamples:bad.slice(0,12),detachedPipeLines:detached.length,detachedExamples:detached.slice(0,12),candidateAnchors:markers.length,recognizedRecords:records.size,skippedAnchors:skips.length,skippedExamples:skips.slice(0,12)},navigation:{matchingRows:joined.length,linked:joined.filter(j=>j.hits.length).length,unlinked:joined.filter(j=>!j.hits.length).length,multipleMatches:joined.filter(j=>j.hits.length>1).length,rowsWithUnresolvedExplicitAnchors:joined.filter(j=>j.missingExplicit.length).length},page:{offset,limit,total:selected.length,nextOffset:offset+limit<selected.length?offset+limit:null},rows:selected.slice(offset,offset+limit).map(({row,hits,missingExplicit})=>({line:row.line,slug:row.slug,title:clip(row.title,180),status:clip(row.status,320),statusTruncated:Array.from(row.status).length>320,preview:clip(row.summary,320),rowsForSlug:rowsPerSlug.get(row.slug),evidencePathCount:row.paths.size,matchingRecordCount:hits.length,missingExplicit:missingExplicit.slice(0,8),records:hits.slice(0,maxRecords).map(({record,explicit,shared})=>({anchor:record.anchor,anchorLine:record.anchorLine,bodyLine:record.bodyLine,endLine:record.endLine,title:clip(record.title,180),opening:clip(record.opening,320),explicit,sharedPathCount:shared.length,shared:shared.slice(0,maxEvidence)}))})),note:"Literal portfolio-status navigation only. A shared same-problem file path or exact catalog fragment is a navigation witness, not a proof match or a statement identity. Multiple rows/records, generic evidence, excluded resource/README paths, unanchored/forwarded text, complex links and skipped layouts require inspection. Unlinked is not an absent candidate or a status defect. No review, assignment, originality or count decision."};
}

async function candidatePortfolioReviewNavigation({revision=null,expectedPortfolioBlob=null,expectedCandidateBlob=null,...query}={},session=null){
  const sha=s=>typeof s==="string"&&/^[a-f0-9]{40}$/.test(s);
  if([revision,expectedPortfolioBlob,expectedCandidateBlob].some(s=>s!==null&&!sha(s)))throw Error("Use full lowercase commit/blob SHA values");
  if((query.offset??0)>0&&revision===null&&!session)throw Error("Later pages require the same pinned revision or index session");
  if(!session){
    if(typeof openCanonicalIndexSession!=="function")throw Error("Paste openCanonicalIndexSession and its canonical reader dependencies first");
    session=await openCanonicalIndexSession({revision});
  }
  if(!sha(session.revision)||revision!==null&&revision!==session.revision)throw Error("Inconsistent pinned index session");
  const repository="FlareZ123/sniper",rev=session.revision;
  const [p,c]=await Promise.all(["problems/README.md","results/candidate-solutions.md"].map(path=>session.client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})));
  for(const [f,expected] of [[p.result,expectedPortfolioBlob],[c.result,expectedCandidateBlob]]){
    if(!f||typeof f.content!=="string"||f.encoding!=="utf-8"||!sha(f.sha)||f.git_lfs_pointer||expected!==null&&f.sha!==expected)throw Error("Incomplete or changed canonical index; rerun discovery");
  }
  const result=candidatePortfolioNavigation(p.result.content,c.result.content,query),base="https://github.com/"+repository+"/blob/"+rev+"/";
  for(const row of result.rows){row.url=base+"problems/README.md#L"+row.line;for(const record of row.records)record.url=base+"results/candidate-solutions.md#"+record.anchor}
  return {revision:rev,blobs:{portfolio:p.result.sha,candidate:c.result.sha},...result};
}

async function testCandidatePortfolioNavigation(){
  const check=(v,m)=>{if(!v)throw Error(m)};
  const portfolio=[
    "| Problem | Status | Current result / next obligation |",
    "|---|---|---|",
    "| [A](a/README.md) | Complete candidate; A ACCEPT; priority pending | [proof](a/proof.md#lemma) [other](b/proof.md) [dossier](a/README.md) [source](a/resources/source.md) |",
    "| [A, second question](a/README.md) | Complete candidate; B ACCEPT | [proof 2](a/second%20proof.md) [pinned candidate](../results/candidate-solutions.md#entry-b-direct) |",
    "| [B](b/README.md) | Complete candidate; A ACCEPT | [unmatched](b/unique.md) |",
    "| [C](c/README.md) | Complete candidate; A ACCEPT; resolved | [dossier](c/README.md) |",
    "| [D](d/README.md) | Candidate complete; A ACCEPT; literal \\| | [d](d/proof.md) [missing](../results/candidate-solutions.md#entry-duplicate) |",
    "| [bad](z/README.md) | candidate | extra | malformed |",
    "",
    "| [detached](e/README.md) | Complete candidate | [e](e/proof.md) |"
  ].join("\r\n");
  const catalog=[
    "<a name=\"entry-a\"></a>","### A","", "[proof](../problems/a/proof.md#different) [other](../problems/b/proof.md)",
    "<!-- [hidden](../problems/b/unique.md) -->",
    "```md","<a name=\"entry-fake\"></a>","[fake](../problems/b/unique.md)","```",
    "- <a id=\"entry-a-second\"></a> [second](../problems/a/second%20proof.md)",
    "- [unanchored](../problems/b/unique.md)",
    "- <a name=\"entry-b-direct\"></a> [B](../problems/b/proof.md)",
    "- <a name=\"entry-cross\"></a> [reference](../problems/a/proof.md) [dossier](../problems/c/README.md) [source](../problems/a/resources/source.md)",
    "<a name=\"entry-duplicate\"></a>","### duplicate","[d](../problems/d/proof.md)",
    "<a name=\"entry-duplicate\"></a>","### duplicate again","[d](../problems/d/proof.md)"
  ].join("\n");
  const q={statusTerms:["complete","candidate","accept"],statusExclude:["resolved"],limit:10};
  const r=candidatePortfolioNavigation(portfolio,catalog,q);
  check(r.structure.portfolioRows===5&&r.structure.malformedRows===1&&r.structure.detachedPipeLines===1,"portfolio structure");
  check(r.structure.candidateAnchors===6&&r.structure.recognizedRecords===4&&r.structure.skippedAnchors===2,"anchor structure");
  check(r.navigation.matchingRows===4&&r.navigation.linked===2&&r.navigation.unlinked===2&&r.navigation.multipleMatches===2,"literal navigation counts");
  check(r.rows[0].rowsForSlug===2&&r.rows[0].matchingRecordCount===2&&r.rows[0].records.every(a=>a.sharedPathCount===1&&a.shared[0].path==="problems/a/proof.md"),"same-slug evidence only; distinct rows and cross references");
  check(r.rows[1].records[0].anchor==="entry-b-direct"&&r.rows[1].records[0].explicit&&r.rows[1].records[1].shared[0].path==="problems/a/second proof.md","explicit anchor and percent-decoded path");
  check(r.rows[2].matchingRecordCount===0&&r.rows[3].missingExplicit[0]==="entry-duplicate","unanchored, hidden, and duplicate exclusions");
  const pg=candidatePortfolioNavigation(portfolio,catalog,{...q,linkFilter:"multiple",limit:1});
  check(pg.page.total===2&&pg.page.nextOffset===1&&candidatePortfolioNavigation(portfolio,catalog,{...q,linkFilter:"multiple",offset:1,limit:1}).rows[0].line===4,"bounded pagination");
  let refused=0;for(const bad of [{statusTerms:[]},{limit:31},{offset:99}])try{candidatePortfolioNavigation(portfolio,catalog,{...q,...bad})}catch{refused++}
  check(refused===3,"bounds");
  const sha=n=>n.repeat(40),rev=sha("a"),p=sha("b"),c=sha("c"),calls=[];
  const session={revision:rev,client:{async mcp__GitHub__fetch_file(args){calls.push(args);return {result:{content:args.path==="problems/README.md"?portfolio:catalog,encoding:"utf-8",sha:args.path==="problems/README.md"?p:c}}}}};
  const wrapped=await candidatePortfolioReviewNavigation({revision:rev,expectedPortfolioBlob:p,expectedCandidateBlob:c,...q},session);
  check(calls.length===2&&calls.every(x=>x.ref===rev)&&wrapped.blobs.portfolio===p&&wrapped.rows[0].url.endsWith("#L3")&&wrapped.rows[0].records[0].url.includes(rev),"pinned session and URLs");
  refused=0;
  for(const bad of [{revision:sha("d")},{expectedCandidateBlob:sha("e")}])try{await candidatePortfolioReviewNavigation({...q,...bad},session)}catch{refused++}
  try{await candidatePortfolioReviewNavigation({offset:1})}catch{refused++}
  check(refused===3,"snapshot mismatch and page refusal");
  return "PASS: same-problem exact evidence joins, shared/multiple rows, explicit fragment, escaped pipe, CRLF, percent encoding, duplicate anchor, comment/fence/unanchored exclusions, bounded pagination and pinned-session mismatch";
}

if(typeof module!=="undefined"){module.exports={candidatePortfolioNavigation,candidatePortfolioReviewNavigation,testCandidatePortfolioNavigation};if(require.main===module)testCandidatePortfolioNavigation().then(console.log).catch(e=>{console.error(e);process.exitCode=1;});}
