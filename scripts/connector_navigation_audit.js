// Read-only connector audit of one canonical source at a pinned revision.
// Paste all six functions; call text(await canonicalNavigationAudit({source:"portfolio"})).
// Optional directory prefix bounds tree reads; targetPath checks one exact linked file/path without recursive trees. No changes, gates or proof judgments.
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

function navigationOversize(error) {
  return /\b413\b|(?:response|payload|body|result|output)[^\n]{0,80}(?:too large|size limit|exceed(?:s|ed)?[^\n]{0,35}(?:size|bytes|characters))|(?:maximum|max)[^\n]{0,30}(?:response|payload|body)[^\n]{0,30}size/i.test(String(error));
}

async function navigationLinkedTree({treeSha,prefix,targets,maxTreeRequests=80},readTree) {
  const shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const known=new Set([prefix]), wanted=new Set(targets);
  let requests=0, truncated=0, oversized=0;
  async function checked(sha,recursive) {
    if(requests>=maxTreeRequests)throw Error("Linked-tree request budget exhausted; narrow prefix and rerun at the same revision");
    requests++;
    const t=await readTree(sha,recursive,true);
    if(t.sha!==sha||typeof t.truncated!=="boolean"||!Array.isArray(t.tree)||(!recursive&&t.truncated))
      throw Error("Incomplete or inconsistent tree response");
    const paths=new Map();
    for(const e of t.tree) {
      if(typeof e.path!=="string"||!e.path||e.path.split("/").some(p=>!p||p==="."||p==="..")||
        (!recursive&&e.path.includes("/"))||!shaOK(e.sha)||!["tree","blob","commit"].includes(e.type)||paths.has(e.path))
        throw Error("Invalid or duplicate tracked tree entry");
      paths.set(e.path,e);
    }
    return {paths,truncated:t.truncated};
  }
  async function visit(sha,base,paths) {
    if(!paths.length)return;
    const direct=(await checked(sha,false)).paths, groups=new Map();
    for(const target of paths) {
      const rel=base==="."?target:target.slice(base.length+1);
      const slash=rel.indexOf("/"), first=slash<0?rel:rel.slice(0,slash);
      const entry=direct.get(first);
      if(!entry)continue;
      if(slash<0){known.add(target);continue;}
      if(entry.type!=="tree")continue;
      if(!groups.has(first))groups.set(first,{entry,base:base==="."?first:base+"/"+first,paths:[]});
      groups.get(first).paths.push(target);
    }
    for(const group of groups.values()) {
      let bulk=null;
      try{bulk=await checked(group.entry.sha,true);}
      catch(e){if(!navigationOversize(e))throw e;oversized++;}
      if(bulk) {
        for(const target of group.paths)if(bulk.paths.has(target.slice(group.base.length+1)))known.add(target);
        if(!bulk.truncated)continue;
        truncated++;
      }
      // A truncated recursive response proves presence, never absence.
      // Resolve only the unresolved exact paths through complete child trees.
      await visit(group.entry.sha,group.base,group.paths.filter(p=>!known.has(p)));
    }
  }
  const inScope=p=>prefix==="."||p===prefix||p.startsWith(prefix+"/");
  await visit(treeSha,prefix,[...wanted].filter(p=>p!==prefix&&inScope(p)));
  return {known,requests,truncated,oversized};
}

