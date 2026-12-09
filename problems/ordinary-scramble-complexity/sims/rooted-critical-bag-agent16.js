// Agent 16, exact finite diagnostics. Run: node critical-bag-agent16.js
// No claim of polynomial-time exact decision: component CSP and elimination search are exponential.
function pop(x){let c=0;while(x){x&=x-1;c++}return c}

function components(mask,a){let out=[];while(mask){let c=mask&-mask,f=c;while(f){let b=f&-f;f^=b;let v=31-Math.clz32(b);let q=a[v]&mask&~c;c|=q;f|=q}out.push(c);mask^=c}return out}

function graphs(n,callback,maxDegree=3){let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);let a=Array(n).fill(0),d=Array(n).fill(0);function f(q){if(q===pairs.length){if(components((1<<n)-1,a).length===1)callback(a.slice());return}f(q+1);let [u,v]=pairs[q];if(d[u]<maxDegree&&d[v]<maxDegree){d[u]++;d[v]++;a[u]|=1<<v;a[v]|=1<<u;f(q+1);d[u]--;d[v]--;a[u]^=1<<v;a[v]^=1<<u}}f(0)}

function edgeCut(a,s){let full=(1<<a.length)-1,es=[];for(let i=0;i<a.length;i++)if(s&(1<<i)){let t=a[i]&(full^s);while(t){let b=t&-t;t^=b;es.push([i,31-Math.clz32(b)])}}return es}

function cutBagInfo(a,k){let full=(1<<a.length)-1,crit=new Set(),cheap=[],stats=[0,0,0];for(let s=1;s<full;s++)if(s&1){let e=edgeCut(a,s),m=e.length;if(m>=k)continue;cheap.push(s);if(m!==k-1)continue;let dl=Array(a.length).fill(0),dr=dl.slice();for(let [u,v] of e){dl[u]++;dr[v]++}let L=Math.max(...dl),R=Math.max(...dr);if(L>1&&R>1){stats[2]++;continue}if(L===1&&R===1){stats[0]++;for(let j=0;j<m;j++)for(let mask=0;mask<(1<<m);mask++)if(!(mask&(1<<j))){let z=0;for(let i=0;i<m;i++){let [u,v]=e[i];z|=i===j?(1<<u)|(1<<v):1<<((mask&(1<<i))?v:u)}crit.add(z)}}else{stats[1]++;let other=0;for(let [u,v] of e)other|=1<<(L>1?v:u);let d=L>1?dl:dr;for(let i=0;i<d.length;i++)if(d[i]>1)crit.add(other|(1<<i))}}return {crit,cheap,stats}}

function touch(x,y,a){if(x&y)return true;let z=x;while(z){let b=z&-z;z^=b;if(a[31-Math.clz32(b)]&y)return true}return false}

function solveDomains(domains,compatible){if(domains.some(x=>x.length===0))return false;let uniq=new Map();for(let d of domains){let z=d.slice().sort((x,y)=>x-y);uniq.set(z.join(","),z)}domains=[...uniq.values()];let memo=new Map();function ok(u,v){let a=Math.min(u,v),b=Math.max(u,v),key=a*65536+b;if(!memo.has(key))memo.set(key,compatible(u,v));return memo.get(key)}function dfs(ds){if(!ds.length)return true;let i=0;for(let j=1;j<ds.length;j++)if(ds[j].length<ds[i].length)i=j;for(let v of ds[i]){let n=[];let good=true;for(let j=0;j<ds.length;j++)if(j!==i){let d=ds[j].filter(w=>ok(v,w));if(!d.length){good=false;break}n.push(d)}if(good&&dfs(n))return true}return false}return dfs(domains)}

function decompose(a,allowed){let n=a.length,full=(1<<n)-1;let memo=new Map();function f(rem){if(rem===0)return true;if(memo.has(rem))return memo.get(rem);let gone=full^rem;let g=Array(n).fill(0),gc=components(gone,a);for(let i=0;i<n;i++)if(rem&(1<<i)){g[i]=a[i]&rem;for(let c of gc)if(a[i]&c){let z=c;while(z){let b=z&-z;z^=b;g[i]|=a[31-Math.clz32(b)]&rem}}g[i]&=~(1<<i)}for(let i=0;i<n;i++)if((rem&(1<<i))&&allowed(g[i]|(1<<i))&&f(rem^(1<<i))){memo.set(rem,true);return true}memo.set(rem,false);return false}return f(full)}

function exact(a,k){let n=a.length,full=(1<<n)-1;let {crit,cheap,stats}=cutBagInfo(a,k);let domains=[];for(let d=0;d<=full;d++)if(pop(d)===k-1)domains.push(components(full^d,a));let sep=(x,y)=>!cheap.some(s=>((x&s)===x&&(y&s)===0)||((y&s)===y&&(x&s)===0));let sn=solveDomains(domains,sep);let br=solveDomains(domains.concat([...crit].map(z=>components(full^z,a))), (x,y)=>touch(x,y,a));let dec=decompose(a,z=>pop(z)<k||crit.has(z));return {sn,br,dec,stats,crit:crit.size}}

