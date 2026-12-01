import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
function review(comp,ordinary,main){
 const ck=(b,s)=>{if(!b)throw Error(s)};
 const nums=s=>s.trim().split(",").map(Number);
 const rows=s=>s.split("\n").filter(x=>x.startsWith("|")).map(x=>x.slice(1,-1).split("|").map(y=>y.trim()));
 const pairs=n=>Array.from({length:n},(_,i)=>Array.from({length:n-i-1},(_,j)=>[i,i+j+1])).flat();
 const key=(i,j)=>`${Math.min(i,j)},${Math.max(i,j)}`;
 const verify=(n,k,V,M,S,E,needDistinct=false)=>{
  ck(V.length===n&&(!M||M.length===n),"role length");const R=V.map((v,i)=>M?[v,M[i]]:[v]);let sc=[];
  for(const [i,j] of pairs(n)){const x=key(i,j);if(S.has(x)){const [a,b]=S.get(x);ck(a!==b,"equal incidences");R[i].push(a);R[j].push(b);sc.push(a,b)}else{ck(E.has(x),"missing edge");const c=E.get(x);ck(V[i]!==V[j]&&(!M||M[i]!==M[j]),"adjacent role equal");R[i].push(c);R[j].push(c)}}
  for(const row of R)ck(row.length===k&&new Set(row).size===k&&row.every(c=>Number.isInteger(c)&&c>=0&&c<k),"not palette");
  if(needDistinct)ck(new Set(sc).size===sc.length,"incidence not globally distinct");return new Set(sc).size===sc.length;
 };
 const matching=(n,p,V,M,S,D,needDistinct=true,z=false)=>{const s=new Map(),e=new Map();for(let j=0;j<p;j++)s.set(key(2*j,2*j+1),[S[2*j],S[2*j+1]]);let d=0;for(const [i,j] of pairs(n)){if(s.has(key(i,j)))continue;e.set(key(i,j),z&&j===n-1?i:D[d++])}ck(d===D.length,"direct edge count");return verify(n,n+(M?1:0),V,M,s,e,needDistinct)};
 let ordinaryBlocks=0,local=0,bases=0,moves=0,small=0,cycles=0;
 for(const r of rows(ordinary)){if(/^\d+,\d+$/.test(r[0])){const [n,p]=nums(r[0]);const V=nums(r[1]),S=nums(r[2]),D=nums(r[3]);matching(n,p,V,null,S,D);ordinaryBlocks++;if([6,8,10].includes(n)&&n===2*p+2){const ps=pairs(n).filter(([i,j])=>!(i%2===0&&j===i+1&&i<2*p));const E=new Map(ps.map(([i,j],k)=>[key(i,j),D[k]]));for(let a=0;a<2*p;a+=2)for(let w=2*p;w<n;w++)ck(E.get(key(a,w))!==S[a+1]||E.get(key(a+1,w))!==S[a],"orientation exception")}}}
 matching(2,1,[0,1],null,[1,0],[]);ordinaryBlocks++;
 for(const r of rows(comp)){if(/^[46]$/.test(r[0])&&/^\d+$/.test(r[1])){const g=+r[0],p=+r[1];matching(g+1,p,[...nums(r[2]),g],[...nums(r[3]),g+1],nums(r[4]),nums(r[5]),true,true);local++}}
 matching(3,1,[3,0,2],[1,2,3],[2,3],[],true,true);local++;
 const tables=rows(comp),tups=new Map(),roles=new Map(),steps=new Map();for(const r of tables){if(!/^\d+$/.test(r[0]))continue;const n=+r[0];if(n<9)continue;if(r[1].startsWith("(")&&(r[1].includes(",V")||r[1].includes(",M")))steps.set(n,[...r[1].matchAll(/\((\d+),(\d+),([VM])\)/g)].map(m=>[+m[1],+m[2],m[3]]));else if(r[1].startsWith("("))tups.set(n,[...r[1].matchAll(/\(([\d,]+)\)/g)].map(m=>nums(m[1])));else if(r.length===3&&/^\d/.test(r[1]))roles.set(n,[nums(r[1]),nums(r[2])]);}
 for(const [n,T] of tups){const [V,M]=roles.get(n),S=new Map(),E=new Map(pairs(n).map(([i,j])=>[key(i,j),(i+j)%n]));for(const [a,b,v,u,p,q] of T){S.set(key(a,b),a<b?[(a+u)%n,2*b%n]:[2*b%n,(a+u)%n]);E.delete(key(a,b));E.set(key(b,v),n);E.set(key(a,u),n);if(p!==undefined)E.set(key(p,q),n)}ck(verify(n,n+1,V,M,S,E,true),"base distinct");bases++;let used=new Set(T.flatMap(x=>x.slice(0,2)));for(const [i,j,R] of steps.get(n)){ck(!used.has(i)&&!used.has(j),"move endpoints");const r=R==="V"?V:M,c=E.get(key(i,j)),old=r[j];ck(!r.includes(c),"move color used");r[j]=c;E.delete(key(i,j));S.set(key(i,j),i<j?[c,old]:[old,c]);used.add(i);used.add(j);const distinct=verify(n,n+1,V,M,S,E);if(n===11&&S.size===3)ck(distinct,"11 extension distinct");moves++}}
 for(const r of rows(ordinary)){if(!/^(?:\d\d)(?: \d\d)*$/.test(r[0]))continue;const G=r[0].split(" ").map(x=>key(+x[0],+x[1]));const v=nums(r[1]),ec=nums(r[2]),E=[];let z=4,l=0;for(const [i,j] of pairs(4)){if(G.includes(key(i,j))){E.push([i,z,ec[l++]],[j,z,ec[l++]]);z++}else E.push([i,j,ec[l++]])}ck(z===v.length&&l===ec.length,"small graph counts");const R=v.map(c=>[c]);for(const [i,j,c] of E){ck(v[i]!==v[j],"small vertex equal");R[i].push(c);R[j].push(c)}for(const r of R)ck(new Set(r).size===r.length&&r.every(x=>x>=0&&x<4),"small row");small++}
 function cycle(s,avd,k){const a=s.trim().split(/[, ]+/).map(Number),l=a.length;ck(a.every(x=>x>=0&&x<k),"cycle range");for(let i=0;i<l;i++)ck(a[i]!==a[(i+1)%l]&&a[i]!==a[(i+2)%l],"cycle proper");if(avd)for(let i=0;i<l;i+=2){const R=j=>[a[(j-1+l)%l],a[j%l],a[(j+1)%l]].sort().join(",");ck(R(i)!==R(i+2),"cycle avd")}cycles++}
 for(const r of rows(main))if(/^[3456]$/.test(r[0]))cycle(r[1],true,5);
 cycle("0 1 2 0 3 1 2 3",true,4);cycle("0 1 2 3 0 1 2 3",false,4);cycle("0 1 2 0 1 3 0 2 1 3",false,4);
 const counts={ordinaryBlocks,local,bases,moves,small,cycles};ck(ordinaryBlocks===11&&local===6&&bases===5&&moves===18&&small===9&&cycles===7,"expected counts "+JSON.stringify(counts));
 return counts
}
const dir=path.join(path.dirname(fileURLToPath(import.meta.url)), '../im-results');
const read=name=>fs.readFileSync(path.join(dir,name),'utf8');
console.log(review(read('matching-threshold-agent2.md'),read('ordinary-total-classification-agent2.md'),read('all-central-graphs-agent2.md')));
