// Independent literal replay, Node.js, no dependencies.
// Usage: node review112.mjs root6.cert
import fs from 'node:fs';
const rows=fs.readFileSync(process.argv[2],'utf8').trim().split(/\r?\n/).map(x=>{
  const [w,g]=x.trim().split(/\s+/); return {w,g:Number(g)};
});
const same=(x,y)=>{
  if(x.length!==y.length)return false;
  for(let i=0;i<x.length;i++)for(let j=0;j<i;j++)
    if((x[i]===x[j])!==(y[i]===y[j]))return false;
  return true;
};
function square(s){
  for(let h=1;h<=6;h++)for(let i=0;i+2*h<=s.length;i++){
    let b=true;
    for(let j=0;j<h;j++)if(s[i+j]!==s[i+j+h]){b=false;break}
    if(b)return true;
  }
  return false;
}
let sq=0,fa=0,rank=[];
for(let r=0;r<rows.length;r++){
  const {w,g}=rows[r];
  if(!/^[0-4]+$/.test(w)||!Number.isInteger(g)||g<0||g>w.length||square(w))
    throw Error('bad row '+r);
  let mx=0;
  for(const a of '01234'){
    const s=w.slice(0,g)+a+w.slice(g);
    if(square(s)){sq++;continue}
    let best=Infinity;
    for(let i=0;i<r;i++){
      if(rank[i]>=best)continue;
      const t=rows[i].w;
      if(t.length>s.length)continue;
      const rev=[...t].reverse().join('');
      for(let k=0;k+t.length<=s.length;k++){
        const sub=s.slice(k,k+t.length);
        if(same(sub,t)||same(sub,rev)){best=rank[i];break}
      }
    }
    if(!Number.isFinite(best))throw Error('failed branch '+r+' '+a);
    fa++;mx=Math.max(mx,best);
  }
  rank.push(1+mx);
}
const out={rows:rows.length,sq,fa,root:rows.at(-1),rank:rank.at(-1),max:Math.max(...rank),
histogram:rank.reduce((a,x)=>(a[x]=(a[x]??0)+1,a),{})};
console.log(JSON.stringify(out,null,2));
if(rows.length!==856||sq!==2417||fa!==1863||out.root.w!=='0'||out.rank!==42)
 throw Error('unexpected exact original result');
