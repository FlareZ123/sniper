// Read-only connector helper: paste sourceReferenceLookup into Code Mode.
// Find explicit arXiv/MO/WOWII source references before knowing the problem slug.
// text(await sourceReferenceLookup({source:"arXiv:2404.05963",scope:"all"}));
// No new generated index, equivalence decision, research gate or writes.

async function sourceReferenceLookup({source,scope="portfolio",revision=null,offset=0,limit=null,document=null,line=null}={},client=tools){
  const repository="FlareZ123/sniper";
  const paths={portfolio:"problems/README.md",root:"results/README.md",complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",partial:"results/partial-results.md",extended:"results/extended-synthesis.md",current:"results/current-findings-detail.md"};
  const own=(o,k)=>Object.prototype.hasOwnProperty.call(o,k);
  const hash=s=>typeof s==="string"&&/^[a-f0-9]{40}$/.test(s);
  if(typeof source!=="string"||source.length>250)throw Error("Supply one arXiv identifier, MathOverflow question reference or WOWII problem number.");
  const q=source.trim();
  const arxivID="(?:\\d{4}\\.\\d{4,5}|[a-z][a-z.-]*/\\d{7})";
  const arxivPrefix="(?:\\barxiv\\s*[:#]?\\s*|https?://(?:www\\.)?arxiv\\.org/(?:abs|pdf|html)/)";
  const moPrefix="(?:\\b(?:MO|MathOverflow)(?:\\s+questions?)?\\s*[:#]?\\s*|https?://(?:www\\.)?mathoverflow\\.net/(?:questions|q)/)";
  const arxivQuery=new RegExp("^(?:"+arxivPrefix+")?("+arxivID+")(?:v[1-9]\\d*)?(?:\\.pdf)?/?$","i").exec(q);
  const moQuery=new RegExp("^"+moPrefix+"([1-9]\\d*)(?:/[^\\s?#]*)?(?:[?#][^\\s]*)?$","i").exec(q);
  const wowQuery=/^(?:WOWII|Written on the Wall II)[ \t]+#?[ \t]*([1-9]\d{0,3}[a-z]?)$/i.exec(q);
  if(!arxivQuery&&!moQuery&&!wowQuery)throw Error("Use arXiv:YYMM.NNNNN (or a legacy ID/URL), MO <question number>/question URL or WOWII <problem number and optional letter>; bare integers are ambiguous.");
  const kind=arxivQuery?"arxiv":moQuery?"mathoverflow":"wowii",id=(arxivQuery??moQuery??wowQuery)[1].toLowerCase();
  const escaped=id.replace(/[.*+?^${}()|[\]\\]/g,"\\$&");
  const pattern=kind==="arxiv"
    ? new RegExp(arxivPrefix+escaped+"(?:v([1-9]\\d*))?(?:\\.pdf)?(?![a-z0-9_/-]|\\.\\d)","gi")
    : new RegExp(moPrefix+escaped+"(?![a-z0-9])","gi");
  function wowiiHits(s){
    // Only explicit textual source labels; never infer identifiers from slugs or arbitrary numbers.
    // Support adjacent enumerations, slash-letter shorthand and unspaced numeric ranges.
    const hits=[];
    for(const start of s.matchAll(/\b(?:WOWII|Written on the Wall II)[ \t]+#?[ \t]*([1-9]\d{0,3}[a-z]?)(?![a-z0-9])/gi)){
      let last=start[1].toLowerCase(),end=start.index+start[0].length,found=last===id;
      for(;;){
        const tail=s.slice(end);
        const range=/^[–-]([1-9]\d{0,3})(?![a-z0-9])/i.exec(tail);
        if(range&&/^\d+$/.test(last)&&Number(range[1])>=Number(last)){
          if(/^\d+$/.test(id)&&Number(last)<=Number(id)&&Number(id)<=Number(range[1]))found=true;
          last=range[1];end+=range[0].length;continue;
        }
        const shorthand=/^\/([a-z])(?![a-z0-9])/i.exec(tail);
        if(shorthand&&/^\d+[a-z]$/.test(last)){
          last=last.slice(0,-1)+shorthand[1].toLowerCase();end+=shorthand[0].length;
          if(last===id)found=true;
          continue;
        }
        const item=/^[ \t]*(?:,?[ \t]+and[ \t]+|[,/&][ \t]*)#?[ \t]*([1-9]\d{0,3}[a-z]?)(?![a-z0-9])/i.exec(tail);
        if(!item)break;
        last=item[1].toLowerCase();end+=item[0].length;
        if(last===id)found=true;
      }
      if(found)hits.push(Object.assign([s.slice(start.index,end)],{index:start.index}));
    }
    return hits;
  }
  if(scope!=="all"&&!own(paths,scope))throw Error("Choose all, portfolio, root, complete, candidate, partial, extended or current.");
  const selected=scope==="all"?Object.keys(paths):[scope];
  if(revision!==null&&!hash(revision))throw Error("Use a full lowercase immutable commit SHA.");
  const excerpt=line!==null||document!==null;
  if(excerpt&&(!own(paths,document)||!selected.includes(document)||!Number.isSafeInteger(line)||line<1||revision===null))
    throw Error("Line excerpt needs a document within the scope, positive line and discovery revision.");
  limit=limit??(excerpt?4000:20);
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>(excerpt?8000:40))throw Error("Use offset >= 0 and limit 1..40 matches or 1..8000 excerpt code points.");
  if(offset>0&&revision===null)throw Error("Later pages require the discovery revision.");
  const rev=revision??JSON.parse((await client.mcp__GitHub__fetch({url:`https://api.github.com/repos/${repository}/git/ref/heads/main`})).result.content).object?.sha;
  if(!hash(rev))throw Error("Unexpected branch revision.");
  const docs=excerpt?[document]:selected;
  const rows=[], coverage=[];
  function linkedSlugs(s,path){
    const slugs=new Set();
    for(const m of s.matchAll(/\]\(([^()\s]+)\)/g)){
      const raw=m[1];
      if(/^(#|\/|[a-z][a-z0-9+.-]*:)/i.test(raw))continue;
      let target;
      try{target=decodeURIComponent(raw.split(/[?#]/,1)[0]);}catch{continue;}
      const parts=[];
      for(const p of (path.split("/").slice(0,-1).join("/")+"/"+target).split("/")){
        if(!p||p===".")continue;
        if(p===".."){if(!parts.length){parts.push("..");break;}parts.pop();}
        else parts.push(p);
      }
      if(parts[0]==="problems"&&/^[A-Za-z0-9][A-Za-z0-9_.-]*$/.test(parts[1]??""))slugs.add(parts[1]);
    }
    return [...slugs].sort();
  }
  for(const key of docs){
    const path=paths[key],f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev})).result;
    if(!f||typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||!hash(f.sha))throw Error("Incomplete/non-text source: "+path);
    let fence=null,matched=0,occurrences=0;
    for(const [i,s] of f.content.split(/\r\n|\n|\r/).entries()){
      const marker=s.match(/^ {0,3}(`{3,}|~{3,})/);
      if(fence){if(marker&&marker[1][0]===fence[0]&&marker[1].length>=fence.length&&!s.slice(marker[0].length).trim())fence=null;continue;}
      if(marker){fence=marker[1];continue;}
      const hits=kind==="wowii"?wowiiHits(s):[...s.matchAll(pattern)];
      if(!hits.length)continue;
      matched++;occurrences+=hits.length;
      const slugs=linkedSlugs(s,path),chars=Array.from(s);
      const start=Math.max(0,Array.from(s.slice(0,hits[0].index)).length-65),end=Math.min(chars.length,start+240);
      const markers=[...s.matchAll(/<a (name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)];
      const anchors=[...new Set(markers.map(m=>m[2]))];
      const legacy=[...new Set(markers.filter(m=>m[1]==="id").map(m=>m[2]))];
      rows.push({document:key,path,blob:f.sha,line:i+1,referenceCount:hits.length,references:[...new Set(hits.map(m=>m[0]))].slice(0,8),
        linkedSlugCount:slugs.length,linkedSlugs:slugs.slice(0,20),lineAnchors:anchors.slice(0,8),noncanonicalLineAnchors:legacy.slice(0,8),
        preview:(start?"…":"")+chars.slice(start,end).join("")+(end<chars.length?"…":""),
        url:`https://github.com/${repository}/blob/${rev}/${path}#L${i+1}`,raw:s});
    }
    coverage.push({document:key,path,blob:f.sha,matchedLines:matched,referenceOccurrences:occurrences});
  }
  const common={revision:rev,query:{kind,id},scope,coverage,
    note:"Explicit source mentions only. Versions of one arXiv identifier are grouped; WOWII grouped labels are navigation leads, not statement identifications; same-line problem links are navigation leads, not proof of attribution, equivalence, novelty or solution status. Unmatched text, local dossiers, unlinked or implicit references, external content and fenced examples are outside this search. No result is not proof of absence."};
  if(excerpt){
    const r=rows.find(x=>x.document===document&&x.line===line);
    if(!r)throw Error("Line is not an explicit matching source reference at this revision.");
    const {raw,...record}=r,chars=Array.from(raw);
    if(offset>chars.length)throw Error("Offset exceeds line length.");
    return {...common,...record,page:{offset,limit,totalCodePoints:chars.length,nextOffset:offset+limit<chars.length?offset+limit:null},text:chars.slice(offset,offset+limit).join("")};
  }
  if(offset>rows.length)throw Error("Offset exceeds matching line count.");
  return {...common,page:{offset,limit,total:rows.length,nextOffset:offset+limit<rows.length?offset+limit:null},matches:rows.slice(offset,offset+limit).map(({raw,...record})=>record)};
}

if (typeof module !== "undefined") module.exports={sourceReferenceLookup};
