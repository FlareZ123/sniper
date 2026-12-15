// Optional read-only problem-local manuscript and current result-card evidence navigation.
// Paste gitTextBlobIdentity from connector_index_snapshot.js and the first three functions in Code Mode.
// Literal adjacent hashes are navigation leads, not proof or review verdicts.

function dependencySourceKind(source){
  if(typeof source!=="string"||/[\r\n]/.test(source)||source.split("/").some(x=>x==="."||x===".."))
    throw Error("Use an exact problem-local manuscript or canonical result-card path");
  if(/^results\/records\/[a-z0-9][a-z0-9-]*\.md$/.test(source))return "result-record";
  if(/^problems\/[A-Za-z0-9._-]+\/(?:[A-Za-z0-9._-]+\/)*[A-Za-z0-9._-]+\.md$/.test(source))return "manuscript";
  throw Error("Use an exact problem-local manuscript or canonical result-card path");
}

function manuscriptDependencyRows(source,markdown){
  const card=dependencySourceKind(source)==="result-record", fields={Proof:0,Checks:0};
  if(typeof markdown!=="string")throw Error("Expected Markdown text");
  const rows=[];let fence=null,comment=false;
  for(const [index,line] of markdown.split(/\r\n|\n|\r/).entries()){
    const fm=/^ {0,3}(`{3,}|~{3,})/.exec(line);
    if(fence){if(fm&&fm[1][0]===fence[0]&&fm[1].length>=fence.length&&!line.slice(fm[0].length).trim())fence=null;continue;}
    if(comment||/<!--|-->/.test(line)){
      for(const token of line.matchAll(/<!--|-->/g))comment=token[0]==="<!--";
      continue;
    }
    if(fm){fence=fm[1];continue;}
    if(/^(?: {4}|\t)/.test(line))continue;
    let field=null;
    if(card){
      const label=/^\*\*(Proof|Checks):\*\*/.exec(line);
      if(!label)continue;
      field=label[1];
      if(!/^\*\*(Proof|Checks):\*\* \S/.test(line))throw Error("Malformed result-card "+field+" field");
      fields[field]++;
    }
    const spans=[...line.matchAll(/(`+)(.*?)\1(?!`)/g)];
    for(const m of line.matchAll(/\[([^\]\r\n]+)\]\(([^()\s]+)\)/g)){
      if((m.index>0&&/[!\\]/.test(line[m.index-1]))||spans.some(s=>s.index<=m.index&&m.index<s.index+s[0].length))continue;
      const literal=m[2];
      if(/^(?:[a-z][a-z0-9+.-]*:|\/|#)/i.test(literal)||literal.includes("?"))continue;
      let target;
      try{target=decodeURIComponent(literal.split("#")[0]);}catch{continue;}
      if(!target||target.startsWith("/")||!/^[A-Za-z0-9._/-]+$/.test(target))continue;
      const parts=source.split("/").slice(0,-1);
      let escaped=false;
      for(const segment of target.split("/")){
        if(!segment||segment===".")continue;
        if(segment===".."){if(!parts.length){escaped=true;break;}parts.pop();}
        else parts.push(segment);
      }
      if(escaped||!parts.length)continue;
      const tail=line.slice(m.index+m[0].length);
      const pin=/^[ \t]*(?:[,;][ \t]*|\([ \t]*)?(?:(?:at[ \t]+)?(?:(?:exact|pinned|reviewed|author)[ \t]+)?(?:Git[ \t]+)?(blob|commit)[ \t]+)?(`?)([0-9a-f]{40})\2(?![A-Za-z0-9`])/i.exec(tail);
      const kind=pin?(pin[1]?`explicit-${pin[1].toLowerCase()}`:pin[2]?"adjacent-code":"adjacent-bare"):"unlabeled";
      rows.push({line:index+1,...(card?{field}:{}),label:m[1],target:parts.join("/"),literal,hashSyntax:kind,expected:pin?pin[3].toLowerCase():null});
    }
  }
  if(card&&(fields.Proof!==1||fields.Checks!==1))throw Error("Expected exactly one visible Proof and Checks field in result card");
  return rows;
}

async function manuscriptDependencyMap({path,revision=null,expectedSourceBlob=null,offset=0,limit=30,hashSyntax="all"}={},client=tools,identity=null){
  const repository="FlareZ123/sniper",api="https://api.github.com/repos/"+repository,shaOK=s=>typeof s==="string"&&/^[0-9a-f]{40}$/.test(s);
  const sourceKind=dependencySourceKind(path);
  if((revision!==null&&!shaOK(revision))||(expectedSourceBlob!==null&&!shaOK(expectedSourceBlob))||!Number.isSafeInteger(offset)||offset<0||
    !Number.isSafeInteger(limit)||limit<1||limit>100||!["all","explicit-blob","adjacent-bare","adjacent-code","explicit-commit","unlabeled"].includes(hashSyntax))
    throw Error("Use full lowercase SHAs, offset >= 0, limit 1..100 and a supported hash syntax");
  if(offset>0&&revision===null)throw Error("Pagination requires the original immutable revision");
  const verify=identity??(typeof gitTextBlobIdentity==="function"?gitTextBlobIdentity:typeof require==="function"?require("./connector_index_snapshot.js").gitTextBlobIdentity:null);
  if(typeof verify!=="function")throw Error("Paste gitTextBlobIdentity from connector_index_snapshot.js first");
  const get=async p=>JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const rev=revision??(await get("/git/ref/heads/main")).object?.sha;
  if(!shaOK(rev))throw Error("Invalid revision");
  const c=await get("/git/commits/"+rev);
  if(c.sha!==rev||!shaOK(c.tree?.sha))throw Error("Inconsistent commit response");
  const cache=new Map();
  async function tree(sha){
    if(!cache.has(sha)){
      const work=get("/git/trees/"+sha).then(t=>{
        if(t.sha!==sha||t.truncated!==false||!Array.isArray(t.tree))throw Error("Incomplete or inconsistent tree");
        const entries=new Map();
        for(const e of t.tree){if(typeof e.path!=="string"||e.path.includes("/")||!shaOK(e.sha)||entries.has(e.path))throw Error("Invalid direct tree entry");entries.set(e.path,e);}
        return entries;
      });
      cache.set(sha,work);
    }
    return cache.get(sha);
  }
  async function resolve(p){
    let sha=c.tree.sha;const parts=p.split("/");
    for(let i=0;i<parts.length;i++){
      const e=(await tree(sha)).get(parts[i]);
      if(!e)return null;
      if(i===parts.length-1)return e;
      if(e.type!=="tree"||e.mode!=="040000")return null;
      sha=e.sha;
    }
    return null;
  }
  const source=await resolve(path);
  if(!source||source.type!=="blob"||!["100644","100755"].includes(source.mode)||!Number.isSafeInteger(source.size)||source.size<0||source.size>(sourceKind==="result-record"?64*1024:4*1024*1024))
    throw Error("Source is not an ordinary bounded tracked Markdown blob");
  if(expectedSourceBlob!==null&&source.sha!==expectedSourceBlob)throw Error("Source blob changed");
  const markdown=(await client.mcp__GitHub__fetch_blob({repository_full_name:repository,blob_sha:source.sha})).result?.content;
  if(typeof markdown!=="string"||markdown.includes("\0")||markdown.startsWith("version https://git-lfs.github.com/spec/v1"))throw Error("Invalid Markdown source");
  const id=verify(markdown);if(id.sha!==source.sha||id.size!==source.size)throw Error("Source blob identity mismatch");
  const occurrences=manuscriptDependencyRows(path,markdown),selected=occurrences.filter(r=>hashSyntax==="all"||r.hashSyntax===hashSyntax);
  if(offset>selected.length)throw Error("Offset exceeds selected occurrences");
  const page=selected.slice(offset,offset+limit),targets=new Map();
  for(const r of page)if(!targets.has(r.target))targets.set(r.target,resolve(r.target));
  const rows=await Promise.all(page.map(async r=>{
    const actual=await targets.get(r.target),ordinary=actual?.type==="blob"&&["100644","100755"].includes(actual.mode);
    const status=!actual?"missing":r.hashSyntax==="explicit-commit"?"commit-reference-not-compared":!ordinary?"not-ordinary-blob":!r.expected?"no-adjacent-hash":r.expected===actual.sha?"match":"different";
    return {...r,actual:actual?.sha??null,type:actual?.type??null,status,url:actual?`https://github.com/${repository}/${actual.type==="tree"?"tree":"blob"}/${rev}/${r.target}`:null};
  }));
  return {repository,revision:rev,path,sourceKind,sourceBlob:source.sha,sourceSize:source.size,hashSyntax,totalLocalOccurrences:occurrences.length,totalSelected:selected.length,offset,limit,nextOffset:offset+limit<selected.length?offset+limit:null,rows,note:"Literal adjacent hash leads, not proof or review verdicts. Bare/code hashes may name commits or other objects; a difference is not automatically a stale proof. Explicit commit references are not compared as blobs. Only ordinary inline relative Markdown links in visible lines; result cards are limited to their single Proof and Checks fields (not companions or other fields). No transitive dependency, mathematical coverage, source fidelity or novelty judgment. Missing paths are relative to the exact pinned revision."};
}

