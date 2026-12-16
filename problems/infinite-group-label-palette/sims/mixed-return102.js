// Agent 102: reproducible mixed-return and direct-free decorated-center certificates.
function mixedReturnCertificate() {
 const C=[0,1,2],f=b=>(b+1)%3,g=b=>(b+2)%3, cnt=(w,c)=>w.filter(x=>x===c).length,unit=(a,b)=>Math.abs(a-b)===1;
 const pairs=C.flatMap(a=>C.filter(z=>a!==z).map(z=>[a,z]));
 const prod=ls=>ls.reduce((p,l)=>p.flatMap(x=>l.map(y=>[...x,y])),[[]]);
 const assert=(q,m="assertion")=>{if(!q)throw Error(m)};
 const safe=(b,hi,B,w)=>unit(1,cnt(w,f(b)))||(!hi&&unit(B,cnt(w,g(b))));
 const fill=(b,c,hi,hj,B,D,a,z,kind)=>a===z?undefined:C.find(m=>kind==="D"?safe(b,hi,B,[a,z,m])&&safe(c,hj,D,[a,z,m]):safe(b,hi,B,[a,m])&&safe(c,hj,D,[z,m]));
 const ret=t=>t===2||t===3,dir=t=>t===1||t===3,hi=t=>t===4;
 const roots=new Map();
 for(const ts of prod([Array.from({length:5},(_,i)=>i),Array.from({length:5},(_,i)=>i),Array.from({length:5},(_,i)=>i)])){
   let found;
   search:for(const ds of prod(ts.map(t=>dir(t)?C:[3])))
   for(const pp of prod([pairs,pairs,pairs]))
   for(const rr of prod(ts.map(t=>ret(t)?[[0,1],[0,2],[1,2]]:[[]]))){
     const ws=C.map(b=>[ds[b],ds[g(b)]].filter(x=>x!==3).concat(pp[b][0],pp[g(b)][1],rr[b]));
     const Bs=C.map(b=>cnt(ws[b],g(b)));
     if(!C.every(b=>cnt(ws[b],f(b))===1&&(hi(ts[b])||[0,2].includes(Bs[b]))))continue;
     if(!C.every(b=>["L3","D"].every(k=>fill(b,f(b),hi(ts[b]),hi(ts[f(b)]),Bs[b],Bs[f(b)],...pp[b],k)!==undefined)))continue;
     found={ds,pp,rr,Bs};break search;
   }
   assert(found,`root ${ts}`); roots.set(ts.join(""),found);
 }
 let checks=0;
 for(const [b,h,k,B,D] of prod([C,[false,true],[false,true],[0,2],[0,2]])){
   for(const [a,z] of [[b,f(b)],[b,g(b)]]){
    assert(["L3","D"].every(t=>fill(b,f(b),h,k,B,D,a,z,t)!==undefined));checks++;
   }
   assert(fill(b,f(b),false,k,2,D,g(b),f(b),"L3")!==undefined);
   if(!k)assert(fill(b,f(b),false,k,2,D,g(b),f(b),"D")!==undefined);
   checks++;
 }
 const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
 const prim=(p,q)=>p.reduce((d,x,i)=>gcd(d,x-q[i]),0)===1;
 const counts=w=>C.map(c=>cnt(w,c));
 const leafCmp=(p,c)=>prim(p,C.map(i=>+(i===c)));
 function directFreeD(mu,mv,su,sv,l){
   assert(!su||!sv);assert(mu!==mv||!su&&!sv);
   let a,z,ls;
   if(mu===mv){const [x,y]=C.filter(c=>c!==mu);a=x;z=y;ls=Array(l).fill(x)}
   else{
     const x=su?mu:sv?mv:mu,t=C.find(c=>c!==mu&&c!==mv);
     if(su){a=x;z=t}else{a=t;z=x}
     ls=l===3?[x,...Array(2).fill(x===mu?mv:mu)]:[x,...Array(l-1).fill(t)];
   }
   assert((a===mu)===su&&(z===mv)===sv);
   const p=counts([a,z,...ls]);assert(unit(p[mu],1)&&unit(p[mv],1));
   assert(ls.every(c=>leafCmp(p,c)));
   return {a,z,ls};
 }
 let dchecks=0;
 for(const [mu,mv,su,sv,l] of prod([C,C,[false,true],[false,true],[1,2,3,...Array.from({length:31},(_,i)=>2*i+4)]])){
   if(su&&sv||mu===mv&&(su||sv))continue;
   directFreeD(mu,mv,su,sv,l);dchecks++;
 }
 const rng=(seed)=>{let x=seed|0;return n=>{x^=x<<13;x^=x>>>17;x^=x<<5;return (x>>>0)%n}};
 const choose=(r,a)=>a[r(a.length)];
 function test(seed){
   const rnd=rng(seed),n=3+rnd(26),b=[0,1,2],X=[],R=[],E=[],P=[];
   const key=(u,v)=>u<v?`${u}:${v}`:`${v}:${u}`;
   const em=new Map();
   const add=(u,v)=>{
      const e={u,v,d:false,col:-1,pieces:[]};E.push(e);em.set(key(u,v),e);return e;
   };
   add(0,1);add(1,2);add(2,0);
   for(let v=3;v<n;v++){const e=choose(rnd,E);b.push(C.find(c=>c!==b[e.u]&&c!==b[e.v]));P[v]=[e.u,e.v];add(e.u,v);add(e.v,v)}
   for(let v=0;v<n;v++){X[v]=rnd(2)===1;R[v]=X[v]?2+rnd(14):rnd(2)}
   for(const e of E){const tail=f(b[e.u])===b[e.v]?e.u:e.v;e.d=!X[tail]&&rnd(2)===1;
     for(let i=0,k=1+rnd(4);i<k;i++)e.pieces.push({a:b[e.u],z:b[e.v],kind:rnd(2)?"L3":"D"});
   }
   const get=(u,v)=>em.get(key(u,v));
   const put=(e,p,v,c)=>{if(v===e.u)p.a=c;else p.z=c};
   const rootTypes=C.map(v=>X[v]?4:2*R[v]+Number(get(v,f(v)).d));
   const W=roots.get(rootTypes.join(""));assert(W);
   const B=W.Bs.slice(),retPairs=C.map(v=>X[v]?Array.from({length:R[v]},()=>[v,g(v)]):W.rr[v].length?[W.rr[v]]:[]);
   for(const v of C){
     const e=get(v,f(v)),p=e.pieces[0];e.col=W.ds[v];put(e,p,v,W.pp[v][0]);put(e,p,f(v),W.pp[v][1]);
   }
   for(let v=3;v<n;v++){
     const x=P[v].find(u=>b[u]===f(b[v])),y=P[v].find(u=>b[u]===g(b[v]));
     const ef=get(v,x),eg=get(v,y),hf=Number(ef.d),hg=Number(eg.d);
     if(ef.d)ef.col=b[x];if(eg.d)eg.col=b[y];
     if(!hf)put(eg,eg.pieces[0],v,b[x]);
     const sw=!X[v]&&((hg+R[v])%2===1);
     if(sw){if(X[x]&&!ef.pieces.some(p=>p.kind==="L3"))ef.pieces[0].kind="L3";
       const p=X[x]?ef.pieces.find(p=>p.kind==="L3"):ef.pieces[0];put(ef,p,v,b[y]);
     }
     B[v]=hg+R[v]+Number(sw);retPairs[v]=Array.from({length:R[v]},()=>[b[v],g(b[v])]);
   }
   const edges=[],profiles=Array.from({length:n},()=>[0,0,0]);
   const newV=()=>{profiles.push([0,0,0]);return profiles.length-1};
   function edge(u,v,c){assert(u!==v&&C.includes(c));edges.push([u,v]);profiles[u][c]++;profiles[v][c]++}
   function path(u,v,w){let x=u;w.forEach((c,i)=>{const y=i===w.length-1?v:newV();edge(x,y,c);x=y})}
   for(const e of E){
     if(e.d)edge(e.u,e.v,e.col);
     for(const p of e.pieces){
       const m=fill(b[e.u],b[e.v],X[e.u],X[e.v],B[e.u],B[e.v],p.a,p.z,p.kind);
       assert(m!==undefined,`piece ${seed} ${JSON.stringify(e)} ${B[e.u]},${B[e.v]}`);
       if(p.kind==="L3")path(e.u,e.v,[p.a,m,p.z]);
       else{const x=newV();edge(e.u,x,p.a);edge(e.v,x,p.z);edge(x,newV(),m)}
     }
   }
   for(let v=0;v<n;v++){
     for(const [a,z] of retPairs[v]){const m=fill(b[v],b[v],X[v],X[v],B[v],B[v],a,z,"L3");assert(m!==undefined);path(v,v,[a,m,z])}
     for(let j=0,k=rnd(5);j<k;j++)edge(v,newV(),b[v]);
     // Long paths and returns with bulk endpoint colors, length >=4.
     for(let j=0,k=rnd(4);j<k;j++){
       const u=rnd(n),L=4+rnd(7),a=b[v],z=b[u];
       const word=Array(L).fill(-1);word[0]=a;word[L-1]=z;
       function complete(i){if(i===L-1)return (i<2||word[i-2]!==z)&&safe(b[u],X[u],B[u],[word[i-1],z]);
         for(const c of C){if(i>=2&&word[i-2]===c||i===1&&!safe(b[v],X[v],B[v],[a,c]))continue;word[i]=c;if(complete(i+1))return true}return false}
       assert(complete(1));path(v,u,word);
     }
   }
   for(let v=0;v<n;v++){assert(profiles[v][f(b[v])]===1,`marker ${seed}`);if(!X[v])assert(profiles[v][g(b[v])]===B[v]&&[0,2].includes(B[v]))}
   for(const [u,v] of edges)assert(C.some(c=>unit(profiles[u][c],profiles[v][c])),`unit ${seed}: ${profiles[u]} / ${profiles[v]}`);
   return edges.length;
 }
 let edges=0;for(let i=1;i<=2000;i++)edges+=test(0x102000+i);
 return {rootCases:roots.size,localChecks:checks,decoratedCenterChecks:dchecks,mixedReturnNetworks:2000,literalUnitEdges:edges};
}
console.log(mixedReturnCertificate());
