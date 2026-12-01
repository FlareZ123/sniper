// Construct every deletion coloring of explicit minimal forbidden families.
// Run node minimal-forbidden-families-agent24.js
const main=function main(){
function assert(x,m){if(!x)throw Error(m)}
function adj(n,es){const a=Array.from({length:n},()=>[]);es.forEach(([u,v],k)=>{a[u].push([v,k]);a[v].push([u,k])});return a}
function proper(n,es,q,skip=-1){let a=adj(n,es),c=Array(n).fill(-1);function rec(left){if(!left)return true;let u=-1,best=-1,mask=0;for(let i=0;i<n;i++)if(c[i]<0){let s=0;for(const [v,k] of a[i])if(k!==skip&&c[v]>=0)s|=1<<c[v];let sat=0;for(let t=s;t;t>>=1)sat+=t&1;let score=sat*(n+1)+a[i].length;if(score>best){best=score;u=i;mask=s}}let max=0;for(let i=0;i<n;i++)max=Math.max(max,c[i]+1);for(let z=0;z<Math.min(q,max+1);z++)if(!(mask&(1<<z))){c[u]=z;if(rec(left-1))return true;c[u]=-1}return false}return rec(n)?c:null}
function capacity(n,es,c,q,r,skip=-1){let a=Array.from({length:n},()=>Array(q).fill(0));for(let k=0;k<es.length;k++)if(k!==skip){let [u,v]=es[k];if(++a[u][c[v]]>r||++a[v][c[u]]>r)return false}return true}
function hajos(q,k){let n=q+1,es=[],high=new Set();for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);let a=0,b=1;for(let s=1;s<k;s++){let i=es.findIndex(([u,v])=>(u===a&&v===b)||(u===b&&v===a));assert(i>=0,"join edge");es.splice(i,1);const fresh=[a,...Array.from({length:q},(_,j)=>n+j)],c=fresh[1];for(let i=0;i<=q;i++)for(let j=i+1;j<=q;j++)if(!(i===0&&j===1))es.push([fresh[i],fresh[j]]);es.push([b,c]);high.add(a);b=a;a=fresh[2];n+=q}
assert(es.every(([u,v])=>!high.has(u)||!high.has(v)),"marked independence");let deg=adj(n,es).map(a=>a.length);assert(deg.every((d,i)=>d===(high.has(i)?2*q-2:q)),"degrees");return {n,es,high}}
function edgeGroup(n,es,q){let all=es.map(e=>e.slice()),d=adj(n,es).map(a=>a.length),odd=[];d.forEach((v,i)=>{if(v%2)odd.push(i)});for(let i=0;i<odd.length;i+=2)all.push([odd[i],odd[i+1]]);
let a=adj(n,all),used=Array(all.length).fill(false),arc=Array(all.length);
for(let s=0;s<n;s++){let stack=[s];while(stack.length){let u=stack[stack.length-1];while(a[u].length&&used[a[u][a[u].length-1][1]])a[u].pop();if(!a[u].length){stack.pop();continue}let [v,k]=a[u].pop();used[k]=true;arc[k]=[u,v];stack.push(v)}}
let arcs=arc.slice(0,es.length),out=Array(n).fill(0),inn=Array(n).fill(0),D=q-1;for(const [u,v] of arcs){out[u]++;inn[v]++}assert(out.concat(inn).every(x=>x<=D),"orientation");
let L=[],R=[];for(let i=0;i<n;i++){for(let j=out[i];j<D;j++)L.push(i);for(let j=inn[i];j<D;j++)R.push(i)}assert(L.length===R.length,"deficit");for(let i=0;i<L.length;i++)arcs.push([L[i],R[i]]);
let colors=Array(arcs.length).fill(-1);
for(let z=0;z<D;z++){let by=Array.from({length:n},()=>[]);arcs.forEach(([u,v],i)=>{if(colors[i]<0)by[u].push([v,i])});let mate=Array(n).fill(-1);function aug(u,seen){for(const [v,i] of by[u])if(!seen[v]){seen[v]=true;if(mate[v]<0||aug(arcs[mate[v]][0],seen)){mate[v]=i;return true}}return false}for(let u=0;u<n;u++)assert(aug(u,Array(n).fill(false)),"matching");for(const i of mate)colors[i]=z}
return colors.slice(0,es.length)}
function gadget(q,r,k){let {n,es:H,high}=hajos(q,k),N=n,F=[],meta=[],gadgets=[],A=Array(n).fill(-1),counts=Array.from({length:n},()=>Array(q).fill(0)),colors=edgeGroup(n,H,q);function newV(c=-1){A.push(c);return N++}function add(u,v,e,j=-1,side=-1,s=-2){F.push([u,v]);meta.push({e,j,side,s})}
for(let e=0;e<H.length;e++){let [x,y]=H[e];if(high.has(x))[x,y]=[y,x];let z=newV(colors[e]);counts[x][colors[e]]++;counts[y][colors[e]]++;gadgets.push({x,y,z,eq:[]});add(z,x,e);add(z,y,e);for(let j=0;j<r-1;j++){let cp=newV(),p=newV(),pp=newV(0),S=Array.from({length:q*r-1},()=>newV());gadgets[e].eq.push({cp,p,pp,S});add(z,cp,e);add(p,x,e,j,0,-1);add(pp,cp,e,j,1,-1);for(let s=0;s<S.length;s++){add(p,S[s],e,j,0,s);add(pp,S[s],e,j,1,s)}}}
for(const {x,eq} of gadgets)for(const {p} of eq){let c=counts[x].findIndex(x=>x<r);assert(c>=0,"capacity assign");A[p]=c;counts[x][c]++}
assert(adj(N,F).every(a=>a.length<=q*r),"max degree");
let Hcol=H.map((_,e)=>proper(n,H,q,e));assert(Hcol.every(c=>c!==null),"critical deletions");assert(proper(n,H,q)===null,"H noncolorable");
for(let f=0;f<F.length;f++){const m=meta[f],c=A.slice(),old=Hcol[m.e];for(let i=0;i<n;i++)c[i]=old[i];for(let e=0;e<gadgets.length;e++){const {x,eq}=gadgets[e];for(let j=0;j<eq.length;j++){let {cp,S}=eq[j],xc=c[x],pc=xc,def=xc,forced=-1,fc=-1;if(m.e===e&&m.j===j){pc=(xc+1)%q;def=m.side===0?pc:xc;if(m.s>=0){forced=m.s;fc=m.side===0?xc:pc}}
c[cp]=pc;let rem=Array(q).fill(r);rem[def]--;if(forced>=0){c[S[forced]]=fc;rem[fc]--;assert(rem[fc]>=0,"forced aux")};for(let s=0;s<S.length;s++)if(s!==forced){let z=rem.findIndex(x=>x>0);assert(z>=0,"aux fill");rem[z]--;c[S[s]]=z}
}}assert(c.every(z=>z>=0&&z<q),"all colored");assert(capacity(N,F,c,q,r,f),JSON.stringify({q,r,k,f,m}));}
return {q,r,k,n:H.length,N,edges:F.length,deletions:F.length}}
function single(q,p){let n=2*p+1,x=2*p,edges=[],baseColors=[];for(let i=0;i<p;i++)for(let s=0;s<q;s++){if(i===0&&s===0)continue;edges.push([i,p+(i+s)%p]);baseColors.push(s)}edges.push([0,x],[x,p]);baseColors.push(0,0);
let F=[];edges.forEach(([u,v],e)=>F.push([u,n+e],[v,n+e]));assert(edges.length===q*p+1,"overfull");
for(let e=0;e<edges.length;e++){let ec=baseColors.slice();if(e<edges.length-2){let j=ec[e]===0?1:ec[e],a=adj(n,edges),prev=-1,u=x;for(;;){let hit=a[u].find(([v,k])=>k!==e&&v!==prev&&(baseColors[k]===0||baseColors[k]===j));if(!hit)break;let [v,k]=hit;ec[k]=ec[k]===0?j:0;prev=u;u=v;assert(u!==x,"cycle unbroken")}}let vc=proper(n,edges,q,e);assert(vc,"vertex critical deletion");for(let t=0;t<2;t++){let other=edges[e][1-t],used=new Set();edges.forEach(([u,v],k)=>{if(k!==e&&(u===other||v===other))used.add(ec[k])});let z=Array.from({length:q},(_,i)=>i).find(i=>!used.has(i));assert(z!==undefined,"stub");let c=vc.concat(ec);c[n+e]=z;assert(capacity(n+edges.length,F,c,q,1,2*e+t),JSON.stringify({q,p,e,t}))}}
return {q,p,N:n+edges.length,edges:F.length,deletions:F.length}}
const runs=[];for(let q=2;q<=5;q++){for(const p of [5,7,11].filter(p=>p>=q))runs.push(single(q,p));for(let r=2;r<=3;r++)for(let k=1;k<=(q===5?2:4);k++)runs.push(gadget(q,r,k))}
return {cases:runs.length,deletions:runs.reduce((a,b)=>a+b.deletions,0),maxOrder:Math.max(...runs.map(r=>r.N)),runs}
};
console.log(JSON.stringify(main(),null,2));
