// Read-only message body and evidence navigation; paste both functions into Code Mode.
// Pass a pinned communicationWindow page (limit <= 8). See docs/coordination.md.
function parseMessageEvidence(source, markdown, limit=8) {
  const links=[], otherHashes=new Set(), adjacentHashes=new Set(), linkRevisions=new Set();
  let total=0, fence=null;
  const shaPattern=/\b[0-9a-f]{40}\b/gi;
  const normalize=(base,parts)=>{
    const a=base.slice();
    for(const part of parts){
      if(part==="."||part==="")continue;
      if(part===".."){if(!a.length)return null;a.pop();}
      else a.push(part);
    }
    return a.join("/");
  };
  for(const [i,line] of markdown.split(/\r\n|\n|\r/).entries()){
    const fm=/^ {0,3}(`{3,}|~{3,})/.exec(line);
    if(fence){if(fm&&fm[1][0]===fence[0]&&fm[1].length>=fence.length&&!line.slice(fm[0].length).trim())fence=null;continue;}
    if(fm){fence=fm[1];continue;}
    for(const m of line.matchAll(shaPattern))otherHashes.add(m[0].toLowerCase());
    for(const m of line.matchAll(/\[([^\]\n]+)\]\(([^()\s]+)\)/g)){
      if(m.index>0&&line[m.index-1]==="!")continue;
      const raw=m[2];
      if(raw.length>1024)continue;
      const absolute=/^https:\/\/github\.com\/FlareZ123\/sniper\/(?:blob|tree)\/(main|[0-9a-f]{40})\/(.+)$/.exec(raw);
      if(!absolute&&/^(?:\/|[A-Za-z][A-Za-z0-9+.-]*:|#)/.test(raw))continue;
      const ref=absolute?absolute[1]:null;
      const encoded=(absolute?absolute[2]:raw).split(/[?#]/,1)[0];
      let parts;
      try{parts=encoded.split("/").map(decodeURIComponent);}catch(e){continue;}
      if(parts.some(p=>/[\\/\x00-\x1f\x7f]/.test(p))||parts.length>30)continue;
      const rootParts=parts.slice();
      while(rootParts[0]===".."||rootParts[0]===".")rootParts.shift();
      const canonical=normalize([],rootParts);
      if(!canonical||! /^(?:problems|results)\//.test(canonical))continue;
      const literal=normalize(absolute?[]:source.split("/").slice(0,-1),parts);
      const alt=!absolute&&canonical!==literal?canonical:null;
      const tail=line.slice(m.index+m[0].length);
      // Only an immediately adjacent full hash token is a possible artifact pin.
      // Other hashes in the message remain unclassified (commit, blob, etc.).
      const pm=/^\s*(?:\(\s*)?(?:blob(?:\s+SHA)?\s*[:=]?\s*)?`?([0-9a-f]{40})`?(?![0-9a-f])/i.exec(tail);
      const pin=pm?pm[1].toLowerCase():null;
      if(pin)adjacentHashes.add(pin);
      if(ref&&ref!=="main")linkRevisions.add(ref);
      total++;
      if(links.length<limit)links.push({line:i+1,label:m[1].slice(0,120),raw,ref,literal,rootAlternative:alt,adjacentHash:pin});
    }
  }
  return {links,totalLinks:total,otherHashTokens:[...otherHashes].filter(x=>!adjacentHashes.has(x)&&!linkRevisions.has(x)).slice(0,8),
    otherHashTokenCount:[...otherHashes].filter(x=>!adjacentHashes.has(x)&&!linkRevisions.has(x)).length};
}

async function messageEvidencePage({window,bodyTerms=[],termMode="all",maxLinks=5,maxTreeReads=12,maxMessageBytes=32768}={},client=tools) {
  const repo="FlareZ123/sniper", api="https://api.github.com/repos/"+repo;
  const shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const int=(n,a,b)=>Number.isSafeInteger(n)&&n>=a&&n<=b;
  const validPath=p=>typeof p==="string"&&p.length<=1024&&!p.includes("\\")&&!/[\x00-\x1f\x7f]/.test(p)&&p.split("/").every(x=>x&&x!=="."&&x!=="..");
  if(!window||!shaOK(window.revision)||!Array.isArray(window.rows)||window.rows.length>8||
     !Array.isArray(bodyTerms)||bodyTerms.length>8||bodyTerms.some(t=>typeof t!=="string"||!t.trim()||t.length>160)||
     !["all","any"].includes(termMode)||!int(maxLinks,1,10)||!int(maxTreeReads,1,24)||!int(maxMessageBytes,1,65536))
    throw Error("Supply one communicationWindow page of 0..8 rows, up to 8 literal body terms, all/any mode, maxLinks 1..10, maxTreeReads 1..24 and maxMessageBytes 1..65536");
  const unique=new Set();
  for(const r of window.rows){
    if(!r||!validPath(r.path)||! /^(?:communications|broadcasts?)\/.+\.md$/i.test(r.path)||!shaOK(r.blob)||unique.has(r.path))
      throw Error("Invalid or duplicate message row");
    unique.add(r.path);
  }
  const normalized=bodyTerms.map(t=>t.trim().normalize("NFC").toLowerCase());
  const clip=(s,n)=>Array.from(s).slice(0,n).join("");
  const byteCount=s=>{let n=0;for(const ch of s){const cp=ch.codePointAt(0);if(cp>=0xd800&&cp<=0xdfff)throw Error("Unpaired surrogate");n+=cp<128?1:cp<2048?2:cp<65536?3:4;}return n;};
  const treeCache=new Map(),commitCache=new Map();
  let metadataReads=0;
  async function get(suffix){
    if(metadataReads>=maxTreeReads)throw Error("Metadata budget exhausted; narrow the message page");
    metadataReads++;
    return JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  }
  async function root(rev){
    if(!commitCache.has(rev)){
      const c=await get("/git/commits/"+rev);
      if(c.sha!==rev||!shaOK(c.tree?.sha))throw Error("Inconsistent commit response");
      commitCache.set(rev,c.tree.sha);
    }
    return commitCache.get(rev);
  }
  async function tree(sha){
    if(!treeCache.has(sha)){
      const t=await get("/git/trees/"+sha);
      if(t.sha!==sha||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete or inconsistent direct tree");
      const map=new Map();
      for(const e of t.tree){
        if(!e||!validPath(e.path)||e.path.includes("/")||!shaOK(e.sha)||map.has(e.path)||
          !["tree","blob","commit"].includes(e.type)||
          (e.type==="tree"&&e.mode!=="040000")||
          (e.type==="blob"&&!["100644","100755","120000"].includes(e.mode))||
          (e.type==="commit"&&e.mode!=="160000"))throw Error("Invalid or duplicate tree entry");
        map.set(e.path,e);
      }
      treeCache.set(sha,map);
    }
    return treeCache.get(sha);
  }
  async function locate(path,rev,pin){
    if(!path)return {state:"missing",reason:"relative link traverses above repository root"};
    if(!validPath(path))return {state:"unknown",reason:"unsupported path"};
    try{
      let parent=await root(rev),e;
      const parts=path.split("/");
      for(let j=0;j<parts.length;j++){
        e=(await tree(parent)).get(parts[j]);
        if(!e)return {state:"missing",reason:"absent from complete direct tree",missingComponent:parts.slice(0,j+1).join("/")};
        if(j+1<parts.length){if(e.type!=="tree")return {state:"missing",reason:"intermediate component is not a directory"};parent=e.sha;}
      }
      const ordinary=e.type==="blob"&&["100644","100755"].includes(e.mode);
      const url=`https://github.com/${repo}/${e.type==="tree"?"tree":"blob"}/${rev}/${parts.map(encodeURIComponent).join("/")}`;
      return {state:"present",type:e.type,mode:e.mode,sha:e.sha,url,
        adjacentHashCheck:pin?(ordinary?(pin===e.sha?"match":"mismatch"):"not-an-ordinary-blob"):"not-specified"};
    }catch(e){return {state:"unknown",reason:String(e).slice(0,220)};}
  }
  const rows=[],unread=[];
  let readCount=0,matchedCount=0;
  for(const r of window.rows){
    if(!int(r.bytes,0,maxMessageBytes)){unread.push({path:r.path,blob:r.blob,reason:"missing size or exceeds message byte budget"});continue;}
    let content;
    try{
      const f=(await client.mcp__GitHub__fetch_file({repository_full_name:repo,path:r.path,ref:window.revision})).result;
      if(!f||f.sha!==r.blob||f.encoding!=="utf-8"||f.git_lfs_pointer||typeof f.content!=="string"||
         f.content.includes("\0")||f.content.startsWith("version https://git-lfs.github.com/spec/v1")||byteCount(f.content)!==r.bytes)
        throw Error("Pinned path/blob or byte length differs from communicationWindow");
      content=f.content;readCount++;
    }catch(e){unread.push({path:r.path,blob:r.blob,reason:String(e).slice(0,220)});continue;}
    const norm=content.normalize("NFC").toLowerCase();
    const matches=normalized.filter(t=>norm.includes(t));
    if(normalized.length&&(termMode==="all"?matches.length!==normalized.length:!matches.length))continue;
    matchedCount++;
    const parsed=parseMessageEvidence(r.path,content,maxLinks);
    const lines=content.split(/\r\n|\n|\r/);
    const excerptIndex=lines.findIndex(l=>normalized.some(t=>l.normalize("NFC").toLowerCase().includes(t)));
    const evidence=[];
    for(const link of parsed.links){
      const rev=link.ref&&link.ref!=="main"?link.ref:window.revision;
      const literal=await locate(link.literal,rev,link.adjacentHash);
      // Do not suggest a repair on a transport error or if the literal path exists.
      // The alternative is a lead only; a matching adjacent hash is stronger evidence.
      const alternative=literal.state==="missing"&&link.rootAlternative?
        {path:link.rootAlternative,...await locate(link.rootAlternative,rev,link.adjacentHash)}:null;
      evidence.push({...link,revision:rev,literalCheck:literal,alternative});
    }
    rows.push({path:r.path,blob:r.blob,bytes:r.bytes,matchedTerms:matches,
      title:clip(lines.find(l=>l.trim())??"",200),
      excerpt:excerptIndex>=0?{line:excerptIndex+1,text:clip(lines[excerptIndex],320)}:null,
      totalLinks:parsed.totalLinks,omittedLinks:parsed.totalLinks-evidence.length,
      otherHashTokens:parsed.otherHashTokens,otherHashTokenCount:parsed.otherHashTokenCount,evidence});
  }
  return {revision:window.revision,asOf:window.asOf??null,sourcePage:window.page??null,
    query:{bodyTerms,termMode},selected:window.rows.length,readCount,matchedCount,unread,metadataReads,rows,
    note:"Bounded literal message-body search of only the supplied pinned window page. Continue with the original communicationWindow revision/asOf and nextOffset. Message reads check reported blob and UTF-8 byte length, not an independent hash recomputation. Only simple inline Markdown links to problems/results and same-repo main/full-commit links are parsed; other forms may be missed. Main links are checked at the window revision, full-commit links at their explicit revision. A root alternative is not an edit or a proof/review verdict. Adjacent hash tokens are possible blob pins, not proof of intent; unassociated hashes are unclassified. Missing requires a complete tree; unknown or unread is not absence. No source body or mathematical artifact is executed or modified."};
}

if (typeof module !== 'undefined') module.exports = {parseMessageEvidence,messageEvidencePage};
