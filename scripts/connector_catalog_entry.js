// Read-only connector helper. Paste catalogEntry into Code Mode and call:
// text(await catalogEntry({catalog:"candidate",anchor:"entry-short-spider-agent31"}));
// Page using the returned revision and nextOffset. Structural excerpt only.

async function catalogEntry({catalog,anchor,revision=null,offset=0,limit=4000}={}, api=tools){
  const paths={complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",partial:"results/partial-results.md",extended:"results/extended-synthesis.md"};
  const repository="FlareZ123/sniper";
  if(!Object.prototype.hasOwnProperty.call(paths,catalog))throw new Error("Choose complete, candidate, partial or extended.");
  if(typeof anchor!=="string"||!/^entry-[A-Za-z0-9._-]+$/.test(anchor))throw new Error("Use an exact explicit entry-* anchor.");
  if(revision!==null&&(typeof revision!=="string"||!/^[a-f0-9]{40}$/i.test(revision)))throw new Error("Use a full commit SHA.");
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>8000)throw new Error("Use offset >= 0 and limit 1..8000.");
  const rev=revision||(await api.mcp__GitHub__fetch_commit({repo_full_name:repository,commit_sha:"main"})).result.commit.sha;
  if(!/^[a-f0-9]{40}$/i.test(rev))throw new Error("Invalid resolved revision.");
  const path=paths[catalog];
  const file=(await api.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;
  if(typeof file.content!=="string"||file.encoding!=="utf-8"||file.git_lfs_pointer||!/^[a-f0-9]{40}$/i.test(file.sha))throw new Error("Incomplete or non-text catalog response.");
  const lines=file.content.split(/\r\n|\n|\r/);
  const markers=[],visible=lines.map(()=>true);
  let fence=null;
  for(let i=0;i<lines.length;i++){
    const m=lines[i].match(/^ {0,3}(`{3,}|~{3,})/);
    if(m){if(!fence)fence=m[1];else if(m[1][0]===fence[0]&&m[1].length>=fence.length&&lines[i].slice(m[0].length).trim()==="")fence=null;visible[i]=false;continue;}
    if(fence){visible[i]=false;continue;}
    for(const a of lines[i].matchAll(/<a name="(entry-[A-Za-z0-9._-]+)"><\/a>/g))markers.push({anchor:a[1],line:i});
  }
  const matches=markers.filter(m=>m.anchor===anchor);
  if(matches.length!==1)throw new Error("Expected one visible exact anchor; found "+matches.length+".");
  const marker=matches[0];
  if(markers.filter(m=>m.line===marker.line).length!==1)throw new Error("Multiple anchors share the selected line; inspect manually.");
  function heading(i){return visible[i]?(lines[i]?.match(/^(#{1,6})[ \t]+/)?.[1].length||0):0;}
  function bullet(i){return visible[i]&&/^[-*+] +\S/.test(lines[i]);}
  function boundary(m){
    let before=m.line-1,after=m.line+1;
    while(before>=0&&!lines[before].trim())before--;
    while(after<lines.length&&!lines[after].trim())after++;
    const standalone=lines[m.line].trim()===`<a name="${m.anchor}"></a>`;
    if(standalone&&heading(after))return {start:m.line,head:after,level:heading(after),kind:"heading-after-anchor"};
    if(standalone&&heading(before))return {start:before,head:before,level:heading(before),kind:"heading-before-anchor"};
    if(heading(m.line))return {start:m.line,head:m.line,level:heading(m.line),kind:"inline-heading"};
    return {start:m.line,head:m.line,level:0,kind:bullet(m.line)?"bullet":"paragraph"};
  }
  const b=boundary(marker);
  let end=lines.length;
  for(const other of markers){if(other.line>marker.line){const next=boundary(other).start;end=Math.min(end,next>marker.line?next:other.line);break;}}
  for(let i=Math.max(marker.line,b.head)+1;i<end;i++){
    const h=heading(i);
    if((h&&(!b.level||h<=b.level))||(!b.level&&bullet(i))){end=i;break;}
  }
  while(end>b.start+1&&!lines[end-1].trim())end--;
  const section=lines.slice(b.start,end).join("\n");
  const chars=Array.from(section);
  if(offset>chars.length)throw new Error("Offset exceeds excerpt length.");
  const next=offset+limit<chars.length?offset+limit:null;
  const links=new Set();
  for(let i=b.start;i<end;i++)if(visible[i])for(const m of lines[i].matchAll(/\]\(([^()\s]+)\)/g))if(/^(?:complete-solutions|candidate-solutions|partial-results|extended-synthesis)\.md#entry-[A-Za-z0-9._-]+$/.test(m[1]))links.add(m[1]);
  return {revision:rev,blob:file.sha,path,anchor,anchorLine:marker.line+1,
    url:`https://github.com/${repository}/blob/${rev}/${path}#L${marker.line+1}`,
    range:{startLine:b.start+1,endLine:end,kind:b.kind,scope:"structural excerpt, not a proof or completeness assertion"},
    catalogLinks:[...links].slice(0,30),catalogLinkCount:links.size,
    page:{offset,limit,totalCodePoints:chars.length,nextOffset:next},
    text:chars.slice(offset,offset+limit).join("")};
}

if (typeof module !== "undefined") module.exports = {catalogEntry};
