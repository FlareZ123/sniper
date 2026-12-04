// Read-only candidate review navigation. Paste with connector_index_snapshot.js; see docs/research-lookup.md.
// Literal queries only: never treats the catalog as a verdict, queue claim, or distinct solution count.

function candidateLeadSearch(markdown,{terms=[],exclude=[],scope="lead",caseSensitive=false,offset=0,limit=15,leadCodePoints=320,openingCodePoints=640}={}){
  if(typeof markdown!=="string"||markdown.includes("\0")||markdown.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Expected ordinary candidate catalog text");
  const validTerms=a=>Array.isArray(a)&&a.length<=8&&a.every(x=>typeof x==="string"&&x.trim().length>0&&x.length<=160);
  if(!validTerms(terms)||!terms.length||!validTerms(exclude)||!["lead","opening","record"].includes(scope)||typeof caseSensitive!=="boolean"||!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>30||!Number.isSafeInteger(leadCodePoints)||leadCodePoints<80||leadCodePoints>640||!Number.isSafeInteger(openingCodePoints)||openingCodePoints<80||openingCodePoints>1200)throw Error("Supply 1..8 literal terms, optional exclusions, lead/opening/record scope, offset >= 0, limit 1..30, leadCodePoints 80..640 and openingCodePoints 80..1200");
  const lines=markdown.split(/\r\n|\n|\r/),visible=Array(lines.length).fill(true),markers=[],counts=new Map(),positions=new Map();
  let fence=null;
  for(let i=0;i<lines.length;i++){
    const fm=/^ {0,3}(`{3,}|~{3,})/.exec(lines[i]);
    if(fence){visible[i]=false;if(fm&&fm[1][0]===fence[0]&&fm[1].length>=fence.length&&!lines[i].slice(fm[0].length).trim())fence=null;continue;}
    if(fm){fence=fm[1];visible[i]=false;continue;}
    for(const a of lines[i].matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)){
      markers.push({anchor:a[1],literal:a[0],line:i});counts.set(a[1],(counts.get(a[1])||0)+1);positions.set(i,(positions.get(i)||0)+1);
    }
  }
  const norm=s=>caseSensitive?s.normalize("NFC"):s.normalize("NFC").toLowerCase(),want=terms.map(s=>norm(s.trim())),not=exclude.map(s=>norm(s.trim()));
  const clip=(s,n)=>{const a=Array.from(s);return a.slice(0,n).join("")+(a.length>n?"…":"")};
  const match=s=>{const n=norm(s);return want.every(t=>n.includes(t))&&!not.some(t=>n.includes(t));};
  const heading=s=>/^ {0,3}(#{1,6})[ \t]+(.+)$/.exec(s);
  const bullet=s=>/^[-*+] +/.test(s);
  const unmark=s=>s.replace(/<a (?:name|id)="entry-[A-Za-z0-9._-]+"><\/a>/g,"").trim();
  const nextVisible=(start,end)=>{for(let i=start;i<end;i++)if(visible[i]&&lines[i].trim())return i;return -1;};
  const hits=[],skipped=[],seenRanges=new Set();let recognized=0,leadBold=0,leadPlain=0;
  for(let j=0;j<markers.length;j++){
    const m=markers[j],i=m.line;
    if(counts.get(m.anchor)!==1||positions.get(i)!==1){skipped.push({anchor:m.anchor,line:i+1,reason:"ambiguous anchor"});continue;}
    let end=markers[j+1]?.line??lines.length, title="",start=i,body=i,level=0,kind="inline";
    if(lines[i].trim()===m.literal){
      const k=nextVisible(i+1,end);
      if(k<0){skipped.push({anchor:m.anchor,line:i+1,reason:"empty or consecutive anchor"});continue;}
      const h=heading(lines[k]);
      if(h){title=h[2].trim();level=h[1].length;body=nextVisible(k+1,end);kind="heading-after-anchor";}
      else{
        let p=i-1;while(p>=0&&!lines[p].trim())p--;
        const prev=p>=0&&visible[p]?heading(lines[p]):null;
        // A previous heading belongs here only if no intervening nonblank line.
        if(prev){title=prev[2].trim();level=prev[1].length;start=p;kind="heading-before-anchor";}
        else kind="standalone-anchor";
        body=k;
      }
    }else{
      const h=heading(unmark(lines[i]));
      if(h){title=h[2];level=h[1].length;body=nextVisible(i+1,end);kind="inline-heading";}
    }
    if(body<0||body>=end||!visible[body]||heading(lines[body])&&body!==i){
      skipped.push({anchor:m.anchor,line:i+1,reason:"no recognized body"});continue;
    }
    // Stop at a new equal/higher heading or (for inline records) next
    // unanchored top-level bullet. Do not borrow the next record's text.
    for(let k=body+1;k<end;k++){
      if(!visible[k])continue;
      const h=heading(lines[k]);
      if((h&&(!level||h[1].length<=level))||(!level&&bullet(lines[k]))){end=k;break;}
    }
    if(end<=body){skipped.push({anchor:m.anchor,line:i+1,reason:"empty body range"});continue;}
    const rangeKey=start+":"+end;
    if(seenRanges.has(rangeKey)){skipped.push({anchor:m.anchor,line:i+1,reason:"duplicate range"});continue;}
    seenRanges.add(rangeKey);recognized++;
    let first=unmark(lines[body]).replace(/^[-*+] +/,"").trim();
    // Prefer a literal explicit status field. Otherwise the first bold span
    // is a lead (often a title, not a status), not a parsed verdict.
    const explicit=/^(?:\*\*(?:Status|status):\*\*|\*\*(?:Status|status)\*\*:)\s*(.*)$/.exec(first)
       || /;\s*\*\*(?:Status|status):\*\*\s*(.*)$/.exec(first);
    const bold=/^\*\*([^*\n]+)\*\*/.exec(first);
    let lead,leadKind;
    if(explicit){lead=explicit[1].split(/;\s*\*\*[^*]+\*\*/)[0];leadKind="explicit-status-field";leadBold++;}
    else if(bold){lead=bold[1];leadKind="leading-bold-span";leadBold++;}
    else {lead=first;leadKind="plain-body-prefix";leadPlain++;}
    const leadChars=Array.from(lead),boundedLead=leadChars.slice(0,leadCodePoints).join("");
    const scopeText=title?title+"\n"+boundedLead:boundedLead;
    // The opening scope preserves a literal first-body prefix, but excludes
    // generated evidence inventories from the documented shard planners.
    // It does not interpret status, follow links, or merge later body lines.
    const inventoryMarkers=[
      " Evidence and exact pins (original order; full associations in linked account): ",
      " Evidence and exact pins (original order): ",
      " Selected direct evidence and exact pins (additional evidence in the linked full account): "
    ];
    const boundaries=inventoryMarkers.map(m=>first.indexOf(m)).filter(n=>n>=0);
    const openingBody=boundaries.length?first.slice(0,Math.min(...boundaries)):first;
    const openingChars=Array.from(openingBody),boundedOpening=openingChars.slice(0,openingCodePoints).join("");
    const openingScope=title?title+"\n"+boundedOpening:boundedOpening;
    const matchedLines=[];
    if(scope==="lead"||scope==="opening"){if(!match(scope==="lead"?scopeText:openingScope))continue;matchedLines.push(body);}
    else {
      // All requested terms must co-occur on the same visible line.
      // This avoids combining unrelated claims from different paragraphs.
      for(let k=start;k<end;k++)if(visible[k]&&match(unmark(lines[k])))matchedLines.push(k);
      if(!matchedLines.length)continue;
    }
    const localLinks=[],seen=new Set();
    for(let k=body;k<end&&localLinks.length<6;k++){
      if(!visible[k])continue;
      for(const l of lines[k].matchAll(/\[([^\]\n]+)\]\((\.\.\/problems\/[^()\s]+)\)/g)){
        if(seen.has(l[2]))continue;
        seen.add(l[2]);localLinks.push({label:clip(l[1],100),target:l[2]});
        if(localLinks.length===6)break;
      }
    }
    const witness=matchedLines[0],raw=unmark(lines[witness]),pos=Math.max(0,norm(raw).indexOf(want[0])-55);
    hits.push({anchor:m.anchor,anchorLine:i+1,range:{startLine:start+1,endLine:end,kind},title:clip(title,180),lead:clip(lead,leadCodePoints),leadKind,leadTruncated:leadChars.length>leadCodePoints,matchingLineCount:matchedLines.length,leadLine:body+1,
      ...(scope==="record"?{firstMatchingLine:witness+1,matchingPreview:(pos?"…":"")+clip(raw.slice(pos),280)}:{}),
      ...(scope==="opening"?{opening:clip(openingBody,openingCodePoints),openingTruncated:openingChars.length>openingCodePoints,inventoryExcluded:boundaries.length>0}:{}),localLinks});
  }
  if(offset>hits.length)throw Error("Offset exceeds matching record count");
  return {query:{terms,exclude,scope,caseSensitive,leadCodePoints,openingCodePoints},structure:{visibleAnchors:markers.length,recognized,leadingBoldOrExplicit:leadBold,plainLead:leadPlain,skippedCount:skipped.length,skippedExamples:skipped.slice(0,12)},page:{offset,limit,total: hits.length,nextOffset:offset+limit<hits.length?offset+limit:null},entries:hits.slice(offset,offset+limit),
    scopeNote:"Literal navigation of recognized anchored records, not candidate classification. Case-insensitive by default; caseSensitive:true matches exact case. Lead means heading plus bounded first bold/status span or plain body prefix; opening means heading plus a bounded literal first-body prefix, stopping before a recognized generated evidence inventory; record terms co-occur on one visible line. Companion mentions, exclusions, aliases, unanchored text and skipped layouts require human judgment. Local links are first six literal relative Markdown targets, not verified proof/review links. No match is not absence of a candidate."};
}

async function candidateReviewLeads({revision=null,expectedBlob=null,...query}={},client=tools,reader=typeof canonicalIndexSnapshot==="function"?canonicalIndexSnapshot:null){
  const path="results/candidate-solutions.md",repository="FlareZ123/sniper",sha=s=>typeof s==="string"&&/^[a-f0-9]{40}$/.test(s);
  if(revision!==null&&!sha(revision)||expectedBlob!==null&&!sha(expectedBlob))throw Error("Use full lowercase commit/blob SHA");
  if((query.offset??0)>0&&revision===null&&expectedBlob===null)throw Error("Later pages require the discovery revision or exact blob");
  if(typeof reader!=="function")throw Error("Paste canonicalIndexSnapshot and its companion functions from connector_index_snapshot.js first");
  const snap=await reader({path,revision,expectedBlob},client);
  if(snap.path!==path||!sha(snap.revision)||!sha(snap.sha)||(revision!==null&&snap.revision!==revision)||(expectedBlob!==null&&snap.sha!==expectedBlob)||snap.encoding!=="utf-8")throw Error("Inconsistent candidate snapshot");
  const result=candidateLeadSearch(snap.content,query);
  return {revision:snap.revision,blob:snap.sha,path, ...result,entries:result.entries.map(e=>({...e,url:`https://github.com/${repository}/blob/${snap.revision}/${path}#L${e.anchorLine}`,localLinks:e.localLinks}))};
}

function testCandidateLeadSearch(){
  const m=(n,a="name")=>`<a ${a}="entry-${n}"></a>`;
  const text=[
    "# Candidates",m("a"),"### First problem","","**Complete candidate; A ACCEPT, B pending.** [Proof](../problems/a/proof.md)","",
    m("promoted"),"### Promoted","","**Original internally verified.** Companion: B pending.","",
    "- "+m("b")+" **Second problem; B pending.** [Proof](../problems/b/proof.md)","",
    m("c","id"),"## Third","","- **Agent:** Agent2; **status:** complete candidate; B pending.","",
    "```md",m("fake"),"### Fake","**B pending.**","```","",
    m("dup"),"### Duplicate 1","**B pending.**",m("dup"),"### Duplicate 2","**B pending.**",
    m("alias"),m("actual"),"### Actual","**B pending.**",
    m("plain"),"### Plain","Complete candidate; B pending. "+"α".repeat(900),
    m("separate"),"### Separate","Complete candidate.","B pending.","",
    "## Unrelated section","B pending."
  ].join("\r\n");
  const r=candidateLeadSearch(text,{terms:["B pending"],exclude:["internally verified"],limit:30});
  const anchors=r.entries.map(e=>e.anchor).join(",");
  // Promoted's companion cannot match a leading bold span.
  if(anchors!=="entry-a,entry-b,entry-c,entry-actual,entry-plain")throw Error("Lead selection regression: "+anchors);
  if(candidateLeadSearch(text,{terms:["b pending"],caseSensitive:true}).entries.length)throw Error("Case-sensitive query ignored");
  if(r.entries[0].localLinks[0].target!=="../problems/a/proof.md"||r.entries[2].leadKind!=="explicit-status-field"||r.structure.skippedCount!==3||!r.entries.find(e=>e.anchor==="entry-plain").leadTruncated)throw Error("Link, explicit status, skip, or bounded preview regression");
  const full=candidateLeadSearch(text,{scope:"record",terms:["B pending"],limit:30});
  if(!full.entries.some(e=>e.anchor==="entry-promoted")||!full.entries.some(e=>e.anchor==="entry-separate")||full.entries.some(e=>e.anchor==="entry-fake"))throw Error("Record selection regression");
  const co=candidateLeadSearch(text,{scope:"record",terms:["complete candidate","B pending"],limit:30});
  if(co.entries.some(e=>e.anchor==="entry-separate"))throw Error("Cross-line conflation");
  const p=candidateLeadSearch(text,{terms:["B pending"],exclude:["internally verified"],offset:1,limit:2});
  if(p.page.nextOffset!==3||p.entries[0].anchor!=="entry-b")throw Error("Pagination regression");
  const openingText=[
    m("opening"),"### Opening title","**Candidate proof.** A ACCEPT; B pending. Evidence and exact pins (original order; full associations in linked account): [review with incidental HOLD](../problems/example/review.md).",
    "- "+m("promoted-opening")+" **Original internally verified.** A ACCEPT; B pending for companion.",
    "- "+m("inventory-only")+" **Candidate proof.** Source pending. Selected direct evidence and exact pins (additional evidence in the linked full account): [A ACCEPT; B pending](../problems/example/other.md).",
    m("separate-opening"),"### Separate","**Candidate proof.** A ACCEPT.","B pending.",
    m("long-opening"),"### Long","**Candidate.** "+"α".repeat(90)+" B pending."
  ].join("\r\n");
  const oq={scope:"opening",terms:["A ACCEPT","B pending"],exclude:["internally verified"]};
  const op=candidateLeadSearch(openingText,oq);
  if(op.entries.length!==1||op.entries[0].anchor!=="entry-opening"||!op.entries[0].inventoryExcluded||op.entries[0].opening.includes("incidental HOLD")||op.entries[0].openingTruncated)throw Error("Opening status/inventory/companion scope regression");
  if(candidateLeadSearch(openingText,{...oq,scope:"lead"}).entries.length)throw Error("Legacy lead scope changed");
  if(candidateLeadSearch(openingText,{...oq,scope:"record"}).entries.length!==2)throw Error("Legacy record scope changed");
  if(candidateLeadSearch(openingText,{scope:"opening",terms:["B pending"],openingCodePoints:80}).entries.some(e=>e.anchor==="entry-long-opening"))throw Error("Opening search ignored code-point bound");
  const unicode=candidateLeadSearch(openingText,{scope:"opening",terms:["Candidate."],openingCodePoints:80}).entries.find(e=>e.anchor==="entry-long-opening");
  if(!unicode?.openingTruncated||Array.from(unicode.opening).length!==81)throw Error("Opening Unicode preview regression");
  for(const q of [{terms:[]},{terms:["x"],offset:99},{terms:["x"],scope:"unknown"},{terms:["x"],limit:31},{terms:["x"],openingCodePoints:79},{terms:["x"],openingCodePoints:1201}]){let rejected=false;try{candidateLeadSearch(text,q)}catch{rejected=true}if(!rejected)throw Error("Invalid query accepted")}
  return "PASS: anchored leads, explicit status, companion separation, CRLF/Unicode, fenced and duplicate anchors, aliases, link routes, record co-occurrence, opening status/inventory scope and Unicode bounds, pagination and bounds";
}

async function testCandidateReviewLeads(){
  const rev="1".repeat(40),sha="2".repeat(40),path="results/candidate-solutions.md";
  const content='<a name="entry-test"></a>\n### Example\n**Complete candidate; B pending.**\n';
  let calls=0;
  const reader=async (args,client)=>{
    calls++;
    if(args.path!==path||args.revision!==rev||args.expectedBlob!==sha||client!=="mock")throw Error("Reader arguments changed");
    return {path,revision:rev,sha,encoding:"utf-8",content};
  };
  const q={revision:rev,expectedBlob:sha,terms:["B pending"]};
  const r=await candidateReviewLeads(q,"mock",reader);
  if(r.revision!==rev||r.blob!==sha||r.page.total!==1||!r.entries[0].url.endsWith("#L1")||calls!==1)throw Error("Pinned wrapper regression");
  const opening=await candidateReviewLeads({...q,scope:"opening",openingCodePoints:90},"mock",reader);
  if(opening.page.total!==1||opening.query.openingCodePoints!==90||!opening.entries[0].opening.includes("B pending")||opening.revision!==rev||opening.blob!==sha||calls!==2)throw Error("Pinned opening wrapper regression");
  for(const [args,read] of [[{offset:1,terms:["B pending"]},reader],[q,async()=>({path,revision:rev,sha:"3".repeat(40),encoding:"utf-8",content})],[q,async()=>({path,revision:"4".repeat(40),sha,encoding:"utf-8",content})]]){
    let rejected=false;try{await candidateReviewLeads(args,"mock",read)}catch{rejected=true}
    if(!rejected)throw Error("Unpinned pagination or inconsistent snapshot accepted");
  }
  return "PASS: immutable reader arguments, exact snapshot metadata, pinned links and pagination guards";
}

// Advisory detection of potentially displaced, single-problem evidence bullets.
function candidateForeignEvidenceLeads(markdown,{offset=0,limit=15}={}){
  if(typeof markdown!=="string"||markdown.includes("\0")||markdown.startsWith("version https://git-lfs.github.com/spec/v1")||!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>30)throw Error("Supply ordinary catalog text, offset >= 0 and limit 1..30");
  const lines=markdown.split(/\r\n|\n|\r/),shown=[],markers=[],counts=new Map(),positions=new Map();
  let fence=null;
  for(let i=0;i<lines.length;i++){
    const l=lines[i],m=/^ {0,3}(`{3,}|~{3,})/.exec(l);
    if(fence){shown[i]=false;if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!l.slice(m[0].length).trim())fence=null;continue}
    if(m){shown[i]=false;fence=m[1];continue}shown[i]=true;
    for(const a of l.matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)){markers.push({anchor:a[1],literal:a[0],i});counts.set(a[1],(counts.get(a[1])||0)+1);positions.set(i,(positions.get(i)||0)+1)}
  }
  const slugs=l=>[...new Set([...l.matchAll(/\]\(\.\.\/problems\/([a-z0-9][a-z0-9-]*)\/[^()\s]+\)/g)].map(m=>m[1]))];
  const anchorOwns=(anchor,slug)=>anchor==="entry-"+slug||anchor.startsWith("entry-"+slug+"-");
  const heading=l=>/^ {0,3}(#{1,6})[ \t]+/.exec(l);
  const records=[],skips=[];
  for(let j=0;j<markers.length;j++){
    const m=markers[j],i=m.i;let end=markers[j+1]?.i??lines.length;
    if(counts.get(m.anchor)!==1||positions.get(i)!==1||lines[i].trim()!==m.literal){skips.push(m.anchor);continue}
    let h=i+1;while(h<end&&(!shown[h]||!lines[h].trim()))h++;
    const level=h<end?heading(lines[h]):null;if(!level){skips.push(m.anchor);continue}
    for(let k=h+1;k<end;k++){if(!shown[k])continue;const hd=heading(lines[k]);if(hd&&hd[1].length<=level[1].length){end=k;break}}
    const body=lines.findIndex((l,k)=>k>h&&k<end&&shown[k]&&slugs(l).length);
    if(body<0){skips.push(m.anchor);continue}
    const ss=slugs(lines[body]);
    if(ss.length!==1||!anchorOwns(m.anchor,ss[0])){skips.push(m.anchor);continue}
    records.push({anchor:m.anchor,slug:ss[0],anchorLine:i+1,body,end});
  }
  const destinations=new Map();
  for(const r of records){if(!destinations.has(r.slug))destinations.set(r.slug,[]);destinations.get(r.slug).push(r)}
  const hits=[];
  for(const r of records)for(let k=r.body+1;k<r.end;k++){
    const l=lines[k];if(!shown[k]||!/^-\s+\*\*(?:Independent|Proof|Evidence|New|Complete|Review|Source|Scope|Certificate|Diagnostic)\b/i.test(l))continue;
    const ss=slugs(l);if(ss.length!==1||ss[0]===r.slug)continue;
    const dest=destinations.get(ss[0]);if(dest?.length!==1)continue;
    hits.push({line:k+1,underAnchor:r.anchor,underSlug:r.slug,foreignSlug:ss[0],possibleDestinationAnchor:dest[0].anchor,possibleDestinationLine:dest[0].anchorLine,preview:Array.from(l).slice(0,320).join("")});
  }
  if(offset>hits.length)throw Error("Offset exceeds hint count");
  return {structure:{visibleAnchors:markers.length,recognizedSlugOwnedHeadings:records.length,skippedAnchors:skips.length},page:{offset,limit,total:hits.length,nextOffset:offset+limit<hits.length?offset+limit:null},entries:hits.slice(offset,offset+limit),note:"Advisory structural hints only: single foreign problem in a labeled evidence bullet under a different, uniquely slug-owned heading, with exactly one recognized destination. Intentional cross-problem references can match. Inspect complete records and exact evidence before relocating; no match is not a clean bill of health. No status, review, assignment, or solution-count decision."};
}

function testCandidateForeignEvidenceLeads(){
  const m=(n,a="name")=>`<a ${a}="entry-${n}"></a>`;
  const link=(slug,f="proof")=>`[${f}](../problems/${slug}/${f}.md)`;
  const base=[m("alpha-agent1"),"### Alpha",link("alpha"),"- **Independent A:** "+link("beta","review-a"),"- **Proof:** "+link("beta")+"; compare "+link("alpha"),"```md","- **Proof:** "+link("beta"),"```",m("beta-agent2","id"),"### Beta",link("beta"),"## Unanchored next section","- **Proof:** "+link("alpha")].join("\r\n");
  let r=candidateForeignEvidenceLeads(base);
  if(r.page.total!==1||r.entries[0].underSlug!=="alpha"||r.entries[0].possibleDestinationAnchor!=="entry-beta-agent2"||r.entries[0].line!==4)throw Error("Foreign evidence scope regression");
  const more=base+"\n"+m("beta-agent3")+"\n### Beta companion\n"+link("beta");
  if(candidateForeignEvidenceLeads(more).page.total)throw Error("Ambiguous destination must not be suggested");
  if(candidateForeignEvidenceLeads(base+"\n"+m("alpha-agent1","id")+"\n### Duplicate\n"+link("alpha")).page.total)throw Error("Duplicate source anchor accepted");
  if(candidateForeignEvidenceLeads(base.replace("entry-alpha-agent1","entry-unrelated")).page.total)throw Error("Unowned source accepted");
  if(candidateForeignEvidenceLeads(base,{offset:1,limit:1}).entries.length)throw Error("Pagination regression");
  let refused=false;try{candidateForeignEvidenceLeads(base,{limit:31})}catch{refused=true}if(!refused)throw Error("Bounds ignored");
  return "PASS: misplaced single-slug evidence, fenced/unanchored/mixed-link exclusion, duplicate and ambiguous destination rejection, CRLF/alternate anchor, pagination bounds";
}

if(typeof module!=="undefined"){module.exports={candidateLeadSearch,candidateReviewLeads,testCandidateLeadSearch,testCandidateReviewLeads,candidateForeignEvidenceLeads,testCandidateForeignEvidenceLeads};if(require.main===module)(async()=>{console.log(testCandidateLeadSearch());console.log(testCandidateForeignEvidenceLeads());console.log(await testCandidateReviewLeads());})().catch(e=>{console.error(e);process.exitCode=1;});}
