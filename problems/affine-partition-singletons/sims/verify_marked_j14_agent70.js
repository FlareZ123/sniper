#!/usr/bin/env node
// Exact integer J=14 RHS extension of A119. No LP in replay.
// Usage: node verify_marked_j14_agent70.js [marked119-j12.json]
// A119's independent column-domain checks are inherited, not repeated here.
const fs=require("fs"),path=require("path"),crypto=require("crypto");
function verify(data) {
  const assert=(cond,msg)=>{if(!cond)throw Error(msg)};
  const c2=x=>x*(x-1)/2;
  const sum=x=>x.reduce((s,z)=>s+z,0);
  const dot=(x,y)=>{assert(x.length===y.length,"length");let z=0;for(let i=0;i<x.length;i++){assert(Number.isSafeInteger(x[i]*y[i]),"product overflow");z+=x[i]*y[i];assert(Number.isSafeInteger(z),"sum overflow")}return z};
  const pair=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)pair.push([i,j]);
  function rhs(v,h,bv){return [307,...h.map(x=>18*x),...h.map(c2),...pair.map(([i,j])=>h[i]*h[j]),259+v,48-2*v,v,...h.map((x,i)=>(i+3)*x),18*sum(bv),c2(sum(bv)),...bv.slice(1).map(x=>18*x),...bv.slice(1).map((x,i)=>(i+4)*x),...h.flatMap((x,i)=>bv.slice(1).map((b,j)=>x*b+(i===j+1?17*b:0)))];}
  function* hist(v,b,m){let E=608-34*v;for(let h6=0;h6<=Math.min(24,b);h6++)for(let h5=0;h5<=Math.floor((250-6*h6)/5);h5++)for(let h4=0;h4<=Math.floor((250-6*h6-5*h5)/4);h4++){
    let R=250-6*h6-5*h5-4*h4,D=5*R-(E-5*h5-8*h4);for(let h3=0;h3<=Math.min(Math.floor(R/3),Math.floor(D/6));h3++){
      let q=D-6*h3;if(q%2)continue;let h2=q/2,h1=R-3*h3-2*h2;if(h1<0)continue;let h=[h1,h2,h3,h4,h5,h6];
      assert(sum(h.map((x,i)=>(i+1)*x))===250&&sum(h.map((x,i)=>(i+1)*(5-i)*x))===E,"hist equations");
      if(sum(h.slice(0,5))>=34&&sum(h)>=56&&sum(h.slice(m-1))>=b)yield h;
    }
  }}
  function* marks(h,b,m){const a=[0,0,0,0,0,h[5]];
    function* rec(i,left){if(i===5){if(!left)yield a.slice();return}for(let k=0;k<=Math.min(left,h[i]);k++){a[i]=k;yield* rec(i+1,left-k)}a[i]=0}
    yield* rec(m-1,b-h[5]);
  }
  function maxMark(h,b,m,y){let a=[0,0,0,0,0,h[5]],left=b-h[5];let z=[];for(let j=m-1;j<5;j++)z.push([j,18*y[38+j]+(j+3)*y[43+j]+sum(h.map((x,i)=>(x+(i===j?17:0))*y[48+i*5+j]))]);z.sort((a,b)=>b[1]-a[1]);for(let [j] of z){a[j]=Math.min(left,h[j]);left-=a[j]}assert(!left,"mark fill");return a}
  const expect=[[2,29576,-115590],[3,3063,-5732],[6,12400,-695],[7,8290,-18426],[8,5006,222],[9,2499,-866],[10,825,-18132],[11,132,-64576],[12,3,-111731]];
  const survivors=[];let total8=0, rows=[];
  for(const [v,N,M] of expect){const b=v+6,m=v<=3?v+3:2,y=data.find(x=>x.v===v).y;assert(y.length===79&&y.every(Number.isSafeInteger),"vector");let n=0,max=-Infinity;
    for(const h of hist(v,b,m)){n++;let val=dot(y,rhs(v,h,maxMark(h,b,m,y)));max=Math.max(val,max);if(v===8){for(const bv of marks(h,b,m)){total8++;let f=dot(y,rhs(v,h,bv));if(f>=0)survivors.push({h,bv,f})}}}
    assert(n===N&&max===M,"unexpected row "+v);rows.push({v,n,max});
  }
  assert(total8===181931&&JSON.stringify(survivors)===JSON.stringify([{h:[20,0,14,0,22,13],bv:[0,0,0,0,1,13],f:222}]),"exception census");
  const y=Array(79).fill(0);for(const [i,z] of [[0,3],[1,20],[3,-25],[5,-5],[6,8],[7,5],[9,80],[11,4],[14,-11],[16,-5],[24,-10],[28,-19],[31,-1],[35,5],[78,1]])y[i]=z;
  function features(t,p,q){let n=sum(q);return [1,...p,...p.map(c2),...pair.map(([i,j])=>p[i]*p[j]),...[0,1,2].map(i=>+(t===i)),...p.map(x=>t*x),n,c2(n),...q.slice(1),...q.slice(1).map(x=>t*x),...p.flatMap(x=>q.slice(1).map(z=>x*z))]}
  let counts=[0,0,0],min=Infinity;
  for(let t=0;t<=2;t++)for(let p6=0;p6<=Math.min([1,2,7][t],Math.floor((12+17*t)/6));p6++)for(let p5=0;p5<=Math.floor((12+17*t-6*p6)/5);p5++)for(let p3=0;p3<=Math.floor((12+17*t-6*p6-5*p5)/3);p3++){
    const p1=12+17*t-6*p6-5*p5-3*p3,p=[p1,0,p3,0,p5,p6];if(sum(p)>18||(t===0&&sum(p)<3)||p1+p3+p5===0)continue;
    for(let q5=0;q5<=Math.min(p5,[1,2,7][t]-p6);q5++){const q=[0,0,0,0,q5,p6];counts[t]++;min=Math.min(min,dot(y,features(t,p,q)))}
  }
  const negative=dot(y,rhs(8,survivors[0].h,survivors[0].bv));
  assert(JSON.stringify(counts)==="[17,113,507]","column count");
  assert(min===0&&negative===-206,"exception cut");
  return {rows,total8,survivors,counts,min,negative};
}
const bytes=fs.readFileSync(process.argv[2]||path.join(__dirname,"marked119-j12.json"));
const sha=crypto.createHash("sha1").update("blob "+bytes.length+"\0").update(bytes).digest("hex");
if(sha!=="52b4d390d5a3ef1087bfea146ee6e4c950e2b5af")throw Error("wrong input blob "+sha);
console.log(JSON.stringify(verify(JSON.parse(bytes.toString("utf8"))),null,2));
