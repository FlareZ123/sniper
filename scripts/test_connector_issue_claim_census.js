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
    8:[comment(15,claim(8,"E"),99)],
    9:[comment(7712373066,"CLAIM \u2014 Agent 1, run_id `A`, remotely verified main lease",20),
       comment(7712373216,"CLAIM \u2014 Agent 2, run_id `B`, backed by verified main lease",20)],
    10:[comment(16,"CLAIM - Agent 1, run_id `A`, proof",20),
        comment(17,"CLAIM \u2013 Agent 2, run_id `B`, proof",19),
        comment(18,"CLAIM \u2014 Agent 1 (agent2), run_id `A`, mismatched identity",18),
        comment(19,"WITHDRAW \u2014 Agent 2",17)],
    11:[comment(20,"Progress only",10),comment(21,"Progress only",9),
        comment(22,"CLAIM \u2014 Agent 1, run_id `A`, second page",8)]
  };
  const leaseData={agent1:{run_id:"A",claimed_at:stamp(30)},agent2:{run_id:"B",claimed_at:stamp(40)},
    agent3:{run_id:"C",claimed_at:stamp(100)},agent4:{run_id:"new",claimed_at:stamp(30)},
    agent6:{run_id:"bad",claimed_at:"bad"},agent7:{run_id:"F",claimed_at:stamp(-1)},agent8:{run_id:"E",claimed_at:stamp(99.9)}};
  let reads=0;
  const fake={
    async mcp__GitHub__fetch({url}) {
      const s=url.split("/repos/FlareZ123/sniper")[1]; let value;
      if (s.startsWith("/issues?")) value=Object.keys(comments).map(n=>({number:Number(n),title:"Task "+n,state:"open",labels:[{name:"director-task"}],comments:Number(n)===9?446:comments[n].length}));
      else if (s.startsWith("/issues/")) {
        assert(s.includes("&since="),"bounded recent query missing");
        const q=new URLSearchParams(s.split("?")[1]), size=Number(q.get("per_page")), page=Number(q.get("page"));
        value=comments[Number(s.split("/")[2])].slice((page-1)*size,page*size);
      }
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
  const dash=await run({issueNumbers:[9,10]},fake,()=>T);
  assert(dash.results[0].active.length===2&&dash.results[0].earliestObserved.identity==="agent1"&&dash.results[0].winnerNeedsManualCheck,"same-second em-dash claims remain contested");
  assert(dash.results[0].historyCommentCount===446&&dash.results[0].commentCount===2&&dash.queue.find(x=>x.number===9).historyCommentCount===446,"history count distinct from recent comments");
  assert(dash.results[0].active[0].commentUrl==="https://github.com/FlareZ123/sniper/issues/9#issuecomment-7712373066","exact comment navigation");
  assert(dash.results[1].active.length===2&&dash.results[1].ambiguous.length===2&&dash.results[1].winnerNeedsManualCheck,"dash/en-dash recognized; mismatched identity and withdrawal conservative");
  const capped=await run({issueNumbers:[11],commentPageSize:2},fake,()=>T);
  assert(capped.results[0].incomplete&&capped.results[0].status==="manual-review"&&capped.results[0].commentPages===1,"full page cap fails conservatively");
  const paged=await run({issueNumbers:[11],commentPageSize:2,maxCommentPages:2},fake,()=>T);
  assert(!paged.results[0].incomplete&&paged.results[0].commentPages===2&&paged.results[0].commentCount===3&&paged.results[0].active.length===1,"second-page live claim found");
  const duplicate={...fake,async mcp__GitHub__fetch(args){return fake.mcp__GitHub__fetch({...args,url:args.url.replace("&page=2&since=","&page=1&since=")})}};
  const dup=await run({issueNumbers:[11],commentPageSize:2,maxCommentPages:2},duplicate,()=>T);
  assert(dup.results[0].incomplete&&dup.results[0].status==="manual-review"&&dup.results[0].readError.includes("duplicate"),"page drift not interpreted as free");
  const failing={...fake,async mcp__GitHub__fetch(args){if(args.url.includes("&page=2&since="))throw Error("transport failure");return fake.mcp__GitHub__fetch(args)}};
  const failed=await run({issueNumbers:[11],commentPageSize:2,maxCommentPages:2},failing,()=>T);
  assert(failed.results[0].incomplete&&failed.results[0].status==="manual-review","failed later page not interpreted as free");
  const truncated={...fake,async mcp__GitHub__fetch(args){const r=await fake.mcp__GitHub__fetch(args);if(args.url.endsWith("?recursive=1")){const v=JSON.parse(r.result.content);v.truncated=true;r.result.content=JSON.stringify(v)}return r}};
  let rejected=false;try{await run({issueNumbers:[1]},truncated,()=>T)}catch(e){rejected=String(e).includes("Incomplete agents tree")}
  assert(rejected,"truncated tree rejected");
  return "PASS: pagination, earliest active, exact expiration, stale IDs, absent/malformed/future leases, ambiguity, edited/tied claims, bounded reads and pages, real dash claim formats, exact comment links, incomplete comment/tree responses";
}
testIssueClaimCensus(issueClaimCensus).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
