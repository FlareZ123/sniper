// Read-only connector audit of one canonical source at a pinned revision.
// Paste all four functions; call text(await canonicalNavigationAudit({source:"portfolio"})).
// Optional directory prefix bounds tree reads. No changes, gates or proof judgments.
function navigationSources() {
  return {portfolio:"problems/README.md",root:"results/README.md",complete:"results/complete-solutions.md",candidate:"results/candidate-solutions.md",partial:"results/partial-results.md",extended:"results/extended-synthesis.md",current:"results/current-findings-detail.md"};
}

function navigationPath(source,raw) {
  const decoded=decodeURIComponent(raw);
  if (!decoded) return source;
  const components=(source.slice(0,source.lastIndexOf("/"))+"/"+decoded).split("/");
  const result=[];
  for(const component of components) {
    if(!component||component===".")continue;
    if(component===".."&&result.length&&result[result.length-1]!=="..")result.pop();
    else result.push(component);
  }
  return result.join("/")||".";
}

function parseCanonicalNavigation(source,markdown) {
  const links=[],anchors=[],malformed=[];
  let fence=null;
  for(const [index,line] of markdown.split(/\r\n|\n|\r/).entries()){
    const n=index+1, marker=line.match(/^\s*(`{3,}|~{3,})/);
    if(marker){const token=marker[1];if(!fence)fence=token;else if(token[0]===fence[0]&&token.length>=fence.length)fence=null;continue;}
    if(fence)continue;
    for(const a of line.matchAll(/<a (name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g)) anchors.push({line:n,name:a[2],kind:a[1]});
    for(const m of line.matchAll(/\]\(([^()\s]+)\)/g)){
      const raw=m[1];if(/^(\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(raw))continue;
      const hash=raw.indexOf("#");
      const fragment=hash<0?null:raw.slice(hash+1);
      const path=(hash<0?raw:raw.slice(0,hash)).split("?",1)[0];
      // Ignore ordinary same-document fragments and query-only links.
      if(!path&&!/^entry-[A-Za-z0-9._-]+$/.test(fragment??""))continue;
      try{links.push({line:n,raw,target:navigationPath(source,path),hasPath:!!path,fragment});}
      catch(e){malformed.push({line:n,kind:"malformed-percent-encoding",raw});}
    }
  }
  return {links,anchors,malformed};
}

async function canonicalNavigationAudit({source="portfolio",revision=null,prefix=".",offset=0,limit=30,checkAnchors=true}={},client=tools) {
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository, sources=navigationSources();
  const shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  if(!Object.prototype.hasOwnProperty.call(sources,source))throw Error("Choose portfolio, root, complete, candidate, partial, extended or current");
  if(revision!==null&&!shaOK(revision))throw Error("Use a full immutable commit SHA");
  if(typeof prefix!=="string"||(prefix!=="."&&!/^[A-Za-z0-9_.-]+(?:\/[A-Za-z0-9_.-]+)*$/.test(prefix))||prefix.split("/").some(p=>p===".."||(p==="."&&prefix!==".")))throw Error("Use a canonical directory prefix or '.' for the whole tree");
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>50||typeof checkAnchors!=="boolean")throw Error("Use offset >= 0, limit 1..50, boolean checkAnchors");
  const inScope=p=>prefix==="."||p===prefix||p.startsWith(prefix+"/");
  const get=async suffix=>JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!shaOK(rev))throw Error("Invalid branch revision");
  const commit=await get("/git/commits/"+rev);
  if(commit.sha!==rev||!shaOK(commit.tree?.sha))throw Error("Inconsistent commit metadata");
  async function tree(sha,recursive=false){
    const t=await get("/git/trees/"+sha+(recursive?"?recursive=1":""));
    if(t.sha!==sha||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete tree response; narrow prefix and rerun at the same revision");
    return t.tree;
  }
  const read=async path=>{
    const f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,ref:rev,path})).result;
    if(typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||!shaOK(f.sha))throw Error("Cannot read ordinary UTF-8 document: "+path);
    return {parsed:parseCanonicalNavigation(path,f.content),sha:f.sha};
  };
  const path=sources[source], main=await read(path), catalogPaths=new Set(Object.values(sources).slice(2));
  // Descend without listing unrelated problem trees when prefix is specified.
  let subtree=commit.tree.sha, prefixExists=true;
  if(prefix!=="."){
    for(const part of prefix.split("/")){
      const entries=await tree(subtree), matches=entries.filter(e=>e.path===part);
      if(matches.length>1)throw Error("Ambiguous tree entry");
      if(!matches.length){prefixExists=false;break;}
      if(matches[0].type!=="tree"||!shaOK(matches[0].sha))throw Error("Prefix must designate a directory: "+prefix);
      subtree=matches[0].sha;
    }
  }
  const tracked=new Set();
  if(prefixExists){
    tracked.add(prefix);
    for(const e of await tree(subtree,true)){
      if(typeof e.path!=="string"||!e.path||!shaOK(e.sha)||!["tree","blob","commit"].includes(e.type))throw Error("Invalid tracked entry");
      tracked.add(prefix==="."?e.path:prefix+"/"+e.path);
    }
  }
  const issues=[], counts={missingPath:0,missingAnchor:0,duplicateAnchor:0,noncanonicalAnchor:0,malformedEncoding:main.parsed.malformed.length};
  // Encoding errors cannot be reliably assigned to a path prefix.
  issues.push(...main.parsed.malformed);
  const maps=new Map(),catalogBlobs={};
  function recordDefinitions(p,doc,report){
    const names=new Map();
    for(const a of doc.parsed.anchors){
      if(a.kind==="id"){
        if(report){counts.noncanonicalAnchor++;issues.push({line:a.line,kind:"noncanonical-anchor",target:p+"#"+a.name});}
      } else if(names.has(a.name)){
        if(report){counts.duplicateAnchor++;issues.push({line:a.line,kind:"duplicate-anchor",target:p+"#"+a.name,firstLine:names.get(a.name)});}
      } else names.set(a.name,a.line);
    }
    maps.set(p,names);catalogBlobs[p]=doc.sha;
  }
  if(checkAnchors&&catalogPaths.has(path))recordDefinitions(path,main,true);
  const selected=main.parsed.links.filter(l=>inScope(l.target));
  if(checkAnchors){
    const needed=[...new Set(selected.filter(l=>catalogPaths.has(l.target)&&tracked.has(l.target)&&/^entry-[A-Za-z0-9._-]+$/.test(l.fragment??"")).map(l=>l.target))].filter(p=>!maps.has(p));
    for(const p of needed)recordDefinitions(p,await read(p),false);
  }
  for(const l of selected){
    if(l.hasPath&&!tracked.has(l.target)){
      counts.missingPath++;issues.push({line:l.line,kind:"missing-path",raw:l.raw,target:l.target});continue;
    }
    if(checkAnchors&&catalogPaths.has(l.target)&&/^entry-[A-Za-z0-9._-]+$/.test(l.fragment??"")&&maps.has(l.target)&&!maps.get(l.target).has(l.fragment)){
      counts.missingAnchor++;issues.push({line:l.line,kind:"missing-anchor",raw:l.raw,target:l.target+"#"+l.fragment});
    }
  }
  issues.sort((a,b)=>a.line-b.line||(a.kind<b.kind?-1:a.kind>b.kind?1:0));
  return {revision:rev,source,path,sourceBlob:main.sha,prefix,prefixExists,checkAnchors,catalogBlobs,trackedEntries:tracked.size,linksParsed:main.parsed.links.length,linksInScope:selected.length,counts,page:{offset,limit,total:issues.length,nextOffset:offset+limit<issues.length?offset+limit:null},issues:issues.slice(offset,offset+limit),note:"Simple local inline links and explicit entry-* anchors only. Source anchor definitions and malformed encodings are reported irrespective of prefix. Other fragments, external URLs, complex Markdown and mathematical claims are not checked."};
}

if (typeof module !== "undefined") module.exports={navigationSources,navigationPath,parseCanonicalNavigation,canonicalNavigationAudit};
