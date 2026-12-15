/* Exact H93 four-nine branch census and bounded joint-phase obstruction.
 * Agent107, issue #5461. No optimizer verdict is used. Node >=18, stdlib.
 * The two new price vectors were discovered with an LP, then rounded to
 * integers. Every result below is checked against all literal rows.
 */
function check(x,msg){if(!x)throw Error(msg)}
function b64(s){const alph="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";let a=[],v=0,n=0;for(const c of s){if(c==="=")break;const x=alph.indexOf(c);if(x<0)continue;v=(v<<6)|x;n+=6;if(n>=8){n-=8;a.push((v>>n)&255)}}return a;}
// Pure-JS RFC1951 fallback, to allow independent connector-only replay.
function inflate(s){const a=b64(s),out=[];let p=16;function bit(n){let v=0;for(let i=0;i<n;i++,p++){check((p>>3)<a.length,"truncated deflate");v|=((a[p>>3]>>(p&7))&1)<<i}return v;}
function huff(lens){let cnt=Array(16).fill(0),next=Array(16).fill(0),m=new Map();for(let x of lens)if(x)cnt[x]++;for(let j=1;j<=15;j++)next[j]=(next[j-1]+cnt[j-1])<<1;for(let i=0;i<lens.length;i++){let l=lens[i];if(!l)continue;let c=next[l]++,r=0;for(let j=0;j<l;j++)r=(r<<1)|((c>>j)&1);m.set((1<<l)|r,i)}return m}
function sym(t){let x=0;for(let l=1;l<=15;l++){x|=bit(1)<<(l-1);let k=(1<<l)|x;if(t.has(k))return t.get(k)}throw Error("bad huffman")}
const lb=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],le=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0],db=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],de=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];let final;
do{final=bit(1);const typ=bit(2);if(typ===0){p=(p+7)&~7;const n=bit(16);check((n^bit(16))===65535,"stored len");for(let i=0;i<n;i++)out.push(bit(8));continue}let l,d;if(typ===1){l=huff(Array.from({length:288},(_,i)=>i<144?8:i<256?9:i<280?7:8));d=huff(Array(32).fill(5))}else if(typ===2){let nl=bit(5)+257,nd=bit(5)+1,nc=bit(4)+4,cl=Array(19).fill(0),ord=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15];for(let i=0;i<nc;i++)cl[ord[i]]=bit(3);let ct=huff(cl),ls=[];while(ls.length<nl+nd){let q=sym(ct);if(q<16)ls.push(q);else{let n=q===16?bit(2)+3:q===17?bit(3)+3:bit(7)+11;let x=q===16?ls.at(-1):0;for(let i=0;i<n;i++)ls.push(x)}}l=huff(ls.slice(0,nl));d=huff(ls.slice(nl))}else throw Error("type");while(true){let q=sym(l);if(q<256)out.push(q);else if(q===256)break;else{let i=q-257,n=lb[i]+bit(le[i]),j=sym(d),dist=db[j]+bit(de[j]);check(dist>0&&dist<=out.length,"invalid distance");for(let k=0;k<n;k++)out.push(out[out.length-dist])}}}while(!final);return out}
function decode(s,unz=inflate){let vals=[],prev=0,v=0,m=1;for(const x of unz(s)){v+=(x&127)*m;if(x&128)m*=128;else{prev+=v%2===0?v/2:-(v-1)/2-1;vals.push(prev);v=0;m=1}}check(vals.length===1000&&m===1&&v===0,"decode size");return vals.concat(vals.slice().reverse())}
function interp(k,step){let w=Array.from({length:1000},(_,i)=>{let j=Math.floor(i/step),a=i%step,b=Math.min(step,999-j*step);return b?Math.floor(((b-a)*k[j]+a*k[j+1]+Math.floor(b/2))/b):k[j]});return w.concat(w.slice().reverse())}
function readWeights(src,data,unz){const [s0,s1,s2]=src,parse=(s,k)=>JSON.parse(s.match(new RegExp("^"+k+" = (\\[[^\\n]+\\])","m"))[1]);
const base=[interp(parse(s0,"MIN_KNOTS"),20),interp(parse(s0,"MAX_KNOTS"),10),interp(parse(s1,"KNOTS"),5),...Array.from(s2.matchAll(/"(eNo[^"]+)"/g),x=>decode(x[1],unz))];
check(base.length===6,"six original prices");
const co=[[0,8,-5,0,0,0],[0,0,0,0,3,4],[0,0,0,0,-1,1],[0,0,0,0,-3,4],[0,0,0,0,-1,2],[0,4,0,0,0,1],[0,0,8,0,0,7],[0,0,0,4,0,5]],scale=[4096,256,16,128,1,16];
const ws=base.concat(co.map(c=>Array.from({length:2000},(_,i)=>c.reduce((s,v,j)=>s+v*scale[j]*base[j][i],0)))).concat(data.map(x=>interp(x.knots,5)));
check(ws.every(w=>w.length===2000&&w.every(x=>Number.isSafeInteger(x)&&Math.abs(x)<1e10)),"integer arithmetic bound");return ws}
function table(w, keepPhases){let b=Array(630).fill(-Infinity),s=Array(630).fill(-Infinity),l=Array(630).fill(-Infinity),D=Array(630).fill(-Infinity),P=w.reduce((x,y)=>x+y,0),n=0,t=1592,M=0,lo=[],shorts=[],longs=[],lowScores=[];
for(let d=201;d<=629;d++){let min=Infinity,rows=[];for(let a=1;a<=d;a++){let k=Math.floor((2000-a)/d)+1;if(k<4||k>9||((d<=222)!==(k===9)))continue;min=Math.min(min,k);n++;let score=0;for(let j=0;j<k;j++)score+=w[a-1+j*d];rows.push({a,k,score})}
for(const {k,score} of rows){b[d]=Math.max(b[d],score);if(k===min)s[d]=Math.max(s[d],score);else l[d]=Math.max(l[d],score)}
if(d>=223&&d<=500){M+=s[d];t-=min;if(l[d]>-Infinity){D[d]=l[d]-s[d];lo.push(d)}}
if(keepPhases){if(d<=222)lowScores[d]=Object.fromEntries(rows.map(r=>[r.a,r.score]));else {rows.sort((a,c)=>c.score-a.score||a.a-c.a);shorts[d]=rows.filter(r=>r.k===min).slice(0,37);longs[d]=rows.filter(r=>r.k!==min).slice(0,37)}}}
check(n===139348&&t===100,"full domain/length quota");
const hi=Array.from({length:129},(_,i)=>i+501).sort((a,c)=>b[c]-b[a]||a-c),ld=lo.sort((a,c)=>D[c]-D[a]||a-c);
return {P,M,b,D,hi,ld,t,shorts,longs,lowScores,cap:hi.slice(0,93).reduce((x,d)=>x+b[d],0)+ld.slice(0,t).reduce((x,d)=>x+D[d],0)}}
function capacity(order,coef,force,ban,quota){let n=0,v=0,A=[],B=[];for(let d of order){if(ban[d])continue;if(force[d]){v+=coef[d];n++}}if(n>quota)return null;let need=quota-n;for(let d of order){if(ban[d]||force[d])continue;if(need>0){A.push(d);v+=coef[d];need--}else B.push(d)}return need?null:[v,A,B]}
function update(coef,F,X,A,B,g){let changed=false;if(!B.length){for(let d of A){F[d]=1;changed=true}}else if(!A.length){for(let d of B){X[d]=1;changed=true}}else{for(let d of A)if(coef[d]-coef[B[0]]>g){F[d]=1;changed=true}for(let d of B)if(coef[A.at(-1)]-coef[d]>g){X[d]=1;changed=true}}return changed}
function joint(tables,S,n,actual){let req=tables.slice(0,n).map((t,j)=>t.P-t.M-(actual?actual[j]:S.reduce((v,d)=>v+t.b[d],0)));if(tables.slice(0,n).some((t,j)=>t.cap<req[j]))return null;let F=new Uint8Array(630),X=new Uint8Array(630),LF=new Uint8Array(630),LX=new Uint8Array(630);let changed;do{changed=false;for(let j=0;j<n;j++){let t=tables[j],u=capacity(t.hi,t.b,F,X,93),v=capacity(t.ld,t.D,LF,LX,100);if(!u||!v)return null;let g=u[0]+v[0]-req[j];if(g<0)return null;let a=update(t.b,F,X,u[1],u[2],g),b=update(t.D,LF,LX,v[1],v[2],g);changed=changed||a||b}}while(changed);
return {F,X,LF,LX,need:tables.slice(0,n).map(t=>t.P-t.M-capacity(t.hi,t.b,F,X,93)[0]-capacity(t.ld,t.D,LF,LX,100)[0])}}
function allSets(){let all=[];for(let a=201;a<=222;a++)for(let b=a+1;b<=222;b++)for(let c=b+1;c<=222;c++)for(let d=c+1;d<=222;d++)all.push([a,b,c,d]);return all}
function phaseDomains(tables){let dom=[];for(let d=201;d<=222;d++){dom[d]=[];for(let a=1;a<=d;a++){if(Math.floor((2000-a)/d)+1!==9)continue;let pts=Array.from({length:9},(_,j)=>a+j*d),mask=pts.reduce((x,p)=>x|(1n<<BigInt(p-1)),0n);dom[d].push({a,d,pts,mask,v:tables.map(t=>t.lowScores[d][a])})}}return dom}
function maxima(rows,n){const q=Array(n).fill(-Infinity);for(const r of rows)for(let j=0;j<n;j++)if(r.v[j]>q[j])q[j]=r.v[j];return q}
function conditional(tables,chosen,scores,state,blocked,epoch){const pts=chosen.flatMap(r=>r.pts);
for(let d=223;d<=629;d++)for(const p of pts)blocked[d][(p-1)%d+1]=epoch;
const best=(rs,d)=>{for(const r of rs)if(blocked[d][r.a]!==epoch)return r.score;return -Infinity};
for(let j=0;j<tables.length;j++){let t=tables[j],base=0,need=100,ds=[],hs=[],hc=93;
for(let d=223;d<=500;d++){const s=best(t.shorts[d],d),l=best(t.longs[d],d);
if(state.LF[d]||s===-Infinity){if(l===-Infinity||state.LX[d])return false;base+=l;need--}
else if(state.LX[d]||l===-Infinity)base+=s;else{base+=s;ds.push(l-s)}}
if(need<0||need>ds.length)return false;ds.sort((a,b)=>b-a);for(let i=0;i<need;i++)base+=ds[i];
for(let d=501;d<=629;d++){if(state.X[d])continue;let s=best(t.shorts[d],d);if(state.F[d]){if(s===-Infinity)return false;base+=s;hc--}else if(s!==-Infinity)hs.push(s)}
if(hc<0||hc>hs.length)return false;hs.sort((a,b)=>b-a);for(let i=0;i<hc;i++)base+=hs[i];if(base+scores[j]<t.P)return false;}
return true}
function phaseTest(tables,dom,S,state,nodeCap,leafCap){const n=tables.length,need=state.need;
let domains=S.map(d=>dom[d].slice());domains[0]=domains[0].filter(r=>r.a<=2001-r.a-8*r.d);
for(let pass=0;pass<20;pass++){if(domains.some(x=>!x.length))return {status:"DEAD",nodes:0,leaves:0};let ms=domains.map(x=>maxima(x,n)),total=Array.from({length:n},(_,j)=>ms.reduce((v,r)=>v+r[j],0));let before=domains.reduce((v,x)=>v+x.length,0);domains=domains.map((rows,i)=>rows.filter(r=>r.v.every((x,j)=>x+total[j]-ms[i][j]>=need[j])));if(domains.reduce((v,x)=>v+x.length,0)===before)break;}
let nodes=0,leaves=0,epoch=0,blocked=Array.from({length:630},(_,d)=>new Uint32Array(d+1));
function dfs(groups,mask,scores,chosen){if(nodes>=nodeCap||leaves>=leafCap)return null;nodes++;
if(!groups.length){leaves++;const q=joint(tables,S,n,scores);if(!q)return false;return conditional(tables,chosen,scores,q,blocked,++epoch);}
let avail=groups.map(rows=>rows.filter(r=>(r.mask&mask)===0n));if(avail.some(a=>!a.length))return false;
let ms=avail.map(a=>maxima(a,n)),total=Array.from({length:n},(_,j)=>scores[j]+ms.reduce((v,r)=>v+r[j],0));if(total.some((x,j)=>x<need[j]))return false;
let i=0;for(let k=1;k<avail.length;k++)if(avail[k].length<avail[i].length)i=k;
let rest=avail.filter((_,k)=>k!==i);const sorted=avail[i].slice().sort((a,b)=>b.v[n-1]-a.v[n-1]||a.a-b.a);
for(let r of sorted){if(r.v.some((x,j)=>x+total[j]-ms[i][j]<need[j]))continue;let z=dfs(rest,mask|r.mask,scores.map((x,j)=>x+r.v[j]),chosen.concat(r));if(z!==false)return z;}
return false}
let z=dfs(domains,0n,Array(n).fill(0),[]);return {status:z===false?"DEAD":z===null?"UNKNOWN":"RELAXED",nodes,leaves}}
function research(src,data,options={}){const {phase=false,start=0,limit=1e9,nodeCap=20000,leafCap=128,unz}=options;
let ws=readWeights(src,data,unz),tables=ws.map(w=>table(w,phase)),all=allSets();
let old=all.filter(s=>joint(tables,s,14)),s15=old.filter(s=>joint(tables,s,15)),s16=s15.filter(s=>joint(tables,s,16));
check(old.length===3155&&s15.length===3154&&s16.length===3133,"exact frontier census");
let gaps=data.map((x,i)=>{const t=tables[14+i];return t.M+t.cap+x.target.reduce((v,d)=>v+t.b[d],0)-t.P});
check(gaps.every((g,i)=>g===data[i].gap&&g<0),"exact target gaps");
let result={old:old.length,after15:s15.length,after16:s16.length,gaps,excluded:old.filter(s=>!joint(tables,s,16))};
if(phase){let dom=phaseDomains(tables),ordered=s16.slice().sort((a,b)=>b.reduce((x,y)=>x+y)-a.reduce((x,y)=>x+y)||a.join(",").localeCompare(b.join(","))),dead=[],unknown=0,relaxed=0,nodes=0,leaves=0;
for(const S of ordered.slice(start,start+limit)){let z=phaseTest(tables,dom,S,joint(tables,S,16),nodeCap,leafCap);nodes+=z.nodes;leaves+=z.leaves;if(z.status==="DEAD")dead.push({S,nodes:z.nodes,leaves:z.leaves});else if(z.status==="UNKNOWN")unknown++;else relaxed++;}
result.phase={start,examined:Math.min(limit,Math.max(0,ordered.length-start)),dead,unknown,relaxed,nodes,leaves}}
return result}
if(typeof module!=="undefined"&&module.exports){module.exports={research,readWeights,table,joint,phaseTest,phaseDomains,allSets};if(require.main===module){const fs=require("fs"),path=require("path"),zlib=require("zlib"),read=n=>fs.readFileSync(path.join(__dirname,n),"utf8");let data=JSON.parse(read("four_nine_h93_agent107.json")),argv=process.argv.slice(2);
let result=research(["four_nine_two_counts51.py","four_nine_omission61.py","four_nine_full_resolution61.py"].map(read),data,{phase:argv[0]==="phase",start:Number(argv[1]||0),limit:Number(argv[2]||3133),nodeCap:Number(argv[3]||20000),leafCap:Number(argv[4]||128),unz:s=>zlib.inflateSync(Buffer.from(s,"base64"))});console.log(JSON.stringify(result));}}
