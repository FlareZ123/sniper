"use strict";
function verify() {
  const B=1024, key=(a,b)=>a*B+b, Z=key(1,1);
  function ok(v,msg){if(!v)throw Error(msg);}
  function add(P,k,c){if(!c)return;const v=(P.get(k)||0)+c;if(v)P.set(k,v);else P.delete(k);}
  function sum(...ps){let r=new Map();for(const p of ps)for(const[k,c]of p)add(r,k,c);return r;}
  function scale(p,c){return new Map([...p].filter(()=>c).map(([k,v])=>[k,v*c]));}
  function mul(p,q){let r=new Map();for(const[k,c]of p)for(const[l,d]of q)add(r,k+l,c*d);return r;}
  function shift(p,k){return new Map([...p].map(([l,c])=>[k+l,c]));}
  function poly(ts){let p=new Map();for(const[a,b,c]of ts)add(p,key(a,b),c);return p;}
  function same(a,b){return a.size===b.size&&[...a].every(([k,c])=>b.get(k)===c);}
  function diff(a,b){return sum(a,scale(b,-1));}
  function degree(k){return Math.floor(k/B)+k%B;}
  function hom(p,s){return new Map([...p].filter(([k])=>degree(k)===s));}
  function canon(p){return JSON.stringify([...p].sort((a,b)=>a[0]-b[0]));}
  const x=poly([[1,0,1]]), y=poly([[0,1,1]]), one=poly([[0,0,1]]), z=poly([[1,1,1]]), g=diff(y,x);
  const A=mul(x,mul(sum(one,x,z),mul(sum(one,y,z),sum(one,y,z))));
  const B0=poly([[0,0,-1],[1,0,1],[2,0,1],[1,1,3],[2,1,4],[1,2,1],[3,1,1],[2,2,2],[3,2,1]]);
  ok(same(mul(sum(one,z),B0),diff(A,one)),"gadget division");
  const M=scale(mul(g,sum(x,z,mul(z,y),mul(z,z))),-1);
  const K=mul(g,sum(diff(one,z),mul(B0,sum(one,x,z,mul(z,y)))));
  ok(same(mul(sum(one,z),K),sum(M,mul(A,new Map([...M].map(([k,c])=>[3*Z-k,c]))))),"closed-form transfer");
  ok([...K.keys()].every(k=>degree(k)>=3&&degree(k)<=9),"K degree window");
  ok(same(hom(K,3),mul(g,poly([[2,0,2],[1,1,1]]))),"K3");
  ok(same(hom(K,7),shift(mul(g,poly([[2,0,2],[1,1,6],[0,2,1]])),2*Z)),"K7");
  for(const t of [1,2])ok(!same(hom(K,7),scale(shift(hom(K,3),2*Z),t)),"pair distinction");
  function word(r,d){let w=[];for(let j=0;j<r;j++){let a=(j&1)^Number(j===d||j===d+1);w.push(a,1-a);}return w;}
  const gadget=[0,0,1,1,0,1,0]; // root x; xy, yx, yx
  function encode(s,b){return key(s-b,b);}
  function literal(w,gg){
    let m=w.length,pref=[0],out=new Map(),I=new Map();
    for(const a of w)pref.push(pref.at(-1)+a);
    for(let i=0;i<m;i++)for(let j=i+1;j<=m;j++)add(I,encode(j-i,pref[j]-pref[i]),1);
    for(const[k,c]of I)add(out,k,c);
    let prefix=new Map([[encode(1,gg[0]),1]]);
    for(let i=1;i<=5;i+=2){const u=gg[i],l=gg[i+1];add(out,encode(1,u),1);add(out,encode(1,l),1);add(out,encode(2,u+l),1);prefix=mul(prefix,poly([[0,0,1],[1-u,u,1],[2-u-l,u+l,1]]));}
    let retained=new Map([[encode(m,pref[m]),1]]);
    for(const[k,c]of I)add(retained,encode(m,pref[m])-k,c);
    return sum(out,mul(prefix,retained));
  }
  function pop(x){let c=0;while(x){x&=x-1;c++;}return c;}
  function connectedMasks(m){
    let n=m+7,adj=new Int32Array(n);
    function edge(i,j){adj[i]|=1<<j;adj[j]|=1<<i;}
    for(let i=0;i<m-1;i++)edge(i,i+1);edge(m,0);edge(m,m-1);
    for(let j=1;j<=5;j+=2){edge(m,m+j);edge(m+j,m+j+1);}
    let masks=[];
    for(let s=1;s<(1<<n);s++){let q=s&-s,seen=q;while(q){let a=q&-q;q^=a;let t=adj[31-Math.clz32(a)]&s&~seen;seen|=t;q|=t;}if(seen===s)masks.push([s,pop(s)]);}
    return masks;
  }
  function deckMasks(w,gg,masks){let b=0;for(const[i,v]of [...w,...gg].entries())if(v)b|=1<<i;let p=new Map();for(const[s,k]of masks)add(p,encode(k,pop(s&b)),1);return p;}
  let small=0,firsts=new Map(),decks=new Set(),masks4=connectedMasks(4);
  for(let b=0;b<16;b++){let w=Array.from({length:4},(_,j)=>(b>>j)&1);if(w.join("")>w.slice().reverse().join(""))continue;
    for(let c=0;c<=1;c++)for(let a=0;a<4;a++)for(let t=a;t<4;t++)for(let u=t;u<4;u++){
      let gg=[c,...[a,t,u].flatMap(k=>[k>>1,k&1])],p=deckMasks(w,gg,masks4);
      ok(same(p,literal(w,gg)),"literal versus generic connected subsets");
      let dk=canon(p);ok(!decks.has(dk),"binary deck collision");decks.add(dk);
      let f=new Map();for(const[k,v]of p)add(f,degree(k),v*(k%B));
      let fk=canon(f), marginal=[c,(a>>1)+(t>>1)+(u>>1),(a&1)+(t&1)+(u&1),w[0]+w[3],w[1]+w[2]].join(",");
      ok(!firsts.has(fk)||firsts.get(fk)===marginal,"first moment collision");firsts.set(fk,marginal);small++;
    }
  }
  let families=0,variants=0,queryChecks=0,pairs=0,direct=0,maxExceptional=0;
  for(const r of [...Array.from({length:20},(_,i)=>2*i+2),48,64,96,128]){
    const ds=[];for(let d=0;2*d<=r-2;d+=2)ds.push(d);
    ok(ds.length===Math.ceil(r/4),"representative count");
    function W(d){return sum(poly([[d,d,1]]),poly([[r-d-2,r-d-2,1]]));}
    const D=ds.map(d=>literal(word(r,d),gadget));
    const common=diff(D[0],mul(W(ds[0]),K));
    for(let i=0;i<ds.length;i++){
      ok(same(D[i],sum(common,mul(W(ds[i]),K))),`closed form r=${r},d=${ds[i]}`);
      variants++;
    }
    for(let s=1;s<=2*r+7;s++){
      let c=hom(common,s),e=D.filter(p=>!same(hom(p,s),c)).length;
      ok(e<=2,`exception count r=${r} s=${s}`);maxExceptional=Math.max(maxExceptional,e);queryChecks++;
    }
    for(let i=0;i+1<ds.length;i+=2){
      let s=2*ds[i]+7,c=hom(common,s),a=hom(D[i],s),b=hom(D[i+1],s);
      ok(!same(a,c)&&!same(b,c)&&!same(a,b),"pair query");
      ok(D.every((p,j)=>j===i||j===i+1||same(hom(p,s),c)),"pair isolation");pairs++;
    }
    if(r<=6){const masks=connectedMasks(2*r);for(let i=0;i<ds.length;i++){ok(same(D[i],deckMasks(word(r,ds[i]),gadget,masks)),"independent graph-mask family");direct++;}}
    families++;
  }
  return {smallBinaryCanonical:small,firstMomentClasses:firsts.size,families,variants,queryChecks,pairs,direct,maxExceptional,status:"PASS"};
}
console.log(JSON.stringify(verify(),null,2));
