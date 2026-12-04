// Agent20: finite regression for canonical laminar conditioning (node; no dependencies)
function run() {
 const assert=(p,m)=>{if(!p)throw Error(m)};
 const bits=n=>Array.from({length:n},(_,i)=>i), sub=(a,b)=>(a&b)===a;
 const pop=x=>{let n=0;while(x){x&=x-1n;n++}return n};
 let seed=126204;const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
 const compatible=(s,t,V)=>!(s&t)||!(s&(V^t))||!((V^s)&t)||!((V^s)&(V^t));
 let families=0,orientations=0,threeNeeded=0;
 function checkFamily(n,cs){
   const V=(1n<<BigInt(n))-1n;
   const pts=bits(n).map(i=>1n<<BigInt(i));
   const candidates=[];
   for(let i=0;i<n;i++)for(let j=i;j<n;j++)for(let k=j;k<n;k++)candidates.push([pts[i],pts[j],pts[k]]);
   for(let f=0;f<1<<cs.length;f++){
     const ps=cs.map((s,i)=>f>>i&1?V^s:s);
     if(!ps.every((s,i)=>ps.slice(0,i).every(t=>s&t)))continue;
     const common=ps.reduce((a,b)=>a&b,V);if(!common)threeNeeded++;
     assert(candidates.some(p=>ps.every(s=>p.filter(x=>x&s).length>=2)),"marker lemma");
     orientations++;
   }families++;
 }
 for(let f=0;f<128;f++){
   const cs=bits(7).filter(i=>f>>i&1).map(i=>BigInt(i+1));
   if(cs.every((s,i)=>cs.slice(0,i).every(t=>compatible(s,t,15n))))checkFamily(4,cs);
 }
 for(let t=0;t<400;t++){
   const n=5+rand(3),V=(1n<<BigInt(n))-1n,cs=[];
   for(let z=0;z<80;z++){
     const s=BigInt(1+rand((1<<(n-1))-1));
     if(!cs.includes(s)&&cs.every(x=>compatible(x,s,V)))cs.push(s);
   }checkFamily(n,cs)
 }
 function minD(a){const d=[...new Set(a)];return d.filter(s=>!d.some(t=>t!==s&&sub(t,s)))}
 function helly(d){
   for(let i=0;i<d.length;i++)for(let j=i+1;j<d.length;j++)for(let k=j+1;k<d.length;k++){
     const x=(d[i]&d[j])|(d[i]&d[k])|(d[j]&d[k]);if(!d.some(s=>sub(s,x)))return false;
   }return true
 }
 // K4 module witness: exact connectivity of 4 stars with pair links.
 const modN=16,modAdj=bits(16).map(()=>[]);
 const ed=(a,b)=>{modAdj[a].push(b);modAdj[b].push(a)};
 for(let a=0;a<4;a++)for(let p=1;p<4;p++)ed(4*a,4*a+p);
 const p=[1,1,1,1];
 for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)ed(4*a+p[a]++,4*b+p[b]++);
 let moduleChecks=0;
 function rec(start,H,b){
   let todo=65535^H,ok=false;
   while(todo){
     let root=31-Math.clz32(todo&-todo),Q=[root],S=0;todo^=1<<root;
     while(Q.length){
       const x=Q.pop();S|=1<<(x>>2);
       for(const y of modAdj[x])if(todo>>y&1){todo^=1<<y;Q.push(y)}
     }
     if((S&1)&&(S&14)||(S&14)===14)ok=true;
   }
   assert(ok,"module witness");moduleChecks++;
   if(b)for(let v=start;v<modN;v++)rec(v+1,H|(1<<v),b-1)
 }rec(0,0,4);
 function chain(m){
   const n=4*m,V=(1n<<BigInt(n))-1n,P=bits(n).map(i=>1n<<BigInt(i));
   const cs=[0n,V],forced=[];
   for(let i=0;i<m;i++){
     for(let q=1;q<8;q++){
       const S=bits(3).reduce((s,j)=>s|((q>>j&1)?P[4*i+j+1]:0n),0n);
       if(pop(S)===1)forced.push(S);cs.push(S,V^S)
     }
     if(i+1<m){let S=(1n<<BigInt(4*(i+1)))-1n;cs.push(S,V^S)}
   }
   assert(new Set(cs).size===cs.length,"duplicate cuts");
   if(m<=4){
     const oracle=[];
     for(let s=0n;s<=V;s++){
       let c=0;
       for(let i=0;i<m;i++){
         const q=pop(s&(15n<<BigInt(4*i)));c+=q*(4-q);
         if(i+1<m&&!!(s&P[4*i])!==!!(s&P[4*(i+1)]))c+=4;
       }
       if(c<5)oracle.push(s);
     }
     assert(oracle.length===cs.length&&oracle.every(s=>cs.includes(s)),"cheap catalogue")
   }
   const forced0=new Set([0n,...forced]);
   const U=cs.filter(s=>!forced0.has(s)&&!forced0.has(V^s));
   const sig=S=>U.reduce((z,t,j)=>z|(sub(S,t)?1n<<BigInt(j):0n),0n);
   const seen=new Set();
   for(let i=0;i<m;i++){
     const local=[];
     for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)local.push([a,b,sig(P[4*i+a]|P[4*i+b])]);
     let d=local.map(x=>x[2]);
     if(i)d.push(sig((1n<<BigInt(4*i))-1n));
     if(i+1<m)d.push(sig(V^((1n<<BigInt(4*(i+1)))-1n)));
     d=minD(d);
     const W=local.filter(x=>x[0]===0).map(x=>x[2]);
     assert(W.every(s=>d.includes(s))&&!helly(d),"planted Helly obstruction");
     const M=(W[0]&W[1])|(W[0]&W[2])|(W[1]&W[2]);
     assert(!d.some(s=>sub(s,M)),"triple witness");
     for(const s of W){assert(!seen.has(s),"distinct witness types");seen.add(s)}
   }
   const L=cs.filter(s=>cs.every(t=>compatible(s,t,V))),idx=new Map(cs.map((s,i)=>[s,i]));
   const b=i=>1n<<BigInt(i);
   const negByPos=L.map(s=>cs.reduce((z,t,j)=>z|(!(s&t)?b(j):0n),0n)|b(idx.get(V^s)));
   let orig=0n;for(const s of forced0)orig|=b(idx.get(s));
   let branches=0,consistent=0,maxRemaining=0;
   for(let a=0;a<n;a++)for(let c=a;c<n;c++)for(let d=c;d<n;d++){
     let F=orig;branches++;
     for(let j=0;j<L.length;j++){
       const s=L[j],v=Number(!!(s&P[a]))+Number(!!(s&P[c]))+Number(!!(s&P[d]));
       if(v>=2)F|=negByPos[j];
     }
     let good=true,remain=0;
     for(let j=0;j<cs.length;j+=2){
       const z=(F>>BigInt(j))&3n;
       if(z===3n){good=false;break}
       if(z===0n)remain++;
     }
     if(good){consistent++;maxRemaining=Math.max(maxRemaining,remain);assert(remain<=3,"too many unforced pairs")}
   }
   return {modules:m,vertices:16*m,cheapUnordered:cs.length/2,canonicalLaminar:L.length/2,markerTriples:branches,consistent,maxRemaining,disjointBadTriples:m};
 }
 const chains=[2,3,4,8,16].map(chain);
 return {families,orientations,threeNeeded,moduleChecks,chains};
}
console.log(JSON.stringify(run(),null,2));
