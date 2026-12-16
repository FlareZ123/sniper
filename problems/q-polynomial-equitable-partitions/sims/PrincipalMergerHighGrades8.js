// Exact, exhaustive necessary representative-cube check; Node >= 16. No solver or timeout.
function highGradeCensus(){
const parts=n=>{let a=[[0]];for(let i=1;i<n;i++)a=a.flatMap(p=>Array.from({length:Math.max(...p)+2},(_,j)=>[...p,j]));return a};
const masks=p=>Array.from({length:Math.max(...p)+1},(_,c)=>p.reduce((m,x,i)=>m+(x===c?1<<i:0),0));
const rank=rows=>{let a=rows.map(m=>Array.from({length:4},(_,i)=>(m>>i)&1)),r=0;for(let c=0;c<4;c++){let t=a.findIndex((v,i)=>i>=r&&v[c]!==0);if(t<0)continue;[a[r],a[t]]=[a[t],a[r]];const q=a[r][c];for(let i=r+1;i<a.length;i++){let p=a[i][c];if(p)for(let k=c;k<4;k++)a[i][k]=q*a[i][k]-p*a[r][k];}r++}return r};
const refines=(p,q)=>p.every((x,i)=>p.every((y,j)=>x!==y||q[i]===q[j]));
const pairs=[];for(let i=1;i<=4;i++)for(let j=i;j<=4;j++)pairs.push([i,j]);
const pairId=(i,j)=>pairs.findIndex(p=>p[0]===Math.min(i,j)&&p[1]===Math.max(i,j));
const pc=(p,a)=>a.map(i=>p[i-1]).sort().join("");
const choices=(sigma,j)=>parts(4).filter(p=>Math.max(...p)>0).map(p=>{const origin=pc(p,[j,sigma]);let roles=[];if(pc(p,[1,2])===origin)roles.push("P");if(pc(p,[2,3])===origin&&(sigma===1||p[0]===p[1])&&(p[0]===p[1]||p[2]===p[sigma-1]))roles.push("A");return{p:p.join(""),part:p,roles,rows:masks(p)}}).filter(t=>t.roles.length);
function run(sigma,j){let ts=choices(sigma,j);let out={sigma,j,types:ts.map(t=>[t.p,t.roles]),families:0,rankFull:0,solved:0,solutions:0,byWidth:{},visits:0};function family(fs){if(!fs.some(t=>t.role==="P")||!fs.some(t=>t.role==="A"))return;out.families++;if(rank(fs.flatMap(t=>t.rows))!==4)return;if(fs.some(t=>fs.every(u=>refines(u.part,t.part))))return;out.rankFull++;let n=fs.length;let n2=1<<n;let st=Array(n2).fill(-1);st[0]=pairId(j,sigma);for(let t=0;t<n;t++)st[1<<t]=pairId(...(fs[t].role==="P"?[1,2]:[2,3]));
let abs=fs.reduce((m,t,i)=>m+(t.role==="A"?1<<i:0),0);
let order=Array.from({length:n2},(_,i)=>i).filter(i=>i>0&&(i&(i-1))!==0).sort((a,b)=>a.toString(2).replaceAll("0","").length-b.toString(2).replaceAll("0","").length||a-b);
let pre=fs.map(t=>pairs.map(p=>pc(t.part,p)));
let sols=0,vis=0;
function rec(k){vis++;if(k===order.length){if(fs.some((t,i)=>{const a=pre[i][st[1<<i]];return Array.from({length:n2},(_,m)=>m).filter(m=>m&(1<<i)).every(m=>pre[i][st[m]]===a)}))return;let reachable=(n2-1)^abs;let old=-1;while(old!==reachable){old=reachable;for(let m=1;m<n2;m++)if((m&abs)&&(m&reachable)&&pairs[st[m]][0]===1)reachable|=m}if(reachable!==n2-1)return;sols++;return}let m=order[k];for(let p=0;p<pairs.length;p++){const [l,h]=pairs[p];if((m&abs)&&l===1&&h!==2)continue;if(m===n2-1&&l===1)continue;let ok=true;for(let t=0;t<n&&ok;t++)if(m&(1<<t)){let lo=m^(1<<t);let q=st[lo];if(pre[t][p]!==pre[t][q]){ok=false;break}if(lo&&fs.some((u,k)=>k!==t&&(lo&(1<<k))&&refines(fs[t].part,u.part))&&p!==q){ok=false;break}if(lo){let b=fs[t].role==="P"&&fs[t].part[0]!==fs[t].part[1]?1:2;if(Math.abs(l-pairs[q][0])>b||Math.abs(h-pairs[q][1])>b)ok=false;}}if(ok){st[m]=p;rec(k+1);st[m]=-1;}}}
rec(0);out.visits+=vis;out.byWidth[n]??={cases:0,solutions:0};out.byWidth[n].cases++;out.byWidth[n].solutions+=sols;if(sols){out.solved++;out.solutions+=sols;}}
function gen(k,fs){if(k===ts.length){family(fs);return}gen(k+1,fs);for(const role of ts[k].roles)gen(k+1,[...fs,{...ts[k],role}])}gen(0,[]);return out;}
return [run(1,3),run(2,3),run(1,4),run(2,4)];
}
const result=highGradeCensus();
console.log(JSON.stringify(result,null,2));
if(result.some(r=>r.solutions!==0)||result.reduce((s,r)=>s+r.rankFull,0)!==313)process.exitCode=1;
