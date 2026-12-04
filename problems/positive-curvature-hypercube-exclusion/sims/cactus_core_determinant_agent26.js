// Agent 26: exact finite-field diagnostic for mixed cactus blocks.
// Seeded random models; only positive instances have explicit exact witnesses.
// GF(3^8): x^8+x^2+2; GF(2^12): x^12+x^3+1 (both irreducible).
// Run: node cactus_core_determinant_agent26.js
function diagnostic() {
  let state=0x26ca7c05;
  function rand(n){state=(Math.imul(1664525,state)+1013904223)>>>0;return state%n;}
  function field(p,d,modulus) {
    const q=p**d, mod=x=>((x%p)+p)%p;
    const digits=Array.from({length:q},(_,v)=>Array.from({length:d},(_,i)=>Math.floor(v/p**i)%p));
    const encode=a=>a.reduceRight((s,c)=>s*p+mod(c),0);
    const add=(a,b)=>d===1?mod(a+b):encode(digits[a].map((x,i)=>x+digits[b][i]));
    const neg=a=>d===1?mod(-a):encode(digits[a].map(x=>-x));
    const mul=(a,b)=>{
      if(d===1)return mod(a*b);
      const c=Array(2*d-1).fill(0);
      for(let i=0;i<d;i++)for(let j=0;j<d;j++)c[i+j]+=digits[a][i]*digits[b][j];
      for(let i=2*d-2;i>=d;i--){const t=mod(c[i]);for(let j=0;j<d;j++)c[i-d+j]-=t*modulus[j];}
      return encode(c.slice(0,d));
    };
    function pow(a,n){let r=1;while(n){if(n%2)r=mul(r,a);a=mul(a,a);n=Math.floor(n/2);}return r;}
    const inv=a=>{if(!a)throw Error("zero inverse");const b=pow(a,q-2);if(mul(a,b)!==1)throw Error("invalid field");return b;};
    const sub=(a,b)=>add(a,neg(b)), plus=(u,v)=>[add(u[0],v[0]),add(u[1],v[1])],scale=(a,u)=>[mul(a,u[0]),mul(a,u[1])];
    const det=(u,v)=>sub(mul(u[0],v[1]),mul(u[1],v[0]));
    const dir=u=>u[1]?mul(u[0],inv(u[1])):u[0]?q:-1;
    const frame=u=>u[0]?[0,inv(u[0])]:[neg(inv(u[1])),0];
    const affine=(u,t)=>plus(scale(t,u),frame(u));
    return {p,q,add,sub,neg,mul,inv,plus,scale,det,dir,frame,affine};
  }
  function model(p) {
    const adj=[new Set()],blocks=[],triangles=[],chains=[],longs=[];
    function edge(a,b){adj[a].add(b);adj[b].add(a);}
    function vertex(){adj.push(new Set());return adj.length-1;}
    const num=5+rand(5), choices=p===2?[2,3,5,6,7]:[2,3,4,5,6,7];
    for(let i=0;i<num;i++){
      const len=i<3?choices[(i+1)%choices.length]:choices[rand(choices.length)];
      const root=rand(adj.length),vs=[root];
      for(let j=1;j<len;j++)vs.push(vertex());
      for(let j=1;j<len;j++)edge(vs[j-1],vs[j]);
      if(len>2)edge(vs[len-1],root);
      if(len===3)triangles.push(vs);
      blocks.push(vs);
    }
    const n=adj.length,key=(a,b)=>Math.min(a,b)*n+Math.max(a,b),counts=new Map(),common=(a,b)=>[...adj[a]].filter(x=>adj[b].has(x));
    const cap=p===2?1:2;
    for(let i=0;i<n*3;i++){
      const a=rand(n),b=rand(n);if(a===b)continue;
      const k=key(a,b),c=counts.get(k)||0;
      if(c+common(a,b).length>=cap)continue;
      chains.push([a,b]);counts.set(k,c+1);
    }
    // Length-three chains are C4-compatible precisely when endpoints aren't adjacent.
    if(p===2)for(let i=0;i<5;i++){const a=rand(n),b=rand(n);if(a!==b&&!adj[a].has(b))longs.push([a,b]);}
    function local(T,h){const i=T.indexOf(h);return [T[(i+1)%3],T[(i+2)%3]];}
    const eq=[];
    if(p!==2)for(let i=0;i<triangles.length;i++)for(let j=i+1;j<triangles.length;j++){
      const h=triangles[i].find(v=>triangles[j].includes(v));if(h===undefined)continue;
      const [a,b]=local(triangles[i],h),[c,d]=local(triangles[j],h);
      if(counts.has(key(a,c))&&counts.has(key(b,d)))eq.push([i,j,1]);
      if(counts.has(key(a,d))&&counts.has(key(b,c)))eq.push([i,j,-1]);
    }
    const bad3=p===3&&triangles.some(T=>T.reduce((s,a,i)=>s+(counts.get(key(a,T[(i+1)%3]))||0),0)>1);
    let signs=null;
    for(let bits=0;bits<2**triangles.length;bits++){
      const s=triangles.map((_,i)=>bits>>i&1?-1:1);
      if(eq.every(([i,j,k])=>s[i]===k*s[j])){signs=s;break;}
    }
    if(!signs||bad3)return {negative:true,n,eq:eq.length,bad3};
    return {negative:false,n,adj,blocks,triangles,chains,longs,signs,common,eq:eq.length};
  }
  function witness(M,F){
    const {p,q,add,neg,mul,inv,plus,scale,det,dir,frame,affine}=F;
    const N=neg(1),{n,adj,blocks,triangles,chains,longs,signs,common}=M;
    const all=[[1,0]],used=new Set([q]),edges=[];
    function put(v){const d=dir(v);if(d<0||used.has(d))return false;used.add(d);all.push(v);return true;}
    let tri=0;
    for(const B of blocks){
      const r=all[B[0]],v=frame(r),t=rand(q),T=(x,y)=>plus(scale(x,r),scale(y,v));
      const len=B.length;
      let local=[];
      if(len===2)local=[T(t,1)];
      else if(len===3)local=[T(t,1),T(add(t,signs[tri++]===1?1:N),1)];
      else if(len===4){const h=1+rand(q-1),k=mul(2,inv(h));local=[T(t,1),T(add(mul(k,t),1),k),T(add(t,h),1)];}
      else {
        let u=r;
        for(let i=1;i<len-1;i++){u=affine(u,rand(q));local.push(u);}
        const D=det(u,r);if(!D)return false;
        local.push(scale(inv(D),plus(u,r)));
      }
      for(const u of local)if(!put(u))return false;
      for(let i=1;i<len;i++)edges.push([B[i-1],B[i]]);
      if(len>2)edges.push([B[len-1],B[0]]);
    }
    const usedSign=new Map();
    for(const [a0,b0] of chains){
      const a=Math.min(a0,b0),b=Math.max(a0,b0),key=a*n+b,cn=common(a,b);
      let e=usedSign.has(key)?N:1;
      if(cn.length&&det(all[cn[0]],plus(all[a],all[b]))===0)e=N;
      usedSign.set(key,e);
      const u=scale(inv(det(all[a],all[b])),plus(all[a],scale(e,all[b])));
      const w=all.length;if(!put(u))return false;edges.push([a,w],[b,w]);
    }
    for(const [a,b] of longs){
      if(det(all[a],all[b])===1)return false;
      let ok=false;
      for(let i=0;i<30;i++){
        const u=affine(all[a],rand(q)),D=det(u,all[b]);if(!D)continue;
        const v=scale(inv(D),plus(u,all[b])),du=dir(u),dv=dir(v);
        if(du===dv||du<0||dv<0||used.has(du)||used.has(dv))continue;
        const w=all.length;if(!put(u)||!put(v))throw Error("inconsistent direction");
        edges.push([a,w],[w,w+1],[w+1,b]);ok=true;break;
      }
      if(!ok)return false;
    }
    // Fill each seed to degree >=3 with pendant edges, ensuring the exact tested core.
    const deg=Array(all.length).fill(0);for(const [a,b] of edges){deg[a]++;deg[b]++;}
    for(let a=0;a<n;a++)while(deg[a]<3){
      let ok=false;for(let i=0;i<30;i++){const u=affine(all[a],rand(q)),w=all.length;if(put(u)){edges.push([a,w]);deg[a]++;ok=true;break;}}
      if(!ok)return false;
    }
    for(const [a,b] of edges){const D=det(all[a],all[b]);if(D!==1&&D!==N)throw Error("wrong edge determinant");}
    if(used.size!==all.length)throw Error("direction collision");
    return {vertices:all.length,edges:edges.length};
  }
  const results=[];
  for(const F of [field(10007,1,[]),field(3,8,[2,0,1,0,0,0,0,0]),field(2,12,[1,0,0,1,0,0,0,0,0,0,0,0])]){
    let pos=0,neg=0,tries=0,vertices=0,edges=0,max=0;
    for(let i=0;i<200;i++){
      const M=model(F.p);if(M.negative){neg++;continue;}
      let w=null;for(let k=0;k<200&&!w;k++){tries++;w=witness(M,F);}
      if(!w)throw Error("positive model no witness "+JSON.stringify({p:F.p,n:M.n,blocks:M.blocks,chains:M.chains,signs:M.signs}));
      pos++;vertices+=w.vertices;edges+=w.edges;max=Math.max(max,w.vertices);
    }
    results.push({q:F.q,positiveWitnesses:pos,classifiedNegative:neg,tries,vertices,edges,max});
  }
  return results;
}
console.log(JSON.stringify(diagnostic(), null, 2));
