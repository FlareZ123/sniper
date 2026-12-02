function assert(ok,msg){if(!ok)throw Error(msg)}

function subsets(a,k){if(k===0)return [[]];if(a.length<k)return [];return subsets(a.slice(1),k-1).map(s=>[a[0],...s]).concat(subsets(a.slice(1),k))}

function adj(x,y){return x[0]!==y[0]&&x[1]!==y[1]}

function privateAll(S,T){return S.every(x=>T.some(y=>adj(x,y)&&S.every(z=>z===x||!adj(z,y))))}

function vTypes(x,y){const L=[[0,0]],R=[];for(let a=1;a<x;a++)L.push([a,0]);for(let b=1;b<y;b++)L.push([0,b]);for(let a=0;a<x;a++)for(let b=0;b<y;b++)if(a||b)R.push([a,b]);return [L,R]}

function kind(x){return x[0]?(x[1]?"I":"X"):(x[1]?"Y":"O")}

function predictedL(S){if(S.length<=2)return true;const k=S.map(kind);return k.includes("X")&&k.includes("Y")}

function predictedR(S){const k=S.map(kind),x=k.filter(c=>c==="X").length,y=k.filter(c=>c==="Y").length,ii=S.filter(v=>kind(v)==="I");if(x>1||y>1)return false;if(S.length<=2)return true;if(x===1&&y===1)return true;if(x===1&&ii.length===2)return ii[0][1]===ii[1][1];if(y===1&&ii.length===2)return ii[0][0]===ii[1][0];return false}

function localTables(){let checks=0;for(let a=3;a<=5;a++)for(let b=3;b<=5;b++){let [L,R]=vTypes(a,b);for(let n=1;n<=3;n++){for(const S of subsets(L,n)){assert(privateAll(S,R)===predictedL(S),"left table");checks++}for(const S of subsets(R,n)){assert(privateAll(S,L)===predictedR(S),"right table");checks++}}}return checks}

function capacityValid(S,T,L,R,leftCap,rightCap){return S.every(x=>T.some(y=>adj(x,y)))&&T.every(y=>S.some(x=>adj(x,y)))&&S.every(x=>R.some(y=>(rightCap(y)>1||!T.includes(y))&&adj(x,y)&&S.every(z=>z===x||!adj(z,y))))&&T.every(y=>L.some(x=>(leftCap(x)>1||!S.includes(x))&&adj(x,y)&&T.every(z=>z===y||!adj(x,z))))}

function misaligned(){const L=[[0,1],[0,2],[1,1],[2,1]],R=[[0,0],[0,2],[1,0],[2,0]];let checked=0;for(const m of [1,2,7]){let count=0;for(let a=1;a<4;a++)for(const S of subsets(L,a))for(const T of subsets(R,4-a)){
const got=capacityValid(S,T,L,R,()=>m,()=>1);const li=S.map(x=>L.indexOf(x)),ri=T.map(y=>R.indexOf(y));const expect=a===2&&li.some(i=>i<2)&&li.some(i=>i>=2)&&ri.some(i=>i<2)&&ri.some(i=>i>=2)&&li.find(i=>i>=2)!==ri.find(i=>i>=2);assert(got===expect,"misaligned pattern");if(got)count+=m*m;checked++}assert(count===8*m*m,"misaligned count")}return checked}

function downsets(d){const n=1<<d,res=[];for(let mask=0;mask<(1<<n);mask++){let ok=true;for(let a=0;a<n&&ok;a++)if((mask>>a)&1)for(let i=0;i<d;i++)if((a>>i)&1&&!((mask>>(a^(1<<i)))&1)){ok=false;break}if(ok)res.push(Array.from({length:n},(_,a)=>a).filter(a=>(mask>>a)&1))}return res}

function components(U,d){const unvisited=new Set(U),res=[];while(unvisited.size){const u=unvisited.values().next().value,stack=[u],H=[];unvisited.delete(u);while(stack.length){const a=stack.pop();H.push(a);for(let i=0;i<d;i++){let b=a^(1<<i);if(unvisited.delete(b))stack.push(b)}}res.push(H)}return res}

function popcount(a){let n=0;while(a){a&=a-1;n++}return n}

function checkComponents(U,d,nonbinary){let full=(1<<d)-1,set=new Set(U),comps=components(U,d),id=new Map(comps.flatMap((H,j)=>H.map(a=>[a,j])));for(const H of comps){const I=H.reduce((a,b)=>a&b,full),J=H.reduce((a,b)=>a|b,0),m=H.length;assert(popcount(I^J)<=m-1,"active coordinate bound");if(nonbinary){let dual=id.get(H[0]^full);assert(dual!==undefined&&H.every(a=>id.get(a^full)===dual),"dual component");if(dual===id.get(H[0]))assert(m>=2*d,"self-dual lower bound")}}
for(const a of U)for(const b of U)if((a&b)===a){assert(id.get(a)===id.get(b),"comparable component");for(let c=0;c<=full;c++)if((a&c)===a&&(c&b)===c)assert(set.has(c),"convexity")}
if(nonbinary){for(const a of U)for(const b of U)if((a|b)===full)assert(id.get(a^full)===id.get(b),"nonbinary orbit edge")}
return comps.length}

function decomposition(){let nonbinary=0,binary=0,componentsChecked=0;for(let d=1;d<=4;d++){const full=(1<<d)-1,all=Array.from({length:full+1},(_,a)=>a),ds=downsets(d);for(const F of ds){const f=new Set(F);if(F.some(a=>f.has(a^full)))continue;const U=all.filter(a=>!f.has(a)&&!f.has(a^full));componentsChecked+=checkComponents(U,d,true);nonbinary++}
for(const F of ds)for(const G of ds){const f=new Set(F),g=new Set(G);if(F.some(a=>g.has(a^full)))continue;const U=all.filter(a=>!f.has(a)&&!g.has(a^full));componentsChecked+=checkComponents(U,d,false);binary++}}return{nonbinary,binary,componentsChecked}}
console.log(JSON.stringify({localTableChecks:localTables(),misalignedChecks:misaligned(),...decomposition()},null,2));
