// Read-only prepared-checkpoint metadata preflight; see docs/coordination.md.
function inspectPortfolioSyntax(content, countSummary=null) {
  // Match the publisher's contiguous portfolio shape and literal delimiter rules.
  // Keep full offending lines only internally for exact legacy comparison.
  if(typeof content!=="string")throw Error("Expected complete UTF-8 portfolio text");
  const lines=content.split(/\r\n|\n|\r/);
  const header="| Problem | Status | Current result / next obligation |";
  const heads=lines.flatMap((line,i)=>line===header?[i]:[]);
  const defects=[];
  // The compact unfinished-work table has one canonical README row per
  // dossier. Historical catalogs deliberately allowed multiple questions.
  const compact=/^\*\*(?:0|[1-9][0-9]*) open research dossiers · (?:0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |\r?$)/m.test(content);
  const dossierLines=new Map();
  const marker=/^\*\*(0|[1-9][0-9]*) open research dossiers · (0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |(?![\s\S]))/;
  const markers=lines.flatMap((line,i)=>{const m=marker.exec(line);return m?[{i,m}]:[];});
  let openDossiers=0;
  function add(kind,i,extra={},signature=lines[i]??""){
    defects.push({key:kind+"\0"+signature,kind,line:i+1,...extra});
  }
  if(heads.length!==1){
    add("header-count",heads[0]??0,{count:heads.length},String(heads.length));return defects;
  }
  const h=heads[0];
  if(compact&&(markers.length!==1||markers[0].i>=h))add("compact-count-marker",markers[0]?.i??h,{count:markers.length});
  if(!/^\|(?:[ \t\f\v]*:?-{3,}:?[ \t\f\v]*\|){3}[ \t\f\v]*$/.test(lines[h+1]??"")){
    add("separator",h+1);return defects;
  }
  let i=h+2;
  for(;i<lines.length&&lines[i].startsWith("|");i++){
    const row=lines[i],first=/^\|[ \t\f\v]*\[[^\]]+\]\(([^() \t\f\v]+)\)/.exec(row);
    const label=first?.[1]?.slice(0,160)??"(missing first link)";
    const offsets=[...row.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
    // Name the observed four-pipe-plus-prose shape without guessing whether
    // a mathematical pipe was intended as a table delimiter. Retain the
    // original defect kind/signature and every publication guard.
    const trailing=offsets.length===4?row.slice(offsets[3]+1):"";
    const repairHint=first&&offsets.length===4&&first[0].length<=offsets[1]&&/^[ \t]+\S/.test(trailing)?
      {possibleAppendedEvidence:{closingOffset:offsets[3],trailingPreview:trailing.slice(0,160),
        helper:"repairPortfolioAppendedEvidence (explicit exact prefix and suffix required)"}}:{};
    if(!row.endsWith("|")||!first){add("row-shape",i,{label,...repairHint});continue;}
    if(offsets.length!==4){
      // Literal unescaped delimiters, not guesses about which to escape.
      const compactPrefix=compact&&row.endsWith(" |")&&/^\| (\[[^\]\r\n]+\]\([a-z0-9][a-z0-9-]*\/README\.md\)) \| (Open for research|Awaiting verification) \| /.exec(row);
      const thirdCellRepair=compactPrefix&&offsets.length>4&&offsets.length<=20&&
        offsets.filter(offset=>offset<compactPrefix[0].length).length===3&&
        offsets.at(-1)===row.length-1&&row.slice(compactPrefix[0].length,-2).trim()?
        {possibleThirdCellPipeRepair:{expectedOffsets:offsets.slice(3,-1),
          helper:"repairCompactThirdCellPipes (confirm every extra pipe is evidence text)",confirmationRequired:true}}:{};
      add("unescaped-pipes",i,{label,count:offsets.length,expected:4,...thirdCellRepair,
        delimiters:offsets.slice(0,10).map(offset=>({offset,context:row.slice(Math.max(0,offset-28),offset+29)}))});
    }else if(offsets[3]!==row.length-1||first[0].length>offsets[1]){
      add("misplaced-delimiter",i,{label,...repairHint});
    }
    if(offsets.length===4&&row.slice(offsets[1]+1,offsets[2]).replace(/^[ \t\r\n\v\f]+|[ \t\r\n\v\f]+$/g,"")==="Open for research")openDossiers++;
    const target=first[1].split(/[?#]/,1)[0];
    if(!/^[a-z0-9][a-z0-9-]*\/[^ \t\f\v]+$/.test(target)||target.split("/").some(p=>!p||p==="."||p==="..")){
      add("noncanonical-first-link",i,{label});
    }
    if(compact){
      const m=/^([a-z0-9][a-z0-9-]*)\/README\.md$/.exec(first[1]);
      if(!m)add("noncanonical-compact-dossier",i,{label});
      else if(dossierLines.has(m[1]))add("duplicate-compact-dossier",i,{label,slug:m[1],firstLine:dossierLines.get(m[1])});
      else dossierLines.set(m[1],i+1);
    }
  }
  if(i===h+2)add("empty-table",i,{},"empty");
  // Diagnose the actual interruption instead of only listing downstream
  // detached rows. Each row still has an exact legacy/new signature.
  let previous=i-1;
  for(;i<lines.length;i++)if(lines[i].startsWith("|")){
    const interrupted=lines.slice(previous+1,i);
    if(interrupted.length){
      const blankOnly=interrupted.every(line=>/^[ \t]*$/.test(line));
      const firstNonblank=interrupted.findIndex(line=>!/^[ \t]*$/.test(line));
      const gap={firstLine:previous+2,lastLine:i,beforeLine:previous+1,afterLine:i+1,
        lineCount:interrupted.length,blankOnly,
        repairableBlankGap:blankOnly&&previous>=h+2&&interrupted.length<=32,
        beforeContext:lines[previous].slice(0,160),
        preview:interrupted.slice(0,3).map(line=>line.slice(0,160)),
        ...(firstNonblank<0?{}:{firstNonblankLine:previous+2+firstNonblank,nonblankContext:interrupted[firstNonblank].slice(0,160)})};
      add("detached-row",i,{context:lines[i].slice(0,120),gap},JSON.stringify([lines[previous],interrupted,lines[i]]));
    }else add("detached-row",i,{context:lines[i].slice(0,120)});
    previous=i;
  }
  if(countSummary&&compact&&!defects.length&&markers.length===1){
    const m=markers[0].m;
    Object.assign(countSummary,{declaredOpen:m[1],actualOpen:openDossiers,declaredCandidates:m[2],
      absoluteOpenMatches:m[1]===String(openDossiers)});
  }
  return defects;
}

async function preparedPortfolioSyntax({prepared,parent},reader,client=tools) {
  // The reader must pin the revision and complete blob; the canonical reader
  // also verifies full Git blob identity. Bounded fallback integrity is explicit.
  const path="problems/README.md",sha=x=>typeof x==="string"&&/^[0-9a-f]{40}$/.test(x);
  if(!sha(prepared)||!sha(parent)||typeof reader!=="function")throw Error("Use exact prepared/parent commits and the canonicalIndexSnapshot reader");
  async function load(revision){
    const snapshot=await reader({path,revision},client);
    if(snapshot?.revision!==revision||snapshot.path!==path||!sha(snapshot.sha)||typeof snapshot.content!=="string")throw Error("Incomplete pinned portfolio snapshot");
    return snapshot;
  }
  const next=await load(prepared),countsSummary={},bad=inspectPortfolioSyntax(next.content,countsSummary);
  const report={status:"pass",preparedBlob:next.sha,parentBlob:null,newDefectCount:0,legacyDefectCount:0,defects:[],...(next.integrity?{preparedRead:next.integrity}:{})};
  if(Object.keys(countsSummary).length)report.compactCounts=countsSummary;
  if(!bad.length){
    // Compact replay accepts exact absolute open rows, the parent's declared
    // value plus the exact row-status delta, or a verbatim copy of that value.
    // Check parent-based cases only when necessary, within the bounded read.
    // A strict fallback is not a syntax failure.
    if(report.compactCounts&&!countsSummary.absoluteOpenMatches){
      try{
        const before=await load(parent),parentCounts={};
        report.parentBlob=before.sha;
        if(before.integrity)report.parentRead=before.integrity;
        const parentBad=inspectPortfolioSyntax(before.content,parentCounts);
        if(parentBad.length||!Object.keys(parentCounts).length){
          countsSummary.parentStatus="not-valid-compact";
        }else{
          const delta=countsSummary.actualOpen-parentCounts.actualOpen;
          const relative=(BigInt(parentCounts.declaredOpen)+BigInt(delta)).toString();
          const copiedParentOpen=countsSummary.declaredOpen===parentCounts.declaredOpen;
          Object.assign(countsSummary,{parentDeclaredOpen:parentCounts.declaredOpen,parentActualOpen:parentCounts.actualOpen,
            rowDelta:delta,relativeOpen:relative,copiedParentOpen,
            openCounterReplayEligible:copiedParentOpen||countsSummary.declaredOpen===relative});
        }
      }catch(e){countsSummary.parentStatus="unavailable";countsSummary.parentReason=String(e).slice(0,240);}
    }else if(report.compactCounts){countsSummary.openCounterReplayEligible=true;}
    return report;
  }
  const before=await load(parent),counts=new Map();
  report.parentBlob=before.sha;
  if(before.integrity)report.parentRead=before.integrity;
  for(const d of inspectPortfolioSyntax(before.content))counts.set(d.key,(counts.get(d.key)??0)+1);
  const introduced=[],legacy=[];
  for(const {key,...d} of bad){
    const count=counts.get(key)??0;
    if(count){counts.set(key,count-1);legacy.push(d);}
    else introduced.push(d);
  }
  report.status=introduced.length?"new-defects":"legacy-defects";
  report.newDefectCount=introduced.length;report.legacyDefectCount=legacy.length;
  report.defects=[...introduced.map(d=>({...d,classification:"new"})),...legacy.map(d=>({...d,classification:"unchanged-parent"}))].slice(0,8);
  return report;
}

// Optional destination check at the exact same main revision as the lease/guard probes.
// A malformed live row is a warning, not a proof verdict or automatic rejection:
// a prepared exact repair may legitimately resolve it in the resulting table.
async function livePortfolioSyntax({revision},reader,client=tools) {
  const path="problems/README.md",sha=x=>typeof x==="string"&&/^[0-9a-f]{40}$/.test(x);
  if(!sha(revision)||typeof reader!=="function")throw Error("Use an exact live commit and the canonicalIndexSnapshot reader");
  const snapshot=await reader({path,revision},client);
  if(snapshot?.revision!==revision||snapshot.path!==path||!sha(snapshot.sha)||typeof snapshot.content!=="string")
    throw Error("Incomplete pinned live portfolio snapshot");
  const counts={},defects=inspectPortfolioSyntax(snapshot.content,counts);
  return {status:defects.length?"defects":"pass",revision,blob:snapshot.sha,
    defectCount:defects.length,defects:defects.slice(0,8).map(({key,...d})=>d),...(Object.keys(counts).length?{compactCounts:counts}:{}),...(snapshot.integrity?{read:snapshot.integrity}:{})};
}

async function checkpointPreflight({prepared,agent,runId,readDependencies,replayIndexes=[],recordReplayIndexes=[],promotionReplay=null,maxTreeReads=8,expandIndexPatches=false,resultRecordsLayout=true,checkPortfolioSyntax=resultRecordsLayout,checkResultRecords=true}={},client=tools,portfolioReader=null) {
  const repository="FlareZ123/sniper", api="https://api.github.com/repos/"+repository;
  const sha=x=>typeof x==="string"&&x.length===40&&/^[0-9a-f]{40}$/.test(x);
  const object=x=>x!==null&&typeof x==="object"&&!Array.isArray(x);
  const safe=p=>typeof p==="string"&&p.length>0&&p.length<=2048&&!/[^A-Za-z0-9_.\/-]/.test(p)&&p.split("/").length<=32&&p.split("/").every(x=>x&&![".","..",".git"].includes(x.toLowerCase()));
  const indexes=new Set(resultRecordsLayout?["problems/README.md"]:["problems/README.md","results/README.md","results/complete-solutions.md","results/candidate-solutions.md","results/partial-results.md","results/extended-synthesis.md","results/current-findings-detail.md"]);
  const records=new Set(resultRecordsLayout?["problems/README.md"]:["problems/README.md","results/README.md","results/candidate-solutions.md","results/partial-results.md"]);
  const require=(ok,message)=>{if(!ok)throw Error(message);};
  const unique=(a,allowed)=>Array.isArray(a)&&a.every(x=>typeof x==="string"&&allowed.has(x))&&new Set(a).size===a.length;
  require(sha(prepared),"Supply the exact 40-character lowercase prepared commit SHA");
  require(typeof agent==="string"&&/^agent[1-9][0-9]*$/.test(agent)&&!/\s/.test(agent)&&typeof runId==="string"&&runId.length>0,"Supply the actual claimed normal identity and run ID");
  require(object(readDependencies)&&Object.keys(readDependencies).length<=100,"readDependencies must be an explicit path-to-SHA object with at most 100 entries ({} only when empty; null is permitted as an absence value, not as the object)");
  for(const [path,pin] of Object.entries(readDependencies)){
    require(safe(path),"Invalid read dependency path: "+JSON.stringify(path));
    require(pin===null||sha(pin),"Invalid read dependency SHA for "+path+"; supply the original full 40-character lowercase Git blob or tree SHA (or explicit null for pinned absence), not a placeholder or commit SHA");
  }
  require(typeof resultRecordsLayout==="boolean","resultRecordsLayout must be boolean");
  require(!resultRecordsLayout||promotionReplay===null,"Legacy promotionReplay is retired; prepare exact result files and counters");
  for(const [name,values,allowed] of [["replayIndexes",replayIndexes,indexes],["recordReplayIndexes",recordReplayIndexes,records]]){
    require(Array.isArray(values),"Invalid replay index arrays or record subset: "+name+" must be an array");
    for(const path of values)require(typeof path==="string"&&allowed.has(path),"Invalid replay index arrays or record subset: "+name+" contains "+JSON.stringify(path)+"; allowed: "+[...allowed].join(", "));
    require(unique(values,allowed),"Invalid replay index arrays or record subset: duplicate path in "+name);
  }
  for(const path of recordReplayIndexes)require(replayIndexes.includes(path),"Invalid replay index arrays or record subset: "+path+" must also be in replayIndexes");
  if(promotionReplay!==null){
    const v=promotionReplay;
    require(object(v)&&Object.keys(v).sort().join(",")==="count_delta,ledger_anchors"&&Number.isSafeInteger(v.count_delta)&&v.count_delta>0&&Array.isArray(v.ledger_anchors)&&v.ledger_anchors.length>0&&v.ledger_anchors.every(a=>typeof a==="string"&&/^entry-[A-Za-z0-9._-]+$/.test(a)&&!/\s/.test(a))&&new Set(v.ledger_anchors).size===v.ledger_anchors.length&&["results/README.md","results/complete-solutions.md"].every(p=>replayIndexes.includes(p)),"Invalid explicit promotion options; both root and complete ledger must opt in");
  }
  require(Number.isSafeInteger(maxTreeReads)&&maxTreeReads>=0&&maxTreeReads<=10,"Guard tree-read budget must be 0..10 (0 disables dependency probing; layout reads are separate)");
  require(typeof checkPortfolioSyntax==="boolean","checkPortfolioSyntax must be boolean");
  require(typeof checkResultRecords==="boolean","checkResultRecords must be boolean");
  require(typeof expandIndexPatches==="boolean","expandIndexPatches must be boolean");
  const manifestPath="agents/"+agent+"/.checkpoint-patches.json";
  let patchTransport=null, portfolioPatch=null;
  // A transport is inert: inspect exact literal JSON, never execute it.
  function readManifest(raw){
    require(typeof gitTextBlobIdentity==="function","Paste gitTextBlobIdentity from connector_index_snapshot.js for patch transport");
    require(typeof raw?.content==="string"&&sha(raw.sha),"Incomplete pinned patch manifest");
    const pin=gitTextBlobIdentity(raw.content,{maxBytes:1024*1024});
    require(pin.size>0&&pin.sha===raw.sha,"Patch manifest Git blob mismatch");
    const doc=JSON.parse(raw.content);
    // JSON.parse alone silently accepts duplicate keys, unlike the publisher.
    const stack=[];let versionToken=null;
    const tokens=[...raw.content.matchAll(/"(?:\\[\s\S]|[^"\\])*"|[{}\[\]:,]|[^\s{}\[\]:,"]+/g)];
    for(let i=0;i<tokens.length;i++){
      const token=tokens[i],t=token[0];
      if(t==="{")stack.push(new Set());
      else if(t==="[")stack.push(null);
      else if(t==="}"||t==="]")stack.pop();
      else if(t.startsWith('"')&&/^\s*:/.test(raw.content.slice(token.index+t.length))){
        const keys=stack[stack.length-1],key=JSON.parse(t);
        require(keys instanceof Set&&!keys.has(key),"Duplicate patch manifest JSON key");
        keys.add(key);
        if(stack.length===1&&key==="version")versionToken=tokens[i+2]?.[0];
      }
    }
    require(versionToken==="1"&&object(doc)&&Object.keys(doc).sort().join(",")==="indexes,version"&&doc.version===1&&Array.isArray(doc.indexes)&&doc.indexes.length>=1&&doc.indexes.length<=indexes.size,"Expected version-1 canonical index patch manifest");
    const seen=new Set();let count=0;
    for(const item of doc.indexes){
      require(object(item)&&["base_blob,edits,path","base_blob,edits,expected_blob,path"].includes(Object.keys(item).sort().join(","))&&indexes.has(item.path)&&!seen.has(item.path),"Duplicate or noncanonical patch target or invalid fields");
      seen.add(item.path);
      require(sha(item.base_blob)&&(!Object.hasOwn(item,"expected_blob")||sha(item.expected_blob)),"Expected exact patch blob SHA");
      require(Array.isArray(item.edits)&&item.edits.length>0&&(count+=item.edits.length)<=64,"Expected 1..64 total literal index edits");
      for(const e of item.edits){
        require(object(e)&&Object.keys(e).sort().join(",")==="new,old"&&typeof e.old==="string"&&typeof e.new==="string"&&e.old.length>0&&e.old!==e.new&&!e.old.includes("\0")&&!e.new.includes("\0"),"Invalid literal edit");
        for(const str of [e.old,e.new])for(const ch of str){const cp=ch.codePointAt(0);require(cp<0xd800||cp>0xdfff,"Unpaired surrogate in literal edit");}
      }
    }
    return {blob:pin.sha,items:doc.indexes};
  }
  function applyPortfolioPatch(data,patch){
    require(typeof data==="string"&&data.length>0&&!data.includes("\0")&&!data.startsWith("version https://git-lfs.github.com/spec/v1"),"Expected ordinary index text");
    const spans=[];
    for(const e of patch.edits){
      let found=null;
      for(let pos=data.indexOf(e.old);pos>=0;pos=data.indexOf(e.old,pos+1)){
        const end=pos+e.old.length;
        if((pos===0||data[pos-1]==="\n")&&(end===data.length||e.old.endsWith("\n"))){
          require(found===null,"Ambiguous literal old span");found=[pos,end,e.new];
        }
      }
      require(found!==null,"Literal old span absent or not at full-line boundaries");
      require(!e.new||found[1]===data.length||e.new.endsWith("\n"),"Literal replacement would join an unchanged following line");
      spans.push(found);
    }
    spans.sort((a,b)=>a[0]-b[0]);let cursor=0,parts=[];
    for(const [a,b,replacement] of spans){
      require(a>=cursor,"Overlapping literal index edits");parts.push(data.slice(cursor,a),replacement);cursor=b;
    }
    parts.push(data.slice(cursor));const revised=parts.join("");
    require(revised.length>0&&revised!==data,"Empty or unchanged reconstructed index");
    return revised;
  }
  const get=async p=>JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const errors=[],warnings=[],changes=[],guardsChecked=[],guardsUnchecked=[];
  const fail=(kind,path,extra={})=>errors.push({kind,...(path?{path}:{}),...extra});
  const commits=new Map(),trees=new Map(),layoutTrees=new Map(),portfolioTrees=new Map(),portfolioBodies=new Map();
  let treeReads=0,layoutTreeReads=0,portfolioTreeReads=0,portfolioContentReads=0,liveRevision=null,portfolioSyntaxReport=null,livePortfolioSyntaxReport=null,resultRecordReport=null;
  async function commit(s){
    if(!commits.has(s)){
      require(sha(s),"Invalid commit reference");
      const c=await get("/git/commits/"+s);
      require(c.sha===s&&sha(c.tree?.sha)&&typeof c.message==="string"&&Array.isArray(c.parents)&&c.parents.every(p=>sha(p?.sha)),"Incomplete immutable commit metadata: "+s);
      commits.set(s,c);
    }
    return commits.get(s);
  }
  const pc=await commit(prepared);
  require(pc.parents.length===1,"Prepared checkpoint must have exactly one parent");
  const parent=pc.parents[0].sha;
  if(!pc.message.split("\n")[0].startsWith("Agent "+agent.slice(5)+": "))fail("wrong-title-prefix",null,{expected:"Agent "+agent.slice(5)+": ",actual:pc.message.split("\n")[0].slice(0,200)});
  const comparison=(await client.mcp__GitHub__compare_commits({repo_full_name:repository,base:parent,head:prepared})).result;
  require(comparison&&comparison.base===parent&&comparison.head===prepared&&comparison.base_commit?.sha===parent&&comparison.merge_base_commit?.sha===parent&&comparison.status==="ahead"&&comparison.ahead_by===1&&comparison.behind_by===0&&comparison.total_commits===1&&comparison.too_large!==true&&Array.isArray(comparison.files),"Incomplete or inconsistent single-parent comparison; use an exact local git diff");
  require(comparison.files.length>=1&&comparison.files.length<=(expandIndexPatches?101:100),"Oversized or empty comparison; no complete preflight");
  function allowed(p,status){
    if(!safe(p)||p.split("/").includes(".lease.json")||p===manifestPath)return false;
    if(indexes.has(p))return status==="M";
    if(resultRecordsLayout&&p.startsWith("results/"))
      return p==="results/README.md"?status==="M":/^results\/records\/[a-z0-9][a-z0-9-]*\.md$/.test(p);
    if(/^problems\/[a-z0-9][a-z0-9-]*\/.+$/.test(p)||/^results\/catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(p)||p.startsWith("agents/"+agent+"/"))return true;
    return status==="A"&&/^communications\/(?:broadcast\/[0-9]{4}\/[0-9]{2}\/[0-9]{2}\/[0-9]{2}|agent[1-9][0-9]*)\/[^/]+\.md$/.test(p);
  }
  function change(path,status){
    require(typeof path==="string","Comparison has missing filename");
    changes.push({path,status});
    if(path===manifestPath&&expandIndexPatches&&status==="A")return;
    if(!["A","M","D"].includes(status)||!allowed(path,status)){
      const m=/^communications\/broadcast\/(\d{4})-(\d{2})-(\d{2})\/(\d{2})\/([^/]+\.md)$/.exec(path);
      fail("unsupported-prepared-change",path,{status,...(m&&status==="A"?{suggestedCanonicalPath:"communications/broadcast/"+m.slice(1).join("/")}: {})});
    }
  }
  for(const f of comparison.files){
    // GitHub comparison may detect renames, whereas the publisher explicitly
    // uses --no-renames. Check both endpoints, never let a rename hide a path.
    if(f.status==="renamed"){change(f.previous_filename,"D");change(f.filename,"A");}
    else if(f.status==="copied"){require(safe(f.previous_filename),"Invalid copy source");change(f.filename,"A");}
    else change(f.filename,({added:"A",modified:"M",removed:"D"})[f.status]??"unsupported:"+f.status);
  }
  require(changes.length<=(expandIndexPatches?101:100)&&new Set(changes.map(x=>x.path)).size===changes.length,"Comparison expansion oversized or ambiguous; use exact local git diff");
  if(expandIndexPatches&&!errors.length){
    if(!changes.some(c=>c.path===manifestPath&&c.status==="A"))fail("missing-patch-manifest",manifestPath);
    else{
      try{
        const f=await client.mcp__GitHub__fetch_file({repository_full_name:repository,path:manifestPath,ref:prepared});
        const {blob,items}=readManifest(f.result);
        for(const item of items)require(!changes.some(c=>c.path===item.path),"Patch target also edited directly: "+item.path);
        const i=changes.findIndex(c=>c.path===manifestPath);
        require(changes.length-1+items.length<=100,"Expanded checkpoint exceeds 100 changes");
        changes.splice(i,1,...items.map(x=>({path:x.path,status:"M",transported:true})));
        patchTransport={manifestPath,blob,targets:items.map(x=>({path:x.path,baseBlob:x.base_blob,expectedBlob:x.expected_blob??null,editCount:x.edits.length}))};
        portfolioPatch=items.find(x=>x.path==="problems/README.md")??null;
      }catch(e){fail("invalid-or-unavailable-patch-manifest",manifestPath,{reason:String(e).slice(0,240)});}
    }
  }
  const changed=new Set(changes.map(x=>x.path));
  if(resultRecordsLayout&&changes.some(c=>c.path.startsWith("results/")))
    warnings.push("The publisher still checks exact record modes, affected dossier edits and scoreboard deltas; the bounded result-record syntax report does not verify these.");
  if(!errors.length)for(const p of replayIndexes)if(!changed.has(p))fail("replay-index-not-changed",p);
  const guards=new Map();
  for(const p of changed)if(/^problems\/[a-z0-9][a-z0-9-]*\/.+$/.test(p))guards.set(p.split("/").slice(0,2).join("/"),{automatic:true,explicit:false});
  for(const [p,expected] of Object.entries(readDependencies)){
    // Retain explicit pins even on written paths. Parent and live checks
    // are identical to the unchanged-dependency case.
    if(replayIndexes.includes(p))warnings.push("Explicit full-file read pin on replay index "+p+" forbids replay over any concurrent edit of that index.");
    guards.set(p,{automatic:guards.has(p),explicit:true,expected});
  }
  if(patchTransport){
    if(guards.has(manifestPath)&&guards.get(manifestPath).expected!==null)fail("patch-manifest-must-be-absent",manifestPath);
    guards.set(manifestPath,{automatic:true,explicit:true,expected:null});
    for(const item of patchTransport.targets){
      if(guards.has(item.path)&&guards.get(item.path).explicit&&guards.get(item.path).expected!==item.baseBlob)
        fail("patch-base-read-pin-mismatch",item.path,{baseBlob:item.baseBlob});
    }
  }
  // Early rejection deliberately avoids fetching live trees or leasing data
  // when the immutable prepared object cannot pass basic input/path checks.
  const note="Read-only comparison-metadata preflight, not publication or proof review. Does not check exact Git file modes, non-replayed related-file guards outside checked dependencies, index bodies or replay contexts (except the separately reported prepared/live portfolio syntax checks, including literal portfolio reconstruction in patch mode), nonportfolio patch base/mode or reconstructed blob checks, scoreboard deltas, result records outside the bounded syntax report, mathematical dependency completeness, or prior publication reachability. Reconcile ambiguous prior writes before dispatch. The trusted publisher rechecks its full guards and literal replay on fresh main.";
  function report(original=null){
    if(validLease(original)){
      const age=(Date.now()-Date.parse(original.claimed_at))/1000;
      if(age<0||age>=6000)fail("lease-age-invalid","agents/"+agent+"/.lease.json",{ageSeconds:Math.floor(age)});
      else if(age>=4200)warnings.push("Lease is at least 70 minutes old; follow orderly release rather than starting new work.");
    }
    const metadataChecksPassed=errors.length===0&&validLease(original);
    return {repository,prepared,parent,liveRevision,checkedAt:new Date().toISOString(),metadataChecksPassed,errors,warnings,changes,treeReads,layoutTreeReads,portfolioTreeReads,portfolioContentReads,resultRecordsLayout,guardsChecked,guardsUnchecked,
      ...(patchTransport===null?{}:{patchTransport}),
      ...(resultRecordReport===null?{}:{resultRecords:resultRecordReport}),
      ...(portfolioSyntaxReport===null?{}:{portfolioSyntax:portfolioSyntaxReport}),
       ...(livePortfolioSyntaxReport===null?{}:{livePortfolioSyntax:livePortfolioSyntaxReport}),
      ...(metadataChecksPassed?{dispatchInputs:{prepared_commit:prepared,agent,run_id:runId,claimed_at:original.claimed_at,...(expandIndexPatches?{expand_index_patches:true}:{}),replay_indexes:JSON.stringify(replayIndexes),record_replay_indexes:JSON.stringify(recordReplayIndexes),promotion_replay:JSON.stringify(promotionReplay),read_dependencies:JSON.stringify(readDependencies)}}:{}),note};
  }
  function validLease(x){
    return object(x)&&Object.keys(x).sort().join(",")==="claimed_at,run_id"&&x.run_id===runId&&typeof x.claimed_at==="string"&&/T.*(?:Z|[+-]\d\d:\d\d)$/.test(x.claimed_at)&&Number.isFinite(Date.parse(x.claimed_at));
  }
  if(errors.length){for(const [path,g] of guards)guardsUnchecked.push({path,...g,reason:"immutable metadata rejected"});return report();}
  const budget=Symbol("tree budget");
  async function readDirectTree(s){
    const t=await get("/git/trees/"+s);
    require(t.sha===s&&t.truncated===false&&Array.isArray(t.tree),"Incomplete direct Git tree: "+s);
    const m=new Map();
    for(const e of t.tree){
      require(e&&typeof e.path==="string"&&e.path.length>0&&!e.path.includes("/")&&!e.path.includes("\0")&&!m.has(e.path)&&sha(e.sha)&&((e.type==="tree"&&e.mode==="040000")||(e.type==="blob"&&["100644","100755","120000"].includes(e.mode))||(e.type==="commit"&&e.mode==="160000")),"Malformed/duplicate direct tree entry: "+s);
      m.set(e.path,e);
    }
    return m;
  }
  async function tree(s){
    if(!trees.has(s)){
      if(treeReads>=maxTreeReads)throw budget;
      treeReads++;
      trees.set(s,await readDirectTree(s));
    }
    return trees.get(s);
  }
  async function layoutTree(s){
    if(!layoutTrees.has(s)){
      require(layoutTreeReads<4,"Result-layout probe exceeded four direct tree reads");
      layoutTreeReads++;
      layoutTrees.set(s,await readDirectTree(s));
    }
    return layoutTrees.get(s);
  }
  // The compact portfolio currently fits in the one-MiB Contents transport. Avoid
  // requiring a second pasted helper just to catch obvious table syntax.
  // Never rely on a partial directory listing or read an oversize body.
  async function portfolioTree(s){
    if(layoutTrees.has(s))return layoutTrees.get(s);
    if(trees.has(s))return trees.get(s);
    if(!portfolioTrees.has(s)){
      require(portfolioTreeReads<6,"Portfolio syntax tree-read budget exceeded");
      portfolioTreeReads++;
      portfolioTrees.set(s,await readDirectTree(s));
    }
    return portfolioTrees.get(s);
  }
  async function boundedPortfolioReader({path,revision}){
    require(path==="problems/README.md"&&sha(revision),"Expected exact portfolio path and revision");
    const dir=(await portfolioTree((await commit(revision)).tree.sha)).get("problems");
    require(dir?.type==="tree","Missing pinned problems directory");
    const entry=(await portfolioTree(dir.sha)).get("README.md"),limit=1024*1024;
    require(entry?.type==="blob"&&["100644","100755"].includes(entry.mode)&&Number.isSafeInteger(entry.size)&&entry.size>0,"Portfolio is not an ordinary nonempty tracked blob");
    require(entry.size<=limit,"Portfolio exceeds bounded 1 MiB transport; paste canonicalIndexSnapshot for hash-verified large reads");
    if(!portfolioBodies.has(entry.sha)){
      require(portfolioContentReads<3,"Portfolio content-read budget exceeded");
      portfolioContentReads++;
      const {result:f}=await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:revision});
      require(f?.sha===entry.sha&&f.encoding==="utf-8"&&typeof f.content==="string"&&!f.git_lfs_pointer&&!f.content.includes("\0")&&!f.content.startsWith("version https://git-lfs.github.com/spec/v1"),"Pinned portfolio path/blob or UTF-8 transport mismatch");
      require(f.content.length<=limit,"Portfolio text exceeds bounded transport");
      let bytes=0;
      for(const ch of f.content){
        const cp=ch.codePointAt(0);
        require(cp<0xd800||cp>0xdfff,"Invalid UTF-8 portfolio transport");
        bytes+=cp<0x80?1:cp<0x800?2:cp<0x10000?3:4;
        require(bytes<=limit,"Portfolio text exceeds bounded transport");
      }
      require(bytes===entry.size,"Portfolio UTF-8 byte length differs from pinned tree");
      const hashVerified=typeof gitTextBlobIdentity==="function";
      if(hashVerified)require(gitTextBlobIdentity(f.content,{maxBytes:limit}).sha===entry.sha,"Portfolio Git blob mismatch");
      portfolioBodies.set(entry.sha,{content:f.content,integrity:{method:"bounded-pinned-contents",bytes,hashVerified}});
    }
    const body=portfolioBodies.get(entry.sha);
    require(body.integrity.bytes===entry.size,"Inconsistent size for pinned portfolio blob");
    return {path,revision,sha:entry.sha,...body};
  }
  const syntaxReader=()=>portfolioReader??(typeof canonicalIndexSnapshot==="function"?canonicalIndexSnapshot:boundedPortfolioReader);
  async function hasResultRecords(revision){
    const root=await layoutTree((await commit(revision)).tree.sha);
    const results=root.get("results");
    if(results?.type!=="tree")return false;
    return (await layoutTree(results.sha)).get("records")?.type==="tree";
  }
  async function locate(c,p){
    let e={sha:c.tree.sha,type:"tree"};
    for(const n of p.split("/"))e=e?.type==="tree"?(await tree(e.sha)).get(n)??null:null;
    return e?.sha??null;
  }
  // A prepared commit from the retired catalog cannot be replayed by the
  // current publisher. Check immutable parent metadata even when guard
  // probing is disabled. The explicit legacy option is only for old layouts.
  const parentHasRecords=await hasResultRecords(parent);
  if(resultRecordsLayout!==parentHasRecords){
    fail(resultRecordsLayout?"pre-migration-parent":"legacy-layout-on-record-parent","results/records",{parent});
    for(const [path,g] of guards)guardsUnchecked.push({path,...g,reason:"result layout rejected"});
    return report();
  }
  // Match scripts/result_records.py: ASCII byte whitespace, LF line
  // boundaries, optional CR, one valid status/dossier and each required field.
  // This is a bounded syntax diagnostic, not a review or a count decision.
  function inspectResultRecord(content) {
    const lines=content.split("\n");
    const statuses=lines.map(line=>/^\*\*Status:\*\* (Candidate|Verified)[ \t]*\r?(?![\s\S])/.exec(line)).filter(Boolean);
    const dossierFields=lines.filter(line=>line.startsWith("**Dossier:**"));
    const dossiers=dossierFields.map(line=>/^\*\*Dossier:\*\* \[[^\[\]\\\x00-\x20\x7f][^\[\]\\\x00-\x1f\x7f]*\]\(\.\.\/\.\.\/(problems\/[a-z0-9][a-z0-9-]*)\/README\.md\)[ \t]*\r?(?![\s\S])/.exec(line)).filter(Boolean);
    const defects=[];
    if(!content.startsWith("# "))defects.push({field:"title",expected:"Leading # title"});
    if(statuses.length!==1)defects.push({field:"Status",expected:"Exactly one Candidate or Verified status line",count:statuses.length,lines:lines.filter(s=>s.startsWith("**Status:**")).slice(0,3).map(s=>s.slice(0,120))});
    if(dossiers.length!==1||dossierFields.length!==1)defects.push({field:"Dossier",expected:"Exactly one [nonempty unambiguous label](../../problems/<slug>/README.md) line",count:dossiers.length,fieldCount:dossierFields.length});
    for(const field of ["Result","Proof","Checks"]){
      const prefix="**"+field+":** ";
      const count=lines.filter(line=>line.startsWith(prefix)&&/^[^ \t\r\n\v\f]/.test(line.slice(prefix.length))).length;
      if(count!==1)defects.push({field,expected:"Exactly one nonempty "+field+" field",count});
    }
    return {status:statuses.length===1?statuses[0][1]:null,dossier:dossiers.length===1?dossiers[0][1]:null,defects};
  }
  async function inspectResultChanges(){
    const affected=changes.filter(c=>/^results\/records\/[a-z0-9][a-z0-9-]*\.md$/.test(c.path));
    if(!affected.length)return {status:"not-applicable",reads:0,records:[],unchecked:[]};
    if(!checkResultRecords){
      warnings.push("Result-record syntax checks disabled; the publisher validates both parent and prepared records.");
      return {status:"disabled",reads:0,records:[],unchecked:affected.map(c=>c.path)};
    }
    let reads=0;
    const records=[],unchecked=affected.slice(16).map(c=>c.path);
    async function readCard(path,revision,side){
      try{
        reads++;
        const {result:f}=await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:revision});
        require(sha(f?.sha)&&f.encoding==="utf-8"&&typeof f.content==="string"&&!f.git_lfs_pointer,"Incomplete pinned ordinary UTF-8 result record");
        let bytes=0;
        for(const ch of f.content){
          const cp=ch.codePointAt(0);
          require(cp<0xd800||cp>0xdfff,"Invalid UTF-8 result-record transport");
          bytes+=cp<0x80?1:cp<0x800?2:cp<0x10000?3:4;
          require(bytes<=65536,"Result record exceeds 64 KiB diagnostic bound");
        }
        // Verify byte identity when the separately documented helper is pasted.
        // Otherwise rely on fetch_file's exact revision and returned blob pin.
        if(typeof gitTextBlobIdentity==="function")
          require(gitTextBlobIdentity(f.content,{maxBytes:65536}).sha===f.sha,"Result record Git blob mismatch");
        const parsed=inspectResultRecord(f.content);
        if(parsed.defects.length)fail("malformed-result-record",path,{side,revision,blob:f.sha,defects:parsed.defects});
        return {revision,blob:f.sha,...parsed};
      }catch(e){return {revision,unavailable:String(e).slice(0,240)};}
    }
    for(const c of affected.slice(0,16)){
      const before=c.status==="A"?null:await readCard(c.path,parent,"parent");
      const after=c.status==="D"?null:await readCard(c.path,prepared,"prepared");
      records.push({path:c.path,change:c.status,parent:before,prepared:after});
      if(before?.unavailable||after?.unavailable)unchecked.push(c.path);
      if(before?.dossier&&after?.dossier&&!before.defects.length&&!after.defects.length&&before.dossier!==after.dossier)
        fail("result-record-dossier-changed",c.path,{parentDossier:before.dossier,preparedDossier:after.dossier});
    }
    if(unchecked.length)warnings.push("Some result records were unavailable or beyond the 16-record/32-read diagnostic budget; their syntax was not validated.");
    const defective=errors.some(e=>e.kind==="malformed-result-record"||e.kind==="result-record-dossier-changed");
    return {status:defective?"defects":unchecked.length?"partial":"pass",reads,records,unchecked};
  }
  if(resultRecordsLayout){
    resultRecordReport=await inspectResultChanges();
    if(errors.length){for(const [path,g] of guards)guardsUnchecked.push({path,...g,reason:"immutable result record rejected"});return report();}
  }
  if(checkPortfolioSyntax){
    if(!changed.has("problems/README.md")){
       portfolioSyntaxReport={status:"not-applicable"};livePortfolioSyntaxReport={status:"not-applicable"};
     }
    else{
      try{
        const reader=syntaxReader();
        if(portfolioPatch){
          // A transport leaves its target unchanged. Validate the actual
          // literal reconstructed portfolio against the pinned parent.
          require(typeof reader==="function","Paste canonicalIndexSnapshot for portfolio syntax check");
          const path="problems/README.md",before=await reader({path,revision:parent},client);
          require(before?.revision===parent&&before.path===path&&sha(before.sha)&&typeof before.content==="string","Incomplete pinned patch parent portfolio");
          try{
            require(before.sha===portfolioPatch.base_blob&&gitTextBlobIdentity(before.content,{maxBytes:16*1024*1024}).sha===before.sha,"Patch base blob mismatch");
            const revised=applyPortfolioPatch(before.content,portfolioPatch);
            const id=gitTextBlobIdentity(revised,{maxBytes:16*1024*1024});
            require(!portfolioPatch.expected_blob||id.sha===portfolioPatch.expected_blob,"Reconstructed portfolio blob mismatch");
            portfolioSyntaxReport=await preparedPortfolioSyntax({prepared,parent},async ({revision})=>revision===parent?before:{path,revision:prepared,sha:id.sha,content:revised,integrity:{method:"literal-reconstruction",bytes:id.size,hashVerified:true}},client);
            portfolioSyntaxReport.transportReconstruction=true;
          }catch(e){
            fail("invalid-portfolio-patch","problems/README.md",{reason:String(e).slice(0,240)});
            portfolioSyntaxReport={status:"invalid-patch"};
          }
        }else portfolioSyntaxReport=await preparedPortfolioSyntax({prepared,parent},reader,client);
        if(portfolioSyntaxReport.status==="new-defects")fail("prepared-portfolio-syntax","problems/README.md",{newDefectCount:portfolioSyntaxReport.newDefectCount});
        else if(portfolioSyntaxReport.status==="legacy-defects")warnings.push("Prepared portfolio retains exact malformed parent rows; fresh destination validation is still required.");
        const counts=portfolioSyntaxReport.compactCounts;
        if(counts&&!counts.absoluteOpenMatches){
          const detail=counts.openCounterReplayEligible===false
            ? " Neither the absolute open-row count, the exact parent-declared row delta, nor the copied parent value matches; compact row replay is ineligible and can fall back to strict context."
            : counts.openCounterReplayEligible===true
              ? counts.copiedParentOpen&&counts.declaredOpen!==counts.relativeOpen
                ? " The unchanged parent value is eligible for derived-count repair if the other compact replay guards pass."
                : " The exact parent-declared row delta does match; absolute correction is optional."
              : " Parent-based counter eligibility was not established.";
          warnings.push("Prepared compact portfolio declares "+counts.declaredOpen+" open dossiers; actual open rows: "+counts.actualOpen+"."+detail+" Use refreshCompactPortfolioCounts with the intended scoreboard when rebuilding.");
        }
      }catch(e){
        portfolioSyntaxReport={status:"unavailable",reason:String(e).slice(0,300)};
        warnings.push("Prepared portfolio syntax was not checked; do not treat the metadata result as syntax validation.");
      }
    }
    if(errors.length){for(const [path,g] of guards)guardsUnchecked.push({path,...g,reason:"immutable prepared portfolio rejected"});return report();}
  }
  if(!checkPortfolioSyntax&&changed.has("problems/README.md")){
    portfolioSyntaxReport={status:"disabled"};livePortfolioSyntaxReport={status:"disabled"};
    if(resultRecordsLayout)warnings.push("Portfolio syntax diagnostic disabled; the publisher still requires a valid destination.");
  }
  liveRevision=(await get("/git/ref/heads/main")).object?.sha;
  require(sha(liveRevision),"Invalid main ref");
  const leasePath="agents/"+agent+"/.lease.json";
  async function leaseAt(ref){
    const f=await client.mcp__GitHub__fetch_file({repository_full_name:repository,path:leasePath,ref});
    require(sha(f.result?.sha)&&typeof f.result.content==="string","Incomplete pinned lease read: "+ref);
    try{return JSON.parse(f.result.content);}catch{return null;}
  }
  const [original,current]=await Promise.all([leaseAt(parent),leaseAt(liveRevision)]);
  if(!validLease(original))fail("prepared-parent-lease-invalid",leasePath);
  if(!validLease(current)||!validLease(original)||current.claimed_at!==original.claimed_at)fail("live-lease-lost-or-changed",leasePath);
  if(errors.length){for(const [path,g] of guards)guardsUnchecked.push({path,...g,reason:"lease rejected"});return report(original);}
  if(!resultRecordsLayout&&await hasResultRecords(liveRevision)){
    fail("legacy-layout-on-record-main","results/records",{liveRevision});
    for(const [path,g] of guards)guardsUnchecked.push({path,...g,reason:"result layout rejected"});
    return report(original);
  }
  // Probe live syntax for portfolio-changing checkpoints after a valid lease.
  // Prepared-only syntax cannot detect an unrelated malformed row introduced on main.
  if(checkPortfolioSyntax&&changed.has("problems/README.md")){
    try{
      const reader=syntaxReader();
      livePortfolioSyntaxReport=await livePortfolioSyntax({revision:liveRevision},reader,client);
      if(livePortfolioSyntaxReport.status==="defects")
        warnings.push("Pinned live portfolio has syntax defects; unrelated record replay can fail. Repair exact rows on fresh main or reconcile an explicit prepared repair before dispatch. No publisher guard is relaxed.");
    }catch(e){
      livePortfolioSyntaxReport={status:"unavailable",revision:liveRevision,reason:String(e).slice(0,300)};
      warnings.push("Live portfolio syntax was not checked; a prepared syntax pass does not establish a valid destination.");
    }
  }
  if(guards.size&&maxTreeReads>0){
    const [ac,bc]=await Promise.all([commit(parent),commit(liveRevision)]);
    for(const [path,g] of guards){
      try{
        const before=await locate(ac,path),live=await locate(bc,path),expected=g.explicit?g.expected:before;
        const matches=before===expected&&live===expected;
        guardsChecked.push({path,automatic:g.automatic,explicit:g.explicit,expected,parent:before,live,matches});
        if(before!==expected)fail("prepared-parent-dependency-mismatch",path,{expected,actual:before});
        if(live!==expected)fail("live-read-dependency-changed",path,{expected,actual:live});
      }catch(e){if(e!==budget)throw e;guardsUnchecked.push({path,...g,reason:"bounded tree-read budget"});}
    }
  }else for(const [path,g] of guards)guardsUnchecked.push({path,...g,reason:"guard probing disabled"});
  if(guardsUnchecked.length)warnings.push("Some dependencies were not probed. A metadata pass is not a guard or publication pass; use the exact conflict-delta helper or local Git for remaining paths.");
  return report(original);
}

