// Read-only candidate-to-complete-ledger structural navigation. Paste the first two functions with connector_index_session.js and connector_index_snapshot.js.
// No review verdict, statement-equivalence inference, write, assignment, or solution-count decision.

function candidateCompleteRelations(candidate,complete,{anchor=null,terms=[],exclude=[],relation="related",offset=0,limit=15,maxMatches=6,maxArtifacts=4}={}){
  const valid=s=>typeof s==="string"&&!s.includes("\0")&&!s.startsWith("version https://git-lfs.github.com/spec/v1");
  const validTerms=a=>Array.isArray(a)&&a.length<=8&&a.every(t=>typeof t==="string"&&t.trim()&&t.length<=160);
  const anchorOK=a=>typeof a==="string"&&/^entry-[A-Za-z0-9._-]+$/.test(a);
  const relations=["related","crosslink","exact-pin","disjoint-pins","unpinned-path","same-path","none"];
  const int=(n,min,max)=>Number.isSafeInteger(n)&&n>=min&&n<=max;
  if(!valid(candidate)||!valid(complete)||(anchor!==null&&!anchorOK(anchor))||!validTerms(terms)||!validTerms(exclude)||!relations.includes(relation)||!int(offset,0,Number.MAX_SAFE_INTEGER)||!int(limit,1,30)||!int(maxMatches,1,12)||!int(maxArtifacts,1,8))throw Error("Supply ordinary catalog texts, optional exact candidate anchor, literal terms/exclusions, a relation, and bounded pages");
  const paths={candidate:"results/candidate-solutions.md",complete:"results/complete-solutions.md"};
  const clip=(s,n)=>{const a=Array.from(s);return a.slice(0,n).join("")+(a.length>n?"…":"")};
  const normalize=s=>s.normalize("NFC").toLowerCase();
  const want=terms.map(t=>normalize(t.trim())),not=exclude.map(t=>normalize(t.trim()));
  const marker=/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g;
  const heading=s=>/^ {0,3}(#{1,6})[ \t]+(.+)$/.exec(s);
  function visible(markdown){
    let fence=null,comment=false;
    return markdown.split(/\r\n|\n|\r/).map(line=>{
      if(fence){const m=/^ {0,3}(`{3,}|~{3,})/.exec(line);if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!line.slice(m[0].length).trim())fence=null;return ""}
      let out="",i=0;
      while(i<line.length){
        if(comment){const j=line.indexOf("-->",i);if(j<0)return out;comment=false;i=j+3;out+=" "}
        else{const j=line.indexOf("<!--",i);if(j<0){out+=line.slice(i);break}out+=line.slice(i,j);comment=true;i=j+4}
      }
      const m=/^ {0,3}(`{3,}|~{3,})/.exec(out);
      if(m&&!comment){fence=m[1];return ""}
      return out;
    });
  }
  function local(raw,source){
    const i=raw.indexOf("#");
    const bare=i<0?raw:raw.slice(0,i);
    let rel,frag;
    try{rel=decodeURIComponent(bare);frag=i<0?null:decodeURIComponent(raw.slice(i+1))}catch{return null}
    if(/[\\\0?]/.test(rel)||rel.startsWith("/")||/^[A-Za-z][A-Za-z0-9+.-]*:/.test(rel))return null;
    if(!rel)return {path:source,fragment:frag};
    const parts=source.split("/").slice(0,-1);
    for(const p of rel.split("/")){if(!p||p===".")continue;if(p===".."){if(!parts.length)return null;parts.pop()}else parts.push(p)}
    return {path:parts.join("/"),fragment:frag};
  }
  function artifact(path){
    const m=/^problems\/[A-Za-z0-9][A-Za-z0-9_.-]*\/(.+)$/.exec(path);
    return !!m&&!m[1].startsWith("resources/")&&!/(?:^|\/)README\.md$/i.test(m[1]);
  }
  function codeRanges(line){
    const runs=[...line.matchAll(/`+/g)],ranges=[];
    for(let i=0;i<runs.length;i++){
      const n=runs[i][0].length;let j=i+1;
      while(j<runs.length&&runs[j][0].length!==n)j++;
      if(j<runs.length){ranges.push([runs[i].index,runs[j].index+n]);i=j}
    }
    return ranges;
  }
  function links(line,source,lineNo){
    const spans=codeRanges(line),found=[];
    for(const m of line.matchAll(/\[([^\[\]\r\n]+)\]\(([^()\s]+)\)/g)){
      const start=m.index;
      if(spans.some(([a,b])=>start>=a&&start<b)||line[start-1]==="!")continue;
      let bs=0;while(line[start-1-bs]==="\\")bs++;if(bs%2)continue;
      const t=local(m[2],source);if(!t)continue;
      const tail=line.slice(start+m[0].length);
      // Explicit blob syntax is distinguished from a bare adjacent code span.
      const explicit=/^[ \t]*(?:[,;][ \t]*|\([ \t]*)?`?(?:at[ \t]+)?(?:(?:exact|pinned)[ \t]+)?blob[ \t]+`?([0-9a-f]{40})(?![0-9a-f])`?/i.exec(tail);
      const adjacent=/^[ \t]+`([0-9a-f]{40})`(?!`)/i.exec(tail);
      const pin=explicit?{hash:explicit[1].toLowerCase(),syntax:"explicit-blob"}:adjacent?{hash:adjacent[1].toLowerCase(),syntax:"adjacent-code"}:null;
      found.push({...t,line:lineNo,label:clip(m[1],120),pin});
    }
    return found;
  }
  function parse(markdown,key){
    const lines=visible(markdown),markers=[],counts=new Map(),positions=new Map(),records=new Map(),byAnchor=new Map(),skips=[];
    for(let i=0;i<lines.length;i++){
      const spans=codeRanges(lines[i]);
      for(const m of lines[i].matchAll(marker)){
        if(spans.some(([a,b])=>m.index>=a&&m.index<b))continue;
        markers.push({anchor:m[1],literal:m[0],column:m.index,i});counts.set(m[1],(counts.get(m[1])??0)+1);positions.set(i,(positions.get(i)??0)+1);
      }
    }
    const next=(a,b)=>{for(let k=a;k<b;k++)if(lines[k].trim())return k;return -1};
    const unique=m=>counts.get(m.anchor)===1&&positions.get(m.i)===1;
    for(let j=0;j<markers.length;j++){
      // Consecutive unique standalone markers, possibly preceding an anchored
      // top-level bullet or heading, are navigation aliases for one structural
      // section. This does not identify their source statements.
      const group=[markers[j]];
      while(j+1<markers.length){
        const prev=group[group.length-1],following=markers[j+1];
        if(!unique(prev)||!unique(following)||following.i<=prev.i||lines[prev.i].trim()!==prev.literal||next(prev.i+1,following.i)>=0)break;
        const followingLine=lines[following.i],followingRest=followingLine.replace(following.literal,"");
        if(followingLine.trim()!==following.literal&&!/^ {0,3}[-*+] +/.test(followingLine)&&!heading(followingRest))break;
        group.push(following);j++;
      }
      const m=group[group.length-1],i=m.i;
      const skip=reason=>{for(const a of group)skips.push({anchor:a.anchor,line:a.i+1,reason})};
      if(!unique(m)){skip("ambiguous anchor");continue}
      const pre=lines[i].slice(0,m.column).trim();
      const remainder=lines[i].replace(m.literal,"").trim();
      // A single visible marker on a top-level bullet or heading may follow
      // the title, as in older compact ledger records.
      if(pre&&!/^ {0,3}[-*+] +/.test(lines[i])&&!heading(lines[i].replace(m.literal,""))){skip("unsupported inline anchor");continue}
      const stop=markers[j+1]?.i??lines.length;
      let first=i,head=heading(lines[i].replace(m.literal,"")),title="",opening="",end=stop;
      if(!remainder){first=next(i+1,stop);if(first<0){skip("empty or alias anchor");continue}head=heading(lines[first])}
      if(head){
        title=head[2].trim();
        const body=next(first+1,stop);
        opening=body<0?"":lines[body].trim();
        for(let k=first+1;k<stop;k++){const h=heading(lines[k]);if(h&&h[1].length<=head[1].length){end=k;break}}
        if(body>=end)opening="";
      }else{
        opening=(first===i?lines[i].replace(m.literal,""):lines[first]).trim();
        // Non-heading records own only their line and indented continuation,
        // never the next unanchored top-level paragraph or bullet.
        end=first+1;
        for(let k=first+1;k<stop;){
          let q=k;while(q<stop&&!lines[q].trim())q++;
          if(q===stop||!/^(?: {2,}|\t)\S/.test(lines[q]))break;
          end=q+1;k=q+1;
        }
      }
      const r={anchor:m.anchor,line:i+1,aliases:group.slice(0,-1).map(a=>({anchor:a.anchor,line:a.i+1})),endLine:end,title,opening,artifacts:new Map(),pointers:new Set()};
      for(let k=first;k<end;k++)for(const l of links(lines[k],paths[key],k+1)){
        if(l.path===paths[key==="candidate"?"complete":"candidate"]&&anchorOK(l.fragment))r.pointers.add(l.fragment);
        if(!artifact(l.path))continue;
        if(!r.artifacts.has(l.path))r.artifacts.set(l.path,[]);
        const arr=r.artifacts.get(l.path);
        if(!arr.some(a=>a.line===l.line&&a.label===l.label&&a.pin?.hash===l.pin?.hash&&a.pin?.syntax===l.pin?.syntax))arr.push({line:l.line,label:l.label,pin:l.pin});
      }
      records.set(r.anchor,r);
      for(const a of group)byAnchor.set(a.anchor,r);
    }
    return {records,byAnchor,visibleNames:counts,structure:{visibleAnchors:markers.length,recognizedRecords:records.size,aliasAnchors:byAnchor.size-records.size,skippedAnchors:skips.length,skippedExamples:skips.slice(0,12)}};
  }
  const ca=parse(candidate,"candidate"),co=parse(complete,"complete"),byArtifact=new Map(),backlinks=new Map();
  for(const r of co.records.values()){
    for(const path of r.artifacts.keys()){if(!byArtifact.has(path))byArtifact.set(path,[]);byArtifact.get(path).push(r)}
    for(const a of r.pointers){
      const target=ca.byAnchor.get(a);if(!target)continue;
      if(!backlinks.has(target.anchor))backlinks.set(target.anchor,[]);
      backlinks.get(target.anchor).push({record:r,fragment:a});
    }
  }
  function compare(path,left,right){
    const hashes=a=>[...new Set(a.flatMap(x=>x.pin?[x.pin.hash]:[]))].sort();
    const l=hashes(left),r=hashes(right),shared=l.filter(x=>r.includes(x));
    const type=shared.length?"exact-pin":l.length&&r.length?"disjoint-pins":"unpinned-path";
    return {path,type,sharedHashCount:shared.length,candidateHashCount:l.length,completeHashCount:r.length,sharedHashes:shared.slice(0,8),candidateHashes:l.slice(0,8),completeHashes:r.slice(0,8),candidateOccurrenceCount:left.length,completeOccurrenceCount:right.length,candidateOccurrences:left.slice(0,4),completeOccurrences:right.slice(0,4)};
  }
  const rows=[],summary={selectedCandidates:0,relatedCandidates:0,crosslinkCandidates:0,exactPinCandidates:0,disjointPinCandidates:0,unpinnedPathCandidates:0,unrelatedCandidates:0,candidatesWithUnresolvedCompleteAnchors:0,candidatesWithMissingCompleteAnchors:0};
  for(const r of ca.records.values()){
    if(anchor!==null&&ca.byAnchor.get(anchor)!==r)continue;
    const opening=normalize(clip(r.title+" "+r.opening,640));
    if(!want.every(t=>opening.includes(t))||not.some(t=>opening.includes(t)))continue;
    summary.selectedCandidates++;
    const matches=new Map(),unresolved=[];
    const get=s=>{if(!matches.has(s.anchor))matches.set(s.anchor,{record:s,forward:false,reverse:false,forwardFragments:[],reverseFragments:[],artifacts:[]});return matches.get(s.anchor)};
    for(const a of r.pointers){const s=co.byAnchor.get(a);if(s){const hit=get(s);hit.forward=true;hit.forwardFragments.push(a)}else unresolved.push(a)}
    for(const {record,fragment} of backlinks.get(r.anchor)??[]){const hit=get(record);hit.reverse=true;hit.reverseFragments.push(fragment)}
    for(const [path,left] of r.artifacts)for(const s of byArtifact.get(path)??[])get(s).artifacts.push(compare(path,left,s.artifacts.get(path)));
    const pairs=[...matches.values()].map(m=>{
      m.artifacts.sort((a,b)=>["exact-pin","disjoint-pins","unpinned-path"].indexOf(a.type)-["exact-pin","disjoint-pins","unpinned-path"].indexOf(b.type)||a.path.localeCompare(b.path));
      const kinds=[...(m.forward||m.reverse?["crosslink"]:[]),...(m.artifacts.length?["same-path"]:[]),...new Set(m.artifacts.map(a=>a.type))];
      return {...m,kinds};
    }).sort((a,b)=>Number(b.kinds.includes("exact-pin"))-Number(a.kinds.includes("exact-pin"))||Number(b.kinds.includes("crosslink"))-Number(a.kinds.includes("crosslink"))||b.artifacts.length-a.artifacts.length||a.record.line-b.record.line);
    if(pairs.length)summary.relatedCandidates++;else summary.unrelatedCandidates++;
    if(unresolved.length)summary.candidatesWithUnresolvedCompleteAnchors++;
    if(unresolved.some(a=>!co.visibleNames.has(a)))summary.candidatesWithMissingCompleteAnchors++;
    for(const [type,field] of [["crosslink","crosslinkCandidates"],["exact-pin","exactPinCandidates"],["disjoint-pins","disjointPinCandidates"],["unpinned-path","unpinnedPathCandidates"]])if(pairs.some(p=>p.kinds.includes(type)))summary[field]++;
    const picked=relation==="related"?pairs:relation==="none"?[]:pairs.filter(p=>p.kinds.includes(relation));
    if(relation==="none"?pairs.length>0:!picked.length)continue;
    rows.push({anchor:r.anchor,line:r.line,aliases:r.aliases.slice(0,8),aliasCount:r.aliases.length,endLine:r.endLine,title:clip(r.title,160),opening:clip(r.opening,320),directArtifactPaths:r.artifacts.size,allRelatedRecords:pairs.length,matchingRecords:picked.length,unresolvedCompleteAnchors:unresolved.slice(0,8),unresolvedCompleteAnchorDetails:unresolved.slice(0,8).map(a=>({anchor:a,reason:co.visibleNames.has(a)?"ambiguous-or-unsupported":"not-visible"})),matches:picked.slice(0,maxMatches).map(p=>({anchor:p.record.anchor,line:p.record.line,aliases:p.record.aliases.slice(0,8),aliasCount:p.record.aliases.length,endLine:p.record.endLine,title:clip(p.record.title,160),opening:clip(p.record.opening,240),relations:p.kinds,candidateLinksToComplete:p.forward,completeLinksToCandidate:p.reverse,candidateLinkFragments:p.forwardFragments.slice(0,8),completeLinkFragments:p.reverseFragments.slice(0,8),sharedPathCount:p.artifacts.length,artifacts:p.artifacts.slice(0,maxArtifacts)}))});
  }
  if(anchor!==null&&!ca.byAnchor.has(anchor))throw Error("Requested candidate anchor absent, ambiguous, or unsupported");
  if(offset>rows.length)throw Error("Offset exceeds selected record count at this revision");
  return {query:{anchor,terms,exclude,relation},structure:{candidate:ca.structure,complete:co.structure},summary,page:{offset,limit,total:rows.length,nextOffset:offset+limit<rows.length?offset+limit:null},rows:rows.slice(offset,offset+limit),note:"Structural navigation only. Exact cross-catalog fragments and shared local artifact paths are literal witnesses, not original-statement identity. Hashes are unverified catalog text (explicit blob syntax and adjacent code spans distinguished), not live artifact pins or proof verdicts. Shared source, certificate, review, companion or manuscript artifacts can occur across distinct originals; disjoint hashes may be intentional revisions. Consecutive unique standalone aliases (including before an anchored bullet or heading) share one structural record; aliases are not statement identities. Fences/comments, inline-code examples, resource/README paths, external/complex links, unanchored material, detail-shard content and unsupported/ambiguous records are excluded. No match is not absence of review or promotion; no status, count, assignment or approval follows."};
}

async function candidateCompleteNavigation({revision=null,expectedCandidateBlob=null,expectedCompleteBlob=null,...query}={},session=null){
  const sha=s=>typeof s==="string"&&/^[a-f0-9]{40}$/.test(s);
  if([revision,expectedCandidateBlob,expectedCompleteBlob].some(s=>s!==null&&!sha(s)))throw Error("Use full lowercase commit/blob SHA values");
  if((query.offset??0)>0&&revision===null&&!session)throw Error("Later pages require the same pinned revision or index session");
  if(!session){if(typeof openCanonicalIndexSession!=="function")throw Error("Paste openCanonicalIndexSession and its canonical reader dependencies first");session=await openCanonicalIndexSession({revision})}
  if(!sha(session.revision)||(revision!==null&&revision!==session.revision))throw Error("Inconsistent pinned index session");
  const repo="FlareZ123/sniper",rev=session.revision;
  const [c,l]=await Promise.all(["results/candidate-solutions.md","results/complete-solutions.md"].map(path=>session.client.mcp__GitHub__fetch_file({repository_full_name:repo,path,ref:rev})));
  for(const [f,expected] of [[c.result,expectedCandidateBlob],[l.result,expectedCompleteBlob]])if(!f||typeof f.content!=="string"||f.encoding!=="utf-8"||!sha(f.sha)||f.git_lfs_pointer||expected!==null&&f.sha!==expected)throw Error("Incomplete or changed canonical index; rerun discovery");
  const result=candidateCompleteRelations(c.result.content,l.result.content,query),base="https://github.com/"+repo+"/blob/"+rev+"/results/";
  for(const row of result.rows){row.url=base+"candidate-solutions.md#"+row.anchor;for(const m of row.matches)m.url=base+"complete-solutions.md#"+m.anchor}
  return {revision:rev,blobs:{candidate:c.result.sha,complete:l.result.sha},...result};
}

async function testCandidateCompleteNavigation(){
  const check=(v,m)=>{if(!v)throw Error(m)};
  const h=n=>n.repeat(40),a=h("a"),b=h("b"),c=h("c"),marker=n=>`<a name="entry-${n}"></a>`;
  const link=(slug,name)=>`[${name}](../problems/${slug}/${name}.md)`;
  const cand=[
    marker("same"),"### Same candidate","**A ACCEPT; B pending.** "+link("alpha","proof")+" `"+a+"` "+link("alpha","review")+" blob `"+b+"` [ledger](complete-solutions.md#entry-complete-a)",
    "<!-- "+link("hidden","proof")+" `"+c+"` -->","```md",marker("fake"),link("hidden","proof"),"```",
    marker("different"),"### Revised candidate",link("alpha","proof")+" `"+c+"`",
    "- "+marker("unpinned")+" [other](../problems/beta/encoded%20proof.md)",
    "- [unanchored](../problems/hidden/proof.md) `"+c+"`",
    marker("redirect")+" [moved](complete-solutions.md#entry-complete-b)",
    marker("reverse"),"### Reverse only","No local evidence.",
    marker("none"),"### Unrelated",link("alpha","not-shared")+" [source](../problems/beta/resources/source.md) [readme](../problems/beta/README.md) `["+ "code](../problems/beta/encoded%20proof.md)`",
    marker("dup"),"### Duplicate",link("alpha","proof"),marker("dup"),"### Duplicate again",link("alpha","proof"),
    marker("unresolved")+" [bad pointer](complete-solutions.md#entry-absent)"
  ].join("\r\n");
  const ledger=[
    marker("complete-a"),"### Accepted A",link("alpha","proof")+" exact blob `"+a+"` "+link("alpha","review")+" `"+b+"`",
    "- "+marker("complete-b")+" [proof](../problems/beta/encoded%20proof.md) `"+c+"` [source](../problems/beta/resources/source.md) [readme](../problems/beta/README.md) [candidate](candidate-solutions.md#entry-reverse)",
    marker("hidden"),"### Hidden",link("hidden","proof")+" `"+c+"`"
  ].join("\n");
  const r=candidateCompleteRelations(cand,ledger,{limit:30});
  check(r.structure.candidate.visibleAnchors===9&&r.structure.candidate.recognizedRecords===7&&r.structure.candidate.skippedAnchors===2,"anchor coverage");
  check(r.summary.selectedCandidates===7&&r.summary.relatedCandidates===5&&r.summary.exactPinCandidates===1&&r.summary.disjointPinCandidates===1&&r.summary.unpinnedPathCandidates===1&&r.summary.crosslinkCandidates===3&&r.summary.unrelatedCandidates===2&&r.summary.candidatesWithUnresolvedCompleteAnchors===1,"relation counts");
  const same=r.rows.find(x=>x.anchor==="entry-same").matches[0];
  check(same.anchor==="entry-complete-a"&&same.candidateLinksToComplete&&!same.completeLinksToCandidate&&same.artifacts.length===2&&same.artifacts[0].candidateOccurrences[0].pin.syntax==="adjacent-code"&&same.artifacts[0].completeOccurrences[0].pin.syntax==="explicit-blob","exact hash and syntax distinction");
  check(r.rows.find(x=>x.anchor==="entry-unpinned").allRelatedRecords===1&&r.rows.find(x=>x.anchor==="entry-unpinned").matches[0].artifacts[0].path.endsWith("encoded proof.md"),"percent-decoded path and unanchored isolation");
  check(r.rows.find(x=>x.anchor==="entry-reverse").matches[0].completeLinksToCandidate,"reverse pointer");
  const none=candidateCompleteRelations(cand,ledger,{relation:"none",limit:1});
  check(none.page.total===2&&none.page.nextOffset===1&&candidateCompleteRelations(cand,ledger,{relation:"none",offset:1}).rows[0].unresolvedCompleteAnchors[0]==="entry-absent","unrelated paging and unresolved anchor");
  check(candidateCompleteRelations(cand,ledger,{terms:["B pending"],relation:"exact-pin"}).page.total===1,"bounded literal opening query");
  check(candidateCompleteRelations(cand,ledger,{anchor:"entry-different",relation:"disjoint-pins"}).rows[0].matches[0].artifacts[0].sharedHashes.length===0,"revision disjunction");
  const ac=[marker("alias-c"),marker("primary-c"),"### Aliased",link("alpha","proof")+" [ledger](complete-solutions.md#entry-alias-l)",
    marker("trailing-alias-c"),"- **Trailing anchor** "+marker("trailing-c")+" "+link("beta","proof"),
    "- "+marker("hidden-code-owner")+" `"+marker("fake-code")+"` no links."].join("\n");
  const al=[marker("alias-l"),marker("primary-l"),"### Aliased ledger",link("alpha","proof")+" [candidate](candidate-solutions.md#entry-alias-c)",
    "- **Trailing ledger** "+marker("trailing-l")+" "+link("beta","proof")].join("\n");
  const ar=candidateCompleteRelations(ac,al,{limit:30});
  check(ar.structure.candidate.visibleAnchors===5&&ar.structure.candidate.aliasAnchors===2&&ar.structure.candidate.recognizedRecords===3&&ar.structure.complete.aliasAnchors===1,"alias and trailing anchor coverage");
  const alias=candidateCompleteRelations(ac,al,{anchor:"entry-alias-c"}).rows[0];
  check(alias.anchor==="entry-primary-c"&&alias.aliases[0].anchor==="entry-alias-c"&&alias.matches[0].anchor==="entry-primary-l"&&alias.matches[0].candidateLinkFragments[0]==="entry-alias-l"&&alias.matches[0].completeLinkFragments[0]==="entry-alias-c","alias-resolved explicit directions");
  check(ar.rows.find(x=>x.anchor==="entry-trailing-c").matches[0].anchor==="entry-trailing-l"&&candidateCompleteRelations(ac,al,{anchor:"entry-trailing-alias-c"}).rows[0].anchor==="entry-trailing-c","trailing markers and preceding aliases on top-level bullets");
  let refused=0;for(const q of [{anchor:"entry-dup"},{offset:99},{limit:31}])try{candidateCompleteRelations(cand,ledger,q)}catch{refused++}
  check(refused===3,"fail-closed bounds and ambiguous anchor");
  const rev=h("1"),cb=h("2"),lb=h("3"),calls=[];
  const session={revision:rev,client:{async mcp__GitHub__fetch_file(args){calls.push(args);return {result:{content:args.path.includes("candidate")?cand:ledger,encoding:"utf-8",sha:args.path.includes("candidate")?cb:lb}}}}};
  const wrapped=await candidateCompleteNavigation({revision:rev,expectedCandidateBlob:cb,expectedCompleteBlob:lb,anchor:"entry-same"},session);
  check(calls.length===2&&calls.every(a=>a.ref===rev)&&wrapped.blobs.complete===lb&&wrapped.rows[0].url.endsWith("#entry-same")&&wrapped.rows[0].matches[0].url.includes(rev),"pinned session and URLs");
  refused=0;for(const q of [{revision:h("4")},{expectedCompleteBlob:h("5")}])try{await candidateCompleteNavigation(q,session)}catch{refused++}
  try{await candidateCompleteNavigation({offset:1})}catch{refused++}
  check(refused===3,"pinned mismatch and page refusal");
  return "PASS: exact/disjoint/unpinned artifact relations, forward/reverse fragments, duplicate/alias/trailing anchors, comments/fences/inline code/unanchored exclusions, URI decoding, bounded pagination and immutable session guards";
}

if(typeof module!=="undefined"){module.exports={candidateCompleteRelations,candidateCompleteNavigation,testCandidateCompleteNavigation};if(require.main===module)testCandidateCompleteNavigation().then(console.log).catch(e=>{console.error(e);process.exitCode=1;});}
