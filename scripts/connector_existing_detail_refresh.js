// Optional pure planner for expanded catalog records already linked to bounded detail accounts.
// This is structural maintenance, not mathematical review or a research gate. No writes.
function planExistingDetailRefresh({catalogs,details,edits,maxShardBytes=131072}={}){
  // Literal inequalities (e.g. b<a and ...) are not HTML anchor markup.
  const anchorMarkup=/<a(?:\s+[\w:.-]+)*(?:\s+[\w:.-]+\s*=|\s*\/?>)/i;
  const validCatalog=n=>["candidate-solutions.md","partial-results.md","current-findings-detail.md"].includes(n);
  const validShard=n=>typeof n==="string"&&/^catalog-details-[0-9]{8}-[a-z0-9-]+\.md$/.test(n);
  const validAnchor=a=>typeof a==="string"&&/^entry-[A-Za-z0-9._-]+$/.test(a);
  const bytes=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4}return n};
  const anchors=s=>[...s.matchAll(/<a (?:name|id)="(entry-[^"]+)"><\/a>/g)].map(m=>m[1]);
  const links=s=>[...s.matchAll(/\[[^\]\r\n]+\]\(([^()\r\n]+)\)/g)].map(m=>({literal:m[0],target:m[1]}));
  const pins=s=>[...s.matchAll(/\b[0-9a-f]{40}\b/gi)].map(m=>m[0]);
  const tokens=s=>[...s.matchAll(/\[[^\]\r\n]+\]\([^()\r\n]+\)|`[0-9a-f]{40}`|\b[0-9a-f]{40}\b/gi)].map(m=>m[0]);
  const eq=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
  function newline(s){
    if(/\r(?!\n)/.test(s)||(/\r\n/.test(s)&&/(?<!\r)\n/.test(s)))throw Error("Mixed or unsupported line endings");
    return s.includes("\r\n")?"\r\n":"\n";
  }
  function visible(lines){
    let fence=null;
    return lines.map(line=>{
      const m=line.match(/^ {0,3}(`{3,}|~{3,})/);
      if(fence){if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!line.slice(m[0].length).trim())fence=null;return false}
      if(m){fence=m[1];return false}return true;
    });
  }
  const work=new Map(),guards={},changed=[],seen=new Set(),usedDetail=new Set();
  function load(name,source){
    const path="results/"+name;
    if(work.has(path))return work.get(path);
    const f=source?.[name];
    if(!f||typeof f.content!=="string"||!/^[0-9a-f]{40}$/.test(f.sha))throw Error("Missing pinned UTF-8 input: "+name);
    const nl=newline(f.content),lines=f.content.split(nl),w={source:f.content,sha:f.sha,nl,lines,initial:lines.slice()};
    work.set(path,w);guards[path]=f.sha;return w;
  }
  function markerLine(lines,flags,a){
    const hits=lines.flatMap((l,i)=>flags[i]&&anchors(l).includes(a)?[i]:[]);
    if(hits.length!==1||anchors(lines.join("\n")).filter(x=>x===a).length!==1)throw Error("Missing or ambiguous anchor: "+a);
    return hits[0];
  }
  if(!catalogs||!details||!Array.isArray(edits)||!edits.length||!Number.isSafeInteger(maxShardBytes)||maxShardBytes<1||maxShardBytes>131072)throw Error("Invalid refresh inputs or shard limit");
  for(const e of edits){
    const {catalog,anchor,oldLine,summary}=e;
    if(!validCatalog(catalog)||!validAnchor(anchor)||typeof oldLine!=="string"||oldLine.length<601||/[\r\n]/.test(oldLine)||
       typeof summary!=="string"||!summary.trim()||anchorMarkup.test(summary)||/[\r\n]|catalog-details-|\]\(/.test(summary))throw Error("Invalid reviewed literal edit");
    const key=catalog+"#"+anchor;if(seen.has(key))throw Error("Duplicate catalog edit: "+key);seen.add(key);
    const c=load(catalog,catalogs),orig=c.initial,vis=visible(orig),pos=orig.flatMap((l,i)=>l===oldLine?[i]:[]);
    if(pos.length!==1||!vis[pos[0]]||c.lines[pos[0]]!==oldLine)throw Error("Stale, ambiguous or fenced catalog line: "+key);
    const ix=pos[0],ai=markerLine(orig,vis,anchor),marker=orig[ai].match(/<a (?:name|id)="entry-[^"]+"><\/a>/g)?.find(m=>anchors(m)[0]===anchor);
    if(!marker||anchors(orig[ai]).length!==1)throw Error("Unsupported catalog marker: "+key);
    let prefix="",inline=false;
    if(ai===ix){
      if(!oldLine.startsWith("- "+marker+" "))throw Error("Unsupported inline catalog record: "+key);
      inline=true;const rest=oldLine.slice(("- "+marker+" ").length);
      prefix="- "+marker+" "+(rest.match(/^\*\*[^*\r\n]+\*\*(?:[.:])?\s*/)?.[0]??"");
    }else{
      if(ai>=ix||orig[ai].trim()!==marker||anchors(oldLine).length)throw Error("Wrong catalog anchor scope: "+key);
      let h=ai+1;while(h<ix&&!orig[h].trim())h++;
      if(h>=ix||!vis[h]||!/^#{1,6} /.test(orig[h])||orig.slice(h+1,ix).some(l=>/^#{1,6} /.test(l)||anchors(l).length))throw Error("Line not in uniquely anchored heading body: "+key);
      prefix=oldLine.startsWith("- ")?"- ":"";
    }
    const allLinks=links(oldLine);
    if(allLinks.length!==(oldLine.match(/\]\(/g)||[]).length||!allLinks.some(x=>x.target.startsWith("../problems/")))throw Error("Complex or missing direct problem evidence: "+key);
    const forward=allLinks.filter(x=>/^catalog-details-[^#]+#entry-/.test(x.target));
    if(forward.length!==1)throw Error("Expected exactly one direct existing detail link: "+key);
    const [shard,detailAnchor]=forward[0].target.split("#");
    if(!validShard(shard)||!validAnchor(detailAnchor))throw Error("Malformed detail target: "+key);
    const detailKey=shard+"#"+detailAnchor;
    if(usedDetail.has(detailKey))throw Error("Overlapping detail edits: "+detailKey);usedDetail.add(detailKey);
    const d=load(shard,details);
    if(bytes(d.source)>maxShardBytes)throw Error("Existing shard exceeds byte budget: "+shard);
    const dv=visible(d.lines),di=markerLine(d.lines,dv,detailAnchor);
    if(!/^<a (?:name|id)="entry-[^"]+"><\/a>$/.test(d.lines[di].trim()))throw Error("Detail anchor must be standalone: "+detailKey);
    let end=d.lines.findIndex((l,i)=>i>di&&dv[i]&&anchors(l).length);if(end<0)end=d.lines.length;
    const sec=d.lines.slice(di,end);
    if(sec.some(l=>l.startsWith("**Current consolidated account.**")||l.startsWith("**Earlier detailed evidence.**")))throw Error("Already consolidated; manually reconcile full account instead of stacking refreshes: "+detailKey);
    const backTarget=catalog+"#"+anchor;
    const backs=d.lines.flatMap((l,i)=>i>di&&i<end&&dv[i]&&links(l).filter(x=>x.target===backTarget).length===1?[i]:[]);
    if(backs.length!==1||links(sec.join("\n")).filter(x=>x.target===backTarget).length!==1)throw Error("Missing or ambiguous canonical backlink: "+detailKey);
    const back=backs[0];
    if(d.lines.slice(di+1,back).some(l=>l.trim()&&!/^#{1,6} /.test(l)))throw Error("Backlink not before existing detailed body: "+detailKey);
    const self=forward[0].literal, evidence=tokens(oldLine).filter(t=>t!==self);
    const replacement=prefix+summary.trim()+" Evidence and exact pins (original order; full associations in linked account): "+evidence.join("; ")+". "+self+".";
    if(!eq(pins(oldLine),pins(replacement))||!eq(anchors(oldLine),anchors(replacement))||
      !allLinks.every(x=>links(replacement).some(y=>y.literal===x.literal))||bytes(replacement)>=bytes(oldLine))throw Error("Pin/link/anchor preservation or positive savings failed: "+key);
    let relocated=inline?oldLine.replace(marker+" ",""):oldLine;
    relocated=relocated.replace(self,"(Earlier detailed evidence below.)").replace(/(\[[^\]\r\n]+\]\()#([^()\r\n]+)\)/g,(_,p,f)=>p+catalog+"#"+f+")");
    const inserted=["","**Current consolidated account.**","",relocated,"","**Earlier detailed evidence.** The preserved account below supplies the earlier derivations and evidence; where its status or numerical frontier differs, the current account above governs.",""];
    d.lines.splice(back+1,0,...inserted);
    if(bytes(d.lines.join(d.nl))>maxShardBytes)throw Error("Refreshed shard exceeds byte budget: "+shard);
    c.lines[ix]=replacement;
    changed.push({catalog,anchor,detailFile:shard,detailAnchor,oldLine,replacement,savedBytes:bytes(oldLine)-bytes(replacement),evidenceLinks:allLinks.length,pins:pins(oldLine).length});
  }
  const files={},shardSizes={};
  for(const [path,w] of work){
    const content=w.lines.join(w.nl);
    if(!eq(anchors(w.source),anchors(content)))throw Error("Anchor order changed: "+path);
    if(content!==w.source)files[path]=content;
    if(validShard(path.slice(8)))shardSizes[path]=bytes(content);
  }
  return {files,guards,changed,shardSizes,savedBytes:changed.reduce((n,x)=>n+x.savedBytes,0)};
}

function testExistingDetailRefresh(){
  const p="partial-results.md",s="catalog-details-20261204-refresh-test.md",a="entry-one",b="entry-two",da="entry-detail-one",db="entry-detail-two",pin="1234567890abcdef1234567890abcdef12345678";
  const f=(content,n="1")=>({content,sha:n.repeat(40)});
  const line="[Proof](../problems/example/proof.md) blob `"+pin+"`. "+"α".repeat(1500)+". [Earlier account]("+s+"#"+da+"). [Other](#entry-two).";
  const line2='- <a id="'+b+'"></a> **Second theorem.** '+ "β".repeat(1400)+". [Proof](../problems/second/proof.md). [Full account]("+s+"#"+db+").";
  const cat=['<a name="'+a+'"></a>','### First theorem','','An untouched first paragraph.','',line,'',line2,'','Unrelated text.',''].join("\r\n");
  const detail=['# Earlier details','','<a name="'+da+'"></a>','### First theorem','','[Canonical]('+p+'#'+a+').','','Earlier proof account with exact text.','','<a name="'+db+'"></a>','### Second theorem','','[Canonical]('+p+'#'+b+').','','Earlier second account.',''].join("\n");
  const base={catalogs:{[p]:f(cat)},details:{[s]:f(detail,"2")},edits:[{catalog:p,anchor:a,oldLine:line,summary:"For b<a and s units, current result; independent review pending."},{catalog:p,anchor:b,oldLine:line2,summary:"Second result; priority pending."}]};
  const r=planExistingDetailRefresh(base),c=r.files["results/"+p],d=r.files["results/"+s];
  if(r.changed.length!==2||r.savedBytes<2000||!c.includes(pin)||!c.includes('[Earlier account]('+s+'#'+da+')')||!c.includes('- <a id="'+b+'"></a> **Second theorem.**')||!c.endsWith("\r\nUnrelated text.\r\n")||!d.includes("Earlier proof account with exact text.")||!d.includes("Earlier second account.")||!d.includes("]("+p+"#entry-two)")||d.includes("](#entry-two)")||d.includes("[Earlier account]("+s+"#"+da+")")||r.guards["results/"+s]!=="2".repeat(40)||r.shardSizes["results/"+s]<3000)throw Error("Positive fixture failed");
  const reject=[
    {...base,edits:[{...base.edits[0],oldLine:line+" stale"}]},
    {...base,catalogs:{[p]:f(cat+line+"\r\n")}},
    {...base,catalogs:{[p]:f(cat.replace("### First theorem","### First theorem\r\n<a id=\""+a+"\"></a>"))}},
    {...base,catalogs:{[p]:f("```md\r\n"+cat+"```\r\n")}},
    {...base,catalogs:{[p]:f(cat.replace("An untouched first paragraph.","## Unrelated heading"))}},
    {...base,details:{[s]:f(detail.replace("#"+a+")","#wrong)"),"2")}},
    {...base,details:{[s]:f(detail.replace("Earlier proof account with exact text.","**Current consolidated account.**"),"2")}},
    {...base,details:{[s]:f(detail+"\n<a id=\""+da+"\"></a>\n","2")}},
    {...base,edits:[base.edits[0],base.edits[0]]},
    {...base,maxShardBytes:100},
    {...base,edits:[{...base.edits[0],summary:"X".repeat(6000)}]},
    {...base,edits:[{...base.edits[0],summary:"Incorrect [link](p.md)"}]},
    {...base,catalogs:{[p]:f(cat.replace("\r\n","\n"))}},
    {...base,catalogs:{[p]:f(cat.replace(line,line+" [Extra account]("+s+"#"+db+")"))},edits:[{...base.edits[0],oldLine:line+" [Extra account]("+s+"#"+db+")"}]},
    {...base,catalogs:{[p]:f(cat.replace(line,line+" [Complex](https://x/a(b))"))},edits:[{...base.edits[0],oldLine:line+" [Complex](https://x/a(b))"}]},
    {...base,details:{[s]:f(detail.replace("[Canonical]("+p+"#"+a+").","Body before backlink.\n[Canonical]("+p+"#"+a+")."),"2")}},
    {...base,details:{[s]:f(detail.replace("Earlier proof account with exact text.","Earlier proof account.\n[Duplicate]("+p+"#"+a+")."),"2")}}
  ];
  for(const [i,x] of reject.entries()){let ok=false;try{planExistingDetailRefresh(x)}catch(e){ok=true}if(!ok)throw Error("Unsafe fixture accepted: "+i)}
  
  // Fail closed on real markup while the positive fixture exercises literal b<a.
  for(const markup of ['<A ID = "entry-embedded"></A>','<a hidden href="x">','<a>','<a name=']){
    let rejected=false;try{planExistingDetailRefresh({...base,edits:[{...base.edits[0],summary:"Candidate "+markup}]})}catch(e){rejected=/Invalid (?:literal|reviewed)/.test(String(e))}
    if(!rejected)throw Error("HTML anchor markup in summary accepted: "+markup);
  }
  
  return "PASS: literal mathematical inequalities and real-anchor refusal; two existing accounts, exact prior detail, pins/links/anchors, second paragraph, fragment relocation, Unicode/CRLF, immutable guards, and 17 rejection fixtures";
}

if(typeof module!=="undefined"){module.exports={planExistingDetailRefresh,testExistingDetailRefresh};if(require.main===module)console.log(testExistingDetailRefresh());}
