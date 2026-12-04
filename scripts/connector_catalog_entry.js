// Read-only connector helper: paste catalogEntry into Code Mode.
// text(await catalogEntry({catalog:"candidate",anchor:"entry-short-spider-agent31"}));
// Or discover anchors: text(await catalogEntry({catalog:"candidate",slug:"square-pi-extremal"}));
// Search all five catalogs at one revision: text(await catalogEntry({catalog:"all",slug:"square-pi-extremal"}));
// Follow an anchored detail shard with catalog set to its exact catalog-details-YYYYMMDD-suffix.md filename.
// Pin revision and use nextOffset for paging. Structural excerpts, not proof reviews.

async function catalogEntry({catalog,anchor,slug,revision=null,expectedBlob=null,offset=0,limit=null,unassignedOffset=0,unassignedLimit=null}={}, api=tools){
  const paths={complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",partial:"results/partial-results.md",extended:"results/extended-synthesis.md",current:"results/current-findings-detail.md"};
  const repository="FlareZ123/sniper";
  const all=catalog==="all";
  // Detail shards are continuations of canonical records, not additional catalogs.
  const detail=typeof catalog==="string"&&/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(catalog);
  if(!all&&!detail&&!Object.prototype.hasOwnProperty.call(paths,catalog))throw new Error("Choose complete, candidate, partial, extended, current, an exact catalog-details filename, or all (slug discovery only).");
  const search=slug!==undefined;
  if(search?(anchor!==undefined||typeof slug!=="string"||!/^[A-Za-z0-9][A-Za-z0-9_.-]*$/.test(slug)):(typeof anchor!=="string"||!/^entry-[A-Za-z0-9._-]+$/.test(anchor)))throw new Error("Supply exactly one exact entry-* anchor or problem slug.");
  const hash=s=>typeof s==="string"&&/^[a-f0-9]{40}$/i.test(s);
  if(revision!==null&&!hash(revision)||expectedBlob!==null&&!hash(expectedBlob))throw new Error("Use full SHA values for revision and expectedBlob.");
  if((offset>0||unassignedOffset>0)&&revision===null&&expectedBlob===null)throw new Error("A later page requires the previous revision or expectedBlob.");
  if(all&&(!search||offset!==0||unassignedOffset!==0||expectedBlob!==null))throw new Error("All-catalog discovery requires a slug, offset 0 and no expectedBlob; continue an individual catalog at the returned revision.");
  limit=limit??(all?4:search?20:4000);
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>(all?8:search?40:8000))throw new Error(all?"Use limit 1..8 entries per catalog.":search?"Use offset >= 0 and limit 1..40 entries.":"Use offset >= 0 and limit 1..8000 code points.");
  if(!search&&(unassignedOffset!==0||unassignedLimit!==null))throw Error("Unassigned line paging requires slug discovery.");
  unassignedLimit=unassignedLimit??(all?2:8);
  if(!Number.isSafeInteger(unassignedOffset)||unassignedOffset<0||!Number.isSafeInteger(unassignedLimit)||unassignedLimit<1||unassignedLimit>(all?4:20))
    throw Error("Use unassignedOffset >= 0 and unassignedLimit 1.."+(all?4:20)+".");
  if(all){
    // A single immutable revision for the whole scan. A disappearing fresh head
    // retries the entire scan, never a mixture of revisions. Each catalog is
    // read once and only its bounded first page enters the combined result.
    for(let attempt=0;attempt<(revision===null?3:1);attempt++){
      const rev=revision??JSON.parse((await api.mcp__GitHub__fetch({url:`https://api.github.com/repos/${repository}/git/ref/heads/main`})).result.content).object?.sha;
      if(!hash(rev))throw new Error("Invalid resolved revision.");
      const catalogs=[];
      try{
        for(const key of Object.keys(paths)){
          const {revision:used,slug:ignored,...result}=await catalogEntry({catalog:key,slug,revision:rev,limit,unassignedLimit},api);
          if(used!==rev)throw Error("Catalog revision mismatch.");
          catalogs.push({catalog:key,...result});
        }
      }catch(e){if(revision!==null||attempt===2||!/404|NOT_FOUND|No commit found/i.test(String(e)))throw e;continue;}
      return {revision:rev,slug,catalogs,summary:{
        catalogCount:catalogs.length,matchingEntries:catalogs.reduce((n,c)=>n+c.page.total,0),
        returnedEntries:catalogs.reduce((n,c)=>n+c.entries.length,0),
        catalogsWithMore:catalogs.filter(c=>c.page.nextOffset!==null).map(c=>c.catalog),
        catalogsWithMoreUnassigned:catalogs.filter(c=>c.unassignedPage.nextOffset!==null).map(c=>c.catalog),
        unassignedMatchingLineCount:catalogs.reduce((n,c)=>n+c.unassignedMatchingLineCount,0),
        ambiguousMatchingAnchorCount:catalogs.reduce((n,c)=>n+c.ambiguousMatchingAnchorCount,0)},
        note:"Bounded first pages at one revision; entry totals are navigation records, not distinct problems or verified solutions. Continue each catalog using its own nextOffset, catalog, slug and this revision (or identical expectedBlob). Missing catalogs fail the scan."};
    }
    throw Error("Unable to read one coherent catalog revision.");
  }
  const path=detail?"results/"+catalog:paths[catalog];
  let rev,file;
  for(let attempt=0;attempt<(revision===null?3:1);attempt++){
    rev=revision??JSON.parse((await api.mcp__GitHub__fetch({url:`https://api.github.com/repos/${repository}/git/ref/heads/main`})).result.content).object?.sha;
    if(!hash(rev))throw new Error("Invalid resolved revision.");
    try{file=(await api.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;break;}
    catch(e){if(revision!==null||attempt===2||!/404|NOT_FOUND|No commit found/i.test(String(e)))throw e;}
  }
  if(typeof file?.content!=="string"||file.encoding!=="utf-8"||file.git_lfs_pointer||!hash(file.sha))throw new Error("Incomplete or non-text catalog response.");
  if(expectedBlob!==null&&file.sha.toLowerCase()!==expectedBlob.toLowerCase())throw new Error("Catalog blob changed; rerun discovery instead of reusing an anchor page.");
  const lines=file.content.split(/\r\n|\n|\r/);
  const markers=[],visible=lines.map(()=>true);
  let fence=null;
  for(let i=0;i<lines.length;i++){
    const m=lines[i].match(/^ {0,3}(`{3,}|~{3,})/);
    if(m){if(!fence)fence=m[1];else if(m[1][0]===fence[0]&&m[1].length>=fence.length&&lines[i].slice(m[0].length).trim()==="")fence=null;visible[i]=false;continue;}
    if(fence){visible[i]=false;continue;}
    for(const a of lines[i].matchAll(/<a (name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g))markers.push({anchor:a[2],attribute:a[1],line:i});
  }
  const names=new Map(),positions=new Map();
  for(const m of markers){names.set(m.anchor,(names.get(m.anchor)||0)+1);positions.set(m.line,(positions.get(m.line)||0)+1);}
  const unique=m=>names.get(m.anchor)===1&&positions.get(m.line)===1;
  function heading(i){return visible[i]?(lines[i]?.match(/^(#{1,6})[ \t]+/)?.[1].length||0):0;}
  function bullet(i){return visible[i]&&/^[-*+] +\S/.test(lines[i]);}
  function boundary(m){
    let before=m.line-1,after=m.line+1;
    while(before>=0&&!lines[before].trim())before--;
    while(after<lines.length&&!lines[after].trim())after++;
    const standalone=lines[m.line].trim()===`<a ${m.attribute}="${m.anchor}"></a>`;
    if(standalone&&heading(after))return {start:m.line,head:after,level:heading(after),kind:"heading-after-anchor"};
    if(standalone&&heading(before))return {start:before,head:before,level:heading(before),kind:"heading-before-anchor"};
    if(heading(m.line))return {start:m.line,head:m.line,level:heading(m.line),kind:"inline-heading"};
    return {start:m.line,head:m.line,level:0,kind:bullet(m.line)?"bullet":"paragraph"};
  }
  function section(marker){
    const b=boundary(marker);
    let end=lines.length;
    for(const other of markers){if(other.line>marker.line){const next=boundary(other).start;end=Math.min(end,next>marker.line?next:other.line);break;}}
    for(let i=Math.max(marker.line,b.head)+1;i<end;i++){
      const h=heading(i);
      if((h&&(!b.level||h<=b.level))||(!b.level&&bullet(i))){end=i;break;}
    }
    while(end>b.start+1&&!lines[end-1].trim())end--;
    return {b,end};
  }
  function record(marker,b,end){
    return {anchor:marker.anchor,anchorAttribute:marker.attribute,anchorLine:marker.line+1,
      url:`https://github.com/${repository}/blob/${rev}/${path}#L${marker.line+1}`,
      range:{startLine:b.start+1,endLine:end,kind:b.kind,scope:"structural excerpt, not a proof or completeness assertion"}};
  }
  if(search){
    // Match canonical simple relative Markdown links, not arbitrary name mentions.
    const root="problems/"+slug, linked=[], firstLink=new Map();
    let malformedPercentEncodedLinksSkipped=0;
    for(let i=0;i<lines.length;i++){
      if(!visible[i])continue;
      let hit=false;
      for(const m of lines[i].matchAll(/\]\(([^()\s]+)\)/g)){
        const raw=m[1];
        if(/^(#|\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(raw))continue;
        let relative;
        try{relative=decodeURIComponent(raw.split("#",1)[0].split("?",1)[0]);}catch{malformedPercentEncodedLinksSkipped++;continue;}
        const parts=[];
        for(const piece of ("results/"+relative).split("/")){
          if(!piece||piece===".")continue;
          if(piece===".."&&parts.length&&parts[parts.length-1]!=="..")parts.pop();else parts.push(piece);
        }
        const target=parts.join("/");
        if(target===root||target.startsWith(root+"/")){hit=true;if(!firstLink.has(i))firstLink.set(i,m.index);}
      }
      if(hit)linked.push(i);
    }
    const rows=[],assigned=new Set(),ambiguous=new Set(),ambiguousLines=new Set();
    for(const marker of markers){
      const {b,end}=section(marker);
      const hits=linked.filter(i=>i>=b.start&&i<end);
      if(!hits.length)continue;
      if(!unique(marker)){ambiguous.add(marker.anchor);hits.forEach(i=>ambiguousLines.add(i));continue;}
      hits.forEach(i=>assigned.add(i));
      const title=Array.from(lines[b.head].replace(/<a (?:name|id)="entry-[A-Za-z0-9._-]+"><\/a>/g,"").trim()).slice(0,160).join("");
      rows.push({...record(marker,b,end),title,matchingLineCount:hits.length,matchingLines:hits.slice(0,8).map(i=>i+1)});
    }
    if(offset>rows.length)throw new Error("Offset exceeds entry count.");
    const unmatched=linked.filter(i=>!assigned.has(i));
    if(unassignedOffset>unmatched.length)throw Error("Unassigned offset exceeds matching line count.");
    const unassignedMatches=unmatched.slice(unassignedOffset,unassignedOffset+unassignedLimit).map(i=>{
      const chars=Array.from(lines[i]),at=Array.from(lines[i].slice(0,firstLink.get(i))).length;
      const start=Math.max(0,at-100),end=Math.min(chars.length,start+240);
      return {line:i+1,reason:ambiguousLines.has(i)?"ambiguous-anchor":"no-recognized-record",
        url:`https://github.com/${repository}/blob/${rev}/${path}#L${i+1}`,
        preview:(start?"…":"")+chars.slice(start,end).join("")+(end<chars.length?"…":"")};
    });
    return {revision:rev,blob:file.sha,path,slug,
      scope:"simple problem-local links in visible structural catalog sections only; not exhaustive evidence or a review",
      matchingLineCount:linked.length,unassignedMatchingLineCount:unmatched.length,unassignedMatchingLines:unmatched.slice(0,20).map(i=>i+1),
      unassignedPage:{offset:unassignedOffset,limit:unassignedLimit,total:unmatched.length,nextOffset:unassignedOffset+unassignedLimit<unmatched.length?unassignedOffset+unassignedLimit:null},unassignedMatches,
      ambiguousMatchingAnchorCount:ambiguous.size,ambiguousMatchingAnchors:[...ambiguous].slice(0,20),malformedPercentEncodedLinksSkipped,
      page:{offset,limit,total:rows.length,nextOffset:offset+limit<rows.length?offset+limit:null},entries:rows.slice(offset,offset+limit)};
  }
  const matches=markers.filter(m=>m.anchor===anchor);
  if(matches.length!==1)throw new Error("Expected one visible exact anchor; found "+matches.length+".");
  const marker=matches[0];
  if(!unique(marker))throw new Error("Multiple anchors share the selected line; inspect manually.");
  const {b,end}=section(marker);
  const excerpt=lines.slice(b.start,end).join("\n");
  const chars=Array.from(excerpt);
  if(offset>chars.length)throw new Error("Offset exceeds excerpt length.");
  const next=offset+limit<chars.length?offset+limit:null;
  const links=new Set();
  for(let i=b.start;i<end;i++)if(visible[i])for(const m of lines[i].matchAll(/\]\(([^()\s]+)\)/g))if(/^(?:(?:complete-solutions|candidate-solutions|partial-results|extended-synthesis|current-findings-detail)\.md|catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#entry-[A-Za-z0-9._-]+$/.test(m[1]))links.add(m[1]);
  return {revision:rev,blob:file.sha,path,...record(marker,b,end),
    catalogLinks:[...links].slice(0,30),catalogLinkCount:links.size,
    page:{offset,limit,totalCodePoints:chars.length,nextOffset:next},
    text:chars.slice(offset,offset+limit).join("")};
}

if (typeof module !== "undefined") module.exports = {catalogEntry};
