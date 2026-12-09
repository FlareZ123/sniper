const {issueClaimCensus} = require('./connector_issue_claim_census');
async function testIssueClaimCensus(run) {
  const assert = (ok,msg)=>{if(!ok) throw Error(msg)};
  const T=Date.parse("2026-12-01T13:40:00Z");
  const sha=n=>n.toString(16).padStart(40,"0");
  const stamp=minutes=>new Date(T-minutes*60000).toISOString();
  const comment=(id,body,minutes=20,edited=false)=>({id,body,created_at:stamp(minutes),updated_at:stamp(edited?minutes-1:minutes)});
  const claim=(n,id)=>"CLAIM: Agent "+n+" (agent"+n+"), run_id `"+id+"`, proof work.";
  const comments={
    1:[comment(3,claim(2,"B"),19),comment(2,claim(1,"A"),20),comment(1,claim(3,"C"),90),comment(4,"WITHDRAW Agent2 claim 3",18)],
    2:[comment(5,claim(3,"C"),90),comment(6,"Claim: Agent 4, run_id prior, old work",22),comment(7,claim(5,"absent"),23)],
    3:[comment(8,claim(6,"bad"),10),comment(9,"Claiming as Agent 7, run_id XYZ",8)],
    4:[comment(10,claim(1,"A"),20,true)],
    5:Array.from({length:100},(_,i)=>comment(1000+i,"Progress only",5)),
    6:[comment(11,claim(7,"F"),5),comment(12,claim(1,"A"),95)],
    7:[comment(13,claim(1,"A"),20),comment(14,claim(2,"B"),20)],
    8:[comment(15,claim(8,"E"),99)]
  };
  const leaseData={agent1:{run_id:"A",claimed_at:stamp(30)},agent2:{run_id:"B",claimed_at:stamp(40)},
    agent3:{run_id:"C",claimed_at:stamp(100)},agent4:{run_id:"new",claimed_at:stamp(30)},
    agent6:{run_id:"bad",claimed_at:"bad"},agent7:{run_id:"F",claimed_at:stamp(-1)},agent8:{run_id:"E",claimed_at:stamp(99.9)}};
  let reads=0;
  const fake={
    async mcp__GitHub__fetch({url}) {
      const s=url.split("/repos/FlareZ123/sniper")[1]; let value;
      if (s.startsWith("/issues?")) value=Object.keys(comments).map(n=>({number:Number(n),title:"Task "+n,state:"open",labels:[{name:"director-task"}]}));
      else if (s.startsWith("/issues/")) {assert(s.includes("&since="),"bounded recent query missing");value=comments[Number(s.split("/")[2])];}
      else if(s==="/git/ref/heads/main") value={object:{type:"commit",sha:sha(1)}};
      else if(s==="/git/trees/"+sha(1)) value={truncated:false,tree:[{path:"agents",type:"tree",mode:"040000",sha:sha(2)}]};
      else if(s==="/git/trees/"+sha(2)+"?recursive=1") {
        value={sha:sha(2),truncated:false,tree:[]};
        for(let n=1;n<=8;n++){
          const a="agent"+n;
          value.tree.push({path:a,type:"tree",mode:"040000",sha:sha(100+n)});
          if(leaseData[a])value.tree.push({path:a+"/.lease.json",type:"blob",mode:"100644",sha:sha(200+n)});
        }
      } else throw Error("unexpected request "+s);
      return {result:{content:JSON.stringify(value)}};
    },
    async mcp__GitHub__fetch_file({path,ref}) {
      assert(ref===sha(1),"unpinned lease read");
      reads++;
      const a=path.split("/")[1];
      return {result:{content:JSON.stringify(leaseData[a]),sha:sha(200+Number(a.slice(5))),encoding:"utf-8"}};
    }
  };
  const a=await run({},fake,()=>T);
  assert(a.results.length===3&&a.nextOffset===3,"paging");
  assert(a.results[0].status==="live-claim-observed"&&a.results[0].earliestObserved.identity==="agent1"&&a.results[0].active.length===2,"earliest live claim");
  assert(a.results[0].winnerNeedsManualCheck&&a.results[0].ambiguous.length===1,"withdrawal is not a new lifetime rule");
  assert(a.results[1].status==="no-recognized-live-claim"&&a.results[1].inactive.length===3,"absent, expired at exact boundary, superseded");
  assert(a.results[2].status==="manual-review"&&a.results[2].ambiguous.length===2,"unknown and noncanonical");
  assert(reads===5,"deduplicated reads");
  const b=await run({issueNumbers:[4,5,6,7]},fake,()=>T);
  assert(b.results[0].winnerNeedsManualCheck,"edited claim");
  assert(b.results[1].incomplete&&b.results[1].status==="manual-review","capped comments fail conservatively");
  assert(b.results[2].status==="manual-review"&&b.results[2].ambiguous.length===2,"future and chronology");
  assert(b.results[3].winnerNeedsManualCheck,"same-second ordering");
  const d=await run({issueNumbers:[1],maxLeaseReads:1},fake,()=>T);
  assert(d.results[0].active.length===1&&d.results[0].ambiguous.some(x=>x.reason.includes("read limit")),"lease read bound");
  const e=await run({issueNumbers:[8,99]},fake,()=>T);
  assert(e.results[0].status==="live-claim-observed"&&e.results[1].status==="not-in-open-queue","near boundary and missing queue");
  const truncated={...fake,async mcp__GitHub__fetch(args){const r=await fake.mcp__GitHub__fetch(args);if(args.url.endsWith("?recursive=1")){const v=JSON.parse(r.result.content);v.truncated=true;r.result.content=JSON.stringify(v)}return r}};
  let rejected=false;try{await run({issueNumbers:[1]},truncated,()=>T)}catch(e){rejected=String(e).includes("Incomplete agents tree")}
  assert(rejected,"truncated tree rejected");
  return "PASS: pagination, earliest active, exact expiration, stale IDs, absent/malformed/future leases, ambiguity, edited/tied claims, bounded reads, incomplete comment/tree responses";
}
testIssueClaimCensus(issueClaimCensus).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
