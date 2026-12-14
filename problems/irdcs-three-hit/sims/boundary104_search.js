// Independent exact BigInt weighted-deficit search, Agent104, 2026-12-14.
// Finite search for absence of full 4..9-hit IRDCS using only moduli d>n/9.
// Integer costs are safe integers checked at construction. BigInt stores sets.
// UNKNOWN is never a proof. UNSAT requires exhausting every branch.
// Node CLI: node boundary104_search.js weights.json n [seconds]
function boundaryDeficitSearch(data,n,limitMS=60000) {
  function check(p,message) {if(!p)throw Error(message);}
  check(Number.isSafeInteger(n)&&n>=1&&n<=10000,"unsupported n");
  check(Number.isFinite(limitMS)&&limitMS>0,"invalid time limit");
  const half=data.weights;
  check(half.length===Math.ceil(n/2),"wrong symmetric weight count");
  check(half.every(x=>Number.isSafeInteger(x)&&Math.abs(x)<=1000000000),"unsafe weight");
  const W=Array.from({length:n},(_,i)=>half[Math.min(i,n-1-i)]);
  const rows=[],mods=[],F=[];
  // Enumerate all residues for all moduli. Rejection uses only the literal
  // requested modulus band and full residue-class cardinality.
  for(let d=2;d<n;d++){
    if(9*d<=n)continue;
    const rr=[];let f=0,mi=mods.length;
    for(let a=0;a<d;a++){
      const pts=[];let weight=0,mask=0n;
      for(let x=a;x<n;x+=d){pts.push(x);weight+=W[x];mask|=1n<<BigInt(x);}
      if(pts.length<4||pts.length>9)continue;
      rr.push({d,a,mi,pts,mask,weight});f=Math.max(f,weight);
    }
    if(!rr.length)continue;
    mods.push(d);F.push(f);for(const r of rr)rows.push({...r,cost:f-r.weight});
  }
  const totalF=F.reduce((a,b)=>a+b,0),totalW=W.reduce((a,b)=>a+b,0),slack=totalF-totalW;
  check(Number.isSafeInteger(totalF)&&Number.isSafeInteger(totalW),"unsafe accumulated weight");
  check(slack===data.slack,"declared slack differs from independently reconstructed slack");
  check(rows.every(r=>Number.isSafeInteger(r.cost)&&r.cost>=0),"invalid row cost");
  const bit=rows.map((_,i)=>1n<<BigInt(i)),miBit=mods.map((_,i)=>1n<<BigInt(i));
  const idx=new Map(bit.map((b,i)=>[b,i]));
  const bp=Array(n).fill(0n),bm=Array(mods.length).fill(0n);
  rows.forEach((r,i)=>{for(const x of r.pts)bp[x]|=bit[i];bm[r.mi]|=bit[i];});
  const conflict=rows.map(r=>r.pts.reduce((a,x)=>a|bp[x],bm[r.mi]));
  const indices=b=>{const out=[];while(b){let l=b&-b;b^=l;out.push(idx.get(l));}return out;};
  const pop=b=>{let c=0;while(b){b&=b-1n;c++;}return c;};
  const stats={n,fullRows:rows.length,moduli:mods.length,totalF,totalW,slack,
    initialAllowed:rows.filter(r=>r.cost<=slack).length,mandatory:F.filter(f=>f>slack).length,
    nodes:0,maxdepth:0,budgetPrunes:0,lowerPrunes:0,emptyPointPrunes:0,costlyRemoved:0,forcedOmitted:0};
  const start=Date.now(),deadline=start+limitMS,path=[];
  // Invariant: every possible completion uses only available rows and has
  // remaining selected-row plus omitted-modulus cost exactly budget.
  function dfs(unc,av,closed,budget,depth){
    stats.nodes++;stats.maxdepth=Math.max(stats.maxdepth,depth);
    if((stats.nodes&255)===0&&Date.now()>deadline)return"UNKNOWN";
    if(budget<0){stats.budgetPrunes++;return"UNSAT";}
    let again=true;
    while(again){
      again=false;
      for(const i of indices(av))if(rows[i].cost>budget){av&=~bit[i];stats.costlyRemoved++;}
      for(let m=0;m<mods.length;m++)if(!(closed&miBit[m])&&!(av&bm[m])){
        closed|=miBit[m];budget-=F[m];stats.forcedOmitted++;if(F[m]>0)again=true;
      }
      if(budget<0){stats.budgetPrunes++;return"UNSAT";}
    }
    if(unc===0n){check(budget===0,"completed cover violates deficit identity");return"SAT";}
    let lower=0;
    for(let m=0;m<mods.length;m++)if(!(closed&miBit[m])){
      let best=F[m];for(const i of indices(av&bm[m]))best=Math.min(best,rows[i].cost);
      lower+=best;
    }
    if(lower>budget){stats.lowerPrunes++;return"UNSAT";}
    let bestcount=Infinity,branch=0n;
    for(let x=0;x<n;x++)if(unc&(1n<<BigInt(x))){
      const options=av&bp[x],count=pop(options);
      if(!count){stats.emptyPointPrunes++;return"UNSAT";}
      if(count<bestcount){bestcount=count;branch=options;}
    }
    for(let m=0;m<mods.length;m++)if(!(closed&miBit[m])&&F[m]>budget){
      const options=av&bm[m],count=pop(options);
      check(count>0,"empty mandatory modulus after normalization");
      if(count<bestcount){bestcount=count;branch=options;}
    }
    check(branch!==0n,"uncovered point without branch");
    for(const i of indices(branch)){
      const r=rows[i];path.push(i);
      check(!(closed&miBit[r.mi])&&r.cost<=budget,"invalid selected branch");
      const v=dfs(unc&~r.mask,av&~conflict[i],closed|miBit[r.mi],budget-r.cost,depth+1);
      if(v!=="UNSAT")return v;
      path.pop();
    }
    return"UNSAT";
  }
  const result=dfs((1n<<BigInt(n))-1n,(1n<<BigInt(rows.length))-1n,0n,slack,0);
  let solution=null;
  if(result==="SAT"){
    const cover=Array(n).fill(0),used=new Set();
    let cost=0;
    solution=path.map(i=>{
      const r=rows[i];check(!used.has(r.d),"repeated modulus");used.add(r.d);
      let k=0;
      for(let x=0;x<n;x++)if(x%r.d===r.a){cover[x]++;k++;}
      check(4<=k&&k<=9&&9*r.d>n,"invalid literal row");
      cost+=r.cost;return {d:r.d,a:r.a,k};
    });
    mods.forEach((d,m)=>{if(!used.has(d))cost+=F[m];});
    check(cover.every(c=>c===1)&&cost===slack,"invalid exact witness");
  }
  return {...stats,result,elapsedSeconds:(Date.now()-start)/1000,solution};
}
if(typeof module!=="undefined") {
  module.exports={boundaryDeficitSearch};
  if(require.main===module) {
    const fs=require("fs"),data=JSON.parse(fs.readFileSync(process.argv[2],"utf8"));
    const n=Number(process.argv[3]),seconds=Number(process.argv[4]||"60");
    const result=boundaryDeficitSearch(data[String(n)],n,1000*seconds);
    process.stdout.write(JSON.stringify(result)+"\n");
    if(result.result==="UNKNOWN")process.exitCode=2;
  }
}
