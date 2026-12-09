// Optional read-only connector direct directory browser; see docs/research-lookup.md.
async function directoryPage({path=".", revision=null, offset=0, limit=30, prefix="", kind="all"}={}, client=tools) {
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  if(typeof path!=="string"||path.length>2048||path.includes("\0")||path.includes("\\")||path.startsWith("/")||
    (path!=="."&&path.split("/").some(p=>!p||p==="."||p===".."))||path.split("/").length>20)
    throw Error("Use a repository-relative tracked directory path or '.' (maximum 20 components)");
  if(revision!==null&&!shaOK(revision))throw Error("Use a full lowercase commit SHA");
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>100||
    typeof prefix!=="string"||prefix.includes("/")||prefix.includes("\0")||!["all","tree","blob","commit"].includes(kind))
    throw Error("Use offset >= 0, limit 1..100, a basename prefix and kind all/tree/blob/commit");
  if(offset>0&&!revision)throw Error("Pagination requires the original immutable revision");
  const get=async suffix=>JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!shaOK(rev))throw Error("Invalid branch revision");
  const c=await get("/git/commits/"+rev);
  if(c.sha!==rev||!shaOK(c.tree?.sha))throw Error("Invalid commit metadata");
  async function readTree(id) {
    const t=await get("/git/trees/"+id);
    if(t.sha!==id||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete or inconsistent tree: "+id);
    const names=new Set();
    for(const e of t.tree) {
      if(!e||typeof e.path!=="string"||!e.path||e.path.includes("/")||e.path.includes("\0")||
         names.has(e.path)||!shaOK(e.sha)||!["tree","blob","commit"].includes(e.type)||
         (e.type==="tree"&&e.mode!=="040000")||
         (e.type==="blob"&&(!["100644","100755","120000"].includes(e.mode)||!Number.isSafeInteger(e.size)||e.size<0))||
         (e.type==="commit"&&e.mode!=="160000"))throw Error("Invalid or duplicate direct tree entry: "+id);
      names.add(e.path);
    }
    return t.tree;
  }
  let tree=c.tree.sha;
  for(const name of path==="."?[]:path.split("/")) {
    const e=(await readTree(tree)).find(e=>e.path===name);
    if(!e||e.type!=="tree")throw Error("Not a tracked directory: "+path);
    tree=e.sha;
  }
  const entries=await readTree(tree);
  const selected=entries.filter(e=>(kind==="all"||e.type===kind)&&e.path.startsWith(prefix))
    .sort((a,b)=>a.path<b.path?-1:a.path>b.path?1:0);
  const url=`https://github.com/${repository}/tree/${rev}`+(path==="."?"":"/"+path.split("/").map(encodeURIComponent).join("/"));
  return {repository,revision:rev,path,tree,url,query:{prefix,kind},
    directEntries:entries.length,contentsApiLimit:1000,atOrAboveContentsLimit:entries.length>=1000,
    page:{offset,limit,total:selected.length,nextOffset:offset+limit<selected.length?offset+limit:null},
    entries:selected.slice(offset,offset+limit).map(e=>({name:e.path,type:e.type,mode:e.mode,sha:e.sha,bytes:e.size??null}))};
}

if (typeof module !== "undefined") module.exports = {directoryPage};
