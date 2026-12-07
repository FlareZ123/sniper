// Optional pure root-synthesis planner. No writes, mathematical judgments, or gates.
function planRootForwardedEvidence({markdown,details,minimumSavings=48}={}){
  if(typeof markdown!=="string"||!details||!Number.isSafeInteger(minimumSavings)||minimumSavings<1)throw Error("Invalid root, details, or minimumSavings");
  const byteSize=s=>{let n=0;for(const c of s){const p=c.codePointAt(0);n+=p<128?1:p<2048?2:p<65536?3:4}return n};
  const ending=s=>{if(/\r(?!\n)/.test(s)||(/\r\n/.test(s)&&/(?<!\r)\n/.test(s)))throw Error("Mixed or unsupported line endings");return s.includes("\r\n")?"\r\n":"\n"};
  function visible(lines){
    let fence=null,comment=false;
    return lines.map(line=>{
      const m=line.match(/^ {0,3}(\x60{3,}|~{3,})/);
      if(fence){if(m&&m[1][0]===fence[0]&&m[1].length>=fence.length&&!line.slice(m[0].length).trim())fence=null;return "";}
      if(!comment&&m){fence=m[1];return "";}
      const hidden=comment||/<!--|-->/.test(line);
      for(const token of line.matchAll(/<!--|-->/g))comment=token[0]==="<!--";
      return hidden?"":line;
    });
  }
  const sections=new Map([["## Current cross-problem findings","current-cross-problem-findings"],["## What has been achieved","what-has-been-achieved"],["## Important continuing research fronts","important-continuing-research-fronts"]]);
  const linkRE=/\[([^\]\r\n]+)\]\(([^()\s]+)\)/g;
  const shardRE=/\[[^\]\r\n]+\]\((catalog-details-[0-9]{8}-[a-z0-9-]+\.md)#(entry-root-[A-Za-z0-9._-]+)\)/g;
  const markerRE=/ (?:Evidence|Selected direct evidence|(?:Direct evidence|Selected direct evidence) and exact pins \((?:full original associations below|full original associations in linked account|full associations in linked account)\)|Direct evidence \(exact pin associations and full qualifications in the detailed account\)|Selected direct evidence \(additional links in full account\)): /g;
  const titleRE=/^- \*\*[^*\r\n]+\*\*(?:[.:])?/;
  const ownerRE=/^(?:- )?<a (?:name|id)="(entry-root-owner-[A-Za-z0-9._-]+)"><\/a> /;
  const anchorRE=/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g;
  // Do not accept evidence that exists only in an inline code span, escaped
  // link or image. Unmatched backticks conservatively hide the remainder.
  function proseLinks(line){
    const runs=[...line.matchAll(/\x60+/g)],ranges=[];
    for(let i=0;i<runs.length;i++){
      const a=runs[i];let j=i+1;while(j<runs.length&&runs[j][0].length!==a[0].length)j++;
      ranges.push([a.index,j<runs.length?runs[j].index+runs[j][0].length:line.length]);
      i=j;
    }
    return [...line.matchAll(linkRE)].filter(m=>!ranges.some(([a,b])=>m.index<b&&m.index+m[0].length>a)&&
      (m.index===0||!/[!\\]/.test(line[m.index-1])));
  }
  const localRE=/^\.\.\/problems\/([a-z0-9][a-z0-9-]*)\/(?:im-results|results|sims|formal)\/[A-Za-z0-9_.\/-]+(?:#[A-Za-z0-9_.-]+)?$/;
  const allLocal=m=>m[2].startsWith("../problems/");
  const protectRE=/proof|review|accept|dossier|source|original|ledger|theorem|independent|critic|priority|counterexample|manuscript|certificate|verified|verification|formal|audit|lean|\/resources\/|\/README\.md(?:#|$)/i;
  const pins=s=>[...s.matchAll(/[0-9a-f]{40}/gi)].map(m=>m[0]);
  const equal=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
  const pinToken=/^(?:(?:exact|pinned|author|reviewed|proof|at)\s+)*(?:(?:blob|commit)\s+)?`?[0-9a-f]{40}`?$/i;
  const pinTail=/^\s*(?:[,;]\s*|\(\s*)?(?:(?:exact|pinned|author|reviewed|proof|at)\s+)*(?:(?:blob|commit)\s+)?`?[0-9a-f]{40}`?\)?$/i;
  function tokenInfo(t){if(pinToken.test(t))return {pin:true};const m=t.match(/^(\[[^\]\r\n]+\]\(([^()\s]+)\))(.*)$/);if(!m||m[3]&&!pinTail.test(m[3]))return null;return {pin:!!m[3]||pins(t).length>0,link:m[1],target:m[2],plain:!m[3]};}
  const nl=ending(markdown),lines=markdown.split(nl),shown=visible(lines),counts=new Map(),anchorCounts=new Map();
  for(const a of markdown.matchAll(anchorRE))anchorCounts.set(a[1],(anchorCounts.get(a[1])||0)+1);
  for(const l of shown)for(const m of l.matchAll(shardRE)){const k=m[1]+"#"+m[2];counts.set(k,(counts.get(k)||0)+1);}
  const cache=new Map();
  function account(file,anchor,owner,title,explicit){
    const key=[file,anchor,owner,title,explicit].join("\u0000");if(cache.has(key))return cache.get(key);
    const doc=details[file];let answer=null;
    if(typeof doc==="string"&&byteSize(doc)<=131072){
      const dl=visible(doc.split(ending(doc))),markers=[];
      for(let i=0;i<dl.length;i++)for(const a of dl[i].matchAll(/<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"><\/a>/g))markers.push({a:a[1],i});
      const hits=markers.filter(x=>x.a===anchor);
      if(hits.length===1&&[...doc.matchAll(anchorRE)].filter(x=>x[1]===anchor).length===1&&[`<a name="${anchor}"></a>`,`<a id="${anchor}"></a>`].includes(dl[hits[0].i].trim())){
        const h=hits[0],end=markers.find(x=>x.i>h.i)?.i??dl.length,body=dl.slice(h.i+1,end);
        const backlinks=body.flatMap(l=>proseLinks(l)).filter(m=>m[2].startsWith("README.md#"));
        const bullets=body.filter(l=>l.match(titleRE)?.[0]===title);
        if(backlinks.filter(m=>m[2]==="README.md#"+owner).length===1){
          if(explicit){
            // A heading-owned record may have an editorial title absent
            // from the original paragraph. Require the exact reciprocal owner.
            const back=body.findIndex(l=>proseLinks(l).some(m=>m[2]==="README.md#"+owner));
            if(back>=0&&proseLinks(body[back]).length===1&&body.slice(0,back).every(l=>!l.trim()||/^#{1,6} /.test(l)))
              answer=new Set(body.slice(back+1).flatMap(l=>proseLinks(l)).map(m=>m[0]));
          }else if(bullets.length===1)answer=new Set(proseLinks(bullets[0]).map(m=>m[0]));
        }
      }
    }
    cache.set(key,answer);return answer;
  }
  let owner=null;const output=lines.slice(),changed=[],guards=new Set();
  for(let i=0;i<shown.length;i++){
    const l=shown[i];if(l.startsWith("## "))owner=sections.get(l)||null;
    const anchored=l.match(ownerRE),explicit=!!anchored;
    if(explicit){
      // A stable independent owner is stronger than its surrounding heading,
      // which may contain unrelated sibling records.
      if(anchorCounts.get(anchored[1])!==1||[...l.matchAll(anchorRE)].length!==1||
         (i>0&&lines[i-1]!=="")||(i+1<lines.length&&lines[i+1]!==""))continue;
    }else if(!owner||!l.startsWith("- ")||[...l.matchAll(anchorRE)].length)continue;
    const title=explicit?anchored[1]:l.match(titleRE)?.[0],ms=[...l.matchAll(markerRE)],ds=[...l.matchAll(shardRE)];
    if(!title||ms.length!==1||ds.length!==1||counts.get(ds[0][1]+"#"+ds[0][2])!==1)continue;
    const m=ms[0],d=ds[0],start=m.index+m[0].length,detailStart=d.index;
    if(detailStart<=start||l.slice(detailStart-2,detailStart)!==". ")continue;
    let end=detailStart-2;
    const between=l.slice(start,end),separate=between.match(/\. Exact pins \(associations in the full account\): (?:`[0-9a-f]{40}`(?:, )?)+$/i);
    if(separate)end=start+separate.index;
    const parts=l.slice(start,end).split("; "),info=parts.map(tokenInfo);
    if(info.some(x=>x===null)||parts.length<3)continue;
    const section=account(d[1],d[2],explicit?anchored[1]:owner,title,explicit);if(!section)continue;
    const all=[...l.matchAll(linkRE)];if(all.length!==(l.match(/\]\(/g)||[]).length||proseLinks(l).length!==all.length)continue;
    const local=all.filter(allLocal),firstProof=local.find(x=>/\/(?:im-results|results)\//.test(x[2]));
    if(!firstProof||local.length<2)continue;
    const protectedLinks=new Set([...local.slice(0,2),firstProof].map(x=>x[0]));
    for(const x of all)if(!allLocal(x)||protectRE.test(x[0]))protectedLinks.add(x[0]);
    for(const p of l.matchAll(/[0-9a-f]{40}/gi)){
      const previous=all.filter(x=>x.index<=p.index).at(-1),following=all.find(x=>x.index>p.index);
      if(previous)protectedLinks.add(previous[0]);if(following)protectedLinks.add(following[0]);
    }
    const slug=local[0][2].match(/^\.\.\/problems\/([^/]+)\//)?.[1];if(!slug)continue;
    const remove=new Set();
    for(let j=0;j<parts.length;j++){
      const x=info[j],local=x.target?.match(localRE);
      if(x.plain&&!x.pin&&!info[j-1]?.pin&&!info[j+1]?.pin&&local?.[1]===slug&&!protectedLinks.has(x.link)&&section.has(x.link))remove.add(j);
    }
    if(!remove.size)continue;
    const kept=parts.filter((_,j)=>!remove.has(j)),removed=parts.filter((_,j)=>remove.has(j));
    const label=" Selected direct evidence (additional links in full account): ";
    const next=l.slice(0,m.index)+label+kept.join("; ")+l.slice(end);
    const newLinks=new Set([...next.matchAll(linkRE)].map(x=>x[0]));
    if(!equal(pins(l),pins(next))||[...protectedLinks].some(x=>!newLinks.has(x))||all.some(x=>!newLinks.has(x[0])&&!(removed.includes(x[0])&&section.has(x[0]))))throw Error("Root evidence preservation invariant: "+d[2]);
    const savedBytes=byteSize(l)-byteSize(next);if(savedBytes<minimumSavings)continue;
    output[i]=next;guards.add(d[1]);changed.push({line:i+1,anchor:d[2],detailFile:d[1],oldLine:l,newLine:next,forwardedLinks:removed,savedBytes});
  }
  return {content:output.join(nl),changed,guards:[...guards].sort(),savedBytes:changed.reduce((n,x)=>n+x.savedBytes,0),forwardedLinkCount:changed.reduce((n,x)=>n+x.forwardedLinks.length,0)};
}

function testRootForwardedEvidence(){
 const f="catalog-details-20261204-test.md",a="entry-root-test",t="- **Example (candidate):**",h="## Current cross-problem findings",pin="1234567890abcdef1234567890abcdef12345678";
 const p="[Principal proof](../problems/example/im-results/proof.md)",q="[Dossier](../problems/example/README.md)",aux="[Auxiliary census](../problems/example/sims/very-long-auxiliary-census-agent25.py)",aux2="[Other calculation](../problems/example/im-results/other-long-calculation-agent25.md)",adj="[Adjacent](../problems/example/im-results/adjacent.md)",after="[After pin](../problems/example/im-results/after-pin.md)",rev="[Independent review](../problems/example/im-results/review-b.md)",cross="[Other problem](../problems/other/im-results/aux.md)",absent="[Only canonical](../problems/example/sims/not-in-account.py)",back=`[Full mathematical account](${f}#${a})`;
 const line=`${t} precise mathematical result and status unchanged. Evidence: ${p}; ${q}; ${aux}; ${aux2}; ${adj}; \`${pin}\`; ${after}; ${rev}; ${cross}; ${absent}. ${back}. Later research prose remains unchanged.`;
 const doc=`# Detail\n\n<a name="${a}"></a>\n\n## Example\n\n[Return](README.md#current-cross-problem-findings).\n\n${t} Original full account: ${p}; ${q}; ${aux}; ${aux2}; ${adj}; \`${pin}\`; ${after}; ${rev}; ${cross}.\n\n<a name="entry-root-other"></a>\n${absent}\n`;
 const opt={markdown:"# Results\r\n"+h+"\r\n"+line+"\r\nUnrelated text.\r\n",details:{[f]:doc},minimumSavings:1},r=planRootForwardedEvidence(opt);
 if(r.changed.length!==1||r.forwardedLinkCount!==2||r.content.includes(aux)||r.content.includes(aux2)||![p,q,adj,pin,after,rev,cross,absent,back,"Later research prose remains unchanged.","Unrelated text.\r\n"].every(x=>r.content.includes(x))||r.guards[0]!==f||r.savedBytes<=0)throw Error("Positive forwarding regression");
 const wrong=[
 {...opt,details:{[f]:doc.replace("README.md#current-cross-problem-findings","README.md#what-has-been-achieved")}},
 {...opt,details:{[f]:doc.replace(t,"- **Other title:**")}},
 {...opt,details:{[f]:doc.replace(`<a name="${a}"></a>`,`<a name="${a}"></a>\n<a id="${a}"></a>`)}},
 {...opt,markdown:opt.markdown+line+"\r\n"},
 {...opt,markdown:h+"\r\n```md\r\n"+line+"\r\n```\r\n"},
 {...opt,markdown:opt.markdown.replace(aux,"Mathematical prose "+aux)},
 {...opt,details:{[f]:doc.replace(`${t} Original full account:`,"```md\n"+t+" Original full account:").replace(`${cross}.\n\n`,`\n${cross}.\n\`\`\`\n\n`)}},
 {...opt,minimumSavings:99999}
 ];
 for(let i=0;i<wrong.length;i++)if(planRootForwardedEvidence(wrong[i]).changed.length)throw Error("Unsafe/non-saving input accepted "+i);
 const splitLine=`${t} Strongest result. Evidence: ${p}; ${q}; ${aux}; ${aux2}; ${adj}. Exact pins (associations in the full account): \`${pin}\`. ${back}.`;
 const split=planRootForwardedEvidence({...opt,markdown:h+"\n"+splitLine});
 if(split.changed.length!==1||split.content.includes(aux)||!split.content.includes(adj)||!split.content.includes(`Exact pins (associations in the full account): \`${pin}\``))throw Error("Separate pin inventory regression");
 const owner="entry-root-owner-explicit", tag='<a name="'+owner+'"></a>', head="## A different surrounding heading";
 const explicitLine=line.replace(t,tag+" **Independently anchored record:**");
 const explicitDoc=doc.replace("README.md#current-cross-problem-findings","README.md#"+owner).replace(t,"Original paragraph without editorial title:");
 const opt2={markdown:"# Results\n\n"+head+"\n\n"+explicitLine+"\n\nUnrelated text.\n",details:{[f]:explicitDoc},minimumSavings:1};
 const ex=planRootForwardedEvidence(opt2);
 if(ex.changed.length!==1||ex.forwardedLinkCount!==2||!ex.content.includes(tag)||ex.content.includes(aux)||ex.content.includes(aux2)||
    ![p,q,adj,pin,after,rev,cross,absent,back,"Later research prose remains unchanged."].every(x=>ex.content.includes(x)))
   throw Error("Explicit owner regression");
 const tick=String.fromCharCode(96);
 const refused=[
   {...opt2,markdown:opt2.markdown+"\n"+tag+"\n"},
   {...opt2,markdown:opt2.markdown.replace(tag,tag+' <a name="entry-root-another"></a>')},
   {...opt2,markdown:opt2.markdown.replace(explicitLine,"<!--\n"+explicitLine+"\n-->")},
   {...opt2,markdown:opt2.markdown.replace("\n\n"+explicitLine,"\n"+explicitLine)},
   {...opt2,details:{[f]:explicitDoc.replace("README.md#"+owner,"README.md#wrong")}},
   {...opt2,details:{[f]:explicitDoc.replace(aux,tick+aux+tick).replace(aux2,tick+aux2+tick)}},
   {...opt2,details:{[f]:explicitDoc.replace(aux,"<!-- "+aux+" -->").replace(aux2,"<!-- "+aux2+" -->")}},
   {...opt2,details:{[f]:explicitDoc.replace(aux,"!"+aux).replace(aux2,"!"+aux2)}},
   {...opt2,details:{[f]:explicitDoc+"\n<!-- "+'<a name="'+a+'"></a>'+" -->\n"}}
 ];
 for(let i=0;i<refused.length;i++)if(planRootForwardedEvidence(refused[i]).changed.length)throw Error("Unsafe explicit owner fixture "+i);
 return "PASS: legacy title/section and independently anchored heading-owner records, visible reciprocal backlink, exact principal and pinned evidence, cross-problem links, comments/code/image rejection, appended prose, CRLF and ambiguity fixtures";
}

if(typeof module!=="undefined"){module.exports={planRootForwardedEvidence,testRootForwardedEvidence};if(require.main===module)console.log(testRootForwardedEvidence());}
