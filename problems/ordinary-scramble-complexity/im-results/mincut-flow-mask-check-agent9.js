// Exact finite regression for the flow-mask projection and theta universality theorems.
// Node.js, no dependencies; run: node mincut-flow-mask-check-agent9.js
function check() {
  const assert=(x,m)=>{if(!x)throw Error(m)};
  const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
  let seed=9102026;
  function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  const out={posets:0,monotoneOrientations:0,qualifiedSlackCases:0,nonprincipalCases:0,grids:0,realizedOrientations:0,eggPairs:0,mincutChecks:0,hittingChecks:0};
  function examine(lambda,masks,exhaustive){
    const n=masks.length,P=(1<<n)-1,pred=Array(n).fill(0);
    for(let i=0;i<n;i++)for(let j=0;j<i;j++)if(masks[i]&masks[j])pred[i]|=(1<<j)|pred[j];
    const ideals=Array.from({length:1<<n},(_,i)=>i).filter(s=>pred.every((p,i)=>!(s&(1<<i))||(s&p)===p)).sort((a,b)=>pc(a)-pc(b)||a-b);
    const idx=new Map(ideals.map((s,i)=>[s,i]));
    const coords=ideals.map(s=>Array.from({length:lambda},(_,j)=>masks.reduce((a,m,i)=>a+Number(Boolean((s&(1<<i))&&(m&(1<<j)))),0)));
    out.posets++;
    function one(f){
      out.monotoneOrientations++;
      let maxD=lambda+1;
      for(let i=0;i<ideals.length;i++)for(let j=i+1;j<ideals.length;j++){
        const s=ideals[i],t=ideals[j];
        if((!f[i]&&!f[j]&&f[idx.get(s|t)])||(f[i]&&f[j]&&!f[idx.get(s&t)])){
          let a=0,b=0;
          for(let l=0;l<lambda;l++){a+=Number(coords[i][l]>coords[j][l]);b+=Number(coords[i][l]<coords[j][l]);}
          maxD=Math.min(maxD,a,b);
        }
      }
      const principal=f.every(x=>x===f[0])||masks.some((_,p)=>ideals.every((s,i)=>f[i]===Number(Boolean(s&(1<<p)))));
      for(let d=1;d<=maxD;d++){
        out.qualifiedSlackCases++;
        if(principal)continue;
        out.nonprincipalCases++;
        const heavy=masks.reduce((h,m,i)=>pc(m)>=d?h|(1<<i):h,0), seen=new Map();
        for(let i=0;i<ideals.length;i++){
          const h=ideals[i]&heavy;
          assert(!seen.has(h)||seen.get(h)===f[i],"light projection");seen.set(h,f[i]);
          const s=ideals[i];
          if(f[i]&&!ideals.some((t,j)=>t!==s&&(t&s)===t&&f[j])){
            for(let p=0;p<n;p++)if((s&(1<<p))&&!pred.some((q,l)=>(s&(1<<l))&&(q&(1<<p))))assert(pc(masks[p])>=d,"positive generator");
          }
          if(!f[i]&&!ideals.some((t,j)=>t!==s&&(s&t)===s&&!f[j])){
            for(let p=0;p<n;p++)if(!(s&(1<<p))&&(pred[p]&s)===pred[p])assert(pc(masks[p])>=d,"negative generator");
          }
        }
        for(let a=heavy;;a=(a-1)&heavy){
          if(pred.every((p,i)=>!(a&(1<<i))||!(p&a)))assert(pc(a)<=Math.floor(lambda/d),"width");
          if(a===0)break;
        }
      }
    }
    function enumerate(f,i){
      if(i===ideals.length){one(f);return}
      const force=ideals.slice(0,i).some((s,j)=>f[j]&&(s&ideals[i])===s);
      if(!force){f.push(0);enumerate(f,i+1);f.pop()}
      f.push(1);enumerate(f,i+1);f.pop();
    }
    if(exhaustive)enumerate([],0);
    else for(let j=0;j<20;j++){
      const f=[];for(let i=0;i<ideals.length;i++)f.push(Number(ideals.slice(0,i).some((s,h)=>f[h]&&(s&ideals[i])===s)||rand(4)===0));
      one(f)
    }
  }
  for(let a=1;a<8;a++)for(let b=1;b<8;b++)for(let c=1;c<8;c++)examine(3,[a,b,c],true);
  for(let i=0;i<120;i++){
    const l=1+rand(7),n=2+rand(6),m=[];
    for(let j=0;j<n;j++){let v=0;for(let h=0;h<l;h++)if(rand(4)===0)v|=1<<h;if(!v)v=1<<rand(l);m.push(v)}
    examine(l,m,n<=4)
  }
  for(let l=1;l<=7;l++)examine(l,Array.from({length:Math.min(l,5)},(_,i)=>1<<i),l<=4);
  function gridTest(L){
    const r=L.length,points=[],links=[],bagA=1,bagB=2;
    let nb=2,nl=0;
    for(let i=0;i<r;i++){
      const b=[bagA];for(let j=1;j<L[i];j++)b.push(1<<nb++);b.push(bagB);
      links.push(Array.from({length:L[i]},(_,j)=>({id:1<<nl++,bags:b[j]|b[j+1]})))
    }
    const allB=(1<<nb)-1;
    function product(x,i){if(i===r){points.push(x.slice());return}for(let j=0;j<L[i];j++){x.push(j);product(x,i+1);x.pop()}}
    product([],0);points.sort((a,b)=>a.reduce((s,x)=>s+x,0)-b.reduce((s,x)=>s+x,0));
    const le=(a,b)=>a.every((x,i)=>x<=b[i]);
    const lower=points.map((z,i)=>points.map((w,j)=>j<i&&le(w,z)?j:-1).filter(j=>j>=0));
    const upper=points.map((z,i)=>points.map((w,j)=>j>i&&le(z,w)?j:-1).filter(j=>j>=0));
    const mincuts=points.map(z=>z.reduce((b,t,i)=>b|links[i].slice(0,t).reduce((a,e)=>a|e.bags,0),bagA));
    const masksBySize=Array.from({length:1<<nl},(_,i)=>i).sort((a,b)=>pc(a)-pc(b));
    out.grids++;
    function one(f){
      if(f[0]||!f.at(-1))return;
      out.realizedOrientations++;
      const eggs=links.map(a=>a.reduce((s,e)=>s|e.id,0));
      for(let j=0;j<points.length;j++){
        if(f[j]&&!lower[j].some(i=>f[i]))eggs.push(points[j].reduce((s,t,i)=>s|links[i].slice(0,t).reduce((a,e)=>a|e.id,0),0));
        if(!f[j]&&!upper[j].some(i=>!f[i]))eggs.push(points[j].reduce((s,t,i)=>s|links[i].slice(t+1).reduce((a,e)=>a|e.id,0),0));
      }
      assert(eggs.every(Boolean),"nonempty egg");
      const proj=eggs.map(e=>links.flat().reduce((s,l)=>s|((e&l.id)?l.bags:0),0));
      for(let i=0;i<proj.length;i++)for(let j=0;j<i;j++){assert(proj[i]&proj[j],"bag-touching");out.eggPairs++}
      for(let i=0;i<points.length;i++){
        const S=mincuts[i],T=allB^S;
        assert(Number(proj.some(p=>(p&S)===p))===f[i]&&Number(proj.some(p=>(p&T)===p))===1-f[i],"cut orientation");
        out.mincutChecks++
      }
      let h=-1;
      for(const s of masksBySize){
        out.hittingChecks++;if(eggs.every(e=>e&s)){h=pc(s);break}
      }
      assert(h===r+1,"hitting number");
    }
    function enumerate(f,i){
      if(i===points.length){one(f);return}
      if(!lower[i].some(j=>f[j])){f.push(0);enumerate(f,i+1);f.pop()}
      f.push(1);enumerate(f,i+1);f.pop()
    }
    enumerate([],0)
  }
  for(const L of [[2],[2,2],[3,3],[4,4],[2,2,2],[3,3,3],[2,2,2,2],[2,2,2,2,2]])gridTest(L);
  return out
}
console.log(JSON.stringify(check(),null,2));
