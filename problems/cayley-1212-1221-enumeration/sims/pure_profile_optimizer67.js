#!/usr/bin/env node
// Heuristic reverse-mode optimization, not a certificate. See exact checker.
function optimize67(n=128,b=1,iters=1800,seed=67,delay=-1){
  const K=(n-1)*b, T=2*K*n, S=3*(n-1), total=S+T;
  const par=new Float64Array(total),grad=new Float64Array(total),mom=new Float64Array(total),vel=new Float64Array(total),sf=new Float64Array(S),tw=new Float64Array(T);
  let state=seed>>>0;
  function rand(){state^=state<<13;state^=state>>>17;state^=state<<5;return (state>>>0)/4294967296}
  for(let i=0;i<total;i++)par[i]=(rand()-.5)*.8;
  const seq=[],todo=[[0,n]],lb=new Int32Array(n);
  while(todo.length){let ix=0;for(let i=1;i<todo.length;i++){let [a,c]=todo[i],[x,y]=todo[ix];if(c-a>y-x||(c-a===y-x&&a<x))ix=i}let [a,c]=todo.splice(ix,1)[0],q=(a+c)>>1,e=seq.length;seq.push([a,q]);if(q-a>1)todo.push([a,q]);else lb[a]=e;if(c-q>1)todo.push([q,c]);else lb[q]=e}
  const eb=new Int32Array(n),ed=new Int32Array(n),rel=new Int32Array(n);eb[0]=K;ed[0]=-1;
  for(let i=0;i<n;i++)rel[i]=delay<0?n-2:Math.min(lb[i]+delay,n-2);
  for(let e=0;e<n-1;e++)eb[seq[e][1]]=e*b;
  for(let j=1;j<n;j++)ed[j]=(Math.min(rel[j-1],rel[j])+1)*b-1;
  const tops=[],released=new Set(),active=[0];
  for(let e=0;e<n-1;e++){active.push(seq[e][1]);active.sort((x,y)=>x-y);let L=active.slice(),src=[];for(let j=1;j<L.length-1;j++){let h=L[j],r=L[j+1];if(!released.has(h)&&!released.has(L[j-1])&&!released.has(r)&&e*b<=ed[h]&&e*b<=ed[r])src.push([h,r])}let R=[];for(let h=0;h<n;h++)if(rel[h]===e){R.push(h);released.add(h)}for(let i=0;i<b;i++)tops.push({L,src,R:i===b-1?R:[],split:i===0?seq[e]:null})}
  const before=new Float64Array(K*n),after=new Float64Array(K*n),flow=new Float64Array(T),gf=new Float64Array(T),adj=new Float64Array(n),gBirth=new Float64Array(n),birth=new Float64Array(n),A=new Float64Array(K),Z=new Float64Array(K),P=new Float64Array(K),paMass=new Float64Array(n-1),d=new Float64Array(n),deltaAdj=new Float64Array(n),localAdj=new Float64Array(n);
  function gm(d0,d1){
    const eps=(d1-d0)/d1;
    if(eps<1e-5)return d1*Math.exp(-eps/2-eps*eps/6-eps*eps*eps/12);
    const r=d0/d1;return d1*Math.exp(r>0?-1-r*Math.log(r)/eps:-1);
  }
  function evaluate(p,needGrad=true){
    for(let i=0;i<n-1;i++){let j=3*i,m=Math.max(p[j],p[j+1],p[j+2]),a=Math.exp(p[j]-m),c=Math.exp(p[j+1]-m),o=Math.exp(p[j+2]-m),s=a+c+o;sf[j]=a/s;sf[j+1]=c/s;sf[j+2]=o/s}
    tw.fill(0);for(let e=1;e<n;e++){let m=-Infinity;for(let k=eb[e];k<=ed[e];k++){let i=2*(k*n+e)+S;m=Math.max(m,p[i],p[i+1])}let sum=0;for(let k=eb[e];k<=ed[e];k++){let i=2*(k*n+e),a=Math.exp(p[S+i]-m),c=Math.exp(p[S+i+1]-m);tw[i]=a;tw[i+1]=c;sum+=a+c}for(let k=eb[e];k<=ed[e];k++){let i=2*(k*n+e);tw[i]/=sum;tw[i+1]/=sum}}
    d.fill(0);d[0]=1;birth.fill(0);flow.fill(0);let a=1,J=0;
    for(let k=0;k<K;k++){
      const top=tops[k],off=k*n,e=(k/b)|0;
      if(top.split){let [u,v]=top.split,s=3*e,m=d[u];paMass[e]=m;d[u]=m*sf[s];d[v]=m*sf[s+1];birth[v]=m*sf[s+2]}
      before.set(d,off);A[k]=a;
      const L=top.L;
      for(let j=1;j<L.length;j++){let v=L[j],u=L[j-1],i=2*(off+v),x=birth[v]*tw[i],y=birth[v]*tw[i+1];flow[i]=x;flow[i+1]=y;d[u]+=x;d[v]+=y}
      after.set(d,off);
      let z=0;
      for(const [h,r] of top.src){let x=flow[2*(off+h)],y=flow[2*(off+r)+1],d0=before[off+h],d1=d[h];if(x>0&&y>0&&d1>0)z+=Math.cbrt(gm(d0,d1)*x*y)}
      Z[k]=z;P[k]=z*Math.sqrt(z);J+=a>1e-25?P[k]/Math.sqrt(a):0;
      for(const h of top.R)a-=d[h];
    }
    let H=0;for(let h=0;h<n;h++)if(d[h]>0)H-=d[h]*Math.log(d[h]);
    const val=J/H;
    if(!needGrad)return {val,J,H,d:Array.from(d),sf:Array.from(sf),tw:Array.from(tw)};
    grad.fill(0);gf.fill(0);gBirth.fill(0);
    for(let h=0;h<n;h++)adj[h]=J/(H*H)*(1+Math.log(Math.max(d[h],1e-100)));
    let adjA=0;
    for(let k=K-1;k>=0;k--){
      let off=k*n,top=tops[k],e=(k/b)|0,a=A[k],root=Math.sqrt(Math.max(a,1e-25)),z=Z[k];
      for(const h of top.R)adj[h]-=adjA;
      adjA-=P[k]/(2*H*root*root*root);
      deltaAdj.set(adj);localAdj.set(adj);
      const coef=Math.sqrt(z)/(2*H*root);
      for(const [h,r] of top.src){
        let i=2*(off+h),j=2*(off+r)+1,x=flow[i],y=flow[j],d0=before[off+h],d1=after[off+h];
        if(!(x>0&&y>0&&d0>0&&d1>0))continue;
        let v=Math.cbrt(gm(d0,d1)*x*y),c=coef*v;
        gf[i]+=c/x;gf[j]+=c/y;
        let del=d1-d0,eps=del/d0,ld,lx;
        if(eps<1e-5){ld=(1-eps/2+eps*eps/3)/d0;lx=(.5-eps/3+eps*eps/4)/d0}
        else {ld=Math.log1p(eps)/del;lx=(1-d0*ld)/del}
        localAdj[h]+=c*ld;deltaAdj[h]+=c*lx;
      }
      const L=top.L;
      for(let j=1;j<L.length;j++){let v=L[j],u=L[j-1],i=2*(off+v);gf[i]+=deltaAdj[u];gf[i+1]+=deltaAdj[v];gBirth[v]+=gf[i]*tw[i]+gf[i+1]*tw[i+1]}
      adj.set(localAdj);
      if(top.split){let [u,v]=top.split,s=3*e,m=paMass[e],g0=adj[u],g1=adj[v],g2=gBirth[v],av=g0*sf[s]+g1*sf[s+1]+g2*sf[s+2];grad[s]=m*sf[s]*(g0-av);grad[s+1]=m*sf[s+1]*(g1-av);grad[s+2]=m*sf[s+2]*(g2-av);adj[u]=av;adj[v]=0;gBirth[v]=0}
    }
    for(let e=1;e<n;e++){let av=0;for(let k=eb[e];k<=ed[e];k++){let i=2*(k*n+e);av+=gf[i]*tw[i]+gf[i+1]*tw[i+1]}for(let k=eb[e];k<=ed[e];k++){let i=2*(k*n+e);grad[S+i]=birth[e]*tw[i]*(gf[i]-av);grad[S+i+1]=birth[e]*tw[i+1]*(gf[i+1]-av)}}
    return val;
  }
  // Spot-check the reverse gradient against centered differences before optimizing.
  const baseline=evaluate(par,true),gtest=Array.from(grad);let maxerr=0;
  for(let k=0;k<12;k++){let j=(rand()*total)|0,v=par[j],eps=1e-5;par[j]=v+eps;let x=evaluate(par,false).val;par[j]=v-eps;let y=evaluate(par,false).val;par[j]=v;maxerr=Math.max(maxerr,Math.abs((x-y)/(2*eps)-gtest[j]))}
  if(maxerr>1e-6)throw Error("gradient mismatch "+maxerr);
  let best=-1,bp=par.slice(),start=Date.now(),logs=[];
  for(let t=1;t<=iters;t++){
    let val=evaluate(par,true);if(val>best){best=val;bp.set(par)}let lr=.035*(.2+.8*(1-t/iters)),c1=1-.9**t,c2=1-.999**t;
    for(let i=0;i<total;i++){let g=Number.isFinite(grad[i])?grad[i]:0;mom[i]=.9*mom[i]+.1*g;vel[i]=.999*vel[i]+.001*g*g;par[i]+=lr*(mom[i]/c1)/(Math.sqrt(vel[i]/c2)+1e-9)}
    if(t%400===0||t===iters)logs.push([t,best,27*best*best,(Date.now()-start)/1000]);
  }
  let f=evaluate(bp,false);
  function makeProfile(D){
    let stocks=new Int32Array(n),d=new Int32Array(n),alloc=new Int32Array(T),A=[0],eps=[[[],[]]],released=new Set();d[0]=D;
    function distribute(m,p){let raw=p.map(x=>m*x),v=raw.map(x=>Math.floor(x)),left=m-v.reduce((a,b)=>a+b,0);if(left<0||left>p.length)throw Error("rounding");let ix=p.map((_,i)=>i).sort((a,b)=>(raw[b]-v[b])-(raw[a]-v[a]));for(let i=0;i<left;i++)v[ix[i]]++;return v}
    for(let e=0;e<n-1;e++){
      let [u,v]=seq[e],i=A.indexOf(u)+1,m=d[u],[l,r,o]=distribute(m,f.sf.slice(3*e,3*e+3));d[u]=l;d[v]=r;stocks[v]=o;A.push(v);A.sort((a,b)=>a-b);
      let ix=[],p=[];for(let k=eb[v];k<=ed[v];k++)for(let j=0;j<2;j++){let z=2*(k*n+v)+j;ix.push(z);p.push(f.tw[z])}let q=distribute(o,p);for(let j=0;j<ix.length;j++)alloc[ix[j]]=q[j];
      let bins=[];
      for(let j=0;j<b;j++){let k=e*b+j,row=[];for(let i=1;i<A.length;i++){let v=A[i],u=A[i-1],z=2*(k*n+v),x=alloc[z],y=alloc[z+1];if(x||y){if(released.has(u)||released.has(v))throw Error("released transfer");row.push(i,x,y)}stocks[v]-=x+y;if(stocks[v]<0)throw Error("stock");d[u]+=x;d[v]+=y}bins.push(row)}
      let R=[];for(let h=0;h<n;h++)if(rel[h]===e){let j=A.indexOf(h);if(stocks[h]||j+1<A.length&&stocks[A[j+1]])throw Error("release before drain");R.push(j+1);released.add(h)}eps.push([[i,l,r],bins,R])
    }
    if(stocks.some(x=>x)||d.reduce((a,b)=>a+b,0)!==D||released.size!==n)throw Error("final");
    return {D,epochs:eps,drain:[]}
  }
  return {profile:makeProfile(10000000),val:f.val,J:f.J,H:f.H,logs,maxerr,seconds:(Date.now()-start)/1000};
}
const n=Number(process.argv[2]||128), b=Number(process.argv[3]||1), iters=Number(process.argv[4]||1600), seed=Number(process.argv[5]||67), delay=Number(process.argv[6]||-1); const result=optimize67(n,b,iters,seed,delay); console.error(JSON.stringify({val:result.val,J:result.J,H:result.H,logs:result.logs,maxerr:result.maxerr})); console.log(JSON.stringify(result.profile));
