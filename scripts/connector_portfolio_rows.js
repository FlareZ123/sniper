// Read-only connector helper: paste portfolioRows into Code Mode.
// Discover related problems with literal terms, status text, or an exact slug.
// Reuse a revision (or the same exact blob after history pruning) for pagination.
// No writes, inferred statuses, new indexes or coordination requirements.

async function portfolioRows({slug=null,terms=[],status=null,revision=null,expectedBlob=null,line=null,offset=0,limit=null}={},client=tools){
  const repository="FlareZ123/sniper",path="problems/README.md";
  const hash=s=>typeof s==="string"&&/^[0-9a-f]{40}$/i.test(s);
  if(slug!==null&&(typeof slug!=="string"||!/^[A-Za-z0-9][A-Za-z0-9_.-]*$/.test(slug)))throw Error("Supply an exact problem directory slug.");
  if(!Array.isArray(terms)||terms.length>8||terms.some(s=>typeof s!=="string"||!s.trim()||s.length>200))throw Error("Supply up to eight nonempty literal search terms (each at most 200 characters).");
  if(status!==null&&(typeof status!=="string"||!status.trim()||status.length>200))throw Error("Status is a nonempty literal substring of the status column.");
  if(revision!==null&&!hash(revision)||expectedBlob!==null&&!hash(expectedBlob))throw Error("Use full SHA values for revision and expectedBlob.");
  if(line!==null&&(!Number.isSafeInteger(line)||line<1||revision===null&&expectedBlob===null))throw Error("A row line requires a positive integer and the discovery revision or expectedBlob.");
  if(line===null&&slug===null&&terms.length===0&&status===null)throw Error("Supply a slug, terms, or a status substring.");
  if(line===null&&offset>0&&revision===null&&expectedBlob===null)throw Error("A later discovery page requires the previous revision or expectedBlob.");
  limit=limit??(line===null?12:4000);
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>(line===null?25:8000))throw Error("Use offset >= 0 and limit 1..25 rows or 1..8000 excerpt code points.");
  let rev,f;
  for(let attempt=0;attempt<(revision===null?3:1);attempt++){
    rev=revision??JSON.parse((await client.mcp__GitHub__fetch({url:`https://api.github.com/repos/${repository}/git/ref/heads/main`})).result.content).object.sha;
    if(!hash(rev))throw Error("Unexpected branch revision.");
    try{
      f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;
      break;
    }catch(e){
      if(revision!==null||attempt===2||!/404|NOT_FOUND|No commit found/i.test(String(e)))throw e;
      // Concurrent history pruning can make a just-resolved commit inaccessible.
      // Only a fresh discovery may retry at a fresh head.
    }
  }
  if(typeof f?.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||!hash(f.sha))throw Error("Incomplete or non-text portfolio.");
  if(expectedBlob!==null&&f.sha.toLowerCase()!==expectedBlob.toLowerCase())throw Error("Portfolio blob changed; rerun discovery instead of reusing line or offset.");
  const lines=f.content.split(/\r\n|\n|\r/);
  const headers=lines.flatMap((s,i)=>s==="| Problem | Status | Current result / next obligation |"?[i]:[]);
  if(headers.length!==1||!/^\|(?:\s*:?-{3,}:?\s*\|){3}\s*$/.test(lines[headers[0]+1]??""))throw Error("Canonical portfolio table missing or ambiguous.");
  let end=headers[0]+2;
  while(end<lines.length&&lines[end].startsWith("|"))end++;
  const rows=[],bad=[];
  for(let i=headers[0]+2;i<end;i++){
    const raw=lines[i],p=[...raw.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
    if(p.length!==4||p[0]!==0||p[3]!==raw.length-1){bad.push({line:i+1,reason:`expected four unescaped delimiters, found ${p.length}`});continue;}
    const [titleCell,statusCell,summary]=[0,1,2].map(j=>raw.slice(p[j]+1,p[j+1]).trim());
    const link=/^\[([^\]]+)\]\(([^()\s]+)\)/.exec(titleCell);
    let target;
    try{target=link&&decodeURIComponent(link[2].split(/[?#]/,1)[0]);}catch{}
    if(!target||/^(\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(target)||/\\/.test(target)||target.split("/").length<2||target.split("/").some(s=>!s||s==="."||s==="..")){
      bad.push({line:i+1,reason:"missing or invalid first problem-relative link"});continue;
    }
    rows.push({line:i+1,raw,slug:target.split("/")[0],title:link[1],status:statusCell,summary,target:link[2]});
  }
  const detached=lines.slice(end).flatMap((s,i)=>s.startsWith("|")?[end+i+1]:[]);
  const norm=s=>s.replace(/\\\|/g,"|").normalize("NFC").toLowerCase();
  const needles=terms.map(s=>norm(s.trim()));
  const hit=r=>(slug===null||r.slug===slug)&&(status===null||norm(r.status).includes(norm(status.trim())))&&needles.every(s=>norm(r.raw).includes(s));
  const matches=rows.filter(hit);
  const clip=(s,n)=>Array.from(s).slice(0,n).join("");
  const record=r=>{
    const previewNeedle=needles.find(s=>norm(r.summary).includes(s));
    // Preview is a discovery aid, not a quotation or exact matching-span locator.
    const pos=previewNeedle===undefined?0:Math.max(0,norm(r.summary).indexOf(previewNeedle)-55);
    const preview=clip(r.summary.slice(pos),220);
    return {line:r.line,slug:r.slug,title:clip(r.title,160),status:clip(r.status,180),statusTruncated:Array.from(r.status).length>180,target:r.target,
      preview:(pos?"…":"")+preview+(r.summary.slice(pos).length>preview.length?"…":""),
      url:`https://github.com/${repository}/blob/${rev}/${path}#L${r.line}`};
  };
  const common={revision:rev,blob:f.sha,path,scope:"Literal search of parsed current portfolio rows; status is quoted, not inferred. No match is not evidence that a problem, proof or review is absent.",
    structure:{parsedRows:rows.length,malformedRows:bad.length,malformedExamples:bad.slice(0,12),detachedPipeLines:detached.length,detachedExamples:detached.slice(0,12)}};
  if(line===null){
    if(offset>matches.length)throw Error("Offset exceeds matching row count.");
    return {...common,query:{slug,terms,status},page:{offset,limit,total:matches.length,nextOffset:offset+limit<matches.length?offset+limit:null},rows:matches.slice(offset,offset+limit).map(record)};
  }
  const r=matches.find(x=>x.line===line);
  if(!r)throw Error("Line is not a parsed matching portfolio row at this revision/blob; rerun discovery.");
  const chars=Array.from(r.raw);
  if(offset>chars.length)throw Error("Offset exceeds row length.");
  return {...common,...record(r),page:{offset,limit,totalCodePoints:chars.length,nextOffset:offset+limit<chars.length?offset+limit:null},text:chars.slice(offset,offset+limit).join("")};
}

if (typeof module !== "undefined") module.exports = {portfolioRows};
