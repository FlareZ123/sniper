// Independent Agent28 exact reconstruction and rank-two minimality census, 2026-12-04.
// Run with Node.js, no dependencies.

function comb(n,k,a=[],s=0,out=[]){if(!k){out.push(a);return out}for(let j=s;j<=n-k;j++)comb(n,k-1,[...a,j],j+1,out);return out}

function trees(n,E){return comb(E.length,E.length-n+1).filter(d=>{let par=Array.from({length:n},(_,i)=>i),rt=x=>par[x]===x?x:rt(par[x]);for(let i=0;i<E.length;i++)if(!d.includes(i)){let[a,b]=E[i];a=rt(a);b=rt(b);if(a===b)return false;par[a]=b}return new Set(par.map((_,i)=>rt(i))).size===1})}

function jaeger(E,R,base,ts){let J=[];for(let D of ts){let[v,e]=base,T=new Map;for(let t=0;t<2*E.length;t++){let key=v*E.length+e;if(T.has(key))throw Error("repeat");T.set(key,t);if(!D.includes(e))v=E[e][0]+E[e][1]-v;let s=R[v];e=s[(s.indexOf(e)+1)%s.length]}if(v!==base[0]||e!==base[1]||T.size!==2*E.length)throw Error("tour");if(D.every(e=>T.get(E[e][0]*E.length+e)<T.get(E[e][1]*E.length+e)))J.push(D)}return J}

function nonface(n,E,C,D){let par=Array.from({length:n},(_,i)=>i),rt=x=>par[x]===x?x:rt(par[x]);for(let i=0;i<E.length;i++)if(!C.includes(i)&&!D.includes(i)){let[a,b]=E[i];par[rt(a)]=rt(b)}let adj=Array.from({length:n},()=>[]);for(let i=0;i<E.length;i++){let[a,b]=E[i];if(D.includes(i)&&!C.includes(i))adj[rt(a)].push(rt(b));if(C.includes(i)&&!D.includes(i))adj[rt(b)].push(rt(a))}let st=Array(n).fill(0);function visit(v){if(st[v]===1)return true;if(st[v]===2)return false;st[v]=1;for(let w of adj[v])if(visit(w))return true;st[v]=2;return false}return adj.some((_,i)=>visit(i))}

function greedoid2(J){let B=new Set(J.map(a=>a.join(","))),V=[...new Set(J.flat())],has=(a,b)=>a!==b&&B.has([a,b].sort((a,b)=>a-b).join(","));let S=V.filter(v=>J.every(b=>b.includes(v)||b.some(w=>has(v,w))));return {ok:J.every(b=>b.some(v=>S.includes(v))),S}}

function allGreedoid(J){let B=J.map(b=>b.reduce((x,i)=>x|(1<<i),0)),U=[...new Set(B.flatMap(b=>{let a=[];for(let s=(b-1)&b;s;s=(s-1)&b)a.push(s);return a}))],pc=x=>{let z=0;for(;x;x&=x-1)z++;return z},acc=0,ok=0;for(let i=0;i<1<<U.length;i++){let F=new Set([0,...B,...U.filter((_,j)=>i>>j&1)]);if([...F].some(s=>s&&![...Array(8).keys()].some(j=>(s>>j&1)&&F.has(s^(1<<j)))))continue;acc++;if([...F].every(x=>[...F].every(y=>pc(x)<=pc(y)||[...Array(8).keys()].some(j=>(x>>j&1)&&!(y>>j&1)&&F.has(y|(1<<j))))))ok++}return {n:1<<U.length,acc,ok}}

function perm(a){return a.length===0?[[]]:a.flatMap((x,i)=>perm(a.filter((_,j)=>i!==j)).map(p=>[x,...p]))}

function assert(x,msg){if(!x)throw Error(msg)}

