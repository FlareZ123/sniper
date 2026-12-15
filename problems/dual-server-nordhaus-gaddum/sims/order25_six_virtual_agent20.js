// Exact order-25 transport of the order-26 A30/A81 six-server certificates.
// No optimization, no floating-point comparison. All probability numerators
// are assignment counts (<=3^26); weighted comparisons use BigInt.
// See the accompanying proof: dummy *sampling slot*, not a graph vertex.
"use strict";
const assert=(x,msg="assertion")=>{if(!x)throw Error(msg)};
const C=Array.from({length:27},(_,n)=>{const a=[1];for(let k=1;k<=n;k++)a.push(a[k-1]*(n-k+1)/k);return a});
const bc=(n,k)=>Number.isInteger(n)&&Number.isInteger(k)&&0<=k&&k<=n&&n<=26?C[n][k]:0;
const sum=a=>a.reduce((s,x)=>s+x,0), prod=a=>a.reduce((p,x)=>p*x,1);
const gcd=(a,b)=>{while(b){let t=a%b;a=b;b=t}return a};
const lcm=(a,b)=>a/gcd(a,b)*b;
const dot=(a,b)=>{const t=a.map((x,i)=>x*b[i]);assert(t.every(Number.isSafeInteger)&&Number.isSafeInteger(sum(t.map(Math.abs))),"unsafe correction");return sum(t)};
const safeBig=x=>{assert(Number.isSafeInteger(x),"unsafe count "+x);return BigInt(x)};
const count=(n,r,b)=>bc(n,r)*bc(n-r,b);
function* tuples(M,g,p=[]){let i=p.length;if(i===M.length){yield p;return}for(let h=0;h<=M[i]-Number(i===g);h++)yield*tuples(M,g,p.concat(h))}
const cross=(hs,g)=>{const t=[];for(let i=0;i<hs.length;i++)for(let j=i+1;j<hs.length;j++)t.push((g===i?hs[j]:0)-(g===j?hs[i]:0));return t};
const pairs=(a,b)=>a.map((x,i)=>x+b[i]);
function prepare(M,nt,repair,D,ws,theta,lam){
 const G=M.length;assert(Number.isSafeInteger(D)&&D>0);assert(ws.length&&sum(ws.map(a=>a.at(-1)))===D);
 assert(theta.length===G*(G-1)/2&&theta.concat(lam).every(Number.isSafeInteger)&&lam.every(x=>x>=0));
 const alloc=ws.map(a=>{
  assert(a.length===2*G+2&&a.every(Number.isSafeInteger));
  const u=a[0],r=a.slice(1,G+1),b=a.slice(G+1,2*G+1),w=a.at(-1),s=pairs(r,b);
  assert((u===0||u===1)&&w>0&&sum(r)+u>0&&sum(b)>0&&sum(s)+u<=12);
  assert(r.every((x,i)=>x>=0&&b[i]>=0&&s[i]<=M[i]));
  const L=prod(M.map((m,i)=>count(m,r[i],b[i])));assert(Number.isSafeInteger(L)&&L>0);
  const tabs=M.map((m,g)=>{
   if(!m)return null;
   const N=M.map((v,i)=>v-Number(i===g));const L0=prod(N.map((v,i)=>count(v,r[i],b[i])));
   if(!L0)return {sel:L};
   return {sel:L-L0, t:N.map((v,i)=>Array.from({length:v+1},(_,h)=>[
    bc(v-h,r[i])*bc(v-r[i],b[i]),
    bc(v-h,b[i])*bc(v-b[i],r[i]),
    bc(v-h,s[i])*bc(s[i],r[i])]))};
  });
  let ref=Number(Boolean(u||!sum(r.slice(0,nt))||!sum(b.slice(0,nt))))*L;
  if(nt===3){
   // Saving event from A81: one fixed center (repair=1), or two
   // fixed occupied centers (repair=0), and a fixed triple white.
   let fixed=[0,0,0];
   if(repair){assert(M[2]>0);fixed[2]=1}
   else if(M[1]>=2)fixed[1]=2;
   else if(M[1]&&M[2]){fixed[1]=1;fixed[2]=1}
   else if(M[2]>=2)fixed[2]=2;
   if(sum(fixed)){
    for(let color=0;color<2;color++){
     const a=color?b:r,opp=color?r:b;
     if(opp[3]+opp[4])continue;
     let tmin=Infinity;
     for(let t=0;t<=3;t++){
      if(t>M[3]||3-t>M[4])continue;
      let v=prod(fixed.map((f,i)=>count(M[i]-f,a[i]-f,opp[i])));
      v*=count(M[3]-t,a[3],opp[3])*count(M[4]-3+t,a[4],opp[4]);
      tmin=Math.min(tmin,v);
     }
     assert(Number.isSafeInteger(tmin)&&tmin>=0);ref-=tmin;
    }
   }
  }
  return {u,r,b,w,L,tabs,ref};
 });
 let den=alloc.reduce((p,a)=>lcm(p,safeBig(a.L)),1n);
 for(let a of alloc)a.scale=safeBig(a.w)*(den/safeBig(a.L));
 const ref=alloc.reduce((p,a)=>p+a.scale*safeBig(a.ref),0n);
 function mixed(g,hs){
  let z=0n;
  for(let a of alloc){
   const t=a.tabs[g];let v=t.sel;
   if(t.t){
    let R=1,B=1,Z=1;
    for(let i=0;i<G;i++){let q=t.t[i][hs[i]];R*=q[0];B*=q[1];Z*=q[2]}
    if(a.u&&g<nt)R=Z=0;
    v+=R+B-Z;
   }
   assert(v>=0&&v<=a.L&&Number.isSafeInteger(v),"bad cost");
   z+=a.scale*safeBig(v);
  }
  return z;
 }
 function finish(actual,profiles){
  const best=Array(G).fill(null);let nprof=0;
  // Group by literal neighbor counts; maximize latent corrections first.
  for(let g=0;g<G;g++){
   if(!actual[g])continue;
   for(let hs of tuples(actual,g)){
    let co=null;
    for(let caps of profiles(g,hs)){
     assert(caps.length>=lam.length);
     let v=dot(theta,cross(hs,g))-dot(lam,caps);
     assert(Number.isSafeInteger(v));nprof++;
     if(co===null||v>co)co=v;
    }
    if(co===null)continue;
    let score=mixed(g,hs)+safeBig(co)*den;
    if(best[g]===null||score>best[g])best[g]=score;
   }
  }
  let num=ref;
  for(let g=0;g<G;g++){
   if(!actual[g])continue;
   // Empty literal region profile set proves contradiction directly.
   if(best[g]===null)return {pass:true,empty:g,nprof,num:0n,den:1n};
   num+=BigInt(actual[g])*best[g];
  }
  let finalden=den*BigInt(D);
  return {pass:num<13n*finalden,num,den:finalden,nprof};
 }
 return finish;
}
const threshold={4:7,5:11,6:11,7:13};
const minimumk={4:3,5:2,6:1,7:2};
function* fourcaps(d,k,l,g,hs,sc=null){
 const c=threshold[d],q=12-d,V=25-d,h=hs[0]+hs[1],j=hs[2]+hs[3],deg=h+j+Number(g<2);
 if(h<1||deg<d||([0,2].includes(g)!==(deg>=c)))return;
 if(deg===d&&hs[0]+hs[2]<k)return;
 if(h===1&&(hs[0]!==1||j<q-1||(g<2&&j<q)||(j===q-1&&hs[3])))return;
 const weak=h===1&&j===q-1,ctr=g===0,canW=ctr&&j>=2*q&&h>=2&&hs[2]>=q-1;
 const sp=h===1&&g>=2&&j===q&&hs[3]>0;
 const caps=[Number(weak)-2*Number(canW),Number(h===1&&g>=2)-(j<=q?Math.min(j,1):j)*Number(ctr),Number(h===1&&g<2)-h*Number(ctr),Number(sp)-j*Number(ctr&&j>=q+3)];
 if(sc===-1){assert(d===4);yield caps;return}
 const w=({1:40,2:16,3:4}[h]||0)+Number(h===3&&deg===6);
 if(d===6)caps.push(Number(g>=2)*(320-V*w));
 else if(d===5&&k===5&&l<=1)caps.push(Number(g>=2)*(90-V*({1:10,2:4,3:1}[h]||0)));
 else caps.push(0);
 function eligible(a,b){
  if(!ctr||j<q+3)return false;if(j>=2*q)return true;
  let m=j-q-1,lo=Math.max(a,q-hs[2],1),hi=Math.min(b,hs[3]-1,m*(m-1),q);
  for(let t=lo;t<=hi;t++)if(eligibleT(V,j,q,t))return true;
  return false;
 }
 for(let a=1;a<=q;a++)caps.push(Number(sp&&hs[3]>=a)-hs[3]*Number(eligible(a,q)));
 caps.push(Number(h===1&&g===3)-Number(ctr)*(j<=q?Math.min(hs[3],1):hs[3]),Number(h===1&&g===2)-Number(ctr)*(j<=q?Math.min(hs[2],1):hs[2]));
 const mm=d-1-h;
 const cm=mm>0?Math.max(...Array.from({length:d-1},(_,i)=>(c-3-i)*Math.min(i+1,mm))):0;
 const lowcap=mm<=0?hs[3]:Math.floor(cm*hs[3]/(cm+2*mm));
 caps.push(Number(sp&&hs[2]===0)-Number(eligible(q,q))*lowcap);
 const tri=Number(sp)-2*Number(ctr&&h>=d-2&&j>=2*Math.max(q-1,10-h)+2);
 caps.push(Number(k<d)*tri);
 if(sc===null){yield caps;return}
 if(sc===0){yield caps.slice(0,-1).concat(tri);return}
 assert(sc===1&&k===d);
 if(!ctr){
  const pp=Number(g>=2&&h===1),ss=Number(sp),ph=Number(g===2&&h===1);
  yield caps.concat(pp,-pp,ss,-ss,ph,-ph,Number(g>=2)*(d+1-V*pp),Number(g>=2)*(1-V*ss));return
 }
 for(let ph=0;ph<=hs[2];ph++)for(let pl=0;pl<=hs[3];pl++){
  let p=ph+pl;if(p<1||p>(j<=q?1:j))continue;
  for(let s=0;s<=pl;s++){
   if(s&&(p<2||j<q+3||!eligible(1,q)))continue;
   if(s&&l===0&&p>=3&&!incidence(d,c,mm,s,hs[3]-pl))continue;
   yield caps.concat(-p,p,-s,s,-ph,ph,0,0);
  }
 }
}
function eligibleT(V,j,q,t){
 const m=j-q-1;
 for(let r=1;r<=t;r++)if(bc(t,r)>(V-j)*bc(t-2,r-2)+m*bc(m-r,r))return false;
 return true;
}
function incidence(d,c,mm,s,Jp){
 let cm=mm>0?Math.max(...Array.from({length:d-1},(_,i)=>(c-3-i)*Math.min(i+1,mm))):0;
 let cm2=Math.max(...Array.from({length:d-1},(_,i)=>(c-3-i)*(i+1)));
 return 2*mm*s<=cm*Jp&&(d-1+mm)*s<=cm2*Jp;
}
function* fivecaps(M,repair,g,hs){
 const d=6,q=6,c=11,V=19,[a,b,cc,l,ll]=M,h=sum(hs.slice(0,3)),j=hs[3]+hs[4],deg=h+j+Number(g<3);
 if(h<1||deg<d||((g!==4)!==(deg>=c)))return;
 if(deg===d&&h+hs[3]<d)return;
 if(h===1&&j<q)return;
 const sing=g>=3&&h===1,target=h===1?hs.slice(0,3).findIndex(x=>x>0):-1;
 if(sing&&target===0)return;
 const sp=sing&&j===q&&hs[4]>0;if(sp&&target!==2)return;
 const w=({1:40,2:16,3:4}[h]||0)+Number(h===3&&deg===6);
 if(g>=3){
  let cp=[320-V*w,0,0];
  for(let z=0;z<3;z++){
   const v=Number(sing&&target===z),s=Number(sp&&target===z),ph=Number(sing&&g===3&&target===z);
   cp.push(v,-v,s,-s,ph,-ph);
  }
  yield cp;return
 }
 let [lo,hi]=g===0?[0,0]:g===1?[1,1]:[2,j];
 if(g===2&&j<q+1)return;
 if(g===2&&!repair){if(j<2*q||h<2)return;hi=2}
 for(let p=lo;p<=Math.min(hi,j);p++)for(let ph=Math.max(0,p-hs[4]);ph<=Math.min(p,hs[3]);ph++){
  let pl=p-ph;
  for(let s=0;s<=pl;s++){
   if(s){
    if(g!==2||j<q+3)continue;
    if((a>0||!repair)&&(p!==2||h<d-2||j<2*Math.max(q-1,10-h)+2))continue;
    if(j<2*q){
     let m=j-q-1,tl=Math.max(q-hs[3],1),th=Math.min(q,hs[4]-1,m*(m-1)),ok=false;
     for(let t=tl;t<=th;t++)if(eligibleT(V,j,q,t)){ok=true;break}
     if(!ok)continue;
    }
    if(l===0&&p>=3&&!incidence(d,c,d-1-h,s,hs[4]-pl))continue;
   }
   let cp=[0,0,0];
   for(let z=0;z<3;z++){let v=g===z?p:0,ss=g===z?s:0,phc=g===z?ph:0;cp.push(-v,v,-ss,ss,-phc,phc)}
   yield cp;
  }
 }
}
function* a30caps(d,q,k,c,mode,g,hs){
 const nt=mode==="T"?2:1,h=sum(hs.slice(0,nt)),j=sum(hs.slice(nt)),deg=h+j+Number(g<nt),low=12-d;
 if(h<q||deg<d||(q===1&&h===1&&deg<Math.max(d,low)))return;
 if(mode==="T"){
  if(h===1&&hs[0]!==1)return;
  if(g===0&&deg<c||g===1&&deg>=c)return;
  yield [Number(h===1&&j<low)-Number(g===0)*(1+Number(j>=2*low)),Number(g>=nt&&h===1)-Number(g===0)*(j<=low?1:j),Number(g<nt&&h===1)-Number(g===0)*h];
 }else yield [];
}
function runA30(B,T,shrink=1){
 const res=[];
 for(let [row,cert] of B.witnesses.concat(T.witnesses)){
  const [n,e,q,d,mode,k,c,prop]=row;assert(n===26&&e===0&&prop===0&&(mode==="B"||mode==="T"));
  const [refmark,mix,theta,lam]=cert;assert(refmark===0);
  const M=mode==="T"?[k,d-k,25-d]:[d,25-d,0],nt=mode==="T"?2:1;
  const ws=mix.map(([w,a])=>{assert(a.length===8&&a[7]===0);return [a[6],a[0],a[2],a[4],a[1],a[3],a[5],w]});
  const real=M.slice();real[mode==="T"?2:1]-=shrink;
  const z=prepare(M,nt,0,1000000000,ws,theta,lam)(real,(g,hs)=>a30caps(d,q,k,c,mode,g,hs));
  res.push({key:[d,k,c,mode],...z});
 }
 const expected=[];for(let d=5;d<=8;d++)expected.push([d,0,0,"B"]);
 for(let [d,ks,c] of [[2,[2],7],[3,[1,2,3],7],[4,[1,2],7],[5,[1],11],[6,[0],11],[7,[0,1],13],[8,[0,1,2,3,4,5,6,7,8],13]])for(let k of ks)expected.push([d,k,c,"T"]);
 exactKeys(res.map(x=>x.key),expected);
 return res;
}
function exactKeys(got,want){const f=x=>JSON.stringify(x);const a=got.map(f).sort(),b=want.map(f).sort();assert(a.length===b.length&&a.every((x,i)=>x===b[i]),"coverage mismatch");}
function runPart(part,data,shrink=1,pad="low"){
 let res=[];
 const use=(key,M,nt,repair,D,ws,theta,lam,fn)=>{
  const real=M.slice();let i=pad==="low"?M.length-1:M.length-2;
  if(real[i]<shrink)return;
  real[i]-=shrink;
  let z=prepare(M,nt,repair,D,ws,theta,lam)(real,fn);
  res.push({key,M,actual:real,...z});
 };
 if(/^d[567]$/.test(part)){
  let d=+part[1],expected=[];for(let k=minimumk[d];k<=d;k++)for(let l=0;l<=25-d;l++){if(d===5&&k===5&&l===0||d===6&&k===6&&l<4)continue;expected.push([k,l]);}exactKeys(data.map(a=>a.slice(0,2)),expected);
  for(let [k,l,D,ws,theta,lam] of data){
   assert(k>=minimumk[d]&&k<=d&&l>=0&&l<=25-d);
   const M=[k,d-k,l,25-d-l];
   use([d,k,l],M,2,0,D,ws,theta,lam,(g,hs)=>fourcaps(d,k,l,g,hs));
  }
 }else if(part==="four"){
  let expected=[];for(let k of [3,4])for(let l=0;l<=21;l++)expected.push([4,k,l,-1]);for(let [d,l] of [[5,0],[6,2],[6,3]])for(let sc of [0,1])expected.push([d,d,l,sc]);exactKeys(data.map(a=>a.slice(0,4)),expected);
  for(let [d,k,l,sc,D,ws,theta,lam] of data){
   const M=[k,d-k,l,25-d-l];
   use([d,k,l,sc],M,2,0,D,ws,theta,lam,(g,hs)=>fourcaps(d,k,l,g,hs,sc));
  }
 }else{
  assert(part==="l0"||part==="l1");let expected=[];let l=+part[1];for(let a=0;a<=6;a++)for(let b=0;b<=6-a;b++)for(let repair=0;repair<=1;repair++)if(!repair||6-a-b>0)expected.push([[a,b,6-a-b,l,19-l],repair]);exactKeys(data.map(a=>a.slice(0,2)),expected);
  for(let [M,repair,D,ws,theta,lam] of data){
   assert(M.length===5&&sum(M.slice(0,3))===6&&M[3]===+part[1]&&M[4]===19-M[3]);
   use([...M,repair],M,3,repair,D,ws,theta,lam,(g,hs)=>fivecaps(M,repair,g,hs));
  }
 }
 return res;
}
function summarize(rows){
 let worst=null;for(let x of rows)if(!worst||x.num*worst.den>worst.num*x.den)worst=x;
 const fraction=x=>{let g=gcd(x.num<0n?-x.num:x.num,x.den);return (x.num/g)+"/"+(x.den/g)};
 return {rows:rows.length,profiles:sum(rows.map(x=>x.nprof)),failed:rows.filter(x=>!x.pass).map(x=>({key:x.key,actual:x.actual,bound:fraction(x),approx:Number(x.num)/Number(x.den)})),worst:worst&&{key:worst.key,bound:fraction(worst),approx:Number(worst.num)/Number(worst.den)}};
}
module.exports={runPart,runA30,summarize,bc};
if(typeof require!=="undefined"&&require.main===module){
 const fs=require("fs"),zlib=require("zlib"),path=require("path");
 const root=path.join(__dirname,"order26-six-agent81"),args=process.argv.slice(2);
 let shrink=1;
 if(args[0]==="--n26"){shrink=0;args.shift()}
 if(args[0]==="--a30"){
  const dir=args[1],B=JSON.parse(fs.readFileSync(path.join(dir,"B26.json"))),T=JSON.parse(fs.readFileSync(path.join(dir,"T26.json")));
  const res=summarize(runA30(B,T,shrink));console.log("A30",26-shrink,JSON.stringify(res));assert(!res.failed.length);
 }else for(let part of args.length?args:["d5","d6","d7","four","l0","l1"]){
  const file=part.startsWith("d")?"compact-"+part+".b64":part==="four"?"completion-four.b64":"completion-five-"+part+".b64";
  const data=JSON.parse(zlib.gunzipSync(Buffer.from(fs.readFileSync(path.join(root,file),"utf8"),"base64")));
  const res=summarize(runPart(part,data,shrink));
  console.log(part,26-shrink,JSON.stringify(res));assert(!res.failed.length,"transport row failed");
  const expected=shrink?{d5:79,d6:110,d7:108,four:48,l0:49,l1:49}:{d5:83,d6:116,d7:114,four:50,l0:49,l1:49};
  assert(res.rows===expected[part],"transport coverage");
 }
}