function randomGraph(n,rng){let a=Array(n).fill(0);for(let i=1;i<n;i++){let cand=[];for(let j=0;j<i;j++)if(pop(a[j])<3)cand.push(j);let j=cand[Math.floor(rng()*cand.length)];a[i]|=1<<j;a[j]|=1<<i}let p=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(!(a[i]&(1<<j)))p.push([i,j]);for(let i=p.length-1;i>0;i--){let j=Math.floor(rng()*(i+1));[p[i],p[j]]=[p[j],p[i]]}let prob=.5+.5*rng();for(let [i,j] of p)if(pop(a[i])<3&&pop(a[j])<3&&rng()<prob){a[i]|=1<<j;a[j]|=1<<i}return a}

function coverReach(L,R,edges){let n=L+R,m=edges.length,dl=Array(L).fill(0),dr=Array(R).fill(0);if(!m)return {connected:true,predicted:true};let s=0,t=0;for(let [u,v] of edges){dl[u]++;dr[v-L]++;s|=1<<u;t|=1<<v}let full=s|t,seen=new Set([s]),q=[s];for(let i=0;i<q.length;i++){let a=q[i];for(let u=0;u<n;u++)if(full&(1<<u)){let b=a^(1<<u);if(pop(b)>m||seen.has(b)||edges.some(([x,y])=>!(b&((1<<x)|(1<<y)))))continue;seen.add(b);q.push(b)}}return {connected:seen.has(t),predicted:Math.max(...dl)>1&&Math.max(...dr)>1}}


