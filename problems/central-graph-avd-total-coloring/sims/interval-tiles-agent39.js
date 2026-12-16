// Standalone exact checker and construction, no dependencies.
const certificates = {
  "8,2": [
    "02461357",
    "2435",
    "01.12.23134243554665.76."
  ],
  "8,3": [
    "02461357",
    "241735",
    "01.14223142353446565.746"
  ],
  "8,4": [
    "02461357",
    "06241735",
    "130412321243354546635467"
  ],
  "12,2": [
    "02486A15379B",
    "8A13",
    "01.23112.23546.35.68.57.8969A.89AAB."
  ],
  "12,3": [
    "02468A13579B",
    "153B79",
    "01.23112.37245.63556.78689.A899A.B7A"
  ],
  "12,4": [
    "02468A13579B",
    "68153B79",
    "01.23112.37245.536765687798A899A.B7A"
  ],
  "12,5": [
    "02468A13579B",
    "2468153B79",
    "01.321132273534356765687798A899A.B7A"
  ],
  "12,6": [
    "02468A13579B",
    "08246A153B79",
    "14031223172353435668586794889AA897AB"
  ],
  "11,2": [
    "04268A3759",
    "2479",
    "02.1B.23435.43257.64.78589.7899A."
  ],
  "11,3": [
    "02468A3579",
    "063957",
    "0311B.21.36445.64553667898.869A9."
  ],
  "11,4": [
    "02468A3579",
    "24683957",
    "01.1B.231643435564756867978689A9."
  ],
  "11,5": [
    "02468A3957",
    "08246A3579",
    "0411B.31246353446585668794868989A"
  ],
  "15,3": [
    "375B1D0426AE8C",
    "5702CE",
    "21017.21435.42.56864.567A8.9F.CA.8B.DCA7D.DCE"
  ],
  "15,4": [
    "02468ACE3579BD",
    "243B579D",
    "01.1F.32147334556465.76898.8B9A9.B7CDC.CBDED."
  ],
  "15,5": [
    "02468ACE3579BD",
    "24AC3B579D",
    "01.1F.23134743556465.76889.B899BAC7BDBCBCDED."
  ],
  "15,6": [
    "02468ACE3579BD",
    "248EAC3B597D",
    "01.1F.23174343557465.A878B9978B9A7CBBDCCADDBE"
  ],
  "15,7": [
    "02468ACE3579BD",
    "042A6E8C3B579D",
    "0211F.612743425564A568679A8B8969A7BCCADDCBADE"
  ],
  "17,3": [
    "0428175D39BFCG6E",
    "249DEG",
    "02.14.23536.23459.6A.47.85.9B6AH.BD.EC.9BDFEADF.FEG"
  ],
  "19,3": [
    "0428176EAC39DHBFGI",
    "246AFH",
    "02.14.23536.2345J.A8647.85.69.A8BBD.CB.DF.EA.FGDGH.FGHHI."
  ]
};
function assert(b,msg){if(!b)throw Error(msg);}
function decode(s,k){assert(s.length%k===0,"length");let a=Array.from(s,c=>c==="."?null:parseInt(c,36));let t=[];for(let i=0;i<a.length;i+=k)t.push(a.slice(i,i+k));return t;}
function mate(N,E){let m=Array(N).fill(-1);for(let [u,v] of E){assert(u>=0&&v>=0&&u<N&&v<N&&u!==v&&m[u]===-1&&m[v]===-1,"matching");m[u]=v;m[v]=u;}return m;}
function local(N,h){
 if(N===1){assert(h===0,"singleton");return {P:[],G:[],R:[[0,1,null]]};}
 const c=certificates[N+","+h];assert(c,"missing tile "+N+","+h);
 const P=decode(c[0],2),G=decode(c[1],2),R=decode(c[2],3),pm=mate(N,P),gm=mate(N,G);
 assert(P.length===Math.floor(N/2)&&G.length===h&&R.length===N,"counts");
 for(const [u,v] of P.concat(G))assert((u+v)%2===0,"midpoint");
 const seenV=new Map(),seenM=new Map(),seenS=new Set();
 for(let u=0;u<N;u++){
  assert(pm[u]!==gm[u]||gm[u]===-1,"P and G overlap");
  if(pm[u]===-1)assert(gm[u]===-1,"unmatched P vertex");
  const [v,m,s]=R[u],expected=[u,pm[u]===-1?N:(u+pm[u])/2];
  if(gm[u]!==-1)expected.push((u+gm[u])/2);
  assert(v!==null&&m!==null&&(s===null)===(gm[u]===-1),"slots present");
  assert(JSON.stringify(R[u].filter(x=>x!==null).sort((a,b)=>a-b))===JSON.stringify(expected.sort((a,b)=>a-b)),"role slots "+N+","+h+","+u);
  for(const [x,seen] of [[v,seenV],[m,seenM]]){assert(!seen.has(x)||seen.get(x)===gm[u],"role conflict");seen.set(x,u);}
  if(s!==null){assert(!seenS.has(s),"incidence conflict");seenS.add(s);}
 }
 return {P,G,R};
}
function split(total,ranges){assert(ranges.reduce((s,[a])=>s+a,0)<=total&&total<=ranges.reduce((s,[,b])=>s+b,0),"range");let out=[];for(let i=0;i<ranges.length;i++){const [a,b]=ranges[i],x=Math.min(b,total-ranges.slice(i+1).reduce((s,[c])=>s+c,0));assert(x>=a,"split");out.push(x);total-=x;}assert(total===0,"remainder");return out;}
function baseParts(r,p){
 if(r===4||r===6)return [[1,0],[2*r,p]];
 if(r===5||r===7||((r===8||r===9)&&p===3))return [[2*r+1,p]];
 if(r===8){const [x,y]=split(p,[[2,4],[2,4]]);return [[1,0],[8,x],[8,y]];}
 if(r===9){const [x,y]=split(p,[[2,5],[2,4]]);return [[11,x],[8,y]];}
 throw Error("base");
}
function parts(r,p){const r0=4+(r-4)%6,q=(r-r0)/6,[p0,...ps]=split(p,[[Math.ceil(r0/3),r0],...Array.from({length:q},()=>[2,6])]);return [...baseParts(r0,p0),...ps.map(x=>[12,x])];}
function construct(r,p){
 const n=2*r+1;let offset=0,P=[],G=[],R=[];
 for(const [N,h] of parts(r,p)){
  const a=local(N,h),col=x=>x===null?null:x===N?n:2*(x+offset)%n;
  P.push(...a.P.map(e=>e.map(x=>x+offset)));G.push(...a.G.map(e=>e.map(x=>x+offset)));R.push(...a.R.map(t=>t.map(col)));offset+=N;
 }
 assert(offset===n&&G.length===p,"global counts");return {n,P,G,R};
}
function checkGlobal({n,P,G,R}){
 const pm=mate(n,P),gm=mate(n,G),seenS=new Set();
 for(let u=0;u<n;u++){
  const [v,m,s]=R[u],row=[v,m];
  for(let w=0;w<n;w++)if(w!==u){if(gm[u]===w){assert(s!==null&&!seenS.has(s),"global incidence");seenS.add(s);row.push(s);}else{row.push(pm[u]===w?n:(u+w)%n);assert(v!==R[w][0]&&m!==R[w][1],"global roles");}}
  assert(row.length===n+1&&new Set(row).size===n+1&&row.every(x=>Number.isInteger(x)&&x>=0&&x<=n),"global row");
 }
}
function replay(maxr=50){let count=0;for(const k of Object.keys(certificates))local(...k.split(",").map(Number));for(let r=4;r<=maxr;r++)for(let p=Math.ceil(r/3);p<=r;p++){checkGlobal(construct(r,p));count++;}return count;}
console.log("Passed "+replay(50)+" full augmented-row checks and all "+Object.keys(certificates).length+" local certificates.");
