/* Exact finite regressions: majority closure, pair projections, persistent witnesses,
   bounded deletion certificates, and robust C4 example. Run node file.js. */
function run() {
 let seed=83717461; function rng(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n}
 function subs(a,b){return (a&b)===a}
 function uniqMin(ts){return [...new Set(ts)].filter(t=>!ts.some(s=>s!==t&&subs(s,t)))}
 function assn(n,a){let t=0;for(let i=0;i<n;i++)t|=1<<(2*i+((a>>i)&1));return t}
 function terms(n){let t=0;for(let i=0;i<n;i++){let x=rng(3);if(x)t|=1<<(2*i+x-1)}return t}
 function majority(a,b,c){return (a&b)|(b&c)|(c&a)}
 function relation(ds,as){return as.filter(a=>ds.some(s=>subs(s,a)))}
 function witness(ds,as){let no=as.filter(a=>!ds.some(s=>subs(s,a)));for(let i=0;i<ds.length;i++)for(let j=i+1;j<ds.length;j++)for(let k=j+1;k<ds.length;k++){let m=majority(ds[i],ds[j],ds[k]);if(no.some(a=>subs(m,a)))return [ds[i],ds[j],ds[k]]}return null}
 function closure(rs){let R=new Set(rs);for(let a of rs)for(let b of rs)for(let c of rs)if(!R.has(majority(a,b,c)))return false;return true}
 function proj(ds,as,n){let R=relation(ds,as),ps=[];for(let i=0;i<2*n;i++)for(let j=i;j<2*n;j++)if(!R.some(a=>subs((1<<i)|(1<<j),a)))ps.push((1<<i)|(1<<j));return as.filter(a=>R.length&&ps.every(p=>!subs(p,a)))}
 let domains=0,closures=0,strict=0,persist=0,graphs=0,del=0,fail=0,princip=0,cert=0,maxCert=0;
 function check(c,msg){if(!c)throw Error(msg)}
 for(let i=0;i<1300;i++){let n=2+rng(4),as=Array.from({length:1<<n},(_,a)=>assn(n,a));let d=uniqMin(Array.from({length:1+rng(9)},()=>terms(n)));if(rng(10)===0)d=[];let R=relation(d,as),W=witness(d,as),C=closure(R);check(C===!W,"majority witness");let P=proj(d,as,n);check(C===(R.length===P.length),"pair projections");domains++;closures+=C; if(C&&d.some((a,i)=>d.some((b,j)=>j>i&&d.some((c,k)=>k>j&&!d.some(t=>subs(t,majority(a,b,c)))))))strict++;
 if(W){let t=d.filter(s=>W.includes(s)||rng(2));check(!!witness(t,as),"persistence");persist++}}
 function pop(x){let z=0;while(x){x&=x-1;z++}return z}
 function analyzeGraph(n,edges,h,r,iterations,full=false){const all=(1<<n)-1;let shores=[];for(let s=1;s<all;s++){let cap=0;for(let [u,v,w] of edges)if(((s>>u)^(s>>v))&1)cap+=w;if(cap<r)shores.push(s)}let forced=shores.filter(s=>pop(all^s)<h);let pairs=shores.filter(s=>s<(all^s)&&pop(s)>=h&&pop(all^s)>=h);if(pairs.length>13&&!full)return;let vars=pairs.length;let orient=[];for(let k=0;k<(full?(1<<vars):iterations);k++){let a=full?k:rng(1<<vars);orient.push([...forced,...pairs.map((s,i)=>a>>i&1?s:all^s),all])}for(let a=0;a<n;a++){let p=shores.filter(s=>(s>>a)&1);if(forced.every(s=>(s>>a)&1))orient.push([...p,all])}let maxDomain=0,allBij=true,allHel=true;let found4=false;let hist={};
 function components(H){let rest=all^H,cs=[];while(rest){let c=rest&-rest;while(true){let d=c;for(let[u,v,w]of edges){let a=1<<u,b=1<<v;if((c&a)&&(rest&b))d|=b;if((c&b)&&(rest&a))d|=a}if(d===c)break;c=d}cs.push(c);rest^=c}return cs}
 for(let H=0;H<=all;H++){if(pop(H)>=h)continue;del++;let C=components(H).filter(c=>forced.every(s=>s&c));let ts=C.map(c=>{let t=0;for(let i=0;i<vars;i++){let s=pairs[i];if(subs(c,s))t|=1<<(2*i);else if(subs(c,all^s))t|=1<<(2*i+1)}return t});let D=uniqMin(ts), cs=D.map(t=>C[ts.indexOf(t)]);maxDomain=Math.max(maxDomain,D.length);hist[D.length]=(hist[D.length]||0)+1;if(D.length===4&&D.every(t=>pop(t)===1))found4=true;
 if(full){let as=Array.from({length:1<<vars},(_,a)=>assn(vars,a));allBij&&=!witness(D,as);let he=true;for(let i=0;i<D.length;i++)for(let j=i+1;j<D.length;j++)for(let k=j+1;k<D.length;k++)if(!D.some(t=>subs(t,majority(D[i],D[j],D[k]))))he=false;allHel&&=he}
 if(!full&&rng(2)){cs=cs.filter(c=>rng(3)>0)}
 for(let P of orient){if(cs.some(c=>P.every(s=>s&c)))continue;fail++;if(!H)continue;let Q=[],pr=false;for(let i=0;i<n;i++)if(H>>i&1){let S=P.find(s=>!(s>>i&1));if(S===undefined){pr=true;break}Q.push(S)}if(pr){princip++;continue}let candidates=cs.filter(c=>Q.every(s=>s&c));check(candidates.length<=pop(H)*(r-1),"candidate bound");for(let c of candidates){let S=P.find(s=>!(s&c));check(S!==undefined,"missing shore");Q.push(S)}check(Q.length<=r*pop(H),"certificate size");check(cs.every(c=>Q.some(s=>!(s&c))),"certificate misses all");cert++;maxCert=Math.max(maxCert,Q.length)}
 }
 graphs++;return {maxDomain,allBij,allHel,found4,hist,yes:orient.some(P=>{for(let H=0;H<=all;H++)if(pop(H)<h&&!components(H).some(c=>P.every(s=>s&c)))return false;return true})}
 }
 for(let i=0;i<220;i++){let n=4+rng(4),edges=[];for(let v=1;v<n;v++)edges.push([v,rng(v),1+rng(3)]);for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(rng(5)===0)edges.push([u,v,1+rng(3)]);let r=2+rng(3),h=r+rng(Math.max(1,Math.min(2,n-r+1)));analyzeGraph(n,edges,h,r,16)}
 let edges=[];for(let b=0;b<4;b++)for(let p=1;p<4;p++)edges.push([4*b,4*b+p,5]);edges.push([0,4,1],[1,5,1],[8,12,1],[9,13,1],[6,10,1],[7,11,1],[14,2,1],[15,3,1]);let example=analyzeGraph(16,edges,5,5,0,true);check(example.allBij&&!example.allHel&&example.found4&&example.yes,"C4 separation");
 return {domains,closures,strict,persist,graphs,deletions:del,fail,principal:princip,certificates:cert,maxCert,example}
}
console.log(JSON.stringify(run(),null,2));