function main(print){
 {let n=6,E=[[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3],[2,4]],R=[[0,1,2],[3,4,5],[6,7],[6,3,0],[4,7,1],[2,5]],T=trees(n,E),J=jaeger(E,R,[4,1],T),bad=comb(J.length,2).filter(([i,j])=>nonface(n,E,J[i],J[j])),g=allGreedoid(J);assert(T.length===36&&J.map(x=>x.join("")).join(",")==="023,027,034,247,347"&&bad.length===0&&g.n===32768&&g.acc===6033&&g.ok===0,"forward");print({forward:{trees:T.length,J,bad,g}})}
 {let n=9,E=[[2,0],[1,2],[3,0],[1,3],[4,0],[5,4],[6,5],[7,6],[7,8],[8,1]],R=[[0,2,4],[1,3,9],[0,1],[2,3],[4,5],[5,6],[6,7],[7,8],[8,9]],T=trees(n,E),J=jaeger(E,R,[8,9],T),bad=comb(J.length,2).filter(([i,j])=>nonface(n,E,J[i],J[j])),g=greedoid2(J);assert(T.length===28&&J.map(x=>x.join("")).join(",")==="02,03,08,12,13,18,29,39"&&bad.length===4&&g.ok,"reverse");print({reverse:{trees:T.length,J,bad:bad.map(([i,j])=>[J[i],J[j]]),g}})}
 let expected=[[468,12],[912,96],[1816,232],[3560,760],[3576,456]],ix=0,total=0;
 function census(n,E,R,T,orients,ribbons){let cnt={};for(let e of orients)for(let r of ribbons)for(let v=0;v<n;v++)for(let b of r[v]){let J=jaeger(e,r,[v,b],T);assert(J.length>0,"empty Jaeger set");let g=greedoid2(J),bad=comb(J.length,2).some(([i,j])=>nonface(n,e,J[i],J[j])),k=[g.ok,bad].join();cnt[k]=(cnt[k]||0)+1;total++}return cnt}
 for(let L of [[2,2,2],[1,3,3],[2,2,4],[1,3,5],[3,3,3]]){let n=2,E=[];for(let l of L){let v=[0,...Array.from({length:l-1},()=>n++),1];for(let i=0;i<l;i++)E.push([v[i],v[i+1]])}let R=Array.from({length:n},(_,v)=>E.map((e,i)=>e.includes(v)?i:-1).filter(i=>i>=0)),T=trees(n,E),O=[],Rs=[];for(let mask=0;mask<1<<E.length;mask++){let off=0,ds=L.map(l=>{let sum=0;for(let j=0;j<l;j++)sum+=(mask>>off++&1)?1:-1;return sum});if(new Set(ds).size===1)O.push(E.map((ab,i)=>mask>>i&1?ab:[...ab].reverse()))}for(let rmask=0;rmask<4;rmask++)Rs.push(R.map((es,i)=>i<2&&rmask>>i&1?[es[0],es[2],es[1]]:es));let cnt=census(n,E,R,T,O,Rs),ex=expected[ix++];assert(Object.keys(cnt).length===2&&cnt["true,false"]===ex[0]&&cnt["false,true"]===ex[1],"theta "+L);print({L,cnt})}
 {let E=[[0,1],[1,2],[2,3],[3,0],[0,4],[4,5],[5,6],[6,0]],n=7,R=Array.from({length:n},(_,v)=>E.map((e,i)=>e.includes(v)?i:-1).filter(i=>i>=0)),T=trees(n,E),O=[];for(let i of comb(4,2))for(let j of comb(4,2)){let m=new Set([...i,...j.map(x=>4+x)]);O.push(E.map((ab,k)=>m.has(k)?ab:[...ab].reverse()))}let Rs=perm(R[0].slice(1)).map(p=>[[R[0][0],...p],...R.slice(1)]),cnt=census(n,E,R,T,O,Rs);assert(Object.keys(cnt).length===2&&cnt["true,false"]===2976&&cnt["false,true"]===480,"figure-eight");print({figureEight:{cnt}})}
 assert(total===15344,"total");print({total,status:"PASS"})
}

main(x => console.log(JSON.stringify(x)));
