const {portfolioRows} = require('./connector_portfolio_rows.js');

async function testPortfolioRows(helper){
  const check=(condition,message)=>{if(!condition)throw Error(message);};
  const rejects=async(p,re)=>{try{await p;}catch(e){check(re.test(String(e)),`Wrong rejection: ${e}`);return;}throw Error("Expected rejection");};
  const rev="a".repeat(40),rev2="b".repeat(40),blob="c".repeat(40);
  const row1="| [Graph α](alpha/README.md) | Complete candidate; review pending | Exact witness with \\|C\\|=3; café. |";
  const row2="| [Graph beta](alpha/companion.md) | Partial | Independent variant. |";
  const row3="| [Graph other](alphabet/README.md) | Complete candidate | Exact witness. |";
  const row4="| [Bad](bad/README.md) | Partial | Mathematical |bar| unescaped. |";
  const row5="| [Long](long/README.md) | Partial | "+"𝒙".repeat(60)+" |";
  const portfolio=["# Portfolio","","| Problem | Status | Current result / next obligation |","|---|---|---|",row1,row2,row3,row4,row5,"","Footer.","| detached | bad | row |"].join("\r\n");
  let resolves=0,fetches=0;
  const client={mcp__GitHub__fetch:async()=>({result:{content:JSON.stringify({object:{sha:++resolves===1?rev:rev2}})}}),
    mcp__GitHub__fetch_file:async({ref})=>{fetches++;check(ref===rev||ref===rev2,"Unpinned fetch");return {result:{content:portfolio,sha:blob,encoding:"utf-8"}};}};
  let r=await helper({slug:"alpha",limit:1},client);
  check(r.page.total===2&&r.rows[0].line===5&&r.page.nextOffset===1,"Exact slug or first page");
  check(r.structure.parsedRows===4&&r.structure.malformedRows===1&&r.structure.detachedPipeLines===1,"Malformed/detached diagnostics");
  let s=await helper({slug:"alpha",revision:r.revision,expectedBlob:r.blob,offset:1,limit:1},client);
  check(s.rows[0].line===6&&s.page.nextOffset===null&&resolves===1,"Pinned second page");
  r=await helper({terms:["CAFÉ","|c|"],status:"review PENDING"},client);
  check(r.page.total===1&&r.rows[0].slug==="alpha","Literal terms, escaped bars, case");
  r=await helper({terms:["exact witness"],status:"candidate"},client);
  check(r.page.total===2,"Conjunctive filter");
  r=await helper({line:9,revision:rev,limit:12},client);
  let rebuilt=r.text;
  while(r.page.nextOffset!==null){r=await helper({line:9,revision:rev,offset:r.page.nextOffset,limit:12},client);rebuilt+=r.text;}
  check(rebuilt===row5,"Unicode exact row pagination");
  await rejects(helper({line:5},client),/discovery revision or expectedBlob/);
  await rejects(helper({slug:"alpha",offset:1},client),/previous revision or expectedBlob/);
  await rejects(helper({line:5,expectedBlob:"d".repeat(40)},client),/blob changed/);
  await rejects(helper({line:8,revision:rev},client),/not a parsed matching/);
  await rejects(helper({terms:["x"],limit:26},client),/limit/);
  await rejects(helper({},client),/Supply a slug/);
  let attempts=0,heads=0;
  const pruning={mcp__GitHub__fetch:async()=>({result:{content:JSON.stringify({object:{sha:++heads===1?rev:rev2}})}}),
    mcp__GitHub__fetch_file:async({ref})=>{attempts++;if(ref===rev)throw Error("NOT_FOUND: No commit found");return {result:{content:portfolio,sha:blob,encoding:"utf-8"}};}};
  r=await helper({slug:"alpha",expectedBlob:blob},pruning);
  check(r.revision===rev2&&attempts===2&&heads===2,"Refresh after vanished default snapshot");
  await rejects(helper({slug:"alpha",revision:rev},pruning),/NOT_FOUND/);
  check(heads===2,"Never silently move explicit revision");
  return "portfolio search regression checks passed";
}

testPortfolioRows(portfolioRows).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
