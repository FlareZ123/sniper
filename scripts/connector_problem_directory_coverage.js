// Read-only connector portfolio/direct-directory coverage. Paste the functions from
// connector_index_snapshot.js and the first two functions here into Code Mode.
// Example: text(await problemDirectoryCoverage({kind:"attention",limit:20}));
// Later pages require the returned revision. No moves, locks, writes or new registry.

function parseProblemDirectoryCoverage(markdown, entries) {
  const lines=markdown.split(/\r\n|\n|\r/), header="| Problem | Status | Current result / next obligation |";
  const heads=lines.flatMap((s,i)=>s===header?[i]:[]);
  if(heads.length!==1||!/^\|(?:\s*:?-{3,}:?\s*\|){3}\s*$/.test(lines[heads[0]+1]??""))throw Error("Canonical table header/separator missing or ambiguous");
  const dir=new Map(entries.filter(e=>e.type==="tree").map(e=>[e.path,e.sha]));
  const rows=new Map(), aliases=new Map(), malformed=[], detached=[], aliasIssues=[];
  const slugOf=raw=>{
    let target;try{target=decodeURIComponent(raw.split(/[?#]/,1)[0]);}catch{return null;}
    const parts=target.split("/");
    if(parts.length<2||parts.some(p=>!p||p==="."||p===".."||p.includes("\\")||p.includes("\0"))||!/^[A-Za-z0-9][A-Za-z0-9_.-]*$/.test(parts[0]))return null;
    return parts[0];
  };
  let i=heads[0]+2;
  for(;i<lines.length&&lines[i].startsWith("|");i++){
    const s=lines[i], p=[...s.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
    const link=p.length===4&&p[0]===0&&p[3]===s.length-1?/^\[([^\]]+)\]\(([^()\s]+)\)/.exec(s.slice(1,p[1]).trim()):null;
    const slug=link&&slugOf(link[2]);
    if(!slug){malformed.push({line:i+1,reason:"invalid three-column row or first local problem link"});continue;}
    if(!rows.has(slug))rows.set(slug,[]);
    rows.get(slug).push(i+1);
  }
  // Supporting aliases may be in the preamble (current table-at-EOF
  // layout) or in the historical footer. Parse rows first so either
  // location can refer to an already registered dossier.
  const tableEnd=i;
  let support=false,fence=null;
  for(i=0;i<lines.length;i++){
    if(i===heads[0]){i=tableEnd-1;support=false;fence=null;continue;}
    const s=lines[i],marker=s.match(/^ {0,3}(`{3,}|~{3,})/);
    if(fence){if(marker&&marker[1][0]===fence[0]&&marker[1].length>=fence.length&&!s.slice(marker[0].length).trim())fence=null;continue;}
    if(marker){fence=marker[1];continue;}
    if(i>=tableEnd&&s.startsWith("|"))detached.push({line:i+1,reason:"pipe line after canonical table"});
    if(/^#{1,2}(?:\s|$)/.test(s)){support=s==="## Supporting directories for already registered questions";continue;}
    if(!support||!s.startsWith("- "))continue;
    const link=/^- \[[^\]]+\]\(([^()\s]+)\)/.exec(s), slug=link&&slugOf(link[1]);
    if(!slug||!link[1].endsWith("/README.md")){aliasIssues.push({line:i+1,reason:"missing supporting README link"});continue;}
    const targets=[...new Set([...s.slice(link[0].length).matchAll(/\]\(([^()\s]+)\)/g)].map(m=>slugOf(m[1])).filter(x=>x&&x!==slug&&rows.has(x)&&dir.has(x)))];
    if(!dir.has(slug)||rows.has(slug)||targets.length!==1||aliases.has(slug)){aliasIssues.push({line:i+1,slug,reason:"absent, registered, repeated, or ambiguous supporting directory reference"});continue;}
    aliases.set(slug,{line:i+1,canonicalSlug:targets[0]});
  }
  const records=[...new Set([...dir.keys(),...rows.keys()])].sort().map(slug=>{
    const rowLines=rows.get(slug)??[], tree=dir.get(slug)??null, alias=aliases.get(slug)??null;
    return {slug,tree,rowCount:rowLines.length,rowLines:rowLines.slice(0,20),alias,kind:!tree?"portfolio-only":rowLines.length>1?"multiple-rows":rowLines.length===1?"registered":alias?"support-reference":"unlisted"};
  });
  const kinds=["registered","multiple-rows","support-reference","unlisted","portfolio-only"];
  return {records,counts:Object.fromEntries(kinds.map(k=>[k,records.filter(x=>x.kind===k).length])),parsedRows:[...rows.values()].reduce((a,b)=>a+b.length,0),malformed,detached,aliasIssues};
}

async function problemDirectoryCoverage({revision=null,kind="attention",prefix="",offset=0,limit=25}={},client=tools,readerFactory=typeof canonicalIndexReader==="function"?canonicalIndexReader:null){
  const repository="FlareZ123/sniper",api="https://api.github.com/repos/"+repository,sha=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  if(revision!==null&&!sha(revision)||offset>0&&!revision)throw Error("Use the original immutable commit SHA for later pages");
  if(!["all","attention","registered","multiple-rows","support-reference","unlisted","portfolio-only"].includes(kind)||typeof prefix!=="string"||prefix.includes("/")||prefix.includes("\0")||!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>50)throw Error("Invalid filter or page (limit 1..50)");
  if(typeof readerFactory!=="function")throw Error("Include canonicalIndexReader from connector_index_snapshot.js");
  const get=async p=>JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!sha(rev))throw Error("Invalid revision");
  const c=await get("/git/commits/"+rev);
  if(c.sha!==rev||!sha(c.tree?.sha))throw Error("Invalid commit metadata");
  async function tree(id){
    const t=await get("/git/trees/"+id);
    if(t.sha!==id||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete direct tree");
    const seen=new Set();
    for(const e of t.tree){
      if(!e||typeof e.path!=="string"||!e.path||e.path.includes("/")||e.path.includes("\0")||seen.has(e.path)||!sha(e.sha)||!["tree","blob","commit"].includes(e.type)||(e.type==="tree"&&e.mode!=="040000"))throw Error("Invalid or duplicate direct tree entry");
      seen.add(e.path);
    }
    return t.tree;
  }
  const root=await tree(c.tree.sha),p=root.find(e=>e.path==="problems"&&e.type==="tree");
  if(!p)throw Error("Missing problems tree");
  const entries=await tree(p.sha),index=entries.find(e=>e.path==="README.md"&&e.type==="blob");
  if(!index)throw Error("Missing canonical portfolio blob");
  const f=(await readerFactory(client,{transport:"blob-first"}).mcp__GitHub__fetch_file({repository_full_name:repository,path:"problems/README.md",ref:rev})).result;
  if(!f||f.sha!==index.sha||f.encoding!=="utf-8"||f.git_lfs_pointer||typeof f.content!=="string")throw Error("Portfolio does not match pinned tree blob");
  const data=parseProblemDirectoryCoverage(f.content,entries);
  const matches=data.records.filter(r=>r.slug.startsWith(prefix)&&(kind==="all"||kind===r.kind||kind==="attention"&&["unlisted","portfolio-only","multiple-rows"].includes(r.kind)));
  if(offset>matches.length)throw Error("Offset exceeds selected record count");
  return {repository,revision:rev,portfolioBlob:index.sha,problemsTree:p.sha,directEntries:entries.length,directoryCount:entries.filter(e=>e.type==="tree").length,contentsApiHeadroom:1000-entries.length,parsedRows:data.parsedRows,counts:data.counts,structure:{malformedRows:data.malformed.length,malformedExamples:data.malformed.slice(0,10),detachedPipeLines:data.detached.length,detachedExamples:data.detached.slice(0,10),supportReferenceIssues:data.aliasIssues.length,supportExamples:data.aliasIssues.slice(0,10)},filter:{kind,prefix},page:{offset,limit,total:matches.length,nextOffset:offset+limit<matches.length?offset+limit:null},records:matches.slice(offset,offset+limit),note:"Exact direct-tree versus literal first-column portfolio coverage, not recursive file/link verification, proof status or a distinct-problem count. Multiple rows can be intentional. Supporting references are literal navigation leads, not verified target files. Unlisted directories are not automatically new problems. Inspect malformed/detached rows before interpreting omissions. No write or approval gate."};
}

async function testProblemDirectoryCoverage(){
  const assert=(cond,msg)=>{if(!cond)throw Error(msg);};
  const sh=n=>n.toString(16).padStart(40,"0"),rev=sh(1),root=sh(2),prob=sh(3),blob=sh(4);
  const tree=(path,n)=>({path,sha:sh(n),mode:"040000",type:"tree"});
  const entries=[{path:"README.md",sha:blob,mode:"100644",type:"blob"},tree("a",5),tree("b",6),tree("support",7),...Array.from({length:1001},(_,i)=>tree("z"+i,8+i))];
  const md=["| Problem | Status | Current result / next obligation |","|---|---|---|","| [A](a/README.md) | active | escaped \\| pipe |","| [A2](a/other.md) | active | same directory |","| [B](b/README.md) | active | ok |","| [Missing](missing/README.md) | active | ok |","| malformed | active | extra | pipe |","","| detached | active | ignored |","","## Supporting directories for already registered questions","- [Support](support/README.md) points to [A](a/README.md).","- [Invalid](not-real/README.md) points to [B](b/README.md)."].join("\n");
  const parsed=parseProblemDirectoryCoverage(md,entries);
  assert(parsed.counts["multiple-rows"]===1&&parsed.counts.registered===1&&parsed.counts["support-reference"]===1&&parsed.counts["portfolio-only"]===1&&parsed.counts.unlisted===1001,"coverage counts");
  assert(parsed.malformed.length===1&&parsed.detached.length===1&&parsed.aliasIssues.length===1,"structure diagnostics");
  const aliasHeading="## Supporting directories for already registered questions";
  const aliasAt=md.indexOf(aliasHeading);
  const preamble=md.slice(aliasAt)+"\n\n## Unfinished-work table\n\n"+md.slice(0,aliasAt);
  const migrated=parseProblemDirectoryCoverage(preamble,entries);
  assert(JSON.stringify(migrated.counts)===JSON.stringify(parsed.counts)&&migrated.malformed.length===1&&migrated.detached.length===1&&migrated.aliasIssues.length===1,"preamble aliases and historical detached diagnostics");
  assert(migrated.records.find(r=>r.slug==="support").alias.canonicalSlug==="a","preamble alias canonical target");
  const clean=aliasHeading+"\n- [Support](support/README.md) points to [A](a/README.md).\n\n## Unfinished-work table\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n| [A](a/README.md) | active | ok |\n";
  const appended=parseProblemDirectoryCoverage(clean+"| [B](b/README.md) | active | ok |\n",entries);
  assert(appended.parsedRows===2&&appended.detached.length===0&&appended.counts["support-reference"]===1,"table-at-EOF direct insertion remains contiguous");
  const fenced=clean.replace(aliasHeading,"```md\n"+aliasHeading).replace("\n\n## Unfinished-work table","\n```\n\n## Unfinished-work table");
  assert(parseProblemDirectoryCoverage(fenced,entries).counts["support-reference"]===0,"fenced preamble aliases ignored");
  let truncated=false,wrongBlob=false;
  const client={mcp__GitHub__fetch:async({url})=>({result:{content:JSON.stringify(url.endsWith("/main")?{object:{sha:rev}}:url.endsWith("/commits/"+rev)?{sha:rev,tree:{sha:root}}:url.endsWith("/trees/"+root)?{sha:root,truncated:false,tree:[tree("problems",3)]}:{sha:prob,truncated,tree:entries})}})};
  const factory=(_client,options)=>{assert(options.transport==="blob-first","coverage must support pinned range fallback");return {mcp__GitHub__fetch_file:async()=>({result:{content:md,encoding:"utf-8",sha:wrongBlob?sh(99):blob}})};};
  const first=await problemDirectoryCoverage({limit:2},client,factory);
  assert(first.directEntries===1005&&first.contentsApiHeadroom===-5&&first.page.total===1003&&first.page.nextOffset===2,"over-limit tree and pagination");
  const next=await problemDirectoryCoverage({revision:rev,offset:2,limit:2},client,factory);
  assert(next.records[0].slug!==first.records[0].slug,"stable second page");
  const rejects=async fn=>{try{await fn();return false;}catch{return true;}};
  assert(await rejects(()=>problemDirectoryCoverage({offset:1},client,factory)),"unpinned later page accepted");
  wrongBlob=true;assert(await rejects(()=>problemDirectoryCoverage({},client,factory)),"mismatched blob accepted");wrongBlob=false;
  truncated=true;assert(await rejects(()=>problemDirectoryCoverage({},client,factory)),"truncated tree accepted");
  return "PASS: escaped pipes, multiple rows, preamble/footer aliases, table-at-EOF insertion, fenced aliases, malformed/detached rows, missing directories, >1000 entries, immutable pagination, blob mismatch and truncated-tree rejection";
}

if(typeof module!=="undefined"){module.exports={parseProblemDirectoryCoverage,problemDirectoryCoverage,testProblemDirectoryCoverage};if(require.main===module)testProblemDirectoryCoverage().then(console.log).catch(e=>{console.error(e);process.exitCode=1;});}
