// Optional pure-text record composer and counter planner. No repository reads or writes.
// Paste the first two functions into Code Mode. No mathematical review decisions are inferred.
function composeResultRecord({title,dossierSlug,status,result,proof,checks}={}) {
  if(typeof dossierSlug!=="string"||! /^[a-z0-9][a-z0-9-]*$/.test(dossierSlug)||/\s/.test(dossierSlug))throw Error("Use the exact dossier slug");
  if(status!=="Candidate"&&status!=="Verified")throw Error("Explicit Candidate or Verified status required");
  for(const [field,value] of Object.entries({title,result,proof,checks})){
    if(typeof value!=="string"||!value.trim()||/^\s/.test(value)||/[\x00-\x1f\x7f\u2028\u2029]/.test(value))throw Error("Supply one nonempty literal line for "+field);
  }
  return `# ${title}\n\n**Status:** ${status}\n**Dossier:** [Problem dossier](../../problems/${dossierSlug}/README.md)\n**Result:** ${result}\n**Proof:** ${proof}\n**Checks:** ${checks}\n`;
}

function planResultRecordChanges({scoreboard,changes}={}) {
  const require=(ok,msg)=>{if(!ok)throw Error(msg);};
  require(typeof scoreboard==="string","Supply the exact current scoreboard text");
  require(Array.isArray(changes)&&changes.length>0,"Supply at least one literal record transition");
  const seen=new Set(),transitions=[];
  function readCard(content,path,side) {
    if(content===null)return null;
    require(typeof content==="string",`${path} ${side}: use exact text or null for absence`);
    const lines=content.split("\n");
    const exactly=(field,rx)=>{
      const matches=lines.map(l=>rx.exec(l)).filter(Boolean);
      require(matches.length===1,`${path} ${side}: expected exactly one valid ${field} field, found ${matches.length}`);
      return matches[0];
    };
    require(content.startsWith("# "),`${path} ${side}: missing leading # title`);
    const status=exactly("Status",/^\*\*Status:\*\* (Candidate|Verified)[ \t]*\r?(?![\s\S])/)[1];
    const dossier=exactly("Dossier",/^\*\*Dossier:\*\* \[[^\[\]\\\x00-\x20\x7f][^\[\]\\\x00-\x1f\x7f]*\]\(\.\.\/\.\.\/(problems\/[a-z0-9][a-z0-9-]*)\/README\.md\)[ \t]*\r?(?![\s\S])/)[1];
    require(lines.filter(l=>l.startsWith("**Dossier:**")).length===1,`${path} ${side}: duplicate Dossier field`);
    for(const field of ["Result","Proof","Checks"]){
      const prefix="**"+field+":** ";
      const count=lines.filter(l=>l.startsWith(prefix)&&/^\S/.test(l.slice(prefix.length))).length;
      require(count===1,`${path} ${side}: expected exactly one nonempty ${field} field, found ${count}`);
    }
    return {status,dossier};
  }
  let verified=0,candidate=0;
  for(const change of changes){
    require(change&&typeof change==="object","Invalid transition");
    const {path,before,after}=change;
    require(typeof path==="string"&&/^results\/records\/[a-z0-9][a-z0-9-]*\.md(?![\s\S])/.test(path),"Use a canonical result record path");
    require(!seen.has(path),"Duplicate result record transition: "+path);
    seen.add(path);
    require(before!==null||after!==null,"Both versions absent: "+path);
    const old=readCard(before,path,"before"),next=readCard(after,path,"after");
    require(!old||!next||old.dossier===next.dossier,"Record cannot change dossier: "+path);
    const dv=+(next?.status==="Verified")-+(old?.status==="Verified");
    const dc=+(next?.status==="Candidate")-+(old?.status==="Candidate");
    verified+=dv;candidate+=dc;
    transitions.push({path,dossier:next?.dossier??old.dossier,before:old?.status??null,after:next?.status??null,verifiedDelta:dv,candidateDelta:dc});
  }
  const patterns=[
    /^(\*\*)(0|[1-9][0-9]*)( internally verified complete original-problem solutions\*\*[ \t]*\r?)(?![\s\S])/,
    /^(\| Complete candidates awaiting verification \| )(0|[1-9][0-9]*)( \|[ \t]*\r?)(?![\s\S])/,
    /^(\| Internally verified solutions \| )(0|[1-9][0-9]*)( \|[ \t]*\r?)(?![\s\S])/
  ];
  const lines=scoreboard.split("\n");
  const matches=patterns.map(rx=>lines.flatMap((line,index)=>{const m=rx.exec(line);return m?[{m,index}]:[];}));
  require(matches.every(a=>a.length===1),"Expected one verified headline and two results count rows");
  require(matches[0][0].m[2]===matches[2][0].m[2],"Verified headline and table disagree");
  const deltas=[verified,candidate,verified];
  for(let i=0;i<matches.length;i++){
    const {m,index}=matches[i][0],old=Number(m[2]),value=old+deltas[i];
    require(Number.isSafeInteger(old)&&Number.isSafeInteger(value)&&value>=0,"Invalid adjusted results counter");
    lines[index]=m[1]+String(value)+m[3];
  }
  const scoreboardContent=lines.join("\n");
  return {transitions,verifiedDelta:verified,candidateDelta:candidate,scoreboardChanged:scoreboardContent!==scoreboard,scoreboardContent};
}