function testManuscriptDependencyRows(){
  const p="problems/example/im-results/manifest.md",a="a".repeat(40),b="b".repeat(40);
  const text=[
    "| 23 | [A35](r23.md) "+a+"; [A83](central.md) `"+b+"` |",
    "[Initial](initial.md), [Final](final.md) blob "+a,
    "[History](old.md) commit "+b,
    "[Dossier](../README.md#scope) (exact blob `"+a+"`)",
    "[Unpinned](a.md) historical text "+b,
    "[Escape](../../../../outside.md) [External](https://example.com/a) [Anchor](#here) ![Image](image.png)",
    "`[Inline example](code.md) "+a+"`",
    "<!-- [Hidden](hidden.md) "+a,
    "[Hidden2](hidden2.md) "+b+" -->",
    "```md","[Fenced](fenced.md) "+a,"```",
    "    [Indented](indent.md) "+a,
    "[Too long](long.md) "+a+"f",
    "[Repeated](r23.md) "+a,
    "[Escaped](%2e%2e/%2e%2e/%2e%2e/%2e%2e/out.md)"
  ].join("\r\n");
  const r=manuscriptDependencyRows(p,text),expected=["adjacent-bare","adjacent-code","unlabeled","explicit-blob","explicit-commit","explicit-blob","unlabeled","unlabeled","adjacent-bare"];
  if(r.length!==expected.length||r.some((x,i)=>x.hashSyntax!==expected[i])||r[5].target!=="problems/example/README.md"||r[0].line!==1||r[7].expected!==null||r[8].target!==r[0].target)throw Error("Literal parser regression: "+JSON.stringify(r));
  for(const bad of ["../x.md","problems/../x.md","problems/x/../../outside.md","results/README.md"]){let failed=false;try{manuscriptDependencyRows(bad,"");}catch{failed=true;}if(!failed)throw Error("Unsafe source accepted");}
  return "PASS: bare/code/explicit-blob/commit syntax, unpinned links, repeated occurrences, relative paths, CRLF, fences, comments, escaped traversal, images, inline code and overlong hashes";
}

