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
if(typeof module!=="undefined"){
  module.exports={reviewedTextDelta,deltaCodePointPage,reviewRevisionDelta,testReviewRevisionDelta};
  if(typeof require!=="undefined"&&require.main===module){
    const {gitTextBlobIdentity}=require("./connector_index_snapshot.js");
    testReviewRevisionDelta(gitTextBlobIdentity).then(console.log,e=>{console.error(e);process.exitCode=1});
  }
}