async function canonicalNavigationAudit({source="portfolio",revision=null,prefix=".",targetPath=null,offset=0,limit=30,checkAnchors=true,treeMode="auto",maxTreeRequests=80}={},client=tools) {
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository, sources=navigationSources();
  const shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const detail=typeof source==="string"&&/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(source);
  if(!detail&&!Object.prototype.hasOwnProperty.call(sources,source))throw Error("Choose portfolio, root, complete, candidate, partial, extended, current, or an exact catalog-details filename");
  if(revision!==null&&!shaOK(revision))throw Error("Use a full immutable commit SHA");
  if(typeof prefix!=="string"||(prefix!=="."&&!/^[A-Za-z0-9_.-]+(?:\/[A-Za-z0-9_.-]+)*$/.test(prefix))||prefix.split("/").some(p=>p===".."||(p==="."&&prefix!==".")))throw Error("Use a canonical directory prefix or '.' for the whole tree");
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>50||typeof checkAnchors!=="boolean")throw Error("Use offset >= 0, limit 1..50, boolean checkAnchors");
  if(!["auto","full","linked"].includes(treeMode)||!Number.isSafeInteger(maxTreeRequests)||maxTreeRequests<1||maxTreeRequests>250)throw Error("Use treeMode auto, full or linked and maxTreeRequests 1..250");
  if(targetPath!==null&&(typeof targetPath!=="string"||targetPath.length>2048||
    !/^[A-Za-z0-9_.-]+(?:\/[A-Za-z0-9_.-]+)*$/.test(targetPath)||
    targetPath.split("/").some(p=>p==="."||p==="..")||targetPath.split("/").length>20||
    prefix!=="."||treeMode!=="auto"))
    throw Error("Use one exact repository-relative targetPath (maximum 20 components) with default prefix and treeMode");
  const inScope=p=>targetPath!==null?p===targetPath:prefix==="."||p===prefix||p.startsWith(prefix+"/");
  const get=async suffix=>JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!shaOK(rev))throw Error("Invalid branch revision");
  const commit=await get("/git/commits/"+rev);
  if(commit.sha!==rev||!shaOK(commit.tree?.sha))throw Error("Inconsistent commit metadata");
  async function treeResponse(sha,recursive=false,allowTruncated=false){
    const t=await get("/git/trees/"+sha+(recursive?"?recursive=1":""));
    if(t.sha!==sha||typeof t.truncated!=="boolean"||(!allowTruncated&&t.truncated)||!Array.isArray(t.tree))throw Error("Incomplete tree response; narrow prefix and rerun at the same revision");
    const seen=new Set();
    for(const e of t.tree){
      if(typeof e.path!=="string"||!e.path||e.path.split("/").some(p=>!p||p==="."||p==="..")||(!recursive&&e.path.includes("/"))||!shaOK(e.sha)||!["tree","blob","commit"].includes(e.type)||seen.has(e.path))throw Error("Invalid or duplicate tracked tree entry");
      seen.add(e.path);
    }
    return t;
  }
  const read=async path=>{
    const f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,ref:rev,path})).result;
    if(typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||!shaOK(f.sha))throw Error("Cannot read ordinary UTF-8 document: "+path);
    return {parsed:parseCanonicalNavigation(path,f.content),sha:f.sha};
  };
  const path=detail?"results/"+source:sources[source], main=await read(path), catalogPaths=new Set(Object.values(sources).slice(1));
  // Explicit entry-* fragments in bounded detail shards have the same navigation
  // semantics as the canonical catalog anchors; do not treat shards as new counts.
  const isCatalogPath=p=>catalogPaths.has(p)||/^results\/catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(p);
  // Descend without listing unrelated problem trees when prefix is specified.
  let subtree=commit.tree.sha, prefixExists=true;
  if(prefix!=="."){
    for(const part of prefix.split("/")){
      const entries=(await treeResponse(subtree)).tree, matches=entries.filter(e=>e.path===part);
      if(matches.length>1)throw Error("Ambiguous tree entry");
      if(!matches.length){prefixExists=false;break;}
      if(matches[0].type!=="tree"||!shaOK(matches[0].sha))throw Error("Prefix must designate a directory: "+prefix);
      subtree=matches[0].sha;
    }
  }
  const selected=main.parsed.links.filter(l=>inScope(l.target));
  const targets=new Set(selected.map(l=>l.target));
  const tracked=new Set(), treeLookup={requested:treeMode,used:prefixExists?"full":"absent-prefix",initialRecursive:null,linkedRequests:0,linkedTruncated:0,linkedOversized:0};
  let targetExists=null;
  if(targetPath!==null){
    // Exact-target audit is intentionally independent of the recursive tree
    // and of unrelated links from the source. Complete direct trees alone
    // establish presence or absence; an incomplete response still fails closed.
    treeLookup.used="exact-target";
    let at=commit.tree.sha, found=true;
    const components=targetPath.split("/");
    for(let i=0;i<components.length;i++){
      const entries=(await treeResponse(at)).tree;
      const e=entries.find(x=>x.path===components[i]);
      if(!e||(i<components.length-1&&e.type!=="tree")){found=false;break;}
      at=e.sha;
    }
    targetExists=found;
    if(found)tracked.add(targetPath);
  } else if(prefixExists){
    tracked.add(prefix);
    let complete=false;
    if(treeMode!=="linked"){
      let bulk=null;
      try{bulk=await treeResponse(subtree,true,true);}
      catch(e){if(treeMode!=="auto"||!navigationOversize(e))throw e;treeLookup.initialRecursive="oversized";}
      if(bulk){
        treeLookup.initialRecursive=bulk.truncated?"truncated":"complete";
        if(bulk.truncated&&treeMode==="full")throw Error("Incomplete tree response; narrow prefix and rerun at the same revision");
        for(const e of bulk.tree){
          const full=prefix==="."?e.path:prefix+"/"+e.path;
          // Incomplete tree entries can witness presence, but cannot prove absence.
          if(!bulk.truncated||targets.has(full))tracked.add(full);
        }
        complete=!bulk.truncated;
      }
    }
    if(!complete){
      treeLookup.used="linked";
      const r=await navigationLinkedTree({treeSha:subtree,prefix,targets:[...targets].filter(p=>!tracked.has(p)),maxTreeRequests},treeResponse);
      for(const p of r.known)tracked.add(p);
      Object.assign(treeLookup,{linkedRequests:r.requests,linkedTruncated:r.truncated,linkedOversized:r.oversized});
    }
  }
  const issues=[], counts={missingPath:0,missingAnchor:0,duplicateAnchor:0,noncanonicalAnchor:0,malformedEncoding:main.parsed.malformed.length};
  // Encoding errors cannot be reliably assigned to a path prefix.
  issues.push(...main.parsed.malformed);
  const maps=new Map(),catalogBlobs={};
  function recordDefinitions(p,doc,report){
    const names=new Map();
    for(const a of doc.parsed.anchors){
      // Root-owned detail planners preserve both existing name and id
      // anchors. Other catalogs retain the canonical name-only convention.
      if(a.kind==="id"&&p!==sources.root){
        if(report){counts.noncanonicalAnchor++;issues.push({line:a.line,kind:"noncanonical-anchor",target:p+"#"+a.name});}
      } else if(names.has(a.name)){
        if(report){counts.duplicateAnchor++;issues.push({line:a.line,kind:"duplicate-anchor",target:p+"#"+a.name,firstLine:names.get(a.name)});}
      } else names.set(a.name,a.line);
    }
    maps.set(p,names);catalogBlobs[p]=doc.sha;
  }
  if(checkAnchors&&isCatalogPath(path))recordDefinitions(path,main,true);
  if(checkAnchors){
    const needed=[...new Set(selected.filter(l=>isCatalogPath(l.target)&&tracked.has(l.target)&&/^entry-[A-Za-z0-9._-]+$/.test(l.fragment??"")).map(l=>l.target))].filter(p=>!maps.has(p));
    for(const p of needed)recordDefinitions(p,await read(p),false);
  }
  for(const l of selected){
    if(l.hasPath&&!tracked.has(l.target)){
      counts.missingPath++;issues.push({line:l.line,kind:"missing-path",raw:l.raw,target:l.target});continue;
    }
    if(checkAnchors&&isCatalogPath(l.target)&&/^entry-[A-Za-z0-9._-]+$/.test(l.fragment??"")&&maps.has(l.target)&&!maps.get(l.target).has(l.fragment)){
      counts.missingAnchor++;issues.push({line:l.line,kind:"missing-anchor",raw:l.raw,target:l.target+"#"+l.fragment});
    }
  }
  issues.sort((a,b)=>a.line-b.line||(a.kind<b.kind?-1:a.kind>b.kind?1:0));
  return {revision:rev,source,path,sourceBlob:main.sha,prefix,prefixExists,targetPath,targetExists,checkAnchors,treeLookup,catalogBlobs,trackedEntries:tracked.size,linksParsed:main.parsed.links.length,linksInScope:selected.length,counts,page:{offset,limit,total:issues.length,nextOffset:offset+limit<issues.length?offset+limit:null},issues:issues.slice(offset,offset+limit),note:"Simple local inline links and explicit entry-* anchors only. Source anchor definitions and malformed encodings are reported irrespective of prefix or targetPath. Root explicit name/id anchors are accepted; other catalogs require name anchors. In exact-target mode trackedEntries is zero or one; in linked mode it counts confirmed selected targets plus the prefix, not every repository entry. Other fragments, external URLs, complex Markdown and mathematical claims are not checked."};
}

if (typeof module !== "undefined") module.exports={navigationSources,navigationPath,parseCanonicalNavigation,navigationOversize,navigationLinkedTree,canonicalNavigationAudit};