async function testManuscriptDependencyMap(){
  const a="a".repeat(40),b="b".repeat(40),c="c".repeat(40),d="d".repeat(40),e="e".repeat(40),f="f".repeat(40),g="1".repeat(40),h="2".repeat(40);
  const path="problems/example/manifest.md",content=`[Match](proof.md) ${g}\n[Different](proof.md) ${h}\n[No pin](proof.md)\n[Missing](missing.md) ${g}\n[Commit](proof.md) commit ${h}\n[Directory](dir/) ${g}`;
  const entry=(path,sha,type="tree",size)=>({path,sha,type,mode:type==="tree"?"040000":"100644",...(size===undefined?{}:{size})});
  const data={"/git/ref/heads/main":{object:{sha:a}},["/git/commits/"+a]:{sha:a,tree:{sha:b}}};
  for(const [sha,tree] of [[b,[entry("problems",c)]],[c,[entry("example",d)]],[d,[entry("manifest.md",e,"blob",content.length),entry("proof.md",g,"blob",10),entry("dir",f)]]])data["/git/trees/"+sha]={sha,truncated:false,tree};
  const calls={};const client={mcp__GitHub__fetch:async({url})=>{const key=url.split("/sniper")[1];calls[key]=(calls[key]??0)+1;return{result:{content:JSON.stringify(data[key])}}},mcp__GitHub__fetch_blob:async()=>({result:{content}})};
  const identity=()=>({sha:e,size:content.length});
  const r=await manuscriptDependencyMap({path,expectedSourceBlob:e,limit:6},client,identity);
  if(r.rows.map(x=>x.status).join(",")!=="match,different,no-adjacent-hash,missing,commit-reference-not-compared,not-ordinary-blob"||Object.values(calls).some(n=>n!==1)||r.sourceBlob!==e||r.nextOffset!==null)throw Error("Map or immutable cache regression");
  const page=await manuscriptDependencyMap({path,revision:a,hashSyntax:"adjacent-bare",offset:1,limit:1},client,identity);
  if(page.totalSelected!==4||page.rows[0].status!=="different"||page.nextOffset!==2)throw Error("Pagination regression");
  for(const bad of [{expectedSourceBlob:f},{offset:99},{revision:null,offset:1}]){let failed=false;try{await manuscriptDependencyMap({path,revision:a,...bad},client,identity);}catch{failed=true;}if(!failed)throw Error("Unsafe source or page accepted");}
  let failed=false;try{await manuscriptDependencyMap({path,revision:a},client,()=>({sha:f,size:content.length}));}catch{failed=true;}if(!failed)throw Error("Altered source accepted");
  data["/git/trees/"+c].truncated=true;failed=false;try{await manuscriptDependencyMap({path,revision:a},client,identity);}catch{failed=true;}if(!failed)throw Error("Truncated tree accepted");
  return "PASS: pinned source, exact direct trees, immutable tree cache, bare-hash paging, match/different/missing/unpinned/commit/directory distinctions and source/metadata rejection";
}