function exampleChecks(){
 const disj=[152,4616,608,259,1089,2180,4116,1057,10248,2054,8336,800,8258,5376],F=(1<<14)-1;
 let eggs=[];for(let e=1;e<=F;e++)if(pop(e)===3&&components(e,disj).length===1&&(e&1169)!==e&&(e&2596)!==e)eggs.push(e);
 let cheap=cutBagInfo(disj,5).cheap, types={};for(let c of cheap){let s=pop(c)<=7?c:F^c;let key=pop(s)+"/"+edgeCut(disj,s).length;types[key]=(types[key]||0)+1;if(eggs.some(e=>(e&c)===e)&&eggs.some(e=>!(e&c)))throw Error("cut");}
 if(JSON.stringify(types)!==JSON.stringify({"1/3":14,"2/4":21,"4/4":2})) {if(types["1/3"]!==14||types["2/4"]!==21||types["4/4"]!==2||Object.keys(types).length!==3)throw Error("cut types");}
 let allD=0;for(let d=0;d<=F;d++)if(pop(d)===4){allD++;if(!eggs.some(e=>!(e&d)))throw Error("hitting");}
 function widthOrder(a,order){let g=a.slice(),rem=(1<<a.length)-1,max=0;for(let i of order){let nb=g[i]&rem;max=Math.max(max,pop(nb));for(let b=nb;b;b&=b-1){let v=31-Math.clz32(b&-b);g[v]|=nb^(1<<v);}rem^=1<<i;}return max;}
 if(widthOrder(disj,[0,1,2,4,7,8,10,11,5,3,6,9,12,13])!==4||eggs.length!==34||allD!==1001)throw Error("gap");
 const unsafe=[14,145,41,69,98,148,152,98],Z=216;
 const branches=[64,13,18,160];if(!cutBagInfo(unsafe,4).crit.has(Z)||branches.some(c=>components(c,unsafe).length!==1||pop(c&Z)!==1||branches.some(d=>c!==d&&(c&d||!touch(c,d,unsafe)))))throw Error("unsafe bramble");
 let fill=unsafe.map((r,i)=>Z&(1<<i)?r|(Z^(1<<i)):r),minor=[8,16,128,3,36];if(minor.some(c=>components(c,fill).length!==1||minor.some(d=>c!==d&&(c&d||!touch(c,d,fill)))))throw Error("K5 minor");
 if(widthOrder(unsafe,[0,2,3,4,1,5,6,7])!==3)throw Error("unsafe width");
 const a=[14,49,49,49,14,14],crit=cutBagInfo(a,4).crit,es=[[0,1],[0,2],[0,3],[1,4],[1,5],[2,4],[2,5],[3,4],[3,5]];
 function border(ps){let b=0;for(let u=0;u<6;u++)if(ps.filter(p=>es.some(([v,w],i)=>(v===u||w===u)&&(p&(1<<i)))).length>1)b|=1<<u;return b;}
 if([border([157,354]),border([143,336,32]),border([141,370]),border([159,320,32])].join()!=="57,30,27,60"||!crit.has(57)||!crit.has(30)||crit.has(27)||crit.has(60))throw Error("pushing");
 let c5=[18,5,10,20,9],A=new Set([11,21,22,25,26,28]),domains=[...A].map(z=>components(31^z,c5));
 if(decompose(c5,z=>pop(z)<=2||A.has(z))||solveDomains(domains,(x,y)=>touch(x,y,c5)))throw Error("allowed bag dual");
 let rt=[70,145,25,100,38,152,137,98],m=[65,130,12,48],cuts=cutBagInfo(rt,4).cheap;
 if(cuts.length!==8||m.some(x=>components(x,rt).length!==1)||components(255^25,rt).sort((a,b)=>a-b).join()!=="4,226"||components(255^145,rt).sort((a,b)=>a-b).join()!=="2,108")throw Error("root trace");
 return {disjointGap:{eggs:eggs.length,deletions:allD,cheapCutTypes:types},unsafe:true,pushing:false,arbitraryDual:false,rootTrace:false};
}
function sample(){
let seed=64123457;let rng=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)/4294967296};let tests=0,yes=0,triple=0,falseP=0,noTrace=0,arcFalse=0,traceGraphFalse=0,graphsN=0;let examples={};
function test(a,k) {
 const n=a.length,F=(1<<n)-1; const {cheap}=cutBagInfo(a,k), ds=[];
 for(let d=0;d<=F;d++)if(pop(d)===k-1)ds.push([d,components(F^d,a)]);
 let sets=[...new Set(ds.flatMap(x=>x[1]))];let req=new Map();
 for(let c of sets){let u=0n,v=0n;for(let i=0;i<cheap.length;i++){let s=cheap[i];if((c&s)===c)u|=1n<<BigInt(i);else if((c&s)===0)v|=1n<<BigInt(i)}req.set(c,[u,v]);}
 function compatible(c,d){let [u,v]=req.get(c),[x,y]=req.get(d);return !(u&y||v&x)}
 function arc(dd){let domains=dd.map(x=>x.slice()),changed=true;while(changed){changed=false;for(let i=0;i<domains.length;i++)for(let j=0;j<domains.length;j++)if(i!==j){let o=domains[i],q=o.filter(c=>domains[j].some(d=>compatible(c,d)));if(!q.length)return null;if(q.length!==o.length){domains[i]=q;changed=true}}}return domains;}
 function uniq(dom){let m=new Map();for(let x of dom){let y=x.slice().sort((a,b)=>a-b);m.set(y.join(","),y)}return [...m.values()]}
 let graphYes=false,traceYes=false;
 for(let X=0;X<=F;X++)if(pop(X)===k){
   tests++;
   let privateP=[];for(let b=X;b;b&=b-1){let x=b&-b;privateP.push(components(F^(X^x),a).find(c=>c&x))}
   if(privateP.some(c=>privateP.some(d=>!compatible(c,d))))continue;
   let dd=[];let bad=false;let maxdom=0;
   for(let [d,cs] of ds){let eligible=cs.filter(c=>c&X).filter(c=>{let N=0;for(let b=c;b;b&=b-1)N|=a[31-Math.clz32(b&-b)];N&=F^c;return pop(N)+pop(c&X)>=k}).filter(c=>privateP.every(p=>compatible(c,p)));if(!eligible.length){bad=true;break}if(eligible.length>3)throw Error("domain");maxdom=Math.max(maxdom,eligible.length);dd.push(eligible)}
   if(bad)continue;
   let domains=uniq(dd),ac=arc(domains),valid=ac?solveDomains(ac,compatible):false;
   if(maxdom===3){triple++;if(!examples.triple)examples.triple={a,k,X,domains:dd.filter(x=>x.length===3)}}
   if(!valid){falseP++;if(!examples.falseP)examples.falseP={a,k,X};if(ac){arcFalse++;if(!examples.arcFalse)examples.arcFalse={a,k,X,domains:ac}}continue}
   yes++;graphYes=true;
   const groups=new Map();
   for(let j=0;j<ds.length;j++){
    let [d,cs]=ds[j];let blocks=cs.map(c=>c&X).filter(Boolean).sort((a,b)=>a-b);let key=blocks.join(",");let g=groups.get(key);
    if(!g){g=new Map(blocks.map(b=>[b,[]]));groups.set(key,g)}
    for(let b of [...g.keys()]){let c=dd[j].find(c=>(c&X)===b);if(c===undefined)g.delete(b);else g.get(b).push(c)}
   }
   let cand=[...groups.values()].map(g=>[...g.values()].map(cs=>[...new Set(cs)]));
   let okTrace=false;
   if(cand.every(d=>d.length)){let ids=[],td=cand.map(d=>d.map(cs=>{ids.push(cs);return ids.length-1}));okTrace=solveDomains(td,(i,j)=>ids[i].every(c=>ids[j].every(d=>compatible(c,d))))}
   if(okTrace)traceYes=true;else {noTrace++;if(!examples.noTrace)examples.noTrace={a,k,X}}
 }
 if(graphYes&&!traceYes){traceGraphFalse++;if(!examples.traceGraphFalse)examples.traceGraphFalse={a,k}}
 graphsN++;
}
for(let n=4;n<=11;n++){for(let i=0;i<60;i++){let a=randomGraph(n,rng);let w=1;while(!decompose(a,z=>pop(z)<=w+1))w++;test(a,w+1)}}
return {tests,yes,triple,falseP,noTrace,arcFalse,traceGraphFalse,graphsN,examples};
}
console.log(JSON.stringify({examples:exampleChecks(),sample:sample()},null,2));
