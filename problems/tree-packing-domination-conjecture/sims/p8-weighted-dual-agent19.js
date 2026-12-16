// Agent19: exact weighted tree-ball dual, independent rooted DP, and p8 threshold regression.
function run(){
 let seed=0x8abc1957;function rnd(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n}
 function check(x,m){if(!x)throw Error(m)}
 let cases=0,dpCases=0,structured=0,positive=0,largestH=0,largestRatio=0;
 function solve(corePar,hubs,weights,expected=null,equalDepth=false){
  const n=corePar.length,H=hubs.length,par=[...corePar],dep=Array(n).fill(0),adj=Array.from({length:n},()=>[]),w=Array(n).fill(0),hubOf=Array(n).fill(-1);
  for(let i=1;i<n;i++){dep[i]=dep[par[i]]+1;adj[i].push(par[i]);adj[par[i]].push(i)}
  function add(p,h){let v=par.length;par.push(p);dep.push(dep[p]+1);adj.push([p]);adj[p].push(v);w.push(0);hubOf.push(h);return v}
  for(let i=0;i<H;i++){let h=hubs[i];w[h]=weights[i];add(add(add(h,h),h),h)}
  const N=par.length;function ball(x,r){let out=[],st=[[x,-1,0]];while(st.length){let [v,p,d]=st.pop();out.push(v);if(d<r)for(const y of adj[v])if(y!==p)st.push([y,v,d+1])}return out}
  const objects=[],cw=Array(N).fill(0);
  for(let x=0;x<N;x++){let c=ball(x,3).reduce((s,v)=>s+w[v],0);cw[x]=c;if(!c)continue;let b=ball(x,4),top=x;for(let i=0;i<4&&par[top]>=0;i++)top=par[top];objects.push({x,c,b,top})}
  objects.sort((a,b)=>dep[b.top]-dep[a.top]||a.x-b.x);
  const z=Array(N).fill(0);
  for(const o of objects){o.r=Math.max(0,o.c-o.b.reduce((s,v)=>s+z[v],0));z[o.top]+=o.r}
  let W=z.reduce((s,v)=>s+v,0);const occupied=new Set();let score=0;
  for(let i=objects.length-1;i>=0;i--){let o=objects[i];if(o.r&&!o.b.some(v=>occupied.has(v))){for(const v of o.b)occupied.add(v);score+=o.c;check(o.b.reduce((s,v)=>s+z[v],0)===o.c,"selected tightness")}}
  check(score===W,"primal dual equality");for(const o of objects)check(o.b.reduce((s,v)=>s+z[v],0)>=o.c,"dual feasibility");
  function dp(p){const inf=p+1;function dfs(x,fa){let d=Array(inf+1).fill(-Infinity);d[inf]=0;if(cw[x]>0)d[0]=cw[x];for(let y of adj[x])if(y!==fa){let e=dfs(y,x),f=Array(inf+1).fill(-Infinity);for(let i=0;i<=inf;i++)if(d[i]>=0)for(let j=0;j<=inf;j++)if(e[j]>=0){let l=Math.min(inf,j+1);if(i+l>p){let m=Math.min(i,l);f[m]=Math.max(f[m],d[i]+e[j]);}}d=f;}return d;}return Math.max(...dfs(0,-1));}
  check(dp(8)===W,"independent weighted packing DP");dpCases++;
  if(equalDepth){let m=Array(n).fill(0),u=Array(n).fill(0),B=Array(n).fill(0),t=Array(n).fill(0),I=Array(n).fill(0),s=Array(n).fill(0),Mg=Array(n).fill(0);for(let h of hubs){check(dep[h]===4,"depth");let v=par[h];m[v]=Math.max(m[v],w[h]);u[v]+=w[h];}
    let M=0;for(let v=1;v<n;v++)if(dep[v]===3){let g=par[v];Mg[g]+=m[v];t[g]+=u[v];M+=m[v];}
    for(let v=1;v<n;v++)if(dep[v]===2){let a=par[v];B[a]+=Mg[v];s[a]+=t[v];}
    for(let v=1;v<n;v++)if(dep[v]===3){let g=par[v],a=par[g];I[a]=Math.max(I[a],u[v]-Mg[g]);}
    let formula=M+I.reduce((x,y)=>x+y,0);for(let a=1;a<n;a++)if(dep[a]===1)formula=Math.max(formula,s[a]);for(let g=1;g<n;g++)if(dep[g]===2)formula=Math.max(formula,t[g]+M-B[par[g]]);
    check(formula===W&&dp(9)===W,"equal-depth exact formula both parities");structured++;
  }
  if(expected!==null)check(W===expected,"sharp construction exact W");
  for(let v=n;v<N;v++){z[hubOf[v]]+=z[v];z[v]=0}
  for(const o of objects)check(o.b.reduce((s,v)=>s+z[v],0)>=o.c,"projected dual");
  const S=weights.reduce((a,b)=>a+b,0);cases++;if(!S){check(W===0,"zero weights");return;}positive++;
  const zz=z.map(t=>t/W),tol=1e-8,hs=Array.from({length:n},()=>[]),U=Array(n).fill(0),kids=Array.from({length:n},()=>[]);
  for(let v=1;v<n;v++)kids[par[v]].push(v);
  for(let h of hubs){let ww=w[h]/W;if(par[h]>=0){let v=par[h];hs[v].push(h);U[v]+=Math.min(ww,zz[v]);}}
  const sum=a=>a.reduce((x,y)=>x+y,0);check(S/W-sum(U)<=2+tol,"initial truncate");
  const b=Array(n).fill(0),V=Array(n).fill(0);for(let g=1;g<n;g++)b[g]=zz[g]+zz[par[g]]+sum(kids[g].map(v=>zz[v]));
  for(let v=0;v<n;v++)if(dep[v]>=2&&hs[v].length){let g=par[v];V[v]=Math.min(U[v],b[g]);check(V[v]<=hs[v].length*zz[v]+tol,"bottom cap");}
  check(S/W-sum(V)<=9+tol,"second truncate");
  function bounds(vv){const T=Array(n).fill(0),K=Array(n).fill(0),Mg=Array(n).fill(0),Sa=Array(n).fill(0);for(let v=0;v<n;v++)if(vv[v]>0){let g=par[v];T[g]+=vv[v];K[g]+=hs[v].length;Mg[g]+=zz[v];}
   for(let g=1;g<n;g++)Sa[par[g]]+=T[g];
   for(let g=0;g<n;g++)check(T[g]**2<=K[g]*b[g]*Mg[g]+tol,"middle Cauchy");
   for(let x=0;x<n;x++)check(Sa[x]+T[x]+(par[x]<0?0:T[par[x]])<=1+tol,"local roles");
   const product=sum(T.map((t,g)=>t*b[g]))*sum(Mg);
   check(sum(vv)**3<=H*product+1e-7,"three-level Holder");check(sum(vv)<=H**(1/3)+tol,"rough bound");return {T,K,Mg,Sa,product};}
  bounds(V);
  const ep=H**(-7/15),eta=H**(-8/15),theta=H**(-1/6),A=new Set(),heavy=V.map((u,v)=>u>=ep&&zz[v]>eta?u:0),small=V.map((u,v)=>u<ep?u:0);
  for(let v=0;v<n;v++)if(V[v]>=ep&&zz[v]<=eta)A.add(v);
  check(sum(small)<=Math.sqrt(H*ep)+tol,"small loss");check(sum(heavy)<=Math.sqrt(3/eta)+tol,"heavy loss");
  const Z=sum([...A].map(v=>zz[v])),Da=Array(n).fill(0);
  for(let v of A){let a=v;for(let i=0;i<=6&&a>=0;i++,a=par[a])Da[a]+=zz[v];}
  check(sum(Da)<=7*Z+tol,"descendant budget");let retained=V.map((u,v)=>A.has(v)&&Da[par[par[v]]]<=theta?u:0);
  check(sum(V)-sum(small)-sum(heavy)-sum(retained)<=7/theta+tol,"bad top loss");
  const {T,Sa,product}=bounds(retained);for(let g=0;g<n;g++)if(T[g]>0)check(T[g]<=1-Z+theta+eta/ep+tol,"complement cap");
  check(sum(T.map((t,g)=>t*b[g]))<=1-Z*Z+theta+eta/ep+2*eta*H**(1/3)+tol,"two budgets");
  check(product<=2/(3*Math.sqrt(3))+theta+eta/ep+2*eta*H**(1/3)+tol,"global coefficient");
  check(S/W<=(2/(3*Math.sqrt(3)))**(1/3)*H**(1/3)+30*H**(4/15)+tol,"quantitative bound");
  largestH=Math.max(largestH,H);largestRatio=Math.max(largestRatio,S/W/H**(1/3));
 }
 for(let i=0;i<500;i++){let n=1+rnd(120),p=[-1];for(let v=1;v<n;v++)p.push(i%4===0?v-1:rnd(v));let h=[],w=[];for(let v=0;v<n;v++)if(v===0||rnd(3)===0){h.push(v);w.push(rnd(12));}solve(p,h,w);}
 function make(a,l,b,c){let p=[-1],h=[],w=[];function add(v){p.push(v);return p.length-1}for(let i=0;i<a;i++){let x=add(0);for(let j=0;j<l;j++){let g=add(x);for(let t=0;t<b;t++){let v=add(g);for(let r=0;r<c;r++){h.push(add(v));w.push(1)}}}}return {p,h,w};}
 for(let k=1;k<=5;k++){let {p,h,w}=make(3*k,2,2*k,6*k);solve(p,h,w,24*k*k,true);}
 for(let k=0;k<70;k++){let p=[-1],h=[],w=[];function add(v){p.push(v);return p.length-1}for(let i=0,a=1+rnd(5);i<a;i++){let x=add(0);for(let j=0,l=1+rnd(4);j<l;j++){let g=add(x);for(let t=0,b=1+rnd(5);t<b;t++){let v=add(g);for(let r=0,c=1+rnd(6);r<c;r++){h.push(add(v));w.push(rnd(12))}}}}solve(p,h,w,null,true);}
 return {cases,dpCases,structured,positive,largestH,largestRatio,seed:seed>>>0};
}
console.log(JSON.stringify(run()));