function testResultRecordEvidenceRows(){
  const path="results/records/example-q2.md", a="a".repeat(40), b="b".repeat(40), c="c".repeat(40);
  const proof="**Proof:** [Manuscript](../../problems/example/proof.md), exact Git blob "+a+"; [Lean](../../problems/example/Test.lean.gz) blob "+b;
  const checks="**Checks:** [Review](../../problems/example/review.md), "+c+"; [History](../../problems/example/old.md) commit "+b;
  const card=["# Q2","**Status:** Candidate","**Dossier:** [Problem](../../problems/example/README.md)",proof,checks,
    "**Companions:** [Ignore](../../problems/example/extra.md) blob "+a,"~~~md",checks,"~~~"].join("\r\n");
  const rows=manuscriptDependencyRows(path,card);
  if(rows.length!==4||rows.map(x=>x.field).join(",")!=="Proof,Proof,Checks,Checks"||
    rows.map(x=>x.hashSyntax).join(",")!=="explicit-blob,explicit-blob,adjacent-bare,explicit-commit"||
    rows[0].target!=="problems/example/proof.md"||rows[0].expected!==a||rows[0].line!==4||rows[2].line!==5||
    rows[1].target!=="problems/example/Test.lean.gz")throw Error("Result card parser regression: "+JSON.stringify(rows));
  for(const bad of [card+"\n"+checks,card.replace(proof,"**Proof:**"),card.replace(checks,"**Companion:** pending")]){
    let rejected=false;try{manuscriptDependencyRows(path,bad);}catch{rejected=true;}if(!rejected)throw Error("Ambiguous/missing card field accepted");
  }
  for(const p of ["results/records/../example.md","results/records/Example.md","results/records/example.md\n","results/README.md"]){
    let rejected=false;try{dependencySourceKind(p);}catch{rejected=true;}if(!rejected)throw Error("Noncanonical record source accepted");
  }
  return "PASS: current record fields, exact Git blob spelling, gzip link, companion exclusion, line numbers, duplicate/malformed fields and canonical paths";
}

if(typeof module!=="undefined"){
  module.exports={dependencySourceKind,manuscriptDependencyRows,manuscriptDependencyMap,testManuscriptDependencyRows,testManuscriptDependencyMap,testResultRecordEvidenceRows};
  if(require.main===module){console.log(testManuscriptDependencyRows());console.log(testResultRecordEvidenceRows());testManuscriptDependencyMap().then(console.log).catch(e=>{console.error(e);process.exitCode=1;});}
}