function resultRecordEditSelfTest() {
  let passed=0;
  const eq=(actual,expected,label)=>{if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error(label+": "+JSON.stringify(actual));passed++;};
  const rejects=(f,needle)=>{try{f();}catch(e){if(!String(e).includes(needle))throw e;passed++;return;}throw Error("Expected rejection: "+needle);};
  const make=(status="Candidate",dossierSlug="test-dossier")=>composeResultRecord({title:"Exact source question – Q2",dossierSlug,status,result:"Complete result as supplied",proof:"[p](../../problems/test-dossier/p.md), exact blob `0123`",checks:"Independent checks pending"});
  const candidate=make(),verified=make("Verified"),path="results/records/test-dossier-q2.md";
  const score=(v,c)=>`# Sniper results\r\n\r\n**${v} internally verified complete original-problem solutions**\r\n| Complete candidates awaiting verification | ${c} |\r\n| Internally verified solutions | ${v} |\r\n\r\nKeep all prose exactly.`;
  const plan=(before,after,scoreboard=score(5,2))=>planResultRecordChanges({scoreboard,changes:[{path,before,after}]});
  eq(plan(null,candidate).scoreboardContent,score(5,3),"candidate insertion");
  eq(plan(candidate,verified).scoreboardContent,score(6,1),"promotion");
  eq(plan(verified,candidate).scoreboardContent,score(4,3),"downgrade");
  eq(plan(candidate,null).scoreboardContent,score(5,1),"candidate removal");
  eq(plan(verified,null).scoreboardContent,score(4,2),"verified removal");
  eq(plan(null,verified).scoreboardContent,score(6,2),"verified insertion");
  eq(plan(candidate,candidate.replace("Independent checks pending","Review A accepted; review B pending")).scoreboardChanged,false,"same status no scoreboard write");
  eq(plan(candidate.replace("[Problem dossier]","[Unicode – dossier]").replace(/\n/g,"\r\n"),verified).verifiedDelta,1,"CRLF and display label");
  eq(planResultRecordChanges({scoreboard:score(5,2),changes:[{path,before:candidate,after:verified},{path:"results/records/other-q.md",before:null,after:make()}]}).scoreboardContent,score(6,2),"multiple transitions");
  eq(planResultRecordChanges({scoreboard:score(5,2),changes:[{path,before:candidate,after:null},{path:"results/records/other-q.md",before:null,after:make()}]}).scoreboardChanged,false,"net-zero transition");
  rejects(()=>plan(null,candidate.replace("**Checks:**","**Formal checks:**")+"\n**Verification:** pending\n"),"Checks field");
  rejects(()=>plan(candidate,make("Verified","different-dossier")),"cannot change dossier");
  rejects(()=>plan(candidate,verified,score(5,0)),"Invalid adjusted");
  rejects(()=>plan(candidate,verified,score(5,2).replace("solutions | 5","solutions | 4")),"disagree");
  rejects(()=>plan(null,candidate+"**Dossier:** invalid\n"),"duplicate Dossier");
  rejects(()=>plan(null,candidate.replace("**Status:** Candidate","**Status:** Pending")),"Status field");
  rejects(()=>plan(null,candidate.replace("**Proof:**","**Proof revision:**")),"Proof field");
  rejects(()=>plan(null,candidate.replace("**Result:**","**Result:**\n")),"Result field");
  rejects(()=>planResultRecordChanges({scoreboard:score(5,2),changes:[{path,before:candidate,after:verified},{path,before:candidate,after:verified}]}),"Duplicate result record");
  rejects(()=>composeResultRecord({title:"x",dossierSlug:"x",status:"Candidate",result:"x\n**Checks:** injected",proof:"p",checks:"c"}),"one nonempty literal line");
  rejects(()=>composeResultRecord({title:"x",dossierSlug:"../x",status:"Candidate",result:"x",proof:"p",checks:"c"}),"dossier slug");
  rejects(()=>plan(undefined,candidate),"exact text or null");
  return passed;
}

if(typeof module!=="undefined"&&module.exports){module.exports={composeResultRecord,planResultRecordChanges};if(require.main===module)console.log(`${resultRecordEditSelfTest()} record-edit checks passed`);}
