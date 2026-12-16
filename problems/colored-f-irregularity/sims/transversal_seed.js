// Node.js; no dependencies. Exact integer arithmetic in the tested range.
let cases=0,enumerated=0,extendsCount=0;
for(let m=9;m<=1001;m+=2){
  const q=m-1,h=(m+1)/2,U=m*h,x=[],y=[],z=[];
  for(let i=1;i<=m;i++){
    x.push(i*(q-Number(i===m-2||i===m)));
    y.push(q*(m-i+1)-Number(i<=m-2)-Number(i<=m));
    z.push(U-i-(i===h?m-2:i===h+2?m:0));
  }
  const w=[...x,...y,...z];
  if(new Set(w).size!==3*m||Math.min(...w)<=0||
     [x,y,z].some(a=>a.reduce((s,t)=>s+t,0)!==q*(U-2))) throw Error("seed "+m);
  cases++;
  if(m<=51){
    let a=Array(m).fill(0),b=Array(m).fill(0),c=Array(m).fill(0);
    for(let i=1;i<=m;i++)for(let j=1;j<=i;j++)for(let l=1;l<=m;l++){
      if(l===i||(i===m-2&&l===h)||(i===m&&l===h+2))continue;
      a[j-1]++;b[i-1]++;c[l-1]++;
    }
    if(JSON.stringify([b,a,c])!==JSON.stringify([x,y,z]))throw Error("enumeration "+m);
    enumerated++;
  }
  let p=[x,y,z],s=5;
  while(m%s===0){
    const parent=(m+s)%p.length,ordered=p[parent].slice().sort((a,b)=>a-b),
      len=m/s,r=ordered.length/len;
    let sums=Array(len).fill(0);
    for(let i=0;i<r;i++)for(let j=0;j<len;j++)sums[j]+=ordered[i*len+j];
    let all=p.flat().concat(sums);
    if(new Set(all).size!==all.length||sums.reduce((a,b)=>a+b,0)!==q*(U-2))
      throw Error("extend "+m);
    p.push(sums);s*=5;extendsCount++;
  }
}
console.log({cases,enumerated,extendsCount});
