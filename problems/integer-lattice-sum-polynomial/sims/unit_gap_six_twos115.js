// Exact witness checks for unit-gap and six-two analytic classifications.
// This diagnostic checks constructions and factors, not exhaustive signed spaces.
function trim(a){while(a.length>1&&a[a.length-1]===0n)a.pop();return a}

function add(a,b){const c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return trim(c)}

function sub(a,b){return add(a,b.map(v=>-v))}

function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}

function choose(n,k){if(k<0||k>n)return 0n;let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n+1-i)/BigInt(i);return c}

function equal(a,b){return JSON.stringify(trim([...a]).map(String))===JSON.stringify(trim([...b]).map(String))}

function assert(v,msg){if(!v)throw new Error(msg)}

function homogeneousEval(p,num,den){let out=p[p.length-1],pow=den;for(let i=p.length-2;i>=0;i--){out=out*num+p[i]*pow;pow*=den;}return out}

function parity(v){v^=v>>>8;v^=v>>>4;v^=v>>>2;v^=v>>>1;return v&1}
function pop(v){let n=0;while(v){n+=v&1;v>>>=1}return n}
function weights(d,z){return Array.from({length:1<<d},(_,t)=>z.reduce((s,[g,a])=>s+a*parity(t&g),0))}
function histogram(w){const P=Array(Math.max(...w)+1).fill(0n);for(const v of w){assert(v>=0,"negative witness weight");P[v]++}return trim(P)}
let unitRanks=0;
for(let d=3;d<=12;d++){
 const z=[[1,-1],[2,1],[3,1],[4,1],[5,1]];
 for(let i=3;i<d;i++)z.push([1<<i,1]);
 const W=weights(d,z),P=histogram(W),expected=mul(Array.from({length:d-2},(_,i)=>choose(d-3,i)),[1n,4n,2n,0n,1n]);
 assert(W.slice(1).every(v=>v>0),"unit positivity");
 assert(W.filter(v=>v===1).length===d+1,"unit count");
 assert(equal(P,expected),"unit polynomial");
 unitRanks++;
}
const cases=[
 {name:"A",z:[[56,-1],...[1,2,4,8,16,32,57,58,60].map(g=>[g,1])],P:[1n,0n,6n,24n,12n,8n,10n,0n,3n],circuit:3,residual:{"5":24},mass:1},
 {name:"B",z:[[7,-1],[32,-1],...[8,16,33,34,35,36,37,38,40,48].map(g=>[g,1])],P:[1n,0n,6n,28n,12n,0n,10n,4n,3n],circuit:4,residual:{"5":16,"6":12},mass:2},
 {name:"C",z:[[7,-1],[39,-1],[32,-2],...[1,2,5,6,8,16,33,34,37,38,40,48].map(g=>[g,1])],P:[1n,0n,6n,32n,11n,0n,8n,0n,3n,0n,2n,0n,1n],circuit:4,residual:{"6":32},mass:4}
];
for(const c of cases){
 assert(c.z.reduce((s,[g,v])=>s+v,0)===8,"total");
 assert(c.z.reduce((s,[g,v])=>s+Math.max(0,-v),0)===c.mass,"negative mass");
 const W=weights(6,c.z);
 assert(W.slice(1).every(v=>v>=2),"six-two positivity");
 assert(equal(histogram(W),c.P),"six-two polynomial");
 const S=Array.from({length:63},(_,i)=>i+1).filter(t=>W[t]===2),T=Array.from({length:63},(_,i)=>i+1).filter(t=>W[t]===3);
 assert(S.length===6,"six-two count");
 const dependencies=[];
 for(let mask=1;mask<64;mask++){let sum=0;for(let i=0;i<6;i++)if(mask>>i&1)sum^=S[i];if(sum===0)dependencies.push(mask)}
 assert(dependencies.length===1&&pop(dependencies[0])===c.circuit,"circuit");
 const residual={};
 for(const h of T){const j=S.filter(s=>W[h^s]===3).length;residual[j]=(residual[j]||0)+1}
 assert(JSON.stringify(residual)===JSON.stringify(c.residual),"residual unit count");
}
assert(equal(sub(cases[1].P,cases[0].P),[0n,0n,0n,4n,0n,-8n,0n,4n]),"B dominance");
assert(equal(sub(cases[2].P,cases[0].P),mul([0n,0n,0n,1n,-2n,1n],[8n,15n,14n,11n,8n,5n,2n,1n])),"C dominance");
assert(homogeneousEval([-2n,32n,10n,0n,10n,0n,5n,0n,1n],1n,17n)<0n,"rank-six sufficient bound");
assert(homogeneousEval([-1n,7n,4n,4n,1n,1n],1n,8n)===-1783n,"alpha lower bound");
console.log(JSON.stringify({unitRanks,unitMaximumRank:12,sixTwoSpectra:3,circuitTypes:[3,4,4],negativeMasses:[1,2,4],strictDominance:"PASS",rankSixGlobalRange:"PASS",status:"PASS"}));

