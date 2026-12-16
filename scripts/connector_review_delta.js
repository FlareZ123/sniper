// Read-only exact reviewed-blob/current-blob delta for independent review handoffs.
// Paste gitTextBlobIdentity from connector_index_snapshot.js first, then this file.
// Exact text alignment only: NOT a proof verdict, minimal edit script, or permission to repin.
function reviewedTextDelta(before, after) {
  if(typeof before!=="string"||typeof after!=="string")throw Error("Expected decoded text");
  const lines=s=>s.match(/[^\n]*\n|[^\n]+$/g)||[];
  const a=lines(before),b=lines(after);
  if(a.length+b.length>400000)throw Error("Combined line count exceeds 400,000; inspect the exact blobs locally");
  const hunks=[];
  function trim(i,j,k,l){
    while(i<j&&k<l&&a[i]===b[k]){i++;k++}
    while(i<j&&k<l&&a[j-1]===b[l-1]){j--;l--}
    return [i,j,k,l];
  }
  const [i,j,k,l]=trim(0,a.length,0,b.length);
  const counts=(x,start,end)=>{
    const m=new Map();
    for(let n=start;n<end;n++){const v=m.get(x[n]);m.set(x[n],v===undefined?n:-1)}
    return m;
  };
  // Unique-line anchors; choose a longest increasing sequence in the other
  // document. Repeated lines need not be aligned, so changed spans are
  // conservative and can include unchanged lines. No quadratic edit matrix.
  const am=counts(a,i,j),bm=counts(b,k,l),pairs=[];
  for(const [line,oldIndex] of am){
    const newIndex=bm.get(line);
    if(oldIndex>=0&&newIndex!==undefined&&newIndex>=0)pairs.push([oldIndex,newIndex]);
  }
  const tails=[],prev=new Int32Array(pairs.length).fill(-1);
  for(let n=0;n<pairs.length;n++){
    let lo=0,hi=tails.length;
    while(lo<hi){const m=(lo+hi)>>1;if(pairs[tails[m]][1]<pairs[n][1])lo=m+1;else hi=m}
    if(lo>0)prev[n]=tails[lo-1];
    tails[lo]=n;
  }
  const anchors=[];
  for(let n=tails.length?tails[tails.length-1]:-1;n>=0;n=prev[n])anchors.push(pairs[n]);
  anchors.reverse();
  function gap(i,j,k,l){
    [i,j,k,l]=trim(i,j,k,l);
    if(i!==j||k!==l)hunks.push({oldStart:i,oldEnd:j,newStart:k,newEnd:l});
  }
  let x=i,y=k;
  for(const [p,q] of anchors){gap(x,p,y,q);x=p+1;y=q+1}
  gap(x,j,y,l);
  // Independently validate the exact alignment, including line endings and
  // missing final newline. Every omitted span is byte-for-byte equal.
  let ap=0,bp=0,matched=0;
  function equalGap(ai,bi){
    if(ai-ap!==bi-bp||ai<ap||bi<bp)throw Error("Invalid delta alignment");
    for(let n=0;n<ai-ap;n++)if(a[ap+n]!==b[bp+n])throw Error("Unreported text difference");
    matched+=ai-ap;
  }
  for(const h of hunks){
    equalGap(h.oldStart,h.newStart);
    ap=h.oldEnd;bp=h.newEnd;
  }
  equalGap(a.length,b.length);
  const identical=before===after;
  if(identical!==(hunks.length===0))throw Error("Invalid identical-text classification");
  return {a,b,hunks,identical,matchedLines:matched,
    prefixLines:i,suffixLines:a.length-j,oldLines:a.length,newLines:b.length,
    oldSpanLines:a.length-matched,newSpanLines:b.length-matched};
}
function deltaCodePointPage(text,offset,limit){
  let total=0,out="";
  for(const cp of text){if(total>=offset&&total-offset<limit)out+=cp;total++}
  if(offset>total)throw Error("Excerpt offset exceeds changed span");
  return {text:out,offset,total,nextOffset:offset+limit<total?offset+limit:null};
}
async function reviewRevisionDelta({beforeBlob,afterBlob,offset=0,limit=6,previewChars=400,detail=null}={},client=tools,identity=gitTextBlobIdentity){
  const repo="FlareZ123/sniper",validSha=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const integer=(n,min,max)=>Number.isSafeInteger(n)&&n>=min&&n<=max;
  if(!validSha(beforeBlob)||!validSha(afterBlob))throw Error("Use exact lowercase reviewed/current blob SHAs, not commits");
  if(!integer(offset,0,400000)||!integer(limit,1,20)||!integer(previewChars,0,800))throw Error("Invalid hunk page; limit 1..20, previewChars 0..800");
  async function get(sha){
    const r=await client.mcp__GitHub__fetch_blob({repository_full_name:repo,blob_sha:sha});
    const content=r.result?.content;
    if(typeof content!=="string"||content.includes("\0")||content.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Not ordinary UTF-8 blob: "+sha);
    const id=identity(content);
    if(id.sha!==sha)throw Error("Git object hash mismatch: "+sha);
    return {content,size:id.size};
  }
  const old=await get(beforeBlob),cur=beforeBlob===afterBlob?old:await get(afterBlob);
  const d=reviewedTextDelta(old.content,cur.content);
  const range=(start,end)=>({startLine:start+1,lineCount:end-start});
  const result={repository:repo,beforeBlob,afterBlob,beforeBytes:old.size,afterBytes:cur.size,
    identical:d.identical,oldLines:d.oldLines,newLines:d.newLines,matchedLines:d.matchedLines,
    exactPrefixLines:d.prefixLines,exactSuffixLines:d.suffixLines,oldSpanLines:d.oldSpanLines,newSpanLines:d.newSpanLines,
    hunkCount:d.hunks.length,
    note:"Both Git text blobs hash-checked. All lines outside reported spans are equal in order, including line endings. Alignment is conservative, not a minimal diff. Empty ranges are insertions/deletions before startLine. This is not a mathematical verdict, path/revision attribution, or authorization to change review pins."};
  function hunkInfo(h,index){return {index,old:range(h.oldStart,h.oldEnd),current:range(h.newStart,h.newEnd)}}
  if(detail!==null){
    if(!detail||!integer(detail.hunk,0,d.hunks.length-1)||!["old","current"].includes(detail.side)||
       !integer(detail.offset??0,0,4*1024*1024)||!integer(detail.limit??4000,1,8000))throw Error("Invalid exact changed-span excerpt");
    const h=d.hunks[detail.hunk],s=detail.side==="old"?d.a.slice(h.oldStart,h.oldEnd).join(""):d.b.slice(h.newStart,h.newEnd).join("");
    return {...result,detail:{...hunkInfo(h,detail.hunk),side:detail.side,...deltaCodePointPage(s,detail.offset??0,detail.limit??4000)}};
  }
  if(offset>d.hunks.length)throw Error("Hunk page exceeds delta");
  result.page={offset,limit,nextOffset:offset+limit<d.hunks.length?offset+limit:null};
  result.hunks=d.hunks.slice(offset,offset+limit).map((h,i)=>{
    const v=hunkInfo(h,offset+i);
    if(previewChars){
      v.old.preview=deltaCodePointPage(d.a.slice(h.oldStart,h.oldEnd).join(""),0,previewChars);
      v.current.preview=deltaCodePointPage(d.b.slice(h.newStart,h.newEnd).join(""),0,previewChars);
    }
    return v;
  });
  return result;
}
async function testReviewRevisionDelta(identity){
  function require(ok,msg){if(!ok)throw Error(msg)}
  function verify(a,b){
    const d=reviewedTextDelta(a,b);let x=0,y=0,out="";
    for(const h of d.hunks){out+=d.a.slice(x,h.oldStart).join("")+d.b.slice(h.newStart,h.newEnd).join("");x=h.oldEnd;y=h.newEnd}
    out+=d.a.slice(x).join("");
    require(out===b,"Delta reconstruction failed");
    require(d.identical===(a===b),"Identity mismatch");
    return d;
  }
  const examples=[["",""],["","x\n"],["x\n",""],["same\n","same"],["a\r\nb\r\n","a\nb\r\n"],["a\nb\nc\n","c\na\nb\n"],
    ["a\nx\nb\ny\nc\n","a\nX\nb\nY\nc\n"],["α😀\n","α😃\n"],["r\n".repeat(200),"r\n".repeat(99)+"x\n"+"r\n".repeat(101)]];
  for(const [a,b] of examples)verify(a,b);
  require(verify(examples[6][0],examples[6][1]).hunks.length===2,"Separate changes should be isolated");
  let seed=123456789;
  function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  const alphabet=["a\n","b\n","c\n","α\r\n","\n","😀\n"];
  for(let t=0;t<400;t++){const x=Array.from({length:rnd(45)},()=>alphabet[rnd(alphabet.length)]).join(""),y=Array.from({length:rnd(45)},()=>alphabet[rnd(alphabet.length)]).join("");verify(x,y)}
  const a="start\nold😀\nend\n",b="start\nnew😃\nend\n",old=identity(a).sha,cur=identity(b).sha;
  const blobs={[old]:a,[cur]:b};
  const client={mcp__GitHub__fetch_blob:async ({blob_sha})=>({result:{content:blobs[blob_sha]}})};
  const r=await reviewRevisionDelta({beforeBlob:old,afterBlob:cur,previewChars:2},client,identity);
  require(r.hunkCount===1&&r.exactPrefixLines===1&&r.exactSuffixLines===1&&r.hunks[0].current.preview.text==="ne"&&r.hunks[0].current.preview.nextOffset===2,"Bounded preview failed");
  const pages=await reviewRevisionDelta({beforeBlob:old,afterBlob:cur,detail:{hunk:0,side:"current",offset:3,limit:1}},client,identity);
  require(pages.detail.text==="😃"&&pages.detail.nextOffset===4,"Unicode paging failed");
  require((await reviewRevisionDelta({beforeBlob:old,afterBlob:old},client,identity)).identical,"Identical blob failed");
  blobs[cur]="wrong";let rejected=false;
  try{await reviewRevisionDelta({beforeBlob:old,afterBlob:cur},client,identity)}catch(e){rejected=/hash mismatch/.test(String(e))}
  require(rejected,"Wrong blob response not rejected");
  return "PASS: exact reconstruction (409 pairs), noncontiguous changes, insert/delete, reorder, CRLF/final newline, Unicode pagination, exact hash mismatch rejection";
}

// Three-way conflict inspection, with the same exact text alignment and paging.
function threeWayTextSpans(parent, prepared, live) {
  // Conservative two-way exact alignments, clustered in the common parent
  // coordinate system. Touching edits are grouped (including insertions).
  const p=reviewedTextDelta(parent,prepared), l=reviewedTextDelta(parent,live);
  const a=p.a, sides={prepared:p.b,live:l.b};
  const changes=[...p.hunks.map(h=>({...h,side:"prepared"})),...l.hunks.map(h=>({...h,side:"live"}))];
  changes.sort((x,y)=>x.oldStart-y.oldStart||x.oldEnd-y.oldEnd||x.side.localeCompare(y.side));
  const groups=[];
  for(const h of changes){
    const g=groups[groups.length-1];
    if(!g||h.oldStart>g.end)groups.push({start:h.oldStart,end:h.oldEnd,edits:[h]});
    else{g.end=Math.max(g.end,h.oldEnd);g.edits.push(h)}
  }
  const shifts={prepared:0,live:0}, cursors={prepared:0,live:0};
  let parentCursor=0;
  const equalGap=(x,i,j,y,k,m)=>{
    if(j-i!==m-k||j<i||m<k)throw Error("Invalid three-way alignment");
    for(let n=0;n<j-i;n++)if(x[i+n]!==y[k+n])throw Error("Unreported three-way difference");
  };
  const spans=groups.map(g=>{
    const span={parent:{start:g.start,end:g.end}};
    for(const side of ["prepared","live"]){
      const start=g.start+shifts[side];
      for(const h of g.edits)if(h.side===side)shifts[side]+=(h.newEnd-h.newStart)-(h.oldEnd-h.oldStart);
      const end=g.end+shifts[side];
      if(start<0||end<start||end>sides[side].length)throw Error("Invalid side span");
      equalGap(a,parentCursor,g.start,sides[side],cursors[side],start);
      span[side]={start,end};
      cursors[side]=end;
    }
    parentCursor=g.end;
    const base=a.slice(g.start,g.end).join(""), ps=sides.prepared.slice(span.prepared.start,span.prepared.end).join(""), ls=sides.live.slice(span.live.start,span.live.end).join("");
    span.relation=ps===ls?"same-replacement":ls===base?"prepared-only":ps===base?"live-only":"both-different";
    return span;
  });
  for(const side of ["prepared","live"])equalGap(a,parentCursor,a.length,sides[side],cursors[side],sides[side].length);
  return {lines:{parent:a,...sides},spans};
}

function literalConflictDraft(d){
  // This is a byte-exact textual splice, not a mathematically reconciled
  // account. Never emit a draft for touching clusters with distinct edits.
  if(d.spans.some(s=>s.relation==="both-different"))return null;
  const parts=[];let pos=0;
  for(const s of d.spans){
    const side=s.relation==="live-only"?"live":"prepared";
    parts.push(d.lines.parent.slice(pos,s.parent.start).join(""));
    parts.push(d.lines[side].slice(s[side].start,s[side].end).join(""));
    pos=s.parent.end;
  }
  parts.push(d.lines.parent.slice(pos).join(""));
  return parts.join("");
}

async function checkpointTextConflict({parentBlob,preparedBlob,liveBlob,offset=0,limit=4,previewChars=400,detail=null,draft=null}={},client=tools,identity=gitTextBlobIdentity){
  const repo="FlareZ123/sniper", shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const integer=(n,min,max)=>Number.isSafeInteger(n)&&n>=min&&n<=max;
  if(![parentBlob,preparedBlob,liveBlob].every(shaOK))throw Error("Supply three exact ordinary text blob SHAs, not commits");
  if(!integer(offset,0,400000)||!integer(limit,1,10)||!integer(previewChars,0,600))throw Error("Invalid three-way page (limit 1..10, previewChars 0..600)");
  const names=["parent","prepared","live"], ids={parent:parentBlob,prepared:preparedBlob,live:liveBlob}, cache=new Map(), blobs={};
  for(const side of names){
    const sha=ids[side];
    if(!cache.has(sha)){
      const r=await client.mcp__GitHub__fetch_blob({repository_full_name:repo,blob_sha:sha});
      const content=r.result?.content;
      if(typeof content!=="string"||content.includes("\0")||content.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Not ordinary UTF-8 blob: "+sha);
      const id=identity(content);
      if(id.sha!==sha)throw Error("Git object hash mismatch: "+sha);
      cache.set(sha,{content,bytes:id.size});
    }
    blobs[side]=cache.get(sha);
  }
  const d=threeWayTextSpans(blobs.parent.content,blobs.prepared.content,blobs.live.content);
  const counts={"prepared-only":0,"live-only":0,"same-replacement":0,"both-different":0};
  for(const span of d.spans)counts[span.relation]++;
  const result={repository:repo,blobs:Object.fromEntries(names.map(side=>[side,{sha:ids[side],bytes:blobs[side].bytes,lines:d.lines[side].length}])),
    spanCount:d.spans.length,counts,note:"Three exact hash-checked ordinary Git text blobs. All omitted gaps are literally equal in all three texts. Conservative parent-coordinate alignment; touching edits are grouped, so both-different may include independent edits. No proposed merge, proof verdict, path attribution, permission to replay or relaxation of any guard. Inspect all relevant evidence and prepare a fresh coherent checkpoint."};
  if(draft!==null){
    if(!draft||typeof draft!=="object"||Array.isArray(draft)||Object.keys(draft).some(k=>!["offset","limit"].includes(k))||detail!==null||
      !integer(draft.offset??0,0,4*1024*1024)||!integer(draft.limit??4000,1,8000))throw Error("Invalid literal draft page; cannot combine draft and detail");
    const text=literalConflictDraft(d);
    const warning="This is a literal splice of hash-checked text only; unrelated line locations do not establish mathematical independence. Review all new evidence, reconcile every affected summary and rebuild against fresh main. No write, guard bypass, or promotion.";
    if(text===null)return {...result,literalDraft:{status:"blocked-overlap",warning}};
    // The existing 4 MiB identity bound applies to the combined draft too.
    const id=identity(text);
    return {...result,literalDraft:{status:"textual-draft",sha:id.sha,bytes:id.size,warning,...deltaCodePointPage(text,draft.offset??0,draft.limit??4000)}};
  }
  const info=(s,index)=>({index,relation:s.relation,...Object.fromEntries(names.map(side=>[side,{startLine:s[side].start+1,lineCount:s[side].end-s[side].start}]))});
  const body=(s,side)=>d.lines[side].slice(s[side].start,s[side].end).join("");
  if(detail!==null){
    if(!detail||!integer(detail.span,0,d.spans.length-1)||!names.includes(detail.side)||!integer(detail.offset??0,0,4*1024*1024)||!integer(detail.limit??4000,1,8000))throw Error("Invalid exact three-way detail page");
    const span=d.spans[detail.span];
    return {...result,detail:{...info(span,detail.span),side:detail.side,...deltaCodePointPage(body(span,detail.side),detail.offset??0,detail.limit??4000)}};
  }
  if(offset>d.spans.length)throw Error("Page offset exceeds exact span count");
  return {...result,page:{offset,limit,nextOffset:offset+limit<d.spans.length?offset+limit:null},spans:d.spans.slice(offset,offset+limit).map((s,i)=>{
    const x=info(s,offset+i);
    if(previewChars)for(const side of names)x[side].preview=deltaCodePointPage(body(s,side),0,previewChars);
    return x;
  })};
}

async function testCheckpointTextConflict(identity){
  const req=(x,m)=>{if(!x)throw Error(m)};
  function verify(a,p,l){
    const d=threeWayTextSpans(a,p,l);
    for(const side of ["prepared","live"]){
      let out="",pos=0;
      for(const s of d.spans){
        req(s.parent.start>=pos,"Overlapping spans");
        out+=d.lines.parent.slice(pos,s.parent.start).join("")+d.lines[side].slice(s[side].start,s[side].end).join("");
        pos=s.parent.end;
      }
      out+=d.lines.parent.slice(pos).join("");
      req(out===(side==="prepared"?p:l),"Three-way reconstruction failed");
    }
    return d;
  }
  const base="start\nold1\nmiddle\nold2\nend\n";
  req(verify(base,"start\nnew1\nmiddle\nold2\nend\n","start\nold1\nmiddle\nnew2\nend\n").spans.map(s=>s.relation).join(",")==="prepared-only,live-only","Separated edits");
  req(verify(base,"start\nnew1\nmiddle\nold2\nend\n","start\nLIVE1\nmiddle\nold2\nend\n").spans[0].relation==="both-different","Same parent span");
  req(verify("a\n","p\na\n","l\na\n").spans[0].relation==="both-different","Shared insertion boundary");
  req(verify("a\n","p\na\n","p\na\n").spans[0].relation==="same-replacement","Identical insertion");
  req(verify("a\nb\nc\n","a\nc\n","a\nx\nb\nc\n").spans.length===1,"Touching delete and insert");
  for(const triplet of [["","",""],["","a\n",""],["","a\n","b"],["a\n","",""],["a\n","a","a\r\n"],["a\nb\n","b\na\n","a\nb\nc\n"],["a\n".repeat(200),"a\n".repeat(99)+"p\n"+"a\n".repeat(100),"a\n".repeat(101)+"l\n"+"a\n".repeat(98)]])verify(...triplet);
  let seed=12345678;
  const random=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n};
  const alphabet=["a\n","b\n","\n","α\r\n","😀\n","z"];
  const randomText=()=>Array.from({length:random(42)},()=>alphabet[random(alphabet.length)]).join("");
  for(let i=0;i<500;i++)verify(randomText(),randomText(),randomText());
  const a="start\nold😀\nend\n",p="start\nnew😃\nend\n",l="start\nlive🙂\nend\n";
  const ids=[a,p,l].map(x=>identity(x).sha);
  const map=new Map(ids.map((x,i)=>[x,[a,p,l][i]]));let reads=0;
  const client={mcp__GitHub__fetch_blob:async ({blob_sha})=>{reads++;return {result:{content:map.get(blob_sha)}}}};
  const args={parentBlob:ids[0],preparedBlob:ids[1],liveBlob:ids[2]};
  const r=await checkpointTextConflict({...args,previewChars:2},client,identity);
  req(r.counts["both-different"]===1&&r.spans[0].prepared.preview.text==="ne"&&r.spans[0].prepared.preview.nextOffset===2,"Bounded three-side preview");
  const x=await checkpointTextConflict({...args,detail:{span:0,side:"prepared",offset:3,limit:1}},client,identity);
  req(x.detail.text==="😃"&&x.detail.nextOffset===4,"Code point paging");
  reads=0;
  const same=await checkpointTextConflict({...args,liveBlob:ids[1]},client,identity);
  req(reads===2&&same.counts["same-replacement"]===1,"Identical SHA deduplication");
  map.set(ids[2],"wrong");let failed=false;
  try{await checkpointTextConflict(args,client,identity)}catch(e){failed=/hash mismatch/.test(String(e))}
  req(failed,"Bad blob identity must fail closed");
  return "PASS: exact three-way reconstruction (512 fixtures), separate/touching/identical/conflicting changes, insert/delete, CRLF and missing final newline, Unicode paging, SHA deduplication and bad-identity rejection";
}

async function testLiteralConflictDraft(identity){
  const req=(x,m)=>{if(!x)throw Error(m)};
  const a="start\nold1\nmiddle\nold2\nend\n",p="start\nnew1\nmiddle\nold2\nend\n",l="start\nold1\nmiddle\nnew2\nend\n",merged="start\nnew1\nmiddle\nnew2\nend\n";
  req(literalConflictDraft(threeWayTextSpans(a,p,l))===merged,"Disjoint literal splice");
  req(literalConflictDraft(threeWayTextSpans(a,p,p))===p,"Identical edits inserted once");
  req(literalConflictDraft(threeWayTextSpans(a,p,a))===p,"Prepared-only draft");
  req(literalConflictDraft(threeWayTextSpans(a,a,l))===l,"Live-only draft");
  req(literalConflictDraft(threeWayTextSpans(a,a,a))===a,"Unchanged draft");
  req(literalConflictDraft(threeWayTextSpans("a\n","p\na\n","l\na\n"))===null,"Shared boundary must not draft distinct insertions");
  req(literalConflictDraft(threeWayTextSpans("a\nb\nc\n","a\nc\n","a\nx\nb\nc\n"))===null,"Touching delete and insert must not draft");
  const noFinal="a\r\nb\r\nc",noFinalP="A\r\nb\r\nc",noFinalL="a\r\nb\r\n😀";
  req(literalConflictDraft(threeWayTextSpans(noFinal,noFinalP,noFinalL))==="A\r\nb\r\n😀","Preserve CRLF and final newline absence");
  const ids=[a,p,l].map(x=>identity(x).sha);
  const map=new Map(ids.map((x,i)=>[x,[a,p,l][i]]));
  const client={mcp__GitHub__fetch_blob:async ({blob_sha})=>({result:{content:map.get(blob_sha)}})};
  const args={parentBlob:ids[0],preparedBlob:ids[1],liveBlob:ids[2]};
  const r=await checkpointTextConflict({...args,draft:{offset:0,limit:10}},client,identity);
  req(r.literalDraft.status==="textual-draft"&&r.literalDraft.sha===identity(merged).sha&&r.literalDraft.text===merged.slice(0,10)&&r.literalDraft.nextOffset===10,"Exact draft hash and paging");
  const r2=await checkpointTextConflict({...args,draft:{offset:10,limit:8000}},client,identity);
  req(r.literalDraft.text+r2.literalDraft.text===merged&&r2.literalDraft.nextOffset===null,"Exact draft reconstruction from pages");
  const l2="start\nLIVE1\nmiddle\nold2\nend\n";map.set(identity(l2).sha,l2);
  const blocked=await checkpointTextConflict({...args,liveBlob:identity(l2).sha,draft:{}},client,identity);
  req(blocked.literalDraft.status==="blocked-overlap"&&!Object.hasOwn(blocked.literalDraft,"text"),"Do not return a draft for overlapping changes");
  return "PASS: exact read-only literal draft for disjoint/identical changes, overlap refusal, line-ending preservation, paged reconstruction and Git identity";
}

if(typeof module!=="undefined"){
  module.exports={reviewedTextDelta,deltaCodePointPage,reviewRevisionDelta,testReviewRevisionDelta,threeWayTextSpans,checkpointTextConflict,testCheckpointTextConflict,literalConflictDraft,testLiteralConflictDraft};
  if(typeof require!=="undefined"&&require.main===module){
    const {gitTextBlobIdentity}=require("./connector_index_snapshot.js");
    Promise.all([testReviewRevisionDelta(gitTextBlobIdentity),testCheckpointTextConflict(gitTextBlobIdentity),testLiteralConflictDraft(gitTextBlobIdentity)]).then(xs=>xs.forEach(x=>console.log(x)),e=>{console.error(e);process.exitCode=1});
  }
}
