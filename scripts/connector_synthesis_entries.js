// Read-only connector helper: paste synthesisEntries into Code Mode.
// Discover: text(await synthesisEntries({slug:"minimal-fort-exponential-growth"}));
// Excerpt: reuse the returned revision and entry line. No writes or review claims.

async function synthesisEntries({slug,revision=null,expectedBlob=null,line=null,offset=0,limit=null}={},client=tools){
  const repository="FlareZ123/sniper",path="results/README.md";
  if(typeof slug!=="string"||!/^[A-Za-z0-9][A-Za-z0-9_.-]*$/.test(slug))throw Error("Supply an exact problem directory slug.");
  const hash=s=>typeof s==="string"&&/^[a-f0-9]{40}$/i.test(s);
  if(revision!==null&&!hash(revision)||expectedBlob!==null&&!hash(expectedBlob))throw Error("Use full SHA values for revision and expectedBlob.");
  if(line!==null&&(!Number.isSafeInteger(line)||line<1||revision===null&&expectedBlob===null))throw Error("Entry line requires a positive integer and the discovery revision or expectedBlob.");
  if(offset>0&&revision===null&&expectedBlob===null)throw Error("A later page requires the previous revision or expectedBlob.");
  limit=limit??(line===null?20:4000);
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>(line===null?40:8000))throw Error("Invalid page: use offset >= 0 and limit 1..40 entries or 1..8000 excerpt code points.");
  let rev,f;
  for(let attempt=0;attempt<(revision===null?3:1);attempt++){
    rev=revision??JSON.parse((await client.mcp__GitHub__fetch({url:`https://api.github.com/repos/${repository}/git/ref/heads/main`})).result.content).object.sha;
    if(!hash(rev))throw Error("Unexpected branch revision.");
    try{f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;break;}
    catch(e){if(revision!==null||attempt===2||!/404|NOT_FOUND|No commit found/i.test(String(e)))throw e;}
  }
  if(typeof f?.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||!hash(f.sha))throw Error("Incomplete or non-text synthesis.");
  if(expectedBlob!==null&&f.sha.toLowerCase()!==expectedBlob.toLowerCase())throw Error("Synthesis blob changed; rerun discovery instead of reusing line or offset.");
  const lines=f.content.split(/\r\n|\n|\r/),blocks=[];
  let fence=null,block=null,heading=null,malformed=0;
  const target=`problems/${slug}`;
  const relativeTarget=raw=>{
    if(/^(#|\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(raw))return null;
    let decoded;
    try{decoded=decodeURIComponent(raw.split(/[?#]/,1)[0]);}catch{malformed++;return null;}
    const out=[];
    for(const part of ("results/"+decoded).split("/")){
      if(!part||part===".")continue;
      if(part===".."&&out.length&&out[out.length-1]!=="..")out.pop();else out.push(part);
    }
    return out.join("/");
  };
  function close(end){
    if(!block)return;
    while(end>block.start+1&&!lines[end-1].trim())end--;
    block.end=end;
    if(block.matches.length)blocks.push(block);
    block=null;
  }
  for(let i=0;i<lines.length;i++){
    const s=lines[i],m=s.match(/^ {0,3}(`{3,}|~{3,})/);
    if(fence){
      if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!s.slice(m[0].length).trim())fence=null;
      continue;
    }
    if(m){fence=m[1];continue;}
    if(!s.trim())continue;
    const h=/^#{1,6}[ \t]+/.test(s),bullet=/^[-*+] +\S/.test(s);
    // Standalone paragraphs after blank lines are separate; indented continuation
    // lines remain with their current block. Heading text is context, not a title claim.
    if(!block||h||bullet||(!/^[ \t]/.test(s)&&i>0&&!lines[i-1].trim())){
      close(i);
      if(h)heading=s.trim();
      block={start:i,kind:h?"heading":bullet?"bullet":"paragraph",heading,matches:[],links:new Set()};
    }
    let hit=false;
    for(const match of s.matchAll(/\]\(([^()\s]+)\)/g)){
      const raw=match[1],t=relativeTarget(raw);
      if(t===target||t?.startsWith(target+"/"))hit=true;
      if(/^(?:(?:complete-solutions|candidate-solutions|partial-results|extended-synthesis|current-findings-detail)\.md|catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#entry-[A-Za-z0-9._-]+$/.test(raw))block.links.add(raw);
    }
    if(hit)block.matches.push(i+1);
  }
  close(lines.length);
  const clipped=(s,n)=>Array.from(s??"").slice(0,n).join("");
  const record=b=>({line:b.start+1,endLine:b.end,kind:b.kind,heading:clipped(b.heading,180),title:clipped(lines[b.start].trim(),180),
    matchingLineCount:b.matches.length,matchingLines:b.matches.slice(0,8),
    url:`https://github.com/${repository}/blob/${rev}/${path}#L${b.start+1}-L${b.end}`});
  const common={revision:rev,blob:f.sha,path,slug,scope:"Visible structural blocks with simple relative links to the exact problem directory; not an exhaustive search, mathematical review or status decision.",malformedPercentEncodedLinksSkipped:malformed};
  if(line===null){
    if(offset>blocks.length)throw Error("Offset exceeds matching entry count.");
    return {...common,matchingLineCount:blocks.reduce((a,b)=>a+b.matches.length,0),page:{offset,limit,total:blocks.length,nextOffset:offset+limit<blocks.length?offset+limit:null},entries:blocks.slice(offset,offset+limit).map(record)};
  }
  const b=blocks.find(b=>b.start+1===line);
  if(!b)throw Error("Line is not a matching block start at this revision.");
  const chars=Array.from(lines.slice(b.start,b.end).join("\n"));
  if(offset>chars.length)throw Error("Offset exceeds excerpt length.");
  return {...common,...record(b),catalogLinkCount:b.links.size,catalogLinks:[...b.links].slice(0,30),page:{offset,limit,totalCodePoints:chars.length,nextOffset:offset+limit<chars.length?offset+limit:null},text:chars.slice(offset,offset+limit).join("")};
}

if (typeof module !== "undefined") module.exports = {synthesisEntries};
