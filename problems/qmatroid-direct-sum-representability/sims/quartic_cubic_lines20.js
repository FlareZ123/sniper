// Exact E-line and conic census; Agent20. Source model blob:
// 33328217eb97748e07e08fda76607cdadce62549 (quartic_six_cover.cpp).
function countLines(curves){
 const N=125,mod=x=>((x%5)+5)%5,dig=x=>[x%5,Math.floor(x/5)%5,Math.floor(x/25)],enc=x=>x[0]+5*x[1]+25*x[2];
 const ds=Array.from({length:N},(_,x)=>dig(x)),add=ds.map(a=>ds.map(b=>enc(a.map((x,i)=>mod(x+b[i]))))),mul=ds.map(a=>ds.map(b=>{let c=[0,0,0,0,0];for(let i=0;i<3;i++)for(let j=0;j<3;j++)c[i+j]+=a[i]*b[j];for(let i=4;i>=3;i--){c[i-3]-=c[i];c[i-2]-=c[i]}return enc(c.slice(0,3).map(mod))})),neg=ds.map(a=>enc(a.map(x=>mod(-x))));
 const inv=Array.from({length:N},(_,a)=>a?mul[a].indexOf(1):0);if(inv.slice(1).some(x=>x<1))throw Error("not a field");
 const pow=ds.map((_,x)=>[1,x,mul[x][x],mul[mul[x][x]][x],mul[mul[x][x]][mul[x][x]]]),frob=ds.map((_,x)=>mul[pow[x][4]][x]);
 const points=[];for(let i=0;i<N;i++)for(let j=0;j<N;j++)points.push([1,i,j]);for(let i=0;i<N;i++)points.push([0,1,i]);points.push([0,0,1]);
 const id=p=>{let x=p.find(a=>a!==0);if(!x)throw Error("zero");p=p.map(a=>mul[a][inv[x]]);return p[0]?p[1]*N+p[2]:p[1]?N*N+p[2]:N*N+N};
 const rank3=p=>{let [a,b,c]=p.map(x=>ds[x]);return mod(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))!==0};
 const exps=d=>{const r=[];for(let i=d;i>=0;i--)for(let j=d-i;j>=0;j--)r.push([i,j,d-i-j]);return r},ex=exps(4),ex2=exps(2);
 const mono=(p,e)=>mul[mul[pow[p[0]][e[0]]][pow[p[1]][e[1]]]][pow[p[2]][e[2]]];
 const partial=(p,e,j)=>{if(!e[j])return 0;let f=e.slice();f[j]--;return mul[e[j]][mono(p,f)]};
 const vals=points.map(p=>ex.map(e=>mono(p,e)));
 const val=(co,vs)=>co.reduce((a,c,i)=>add[a][mul[c][vs[i]]],0);
 const orbit=points.map(p=>Math.min(id(p),id(p.map(x=>frob[x])),id(p.map(x=>frob[frob[x]]))));
 const matrix=v=>Array.from({length:3},(_,j)=>v.map(x=>ds[x][j]));
 function rank(m){let a=m.map(x=>x.slice()),r=0;for(let j=0;j<6&&r<a.length;j++){let i=a.findIndex((x,k)=>k>=r&&x[j]);if(i<0)continue;[a[r],a[i]]=[a[i],a[r]];let u=[0,1,3,2,4][a[r][j]];a[r]=a[r].map(x=>mod(x*u));for(let k=r+1;k<a.length;k++){let v=a[k][j];a[k]=a[k].map((x,l)=>mod(x-v*a[r][l]));}r++;}return r;}
 const rows=[];
 for(const co of curves){
  let counts=new Uint8Array(points.length),tangent=new Uint8Array(points.length),residual=new Int32Array(points.length),places=new Map(),npts=0;
  for(let pi=0;pi<points.length;pi++){if(val(co,vals[pi]))continue;let p=points[pi];npts++;if(p.every(x=>x<5))throw Error("rational point");
   let g=[0,1,2].map(j=>val(co,ex.map(e=>partial(p,e,j))));tangent[id(g)]=1;
   let pivot=p.findIndex(x=>x),other=[0,1,2].filter(j=>j!==pivot);
   if(orbit[pi]===pi){let t=[0,0,0];t[other[0]]=g[other[1]];t[other[1]]=neg[g[other[0]]];if(!t.some(x=>x))throw Error("singular");let e=matrix(ex2.map(e=>mono(p,e))),j=matrix(ex2.map(e=>t.reduce((a,c,k)=>add[a][mul[c][partial(p,e,k)]],0)));places.set(pi,{e,j,lines:0});}
   for(let a=0;a<=N;a++){let l=[0,0,0];l[other[0]]=a<N?1:0;l[other[1]]=a<N?a:1;l[pivot]=mul[neg[add[mul[l[other[0]]][p[other[0]]]][mul[l[other[1]]][p[other[1]]]]]][inv[p[pivot]]];let k=id(l);counts[k]++;residual[k]=orbit[pi];}
  }
  if(counts.reduce((a,b)=>a+b,0)!==npts*(N+1))throw Error("incidence count");
  let all=0,scattered=0;for(let i=0;i<points.length;i++)if(counts[i]===1&&!tangent[i]){all++;if(rank3(points[i])){scattered++;places.get(residual[i]).lines++;}}
  let eligible=0,good=null;for(const [i,p] of places){let e=0;for(const [j,t] of places)if(rank(p.e.concat(i===j?p.j:t.e))===6)e++;if(good===null)good=e;if(e!==good||p.lines%3)throw Error("divisor or orbit mismatch");eligible+=p.lines/3*e;}
  if(npts%3||all%3||scattered%3||places.size!==npts/3)throw Error("Frobenius orbit mismatch");rows.push([npts/3,all/3,scattered/3,good,eligible]);
 }
 return rows;
}
if(typeof require!=="undefined"&&require.main===module){
 const fs=require("fs"),path=require("path"),crypto=require("crypto"),source=fs.readFileSync(path.join(__dirname,"quartic_six_cover.cpp"));
 const sha=crypto.createHash("sha1").update("blob "+source.length+"\0").update(source).digest("hex");
 if(sha!=="33328217eb97748e07e08fda76607cdadce62549")throw Error("model source pin mismatch");
 const curves=[...source.toString().matchAll(/^\{([0-4](?:,[0-4]){14})\},?$/gm)].map(x=>x[1].split(",").map(Number));
 if(curves.length!==31)throw Error("model parsing");
 const rows=countLines(curves),totals=rows.reduce((a,b)=>a.map((x,i)=>x+b[i]),[0,0,0,0,0]);
 if(totals.join(",")!=="1228,53077,40735,802,1054661")throw Error("unexpected totals");
 console.log(JSON.stringify({rows,totals}));
}
if(typeof module!=="undefined")module.exports={countLines};
