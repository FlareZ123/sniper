#!/usr/bin/env node
// Exact finite diagnostic; not an unbounded proof. Node.js, no dependencies.
function runDiagnostic() {
  let state=0x5be4a123;
  function rand(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n;}
  function check(x,msg){if(!x)throw Error(msg);}
  function isPrime(x){if(x<2)return false;for(let i=2;i*i<=x;i++)if(x%i===0)return false;return true;}
  function primeAbove(n,used){let p=Math.max(2,Math.floor(n)+1);while(!isPrime(p)||used.has(p))p++;used.add(p);return p;}
  function mod(a,m){return (a%m+m)%m;}
  function inv(a,m){let x=mod(a,m),y=m,s=1n,t=0n;while(y){const q=x/y;[x,y]=[y,x%y];[s,t]=[t,s-q*t];}check(x===1n,"noncoprime CRT");return mod(s,m);}
  function crtFactory(moduli){const mm=moduli.map(BigInt),N=mm.reduce((a,b)=>a*b,1n),coeff=mm.map(m=>(N/m)*inv(N/m,m));return {N,label:xs=>mod(xs.reduce((a,x,i)=>a+BigInt(x)*coeff[i],0n),N)};}
  function graph(n,edges){const adj=Array.from({length:n},()=>[]);for(let i=0;i<edges.length;i++){const [u,v]=edges[i];adj[u].push(i);adj[v].push(i);}return {n,edges,adj,d:Math.max(1,...adj.map(a=>a.length))};}
  function other(G,e,u){const [a,b]=G.edges[e];return a===u?b:a;}
  function greedy(G){const order=Array.from({length:G.n},(_,i)=>i);for(let i=order.length-1;i>0;i--){const j=rand(i+1);[order[i],order[j]]=[order[j],order[i]];}const c=Array(G.n).fill(0);for(const u of order){const bad=new Set(G.adj[u].map(e=>c[other(G,e,u)]));let a=1;while(bad.has(a))a++;c[u]=a;}return c;}
  function multiplicity(G,c){let t=1;for(let u=0;u<G.n;u++){const n=new Map();for(const e of G.adj[u]){const a=c[other(G,e,u)];n.set(a,(n.get(a)||0)+1);t=Math.max(t,n.get(a));}}return t;}
  function aux(G,ids,side,k,L){const by=Array.from({length:G.n},()=>[]),conf=Array.from({length:G.n},()=>new Set());for(const e of ids){const [u,v]=G.edges[e],a=side(u)?u:v,b=side(u)?v:u;check(side(a)&&!side(b),"bad bipartition");by[a].push(e);by[b].push(e);}
    for(let b=0;b<G.n;b++)if(!side(b)){const ns=by[b].map(e=>other(G,e,b));for(const a of ns)for(const z of ns)if(a!==z)conf[a].add(z);}
    const col=Array(G.n).fill(-1),coord=Array(G.n),tag=new Map();
    for(let a=0;a<G.n;a++)if(side(a)&&by[a].length){const forbidden=new Set([...conf[a]].map(z=>col[z]));let z=0;while(forbidden.has(z))z++;check(z<L**k,"auxiliary palette exhausted");col[a]=z;const vv=[];for(let j=0;j<k;j++){vv.push(z%L+1);z=Math.floor(z/L);}coord[a]=[...vv,vv.reduce((sum,x)=>sum+x*x,0)];for(let j=0;j<by[a].length;j++)tag.set(by[a][j],j+1);}
    const out=new Map();for(const e of ids){const [u,v]=G.edges[e],a=side(u)?u:v;out.set(e,[...coord[a],tag.get(e)]);}return out;}
  function primary(G,c){const d=G.d,M=Math.max(...c),used=new Set(),p0=primeAbove(d,used),p1=primeAbove(2*d*M,used),p2=primeAbove(2*d*M*M,used),mods=[p0,p1*p1,p2*p2];const residues=G.edges.map(([u,v])=>{const a=c[u],b=c[v];check(a!==b,"not proper");return [1,a+b+p1*((a*b)%p1),a*a+b*b+p2*((a*a*b*b)%p2)];});return {used,mods,residues};}
  function general(G,c){const t=multiplicity(G,c),L=t+1,p=primary(G,c),groups=new Map();for(let i=0;i<G.edges.length;i++){const [u,v]=G.edges[i],a=Math.min(c[u],c[v]),b=Math.max(c[u],c[v]),key=a+":"+b;if(!groups.has(key))groups.set(key,{a,ids:[]});groups.get(key).ids.push(i);}
    const q=[primeAbove(t*L,p.used),primeAbove(t*L,p.used),primeAbove(2*t*L*L,p.used),primeAbove(t,p.used)],A=new Map();
    for(const {a,ids} of groups.values())for(const [e,v] of aux(G,ids,u=>c[u]===a,2,L))A.set(e,v);
    const crt=crtFactory([...p.mods,...q]),pri=crtFactory(p.mods);
    return {w:G.edges.map((_,e)=>crt.label([...p.residues[e],...A.get(e)])),pri:{N:pri.N,w:p.residues.map(x=>pri.label(x))},t};}
  function bip(G,nu,c,k){const d=G.d,M=Math.max(...c),used=new Set(),p=[primeAbove(d,used),primeAbove(d*M,used),primeAbove(d*M*M,used)];let s=1;for(let v=nu;v<G.n;v++){const counts=new Map();for(const e of G.adj[v]){const a=c[other(G,e,v)];counts.set(a,(counts.get(a)||0)+1);s=Math.max(s,counts.get(a));}}
    const L=Math.max(1,Math.ceil((1+s*(d-1))**(1/k)));check(L**k>=1+s*(d-1),"rounding");
    const q=[];for(let j=0;j<k;j++)q.push(primeAbove(s*L,used));q.push(primeAbove(s*k*L*L,used),primeAbove(s,used));
    const groups=new Map(),res=[];for(let e=0;e<G.edges.length;e++){const [u,v]=G.edges[e];check(u<nu&&v>=nu,"bad bip graph");const a=c[u];res.push([1,a,a*a]);if(!groups.has(a))groups.set(a,[]);groups.get(a).push(e);}
    const A=new Map();for(const ids of groups.values())for(const [e,v] of aux(G,ids,u=>u>=nu,k,L))A.set(e,v);
    const crt=crtFactory([...p,...q]),pri=crtFactory(p);
    return {w:G.edges.map((_,e)=>crt.label([...res[e],...A.get(e)])),pri:{N:pri.N,w:res.map(x=>pri.label(x))},s};}
  function subset(G,ids,w,pri){const a=[{sum:0n,p:0n,es:[]}];for(const e of ids){const old=a.length;for(let i=0;i<old;i++)a.push({sum:a[i].sum+w[e],p:a[i].p+pri[e],es:[...a[i].es,e]});}return a;}
  const stats={generalGraphs:0,bipartiteLabelings:0,literalIncomingPairChecks:0,primaryCongruenceCollisions:0,bipartitePrimaryCongruenceCollisions:0,primeCodeAverageChecks:0,factorialCutoffChecks:0};
  function verify(G,R,c,nu){check(R.w.every(x=>x>0n),"nonpositive labels");
    for(let e=0;e<G.edges.length;e++){const [u,v]=G.edges[e],A=subset(G,G.adj[u].filter(f=>f!==e),R.w,R.pri.w),B=subset(G,G.adj[v].filter(f=>f!==e),R.w,R.pri.w);
      for(const a of A)for(const b of B)for(let bit=0;bit<2;bit++){stats.literalIncomingPairChecks++;const x=a.sum+(bit===0?R.w[e]:0n),y=b.sum+(bit===1?R.w[e]:0n);check(x!==y,"literal adjacent incoming collision");
        if(mod(a.p-b.p+(bit===0?R.pri.w[e]:-R.pri.w[e]),R.pri.N)===0n){const iu=bit===0?[...a.es,e]:a.es,iv=bit===1?[...b.es,e]:b.es;check(iu.length===iv.length,"count filter failed");if(nu===undefined){stats.primaryCongruenceCollisions++;check(iu.every(f=>c[other(G,f,u)]===c[v])&&iv.every(f=>c[other(G,f,v)]===c[u])&&iu.length<=R.t,"general color filter failed");}else{stats.bipartitePrimaryCongruenceCollisions++;check(iv.every(f=>c[other(G,f,v)]===c[u])&&iv.length<=R.s,"one-sided filter failed");}}}}
  }
  for(let n=2;n<=5;n++){const all=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)all.push([u,v]);for(let m=0;m<2**all.length;m++){const G=graph(n,all.filter((_,i)=>Math.floor(m/2**i)%2));const c=greedy(G);verify(G,general(G,c),c);stats.generalGraphs++;}}
  for(let j=0;j<100;j++){const n=6+rand(4),all=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(rand(100)<40)all.push([u,v]);const G=graph(n,all),c=greedy(G);verify(G,general(G,c),c);stats.generalGraphs++;}
  for(let mask=0;mask<512;mask++){const es=[];for(let u=0;u<3;u++)for(let v=3;v<6;v++)if(Math.floor(mask/2**(3*u+v-3))%2)es.push([u,v]);const G=graph(6,es),c=[1,1+rand(2),1+rand(3)];for(const k of [1,2,4]){verify(G,bip(G,3,c,k),c,3);stats.bipartiteLabelings++;}}
  for(let j=0;j<70;j++){const nu=4+rand(2),nv=4+rand(2),es=[];for(let u=0;u<nu;u++)for(let v=nu;v<nu+nv;v++)if(rand(100)<55)es.push([u,v]);const G=graph(nu+nv,es),c=Array.from({length:nu},()=>1+rand(3));for(const k of [1,2,4,8]){verify(G,bip(G,nu,c,k),c,nu);stats.bipartiteLabelings++;}}
  for(let h=1;h<=5;h++)for(let q=1;q<=6;q++){const B=h*q+1,S=Array.from({length:q},(_,i)=>{const x=i+1;return x+B*x*x;});function walk(depth,sum,same,first){if(depth>0){for(let i=0;i<q;i++){stats.primeCodeAverageChecks++;if(sum===depth*S[i])check(same&&i===first,"weighted parabola average failed");}}if(depth===h)return;for(let i=0;i<q;i++)walk(depth+1,sum+S[i],depth===0||same&&i===first,depth===0?i:first);}walk(0,0,true,-1);}
  for(let D=1;D<=100000;D++){let z=1n,s=0n;do{s++;z*=32n*s;}while(z<16n*BigInt(D));check(z>=16n*BigInt(D),"cutoff");check(s===1n||z/(32n*s)<16n*BigInt(D),"minimal cutoff");stats.factorialCutoffChecks++;}
  return stats;
}
console.log(JSON.stringify(runDiagnostic(),null,2));
