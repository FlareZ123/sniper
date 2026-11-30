// Exact finite-grid certificate; Node.js, no dependencies. BigInt for spectral lower-corner checks; remaining integers < 2^53.
function solve(D,A,B,m=3,n=1){
 const Q=9*D, nval=Q, ok=Array.from({length:nval},()=>Array.from({length:nval},()=>Array(nval).fill(false)));
 function bad(a,b,c){
  const s=a+b+c;
  const z=BigInt(m)**2n*BigInt(D)-BigInt(n)**2n*BigInt(s);
  if(z<0n||4n*BigInt(a*b*c)*BigInt(n)**6n>BigInt(m)**2n*BigInt(D)*z*z)return false;
  for(let i=0;i<8;i++){
   const x=a+(i&1),y=b+((i>>1)&1),z=c+((i>>2)&1),t=B*(x+y+z)-A*D;
   if(t>0&&D*t*t>B*B*x*y*z)return true;
  }
  return false;
 }
 for(let a=0;a<nval;a++)for(let b=0;b<nval;b++)for(let c=0;c<nval;c++)ok[a][b][c]=bad(a,b,c);
 const E=[],ix=Array.from({length:6},()=>Array(6));
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){ix[i][j]=ix[j][i]=E.length;E.push([i,j]);}
 const T=[],by=E.map(()=>[]);
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)for(let k=j+1;k<6;k++){const t=[ix[i][j],ix[i][k],ix[j][k]];T.push(t);for(const e of t)by[e].push(t);}
 const row=Array.from({length:6},(_,i)=>E.flatMap(([a,b],e)=>a===i||b===i?[e]:[])),v=E.map(()=>-1);
 let nodes=0,stars=0;
 function dfs(dom){
  nodes++;
  let e=-1,dd=null;
  for(let j=5;j<15;j++)if(v[j]<0){
   const a=dom[j].filter(x=>{
    for(const t of by[j]){const [p,q]=t.filter(z=>z!==j).map(z=>v[z]);if(p>=0&&q>=0&&!ok[x][p][q])return false;}
    for(const r of E[j]){
     let lo=x,hi=x;
     for(const z of row[r])if(z!==j){
      if(v[z]>=0){lo+=v[z];hi+=v[z];}
      else {const a=dom[z];lo+=a[0];hi+=a[a.length-1];}
     }
     if(lo>Q||hi<Q-5)return false;
    }
    return true;
   });
   if(!a.length)return false;
   if(!dd||a.length<dd.length){dd=a;e=j;}
  }
  if(e<0)return v.slice();
  for(const x of dd){v[e]=x;const r=dfs(dom);if(r)return r;v[e]=-1;}
  return false;
 }
 function star(i,last,sum){
  if(i===5){
   if(sum<Q-5||sum>Q)return false;
   stars++;
   const dom=E.map(([a,b],e)=>e<5?[v[e]]:Array.from({length:nval-v[0]},(_,j)=>j+v[0]).filter(x=>ok[x][v[a-1]][v[b-1]]));
   if(dom.some(a=>!a.length))return false;
   return dfs(dom);
  }
  for(let x=last;x<nval;x++){
   if(sum+x*(5-i)>Q)break;
   if(sum+x+(4-i)*(nval-1)<Q-5)continue;
   v[i]=x;
   const r=star(i+1,x,sum+x);if(r)return r;
  }
  return false;
 }
 const r=star(0,0,0);
 return {D,A,B,m,n,r,nodes,stars,allowed:ok.flat(2).filter(Boolean).length};
}
const cases=[solve(1,4,1),solve(4,15,4),solve(4,15,4,151,50)];
for(const c of cases){console.log(JSON.stringify(c));if(c.r!==false)throw Error('Feasible box');}
