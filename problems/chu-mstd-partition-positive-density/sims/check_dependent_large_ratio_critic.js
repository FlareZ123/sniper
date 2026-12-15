// Exact diagnostic for the large fixed ratio counterexample; proof is analytic.
function checkLargeRatio(){
 const assert=(x,msg)=>{if(!x)throw Error(msg)};
 const words=[0x6e004325ecn,0xb2801211dan];
 const base=(type,end,j)=>{
   const a=j<40?Number((words[end]>>BigInt(j))&1n):Number([0,1,2,5].includes(j%8));
   return type===0?a:1-a;
 };
 const sums=(a,b)=>{const s=new Set();for(const x of a)for(const y of b)s.add(x+y);return s};
 const holeLists=[[[0,1,2,3,31],[0,1,3,17,22,30,31,33],[0,1,2,31,32]],[[3,6,7,17],[1,3,6,8],[7,8]]];
 const seq=(type,end,n)=>Array.from({length:n},(_,i)=>i).filter(i=>base(type,end,i));
 let seedChecks=0,dilationChecks=0,pairChecks=0;
 for(let type=0;type<2;type++){
  const l=seq(type,0,100),r=seq(type,1,100),pairs=[[l,l],[r,r],[l,r]];
  for(let j=0;j<3;j++){
   const h=Array.from({length:100},(_,i)=>i).filter(i=>!sums(pairs[j][0],pairs[j][1]).has(i));
   assert(h.join(",")===holeLists[type][j].join(","),"seed holes");seedChecks+=100;
  }
  for(const end of [0,1]){
   const residues=Array.from({length:8},(_,i)=>i).filter(i=>base(type,end,40+i));
   assert(new Set([...sums(residues,residues)].map(x=>x%8)).size===8,"modular coverage");seedChecks+=8;
  }
  for(let M=1;M<=8;M++){
   const dil=a=>a.flatMap(x=>Array.from({length:M},(_,r)=>M*x+r));
   const holes=[];
   for(let j=0;j<3;j++){
    const S=sums(dil(pairs[j][0]),dil(pairs[j][1]));
    const H=Array.from({length:90*M},(_,i)=>i).filter(i=>!S.has(i));
    const b=holeLists[type][j],e=b.filter(x=>x===0||b.includes(x-1)).length;
    assert(H.length===b.length+(M-1)*e,"dilated hole count");holes.push(H);
    dilationChecks+=90*M;
   }
   assert(2*holes[2].length-holes[0].length-holes[1].length===M-4-type,"dilated excess");
   assert(holes[2].every(x=>x<33*M),"cross fringe cutoff");
  }
 }
 // Exhaustively check the deterministic lost-hole bound for toy endpoint words.
 const B=4,L=[0,2],R=[1,3],designated=Array.from({length:2*B-1},(_,x)=>x).filter(x=>!sums(L,R).has(x));
 for(let a=0;a<1<<B;a++)for(let b=0;b<1<<B;b++){
  const X=Array.from({length:B},(_,i)=>i).filter(i=>(a>>i)&1),Y=Array.from({length:B},(_,i)=>i).filter(i=>(b>>i)&1);
  const F=designated.filter(s=>sums(X,Y).has(s)).length;
  assert(F<=X.filter(x=>!L.includes(x)).length*Y.length+Y.filter(y=>!R.includes(y)).length*X.length,"leakage pair bound");
  pairChecks++;
 }
 const K=2n**22n,den=2n**20n*K;
 assert(10304n*256n<=K,"factorial tail");
 assert(51200n*K*16n<den,"contamination margin");
 for(let k=16n;k<=1000n;k+=2n){
  const M=K*k*k,r=k/8n;
  assert(r>=k/16n&&r*8n<=k&&r*8n<=M,"factorial range");
  assert(3n*M>40n,"positive margin");
 }
 return {seedChecks,dilationChecks,pairChecks,evenParameterCases:493,ratio:(den-1n).toString(),status:"PASS"};
}
console.log(JSON.stringify(checkLargeRatio()));