async function testCheckpointPreflight(){
  const req=(x,m)=>{if(!x)throw Error(m);};
  const id=n=>n.toString(16).padStart(40,"0");
  const f=(path,n,mode="100644")=>({path,sha:id(n),mode,type:"blob"});
  const d=(path,n)=>({path,sha:id(n),mode:"040000",type:"tree"});
  const lease={run_id:"test-run",claimed_at:new Date(Date.now()-60000).toISOString()};
  const objects=new Map();
  const addTree=(n,tree)=>objects.set("/git/trees/"+id(n),{sha:id(n),truncated:false,tree});
  const addCommit=(n,t,ps,msg="Agent 8: review exact proof")=>objects.set("/git/commits/"+id(n),{sha:id(n),tree:{sha:id(t)},parents:ps.map(p=>({sha:id(p)})),message:msg});
  addTree(10,[d("problems",30)]);addTree(12,[d("problems",30)]);addTree(13,[d("problems",32)]);
  addTree(30,[d("sample",33),f("README.md",121)]);addTree(32,[d("sample",35),f("README.md",123)]);
  addTree(33,[f("proof.md",120)]);addTree(35,[f("proof.md",122)]);
  addCommit(1,10,[]);addCommit(2,11,[1]);addCommit(3,12,[1]);addCommit(4,13,[1]);addCommit(5,14,[1]);addCommit(6,11,[1],"Review proof without prefix");addCommit(7,15,[1]);addCommit(8,11,[1,3]);addCommit(9,11,[1]);
  let transportFiles=null,manifestText=null;
  const fallbackTexts=new Map();let fallbackReads=0,badPortfolioTransport=false;
  const card="# Sample\n\n**Status:** Candidate\n**Dossier:** [Problem dossier](../../problems/sample/README.md)\n**Result:** theorem\n**Proof:** proof\n**Checks:** pending\n";
  let beforeCard=card,afterCard=card,recordReads=0,badRecordTransport=false;
  const files=[{filename:"problems/sample/review.md",status:"added"},{filename:"problems/README.md",status:"modified"},{filename:"results/README.md",status:"modified"}];
  let live=3,reads=0,comparisonTooLarge=false;
  const client={mcp__GitHub__fetch:async ({url})=>{
    reads++;const p=url.split("/repos/FlareZ123/sniper")[1];
    const value=p==="/git/ref/heads/main"?{object:{sha:id(live)}}:objects.get(p);
    if(!value)throw Error("unexpected request "+p);
    return {result:{content:JSON.stringify(value)}};
  },mcp__GitHub__compare_commits:async({base,head})=>{
    reads++;
    const extra=head===id(5)?[{filename:".github/workflows/new.yml",status:"added"}]:head===id(9)?[{filename:"problems/sample/old.md",previous_filename:".github/workflows/old.yml",status:"renamed"}]:[];
    return {result:{base,head,base_commit:{sha:base},merge_base_commit:{sha:base},status:"ahead",ahead_by:1,behind_by:0,total_commits:1,too_large:comparisonTooLarge,files:[...(transportFiles??files),...extra]}};
  },mcp__GitHub__fetch_file:async ({ref,path})=>{reads++;if(path==="problems/README.md"&&fallbackTexts.has(ref)){fallbackReads++;const content=fallbackTexts.get(ref);return {result:{content:badPortfolioTransport&&ref===id(2)?content.slice(0,-1):content,encoding:"utf-8",sha:gitTextBlobIdentity(content).sha}};}if(path==="agents/agent8/.checkpoint-patches.json")return {result:{content:manifestText,sha:gitTextBlobIdentity(manifestText,{maxBytes:1024*1024}).sha}};if(path==="results/records/sample.md"){recordReads++;const content=ref===id(1)?beforeCard:afterCard;return {result:{content,encoding:"utf-8",sha:badRecordTransport?id(999):gitTextBlobIdentity(content,{maxBytes:1024*1024}).sha}};}return {result:{sha:id(ref===id(7)?101:100),content:JSON.stringify(ref===id(7)?{...lease,run_id:"other-run"}:lease)}};}};
  const args={resultRecordsLayout:false,prepared:id(2),agent:"agent8",runId:"test-run",readDependencies:{"problems/sample/proof.md":id(120)},replayIndexes:["problems/README.md","results/README.md"],recordReplayIndexes:["problems/README.md"]};
  const good=await checkpointPreflight(args,client);
  req(good.metadataChecksPassed&&good.changes.length===3&&good.guardsChecked.length===2&&good.guardsChecked.every(x=>x.matches)&&good.guardsUnchecked.length===0,"valid metadata and checked guards");
  req(good.dispatchInputs.prepared_commit===id(2)&&good.dispatchInputs.claimed_at===lease.claimed_at&&JSON.parse(good.dispatchInputs.read_dependencies)["problems/sample/proof.md"]===id(120),"exact input assembly");
  const explicitWritePins={...args,readDependencies:{...args.readDependencies,"problems/sample/review.md":null,"problems/README.md":id(121)}};
  const writePins=await checkpointPreflight(explicitWritePins,client);
  req(writePins.metadataChecksPassed&&writePins.guardsChecked.length===4&&writePins.guardsChecked.every(x=>x.matches)&&writePins.warnings.some(x=>x.includes("full-file read pin")),"explicit pins on added and replayed paths retained");
  const invalidWritePin=await checkpointPreflight({...explicitWritePins,readDependencies:{...explicitWritePins.readDependencies,"problems/sample/review.md":id(999)}},client);
  req(invalidWritePin.errors.some(x=>x.kind==="prepared-parent-dependency-mismatch"&&x.path==="problems/sample/review.md"),"wrong changed-path parent pin rejected");
  const old=reads,wrong=await checkpointPreflight({...args,prepared:id(6)},client);
  req(!wrong.metadataChecksPassed&&wrong.errors.some(x=>x.kind==="wrong-title-prefix")&&!wrong.dispatchInputs&&reads-old===2,"early prefix check");
  const workflow=await checkpointPreflight({...args,prepared:id(5)},client);
  req(workflow.errors.some(x=>x.kind==="unsupported-prepared-change"&&x.path===".github/workflows/new.yml"),"workflow path check");
  const rename=await checkpointPreflight({...args,prepared:id(9)},client);
  req(rename.errors.some(x=>x.kind==="unsupported-prepared-change"&&x.path===".github/workflows/old.yml"&&x.status==="D"),"forbidden rename source");
  live=4;
  const conflict=await checkpointPreflight(args,client);
  req(conflict.errors.filter(x=>x.kind==="live-read-dependency-changed").length===2,"automatic tree plus explicit proof guard");
  const changedReplay=await checkpointPreflight(explicitWritePins,client);
  req(changedReplay.errors.some(x=>x.kind==="live-read-dependency-changed"&&x.path==="problems/README.md"),"explicit full-file replay pin guards concurrent edits");
  live=7;
  const lost=await checkpointPreflight(args,client);
  req(lost.errors.some(x=>x.kind==="live-lease-lost-or-changed"),"live lease mismatch");
  live=3;
  const stale=await checkpointPreflight({...args,readDependencies:{"problems/sample/proof.md":id(999)}},client);
  req(stale.errors.some(x=>x.kind==="prepared-parent-dependency-mismatch"),"parent dependency check");
  const partial=await checkpointPreflight({...args,maxTreeReads:1},client);
  req(partial.metadataChecksPassed&&partial.guardsUnchecked.length===2&&partial.warnings.length&&partial.treeReads===1,"bounded unchecked guards are explicit");
  const off=await checkpointPreflight({...args,maxTreeReads:0},client);
  req(off.treeReads===0&&off.guardsUnchecked.length===2,"disabled optional guard probing");
  const n=reads;
  for(const [a,pattern] of [[{...args,prepared:"123"},/40-character/],[{...args,readDependencies:null},/explicit path/],[{...args,recordReplayIndexes:["results/complete-solutions.md"]},/Invalid replay/],[{...args,promotionReplay:{count_delta:1,ledger_anchors:["entry-sample"]}},/promotion/]]){
    let ok=false;try{await checkpointPreflight(a,client);}catch(e){ok=pattern.test(String(e));}req(ok,"invalid argument rejection "+pattern);
  }
  const knownBadInputs=[
    [{...args,readDependencies:{"problems/generalized-snake-ehrhart/im-results/unequal-rectangle-ordinal-sums-agent37.md":"TODO"}},/Invalid read dependency SHA for problems\/generalized-snake-ehrhart/],
    [{...args,replayIndexes:["problems/subset-sum-higher-design-strength/README.md"],recordReplayIndexes:[]},/replayIndexes contains "problems\/subset-sum-higher-design-strength\/README.md"/],
    [{...args,readDependencies:{"../proof.md":id(9)}},/Invalid read dependency path/],
    [{...args,replayIndexes:["problems/README.md","problems/README.md"]},/duplicate path in replayIndexes/],
    [{...args,replayIndexes:[],recordReplayIndexes:["problems/README.md"]},/must also be in replayIndexes/],
  ];
  for(const [a,pattern] of knownBadInputs){
    let ok=false;try{await checkpointPreflight(a,client);}catch(e){ok=pattern.test(String(e));}req(ok,"specific early dispatch input diagnostic "+pattern);
  }
  req(reads===n,"invalid options caught before API reads");
  let ok=false;try{await checkpointPreflight({...args,prepared:id(8)},client);}catch(e){ok=/one parent/.test(String(e));}req(ok,"merge commit rejected");
  comparisonTooLarge=true;ok=false;try{await checkpointPreflight(args,client);}catch(e){ok=/Incomplete/.test(String(e));}req(ok,"large comparison rejected");
  comparisonTooLarge=false;objects.get("/git/trees/"+id(30)).truncated=true;
  ok=false;try{await checkpointPreflight(args,client);}catch(e){ok=/Incomplete direct Git tree/.test(String(e));}req(ok,"truncated tree rejected");

  objects.get("/git/trees/"+id(30)).truncated=false;
  // A malformed mathematical pipe must be rejected before a CI dispatch.
  const head="| Problem | Status | Current result / next obligation |\n|---|---|---|\n";
  const valid=head+"| [Sample](sample/README.md) | Candidate | d\\|M |\n";
  const invalid=head+"| [Sample](sample/README.md) | Candidate | d|M |\n";
  let portfolioReads=0;
  let parentText=valid,nextText=invalid,liveText=valid;
  const reader=async ({path,revision})=>{portfolioReads++;return {path,revision,sha:id(revision===id(1)?401:revision===id(2)?402:403),content:revision===id(1)?parentText:revision===id(2)?nextText:liveText};};
  const requested={...args,checkPortfolioSyntax:true};
  const syntaxBad=await checkpointPreflight(requested,client,reader);
  req(!syntaxBad.metadataChecksPassed&&syntaxBad.errors.some(x=>x.kind==="prepared-portfolio-syntax")&&syntaxBad.portfolioSyntax.newDefectCount===1&&syntaxBad.portfolioSyntax.defects[0].delimiters.some(d=>d.context.includes("d|M"))&&!syntaxBad.dispatchInputs&&portfolioReads===2,"new mathematical pipe caught before dispatch");
  nextText=valid;portfolioReads=0;
  const syntaxOK=await checkpointPreflight(requested,client,reader);
  req(syntaxOK.metadataChecksPassed&&syntaxOK.portfolioSyntax.status==="pass"&&syntaxOK.livePortfolioSyntax.status==="pass"&&syntaxOK.livePortfolioSyntax.revision===id(3)&&portfolioReads===2,"valid prepared and live table require two pinned snapshots");
  // The actual failure mode: a different agent corrupts a live row after preparation.
  liveText=invalid.replace("d|M","||v||");
  portfolioReads=0;
  const liveBad=await checkpointPreflight(requested,client,reader);
  req(liveBad.metadataChecksPassed&&liveBad.portfolioSyntax.status==="pass"&&liveBad.livePortfolioSyntax.status==="defects"&&liveBad.livePortfolioSyntax.blob===id(403)&&liveBad.livePortfolioSyntax.defectCount===1&&liveBad.livePortfolioSyntax.defects[0].delimiters.some(d=>d.context.includes("||v||"))&&liveBad.warnings.some(w=>w.includes("Pinned live portfolio"))&&portfolioReads===2,"concurrent live-only corruption surfaced without altering dispatch or proof guards");
  req(!JSON.stringify(liveBad.livePortfolioSyntax).includes("\\u0000"),"full offending row signatures are not emitted");
  liveText=valid;
  parentText=invalid;nextText=invalid;portfolioReads=0;
  const legacy=await checkpointPreflight(requested,client,reader);
  req(legacy.metadataChecksPassed&&legacy.portfolioSyntax.status==="legacy-defects"&&legacy.portfolioSyntax.legacyDefectCount===1&&legacy.livePortfolioSyntax.status==="pass"&&portfolioReads===3,"unchanged legacy defect explicit; live repair separately reported");
  nextText=invalid.replace("d|M","e|M");
  const changedBad=await checkpointPreflight(requested,client,reader);
  req(!changedBad.metadataChecksPassed&&changedBad.portfolioSyntax.newDefectCount===1,"modified malformed row is not legacy");
  const unavailable=await checkpointPreflight(requested,client,async()=>{throw Error("transport failure");});
  req(unavailable.metadataChecksPassed&&unavailable.portfolioSyntax.status==="unavailable"&&unavailable.livePortfolioSyntax.status==="unavailable"&&unavailable.warnings.length,"transport failure never claims syntax pass");
  nextText=valid;
  const liveUnavailable=await checkpointPreflight(requested,client,async (a,c)=>{if(a.revision===id(3))throw Error("live transport failure");return reader(a,c);});
  req(liveUnavailable.portfolioSyntax.status==="pass"&&liveUnavailable.livePortfolioSyntax.status==="unavailable"&&liveUnavailable.metadataChecksPassed,"prepared pass is not live pass on transport failure");
  const mismatched=await checkpointPreflight(requested,client,async (a,c)=>{const r=await reader(a,c);return a.revision===id(3)?{...r,revision:id(1)}:r;});
  req(mismatched.livePortfolioSyntax.status==="unavailable","wrong live revision cannot establish validity");
  req(inspectPortfolioSyntax(valid.replaceAll("\n","\r\n")).length===0,"CRLF and escaped mathematical pipe valid");
  const appended=valid.trimEnd()+" A new theorem is proved.\n";
  const appendDefect=inspectPortfolioSyntax(appended)[0];
  req(appendDefect.kind==="row-shape"&&appendDefect.possibleAppendedEvidence?.trailingPreview===" A new theorem is proved."&&
    appendDefect.possibleAppendedEvidence.closingOffset===valid.split("\n")[2].length-1,"specific evidence-after-closing-pipe lead");
  const escapedSuffix=inspectPortfolioSyntax(valid.trimEnd()+" New \\|S\\|\n")[0];
  req(escapedSuffix.kind==="misplaced-delimiter"&&escapedSuffix.possibleAppendedEvidence?.helper.includes("explicit exact prefix"),"escaped terminal math pipe retains original defect and adds repair lead");
  req(!inspectPortfolioSyntax(valid.trimEnd()+" extra | math\n")[0].possibleAppendedEvidence,"ambiguous extra unescaped pipe is not presented as repairable");
  req(!inspectPortfolioSyntax(valid.trimEnd().slice(0,-1)+"\n")[0].possibleAppendedEvidence,"missing closing pipe is not an appended-evidence lead");
  const appReader=async ({revision})=>{const content=revision===id(1)?valid:appended;return {revision,path:"problems/README.md",sha:gitTextBlobIdentity(content).sha,content};};
  const appendTransition=await preparedPortfolioSyntax({prepared:id(2),parent:id(1)},appReader,client);
  req(appendTransition.status==="new-defects"&&appendTransition.newDefectCount===1&&appendTransition.defects[0].possibleAppendedEvidence&&
    !JSON.stringify(appendTransition.defects).includes("\\u0000"),"repair lead is bounded; prepared malformed row still rejected");

  req(inspectPortfolioSyntax(valid+"\nfooter\n"+valid.split("\n")[2]).some(d=>d.kind==="detached-row"),"detached row");
  const detached=valid.trimEnd()+"\n\n"+valid.split("\n")[2].replace("sample/README.md","other/README.md")+"\n";
  const gapDefect=inspectPortfolioSyntax(detached)[0];
  req(gapDefect.kind==="detached-row"&&gapDefect.gap.firstLine===4&&gapDefect.gap.lastLine===4&&gapDefect.gap.beforeLine===3&&gapDefect.gap.afterLine===5&&gapDefect.gap.blankOnly&&gapDefect.gap.repairableBlankGap,"exact blank gap identified before first detached row");
  const proseGap=detached.replace("\n\n","\n  - Unique mathematical evidence\n");
  const proseDefect=inspectPortfolioSyntax(proseGap)[0];
  req(!proseDefect.gap.blankOnly&&!proseDefect.gap.repairableBlankGap&&proseDefect.gap.firstNonblankLine===4&&proseDefect.gap.nonblankContext.includes("Unique mathematical evidence")&&proseDefect.key!==gapDefect.key,"nonblank interruption diagnosed and never repairable by whitespace helper");
  const multi=detached+"\n \t\n"+valid.split("\n")[2].replace("sample/README.md","third/README.md")+"\n";
  req(inspectPortfolioSyntax(multi).filter(d=>d.gap).length===2,"each distinct interruption has its own gap context");
  const gapAtStart=valid.replace("|---|---|---|\n","|---|---|---|\n\n");
  req(inspectPortfolioSyntax(gapAtStart).some(d=>d.gap?.blankOnly&&!d.gap.repairableBlankGap),"separator gap not eligible for row-anchor helper");
  const gapReader=async ({revision})=>{const content=revision===id(1)?detached:proseGap;return {revision,path:"problems/README.md",sha:gitTextBlobIdentity(content).sha,content};};
  const gapTransition=await preparedPortfolioSyntax({prepared:id(2),parent:id(1)},gapReader,client);
  req(gapTransition.status==="new-defects"&&gapTransition.newDefectCount===1&&!gapTransition.defects[0].gap.blankOnly,"changed gap text is a new defect even with identical detached row");

  req(inspectPortfolioSyntax(valid.replace("sample/README.md","sample/../README.md")).some(d=>d.kind==="noncanonical-first-link"),"noncanonical path");
  req(inspectPortfolioSyntax(valid.replace("d\\|M","d\\\\|M")).some(d=>d.kind==="unescaped-pipes"),"even backslash parity");
  const compactPrefix="**1 open research dossiers · 0 complete candidates awaiting verification.**\n\n";
  const duplicateRow=valid.split("\n")[2].replace("[Sample]","[Sample companion]").replace("d\\|M","other question")+"\n";
  const compactValid=compactPrefix+valid.replace(" | Candidate | "," | Open for research | ").replace("d\\|M","Candidate d\\|M"),compactDuplicate=compactValid+duplicateRow;
  const badCompact=compactValid.replace("d\\|M","3|M and |T|");
  const repairLead=inspectPortfolioSyntax(badCompact)[0];
  req(repairLead.kind==="unescaped-pipes"&&repairLead.possibleThirdCellPipeRepair?.confirmationRequired===true&&
    repairLead.possibleThirdCellPipeRepair.expectedOffsets.length===3&&
    !inspectPortfolioSyntax(invalid)[0].possibleThirdCellPipeRepair&&
    !inspectPortfolioSyntax(badCompact.replace("[Sample]","[Sample|x]"))[0].possibleThirdCellPipeRepair,
    "bounded exact third-cell repair lead only for known compact prefix; defect retained");
  const duplicate=inspectPortfolioSyntax(compactDuplicate);
  req(duplicate.length===1&&duplicate[0].kind==="duplicate-compact-dossier"&&duplicate[0].slug==="sample"&&duplicate[0].firstLine===5&&duplicate[0].line===6,"duplicate dossier detected despite different row label");
  req(inspectPortfolioSyntax(valid+duplicateRow).length===0,"historical multi-question table remains permitted");
  req(inspectPortfolioSyntax(compactValid.replace("sample/README.md","sample/other.md")).some(d=>d.kind==="noncanonical-compact-dossier"),"compact dossier must link exact README");
  parentText=compactValid;nextText=compactDuplicate;liveText=compactValid;
  const preparedDuplicate=await checkpointPreflight(requested,client,reader);
  req(!preparedDuplicate.metadataChecksPassed&&preparedDuplicate.portfolioSyntax.status==="new-defects"&&preparedDuplicate.portfolioSyntax.defects[0].kind==="duplicate-compact-dossier"&&!preparedDuplicate.dispatchInputs,"prepared duplicate prevents dispatch");
  nextText=compactValid;liveText=compactDuplicate;
  const concurrentDuplicate=await checkpointPreflight(requested,client,reader);
  req(concurrentDuplicate.metadataChecksPassed&&concurrentDuplicate.livePortfolioSyntax.status==="defects"&&concurrentDuplicate.livePortfolioSyntax.defects[0].kind==="duplicate-compact-dossier","concurrent duplicate is explicit live diagnostic, not relaxed guard");
  // A promotion can leave a companion dossier open while decrementing
  // the candidate count. A copied open count is repairable by compact replay;
  // an arbitrary changed value is still ineligible.
  const promoBefore=compactPrefix.replace("1 open","0 open")+valid.replace(" | Candidate | "," | Awaiting verification | ");
  const promoWrong=promoBefore.replace(" | Awaiting verification | "," | Open for research | ");
  parentText=promoBefore;nextText=promoWrong;liveText=promoBefore;portfolioReads=0;
  const promoMismatch=await checkpointPreflight(requested,client,reader);
  const mismatchCounts=promoMismatch.portfolioSyntax.compactCounts;
  req(promoMismatch.metadataChecksPassed&&promoMismatch.dispatchInputs&&mismatchCounts.actualOpen===1&&mismatchCounts.declaredOpen==="0"&&mismatchCounts.relativeOpen==="1"&&mismatchCounts.copiedParentOpen&&mismatchCounts.openCounterReplayEligible===true&&promoMismatch.warnings.some(w=>w.includes("eligible for derived-count repair"))&&portfolioReads===3,"copied parent open count is eligible for repair, not a syntax pass for the entire replay");
  nextText=promoWrong.replace("0 open","2 open");portfolioReads=0;
  const arbitraryCounter=await checkpointPreflight(requested,client,reader);
  req(arbitraryCounter.metadataChecksPassed&&!arbitraryCounter.portfolioSyntax.compactCounts.copiedParentOpen&&arbitraryCounter.portfolioSyntax.compactCounts.openCounterReplayEligible===false&&arbitraryCounter.warnings.some(w=>w.includes("compact row replay is ineligible"))&&portfolioReads===3,"arbitrary changed count still explains strict fallback");
  nextText=promoWrong.replace("0 open","1 open");portfolioReads=0;
  const promoFixed=await checkpointPreflight(requested,client,reader);
  req(promoFixed.portfolioSyntax.compactCounts.absoluteOpenMatches&&promoFixed.portfolioSyntax.compactCounts.openCounterReplayEligible&&portfolioReads===2,"absolute correction avoids extra parent read");
  parentText=promoBefore.replace("0 open","5 open");nextText=promoWrong.replace("0 open","6 open");portfolioReads=0;
  const relativeOnly=await checkpointPreflight(requested,client,reader);
  req(relativeOnly.portfolioSyntax.compactCounts.openCounterReplayEligible===true&&!relativeOnly.portfolioSyntax.compactCounts.absoluteOpenMatches&&relativeOnly.warnings.some(w=>w.includes("row delta does match")),"historically stale parent exact delta still eligible");
  req(inspectPortfolioSyntax(compactValid+compactPrefix).some(d=>d.kind==="compact-count-marker"),"duplicate compact count marker diagnosed");
  parentText=valid;nextText=valid;liveText=valid;
  // Literal patch-transport preflight: test the expanded, not raw, diff.
  const hash=s=>gitTextBlobIdentity(s).sha;
  const transportArgs={...args,replayIndexes:["problems/README.md"],recordReplayIndexes:["problems/README.md"],expandIndexPatches:true,maxTreeReads:0};
  const manifestFile={filename:"agents/agent8/.checkpoint-patches.json",status:"added"};
  transportFiles=[files[0],manifestFile];
  const oldRow=valid.split("\n")[2]+"\n";
  const updated=valid.replace("Candidate","Verified");
  const patch=(replacement=updated.split("\n")[2]+"\n")=>({version:1,indexes:[{path:"problems/README.md",base_blob:hash(valid),edits:[{old:oldRow,new:replacement}]}]});
  manifestText=JSON.stringify(patch());
  const transportReader=async ({path,revision})=>({path,revision,sha:hash(valid),content:valid});
  const transported=await checkpointPreflight({...transportArgs,checkPortfolioSyntax:true},client,transportReader);
  req(transported.metadataChecksPassed&&transported.dispatchInputs.expand_index_patches===true&&transported.changes.some(c=>c.path==="problems/README.md"&&c.transported)&&!transported.changes.some(c=>c.path===manifestFile.filename)&&transported.portfolioSyntax.transportReconstruction&&transported.portfolioSyntax.preparedBlob===hash(updated)&&transported.livePortfolioSyntax.status==="pass","effective transported diff and exact portfolio reconstruction");
  req(transported.guardsUnchecked.some(g=>g.path===manifestFile.filename&&g.expected===null),"inert manifest absence guard explicit");
  const rawManifest=await checkpointPreflight({...transportArgs,expandIndexPatches:false},client);
  req(rawManifest.errors.some(e=>e.kind==="unsupported-prepared-change"&&e.path===manifestFile.filename),"unexpanded manifest rejected");
  manifestText=JSON.stringify(patch(invalid.split("\n")[2]+"\n"));
  const badPatch=await checkpointPreflight({...transportArgs,checkPortfolioSyntax:true},client,transportReader);
  req(!badPatch.metadataChecksPassed&&badPatch.portfolioSyntax.status==="new-defects"&&!badPatch.dispatchInputs,"new malformed transported portfolio detected before dispatch");
  manifestText=JSON.stringify(patch()).replace('"version":1','"version":1,"version":1');
  const dup=await checkpointPreflight(transportArgs,client);
  req(dup.errors.some(e=>e.kind==="invalid-or-unavailable-patch-manifest"&&e.reason.includes("Duplicate")),"duplicate JSON key rejected");
  manifestText=JSON.stringify(patch()).replace('"version":1','"version":1.0');
  const floatVersion=await checkpointPreflight(transportArgs,client);
  req(floatVersion.errors.some(e=>e.kind==="invalid-or-unavailable-patch-manifest"),"noninteger version token rejected like publisher");
  const wrongBase=patch();wrongBase.indexes[0].base_blob=id(999);manifestText=JSON.stringify(wrongBase);
  const baseMismatch=await checkpointPreflight({...transportArgs,checkPortfolioSyntax:true},client,transportReader);
  req(baseMismatch.errors.some(e=>e.kind==="invalid-portfolio-patch"&&e.reason.includes("base blob mismatch")),"wrong transported parent blob rejected");
  manifestText=JSON.stringify(patch());transportFiles.push(files[1]);
  const doubleWrite=await checkpointPreflight(transportArgs,client);
  req(doubleWrite.errors.some(e=>e.kind==="invalid-or-unavailable-patch-manifest"&&e.reason.includes("also edited directly")),"direct and transported index collision rejected");
  transportFiles=[files[0],manifestFile,{filename:"communications/broadcast/2026-12-08/09/notice.md",status:"added"}];
  const wrongBucket=await checkpointPreflight(transportArgs,client);
  req(wrongBucket.errors.some(e=>e.suggestedCanonicalPath==="communications/broadcast/2026/12/08/09/notice.md"),"misrouted broadcast gets canonical suggestion");
  transportFiles=[files[0],manifestFile];
  const badHash=patch();badHash.indexes[0].expected_blob=id(999);manifestText=JSON.stringify(badHash);
  const mismatch=await checkpointPreflight({...transportArgs,checkPortfolioSyntax:true},client,transportReader);
  req(mismatch.errors.some(e=>e.kind==="invalid-portfolio-patch"&&e.reason.includes("blob mismatch")),"wrong expected reconstructed blob rejected");
  const badOld=patch();badOld.indexes[0].edits[0].old="not a full line";manifestText=JSON.stringify(badOld);
  const oldAbsent=await checkpointPreflight({...transportArgs,checkPortfolioSyntax:true},client,transportReader);
  req(oldAbsent.errors.some(e=>e.kind==="invalid-portfolio-patch"&&e.reason.includes("absent")),"absent old span rejected");
  // The actual migration failure: old parent, live record layout, and
  // outdated callers omitting the current-layout option.
  transportFiles=[files[0],files[1],files[2],{filename:"results/records/sample.md",status:"added"}];
  const {resultRecordsLayout: legacyOption,...currentArgs}=args;
  currentArgs.replayIndexes=["problems/README.md"];
  currentArgs.maxTreeReads=0;
  addTree(50,[f("README.md",501),d("records",51)]);
  addTree(12,[d("problems",30),d("results",50)]);
  const preMigration=await checkpointPreflight(currentArgs,client);
  req(preMigration.errors.some(e=>e.kind==="pre-migration-parent")&&!preMigration.dispatchInputs&&preMigration.treeReads===0&&preMigration.layoutTreeReads===1,"current default rejects exact pre-migration parent even with no guard probing");
  transportFiles=[files[0],files[1],files[2]];
  const legacyOnMain=await checkpointPreflight({...args,maxTreeReads:0},client);
  req(legacyOnMain.errors.some(e=>e.kind==="legacy-layout-on-record-main")&&!legacyOnMain.dispatchInputs,"explicit obsolete mode cannot emit a live dispatch after migration");
  // Current compact-layout fixtures: exact tracked size and blob metadata.
  const setPortfolio=(revision,rootTree,problemTree,content,sizeOverride)=>{
    const pin=gitTextBlobIdentity(content);fallbackTexts.set(id(revision),content);
    addTree(problemTree,[d("sample",33),{path:"README.md",sha:pin.sha,type:"blob",mode:"100644",size:sizeOverride??pin.size}]);
    addTree(rootTree,[d("problems",problemTree),d("results",50)]);
  };
  setPortfolio(1,10,36,compactValid);setPortfolio(2,11,37,compactValid.replace("Candidate","Verified"));setPortfolio(3,12,38,compactValid);
  transportFiles=[files[0],files[1],files[2],{filename:"results/records/sample.md",status:"added"}];
  const current=await checkpointPreflight(currentArgs,client);
  req(current.metadataChecksPassed&&current.resultRecordsLayout&&current.layoutTreeReads===2&&current.treeReads===0&&current.dispatchInputs,"default current layout accepts a modern parent and new result record");
  req(current.resultRecords.status==="pass"&&current.resultRecords.reads===1&&current.resultRecords.records[0].prepared.status==="Candidate","default checks added card at exact prepared revision");
  req(current.portfolioSyntax.status==="pass"&&current.livePortfolioSyntax.status==="pass"&&current.portfolioSyntax.preparedRead?.hashVerified===true&&current.portfolioContentReads===2&&current.portfolioTreeReads<=6,"default bounded compact-portfolio prepared and live checks use pinned bytes, independent of guard budget");
  transportFiles=[files[0],files[1],files[2],{filename:"results/records/sample.md",status:"modified"}];
  beforeCard=card.replace("Candidate","Internally verified");afterCard=beforeCard;
  recordReads=0;
  const bothMalformed=await checkpointPreflight(currentArgs,client);
  req(!bothMalformed.metadataChecksPassed&&!bothMalformed.dispatchInputs&&bothMalformed.resultRecords.status==="defects"&&recordReads===2&&bothMalformed.errors.filter(e=>e.kind==="malformed-result-record").map(e=>e.side).join(",")==="parent,prepared","historical malformed Q5.5 status blocked on both sides");
  afterCard=card.replace("Candidate","Verified");
  const oldMalformed=await checkpointPreflight(currentArgs,client);
  req(!oldMalformed.dispatchInputs&&oldMalformed.errors.length===1&&oldMalformed.errors[0].side==="parent","prepared repair alone cannot pass malformed parent parser");
  beforeCard=card;
  const promotion=await checkpointPreflight(currentArgs,client);
  req(promotion.metadataChecksPassed&&promotion.resultRecords.status==="pass"&&promotion.resultRecords.records[0].parent.status==="Candidate"&&promotion.resultRecords.records[0].prepared.status==="Verified","ordinary valid status transition");
  beforeCard=card.replace("[Problem dossier]","[Jet graph cover chains]");
  afterCard=card.replace("Candidate","Verified").replace("[Problem dossier]","[Problem dossier and scoped source/priority decision]");
  const alternateLabels=await checkpointPreflight(currentArgs,client);
  req(alternateLabels.metadataChecksPassed&&alternateLabels.resultRecords.status==="pass"&&alternateLabels.resultRecords.records[0].prepared.dossier==="problems/sample","display labels are not dossier identity");
  for(const invalidLabel of ["[]","[ ]","[nested [x]]","[bad\\]"]){
    afterCard=card.replace("[Problem dossier]",invalidLabel);
    const invalid=await checkpointPreflight(currentArgs,client);
    req(!invalid.dispatchInputs&&invalid.errors.some(e=>e.defects?.some(d=>d.field==="Dossier")),"ambiguous or empty label rejected");
  }
  afterCard=card+"**Dossier:** malformed duplicate\n";
  const duplicateDossier=await checkpointPreflight(currentArgs,client);
  req(!duplicateDossier.dispatchInputs&&duplicateDossier.errors.some(e=>e.defects?.some(d=>d.field==="Dossier"&&d.fieldCount===2)),"malformed duplicate dossier rejected");
  afterCard=card.replace("Candidate","Verified").replace("[Problem dossier]","[alternate]").replace("problems/sample/","problems/other/");
  const changedDossier=await checkpointPreflight(currentArgs,client);
  req(!changedDossier.dispatchInputs&&changedDossier.errors.some(e=>e.kind==="result-record-dossier-changed"),"same dossier required");
  afterCard=card.replace("**Proof:** proof","**Proof:** \t");
  const blankProof=await checkpointPreflight(currentArgs,client);
  req(blankProof.errors.some(e=>e.defects?.some(d=>d.field==="Proof")),"empty required field rejected");
  afterCard=card+"**Status:** Verified\n";
  const duplicateStatus=await checkpointPreflight(currentArgs,client);
  req(duplicateStatus.errors.some(e=>e.defects?.some(d=>d.field==="Status"&&d.count===2)),"duplicate valid status rejected");
  afterCard=card.replace("theorem","é theorem").replaceAll("\n","\r\n");
  const crlf=await checkpointPreflight(currentArgs,client);
  req(crlf.metadataChecksPassed&&crlf.resultRecords.status==="pass","UTF-8 and CRLF accepted by byte-format parser");
  badRecordTransport=true;
  const unavailableCard=await checkpointPreflight(currentArgs,client);
  req(unavailableCard.metadataChecksPassed&&unavailableCard.resultRecords.status==="partial"&&unavailableCard.resultRecords.unchecked.length===1&&unavailableCard.warnings.some(w=>w.includes("not validated")),"transport mismatch never reported as syntax pass");
  badRecordTransport=false;
  recordReads=0;
  const disabledCards=await checkpointPreflight({...currentArgs,checkResultRecords:false},client);
  req(disabledCards.metadataChecksPassed&&disabledCards.resultRecords.status==="disabled"&&recordReads===0,"explicit opt-out preserves metadata-only behavior");
  transportFiles=[files[0],files[1],files[2],{filename:"results/records/sample.md",status:"removed"}];
  recordReads=0;
  const removedCard=await checkpointPreflight(currentArgs,client);
  req(removedCard.metadataChecksPassed&&recordReads===1&&removedCard.resultRecords.records[0].prepared===null,"deletion validates only parent");
  beforeCard=card;afterCard=card;

  // Default diagnostics catch the observed concurrent live-only corruption.
  transportFiles=[files[0],files[1]];
  const invalidCompact=compactValid.replace("d\\|M","d|M");
  setPortfolio(3,12,38,invalidCompact);fallbackReads=0;
  const defaultLiveBad=await checkpointPreflight(currentArgs,client);
  req(defaultLiveBad.metadataChecksPassed&&defaultLiveBad.portfolioSyntax.status==="pass"&&defaultLiveBad.livePortfolioSyntax.status==="defects"&&defaultLiveBad.warnings.some(w=>w.includes("Pinned live portfolio"))&&fallbackReads===2,"default detects unrelated live-only malformed row without changing guard semantics");
  setPortfolio(3,12,38,compactValid);setPortfolio(2,11,37,invalidCompact);fallbackReads=0;
  const defaultPreparedBad=await checkpointPreflight(currentArgs,client);
  req(!defaultPreparedBad.dispatchInputs&&defaultPreparedBad.portfolioSyntax.status==="new-defects"&&defaultPreparedBad.errors.some(e=>e.kind==="prepared-portfolio-syntax")&&fallbackReads===2,"default detects new prepared malformed row before dispatch");
  setPortfolio(2,11,37,compactValid.replace("Candidate","Verified"));
  badPortfolioTransport=true;
  const truncatedPortfolio=await checkpointPreflight(currentArgs,client);
  req(truncatedPortfolio.metadataChecksPassed&&truncatedPortfolio.portfolioSyntax.status==="unavailable"&&truncatedPortfolio.portfolioSyntax.reason.includes("byte length"),"truncated pinned Contents text is unavailable, not pass");
  badPortfolioTransport=false;
  // Exercise actual UTF-8 tables beyond the old 512 KiB bound. Late-row
  // corruption must still be detected, not silently reported unavailable.
  const largeFixture=compactValid.replace("**1 open research dossiers","**421 open research dossiers")+
    Array.from({length:420},(_,i)=>"| [Fixture "+i+"](fixture-"+i+"/README.md) | Open for research | "+("é".repeat(680))+" d\\|M |\n").join("");
  const largeBytes=gitTextBlobIdentity(largeFixture).size;
  req(largeBytes>512*1024&&largeBytes<1024*1024,"real large UTF-8 compact fixture within one-MiB budget");
  const largeBad=largeFixture.replace(/d\\\|M \|\n$/,"d|M |\n");
  setPortfolio(1,10,36,largeFixture);setPortfolio(2,11,37,largeFixture.replace("Candidate","Verified"));setPortfolio(3,12,38,largeBad);fallbackReads=0;
  const largeLive=await checkpointPreflight(currentArgs,client);
  req(largeLive.portfolioSyntax.status==="pass"&&largeLive.portfolioSyntax.preparedRead.hashVerified===true&&
      largeLive.livePortfolioSyntax.status==="defects"&&largeLive.livePortfolioSyntax.defects[0].label==="fixture-419/README.md"&&fallbackReads===2,
      "large pinned live-only syntax failure detected beyond former cap");
  setPortfolio(2,11,37,largeBad);setPortfolio(3,12,38,largeFixture);fallbackReads=0;
  const largePreparedBad=await checkpointPreflight(currentArgs,client);
  req(!largePreparedBad.dispatchInputs&&largePreparedBad.portfolioSyntax.status==="new-defects"&&
      largePreparedBad.portfolioSyntax.defects[0].label==="fixture-419/README.md"&&fallbackReads===2,
      "large newly malformed prepared row rejected; parent hash checked");
  setPortfolio(1,10,36,compactValid);setPortfolio(3,12,38,compactValid);
  setPortfolio(2,11,37,compactValid,1024*1024+1);fallbackReads=0;
  const largePortfolio=await checkpointPreflight(currentArgs,client);
  req(largePortfolio.portfolioSyntax.status==="unavailable"&&largePortfolio.portfolioSyntax.reason.includes("1 MiB")&&fallbackReads===1,"oversized prepared body not downloaded; live check remains separate");
  setPortfolio(2,11,37,compactValid);fallbackReads=0;
  const cachedPortfolio=await checkpointPreflight(currentArgs,client);
  req(cachedPortfolio.portfolioSyntax.status==="pass"&&cachedPortfolio.livePortfolioSyntax.status==="pass"&&fallbackReads===1,"same pinned blob read once");
  fallbackReads=0;
  const disabledPortfolio=await checkpointPreflight({...currentArgs,checkPortfolioSyntax:false},client);
  req(disabledPortfolio.metadataChecksPassed&&disabledPortfolio.portfolioSyntax.status==="disabled"&&disabledPortfolio.livePortfolioSyntax.status==="disabled"&&fallbackReads===0,"explicit syntax opt-out preserves metadata-only behavior");

  transportFiles=[files[0],files[1],files[2]];
  const oldOption=await checkpointPreflight({...args,maxTreeReads:0},client);
  req(oldOption.errors.some(e=>e.kind==="legacy-layout-on-record-parent")&&!oldOption.dispatchInputs,"legacy mode cannot reinterpret a modern parent");
  let badReplay=false;try{await checkpointPreflight({...currentArgs,replayIndexes:["results/README.md"]},client);}catch(e){badReplay=/Invalid replay/.test(String(e));}
  req(badReplay,"current default rejects legacy scoreboard replay");
  objects.get("/git/trees/"+id(50)).truncated=true;
  let incompleteLayout=false;try{await checkpointPreflight(currentArgs,client);}catch(e){incompleteLayout=/Incomplete direct Git tree/.test(String(e));}
  req(incompleteLayout,"truncated layout probe is inconclusive, never dispatch");
  return "PASS: default bounded compact-portfolio transport, concurrent defects and explicit opt-out; bounded parent/prepared result-record syntax and same-dossier transitions; current result-record default and exact migration guards; literal patch transport and prepared/live portfolio syntax; dispatch inputs, metadata, lease and dependency guards, bounded tree probes, merge and oversized/truncated responses.";
}

if(typeof module!=="undefined"){
  // Node regression uses the same Git text identity helper pasted into Code Mode.
  if(typeof gitTextBlobIdentity==="undefined")globalThis.gitTextBlobIdentity=require("./connector_index_snapshot.js").gitTextBlobIdentity;
  module.exports={inspectPortfolioSyntax,preparedPortfolioSyntax,livePortfolioSyntax,checkpointPreflight,testCheckpointPreflight};
  if(require.main===module)testCheckpointPreflight().then(console.log,e=>{console.error(e);process.exitCode=1;});
}
