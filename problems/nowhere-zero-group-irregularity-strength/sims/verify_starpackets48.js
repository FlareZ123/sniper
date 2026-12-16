// Agent48 independent exact packet audit; node verify_starpackets48.js
// Uses a separate JS residue-vector decoder, profile enumerator and checker.
// No search, optimizer or third-party dependency.
function inflate64(s) {
  const B="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  let bytes=[],acc=0,k=0;
  for(const c of s){if(c==="=")break;const x=B.indexOf(c);if(x<0)continue;acc=(acc<<6)|x;k+=6;if(k>=8){k-=8;bytes.push((acc>>>k)&255)}}
  if((bytes[0]&15)!==8||((bytes[0]<<8|bytes[1])%31)!==0||(bytes[1]&32))throw Error("bad zlib header");
  let pos=16, out=[];
  const bits=n=>{let v=0;for(let i=0;i<n;i++,pos++){if(pos>=8*(bytes.length-4))throw Error("truncated");v|=((bytes[pos>>3]>>(pos&7))&1)<<i}return v};
  function huff(lens){let count=Array(16).fill(0),next=Array(16).fill(0),map=new Map();for(let x of lens)if(x)count[x]++;let code=0;for(let n=1;n<16;n++){code=(code+count[n-1])<<1;next[n]=code}
    for(let i=0;i<lens.length;i++){let n=lens[i];if(n)map.set((1<<n)|next[n]++,i)}
    return ()=>{let v=1;for(let n=1;n<16;n++){v=v*2+bits(1);if(map.has(v))return map.get(v)}throw Error("invalid Huffman symbol")}}
  const lbase=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],lex=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0];
  const dbase=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],dex=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];
  let final=0;while(!final){final=bits(1);let type=bits(2),lit,dist;
    if(type===0){pos=(pos+7)&~7;let n=bits(16),inv=bits(16);if((n^inv)!==65535)throw Error("stored length");for(let i=0;i<n;i++)out.push(bits(8));continue}
    if(type===1){lit=huff(Array.from({length:288},(_,i)=>i<144?8:i<256?9:i<280?7:8));dist=huff(Array(32).fill(5))}
    else if(type===2){let nl=bits(5)+257,nd=bits(5)+1,nc=bits(4)+4,order=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15],cl=Array(19).fill(0);for(let i=0;i<nc;i++)cl[order[i]]=bits(3);const get=huff(cl);let lens=[];while(lens.length<nl+nd){let x=get();if(x<16)lens.push(x);else{let n=x===16?bits(2)+3:x===17?bits(3)+3:bits(7)+11;if(x===16&&!lens.length)throw Error("repeat without prior");let v=x===16?lens[lens.length-1]:0;while(n--)lens.push(v)}}if(lens.length!==nl+nd)throw Error("bad dynamic lengths");lit=huff(lens.slice(0,nl));dist=huff(lens.slice(nl))}
    else throw Error("invalid block");
    while(true){let v=lit();if(v<256)out.push(v);else if(v===256)break;else{let i=v-257;if(i<0||i>=lbase.length)throw Error("bad length");let n=lbase[i]+bits(lex[i]),j=dist();if(j>=dbase.length)throw Error("bad distance");let d=dbase[j]+bits(dex[j]);if(d>out.length)throw Error("distance too large");while(n--)out.push(out[out.length-d])}}
  }
  let a=1,b=0;for(let x of out){a=(a+x)%65521;b=(b+a)%65521}
  let ad=bytes.slice(-4).reduce((a,x)=>a*256+x,0);if(b*65536+a!==ad)throw Error("Adler32 mismatch");
  let chunks=[];for(let i=0;i<out.length;i+=8192)chunks.push(String.fromCharCode(...out.slice(i,i+8192)));
  return chunks.join("");
}
function review(U,R,H) {
 const check=(v,s)=>{if(!v)throw Error(s)};
 const key=v=>v.join(",");
 const eq=(x,y)=>key(x)===key(y);
 const range=n=>Array.from({length:n},(_,i)=>i);
 const mod=(a,m)=>m?((a%m)+m)%m:a;
 const neg=(x,mods)=>x.map((v,i)=>mod(-v,mods[i]));
 const sum=(xs,mods)=>mods.map((m,i)=>mod(xs.reduce((a,x)=>a+x[i],0),m));
 const prod=axes=>axes.reduce((a,b)=>a.flatMap(x=>b.map(y=>[...x,y])),[[]]);
 const counts={unique:0,rank2:0,high:0,tiles:0,relative:0};
 function verify(atoms,mods,prf,packets){
   check(new Set(atoms.map(key)).size===atoms.length,"atoms duplicate");
   const remain=new Set(range(atoms.length)),got=[0,0,0],zero=mods.map(()=>0);
   for(const [tag,ids] of packets){
     check([0,1,2].includes(tag)&&ids.length===4-tag,"packet shape");
     for(const i of ids)check(Number.isInteger(i)&&remain.delete(i),"bad or repeated atom");
     got[tag]++;
     const vs=ids.map(i=>atoms[i]),leaves=tag===2?vs:vs.slice(1);
     check(leaves.every(v=>!eq(v,zero)),"zero leaf");
     check(eq(sum(leaves,mods),tag===2?zero:vs[0]),"sum relation "+JSON.stringify({tag,vs,prf}));
   }
   check(remain.size===0&&eq(got,prf),"incomplete cover");
 }
 function bycode(reg,prf,code){
   let i=0,packets=[];
   prf.forEach((c,t)=>{for(let j=0;j<c;j++){const ids=Array.from(code.slice(i,i+4-t),s=>s.charCodeAt(0)-33);packets.push([t,ids]);i+=4-t}});
   check(i===code.length,"code length");verify(...reg,prf,packets)
 }
 function blockReg(core,finite,H,g,b,extra=[]){
   const f=finite.length,n=extra.length+2*g+b,mods=[...finite,...Array(n).fill(0)];
   const atoms=core.map(x=>[...x,...Array(n).fill(0)]);
   const coset=(vec,K)=>{for(const u of K){const x=[...u,...vec];atoms.push(x,neg(x,mods))}};
   let pos=0;
   const vector=inds=>range(n).map(i=>inds.includes(i)?1:0);
   for(const K of extra)coset(vector([pos++]),K);
   for(let i=0;i<g;i++){coset(vector([pos]),H);coset(vector([pos+1]),H);coset(vector([pos,pos+1]),H);pos+=2}
   for(let j=0;j<b;j++)coset(vector([pos++]),H);
   check(pos===n&&mods.length===f+n,"reg dims");return [atoms,mods]
 }
 const profile=(n,emin=1,cmin=2)=>{let r=[];for(let e=emin;4*e<=n;e++)for(let a=0;4*e+3*a<=n;a+=2){if(e+a>=cmin&&(n-4*e-3*a)%2===0)r.push([e,a,(n-4*e-3*a)/2])}return r};
 const reduc=(g,b,e,a,p)=>(g>0&&(p>=9||a>=6&&e+a>=8||e>=4&&a>=2&&e+a>=7||e>=5&&p>=1&&e+a>=6))||(3*g+b>=4&&e>=7&&e+a>=8);
 const r0U=(g,b,e,a,p)=>(g>0&&(p>=9||a>=6&&e+a>=8))||(3*g+b>=4&&e>=7&&e+a>=8);
 function uniqueReg(k,g,b) {
   const m=k===0?[4,3]:k===2?[4,9]:[4,3,3];
   const hs=range(3).map(i=>k===0?[0,i]:k===2?[0,3*i]:[0,i,0]);
   const core=prod(m.map(range)),K=prod([[0],...m.slice(1).map(range)]);
   return blockReg(core,m,hs,g,b,k===0?[]:[K])
 }
 let expected=new Set();
 for(let g=0;g<=2;g++)for(let b=0;b<=2;b++)for(const p of profile(12+18*g+6*b))if(!r0U(g,b,...p))expected.add(key([0,g,b,...p]));
 for(const k of [2,3]){for(const p of profile(54))expected.add(key([k,0,0,...p]));expected.add(key([k,0,1,15,0,0]));expected.add(key([k,1,0,18,0,0]))}
 for(const [k,g,b,ps] of U.regions){const reg=uniqueReg(k,g,b);for(const [p,packets] of ps){check(expected.delete(key([k,g,b,...p])),"extra unique profile");verify(...reg,p,packets);counts.unique++}}
 check(expected.size===0&&counts.unique===189,"missing unique profiles");
 const [ua,um]=uniqueReg(0,1,0);const tiles=new Set(["3,2,0","4,0,1"]);
 for(const [p,packets] of U.good_block){check(tiles.delete(key(p)),"unexpected mixed tile");verify(ua.slice(12),um,p,packets);counts.tiles++}check(!tiles.size,"missing tile");
 const [ta,tm]=uniqueReg(0,0,4);const t=ta.slice(12),idx=new Map(t.map((v,i)=>[key(v),i]));
 const v=(j,h)=>[0,mod(h,3),...range(4).map(i=>i===j?1:0)];
 const pk=[];for(let i=0;i<3;i++){let j=i+1;for(const packet of [[v(j,0),v(j,1),v(0,i),neg(v(0,i+1),tm)],[neg(v(j,2),tm),neg(v(j,0),tm),neg(v(j,1),tm),v(j,2)]])pk.push([0,packet.map(x=>idx.get(key(x)))])}
 verify(t,tm,[6,0,0],pk);counts.tiles++;
 function genericRank(g,b){return blockReg(prod([range(2),range(2),range(3)]),[2,2,3],range(3).map(h=>[0,0,h]),g,b)}
 let domains=new Map();for(let g=0;g<2;g++)for(let b=0;b<3;b++){const ps=profile(12+18*g+6*b).filter(p=>!reduc(g,b,...p));if(ps.length)domains.set(key([g,b]),ps)}
 for(const [g,b,codes] of R.r0){const k=key([g,b]),ps=domains.get(k);check(ps&&ps.length===codes.length,"rank2 domain");domains.delete(k);const reg=genericRank(g,b);ps.forEach((p,i)=>{bycode(reg,p,codes[i]);counts.rank2++})}
 check(domains.size===0&&counts.rank2===37,"missing generic rank2");
 const names=new Map([["c8",[[8,2,1],1]],["c5",[[4,2,5],5]],["c23",[[4,2,23],23]],["c29",[[4,2,29],29]],["i5new",[[4,2,0],11]],["i8",[[4,2,0],17]]]);
 function extend(core,m,b,step=1){return blockReg(core,m,range(3).map(h=>m.map((_,i)=>i===m.length-1?step*h:0)),0,b)}
 for(const [name,ms,q,B,T,codes,pure] of R.linked){
   const x=names.get(name);check(x&&eq(x[0],ms)&&x[1]===q,"rank2 linked type");names.delete(name);
   const whole=prod([range(ms[0]),range(ms[1]),ms[2]?range(q):range(q).map(i=>i-(q-1)/2)]),left=new Set(whole.map(key)),bs=new Set(B.map(key));
   check(B.length===16&&bs.size===16&&B.some(v=>v.every(w=>w===0)),"reserve size");
   for(const v of B){check(left.delete(key(v))&&bs.has(key(neg(v,ms))),"invalid reserve");}
   check(whole.filter(v=>eq(v,neg(v,ms))).every(v=>bs.has(key(v))),"miss involution");
   for(const tri of T){check(tri.length===3&&sum(tri,ms).every(v=>v===0),"relative triple");for(const v of [...tri,...tri.map(v=>neg(v,ms))])check(left.delete(key(v)),"relative overlap")}
   check(!left.size,"relative coverage");counts.relative++;
   const core=B.flatMap(v=>range(3).map(h=>[...v,h])),m=[...ms,3],ps=profile(48);
   check(ps.length===codes.length,"rank2 linked domain");ps.forEach((p,i)=>{bycode(extend(core,m,0),p,codes[i]);counts.rank2++});
   bycode(extend(core,m,2),[15,0,0],pure);counts.rank2++
 }
 check(!names.size&&counts.rank2===349&&counts.relative===6,"rank2 count");
 const core=(r,b)=>{const m=[...Array(r).fill(2),3];return extend(prod(m.map(range)),m,b)};
 const coreDomain=new Set([...range(4).map(b=>key([2,0,b])),...range(3).map(b=>key([3,0,b]))]);
 for(const [r,g,b,codes] of H.cores){check(coreDomain.delete(key([r,g,b])),"high core domain");const n=3*2**r+6*b,ps=r===2?range(Math.floor(n/4)).map(i=>[i+1,0,(n-4*(i+1))/2]):profile(n);check(ps.length===codes.length,"high core count");ps.forEach((p,i)=>{bycode(core(r,b),p,codes[i]);counts.high++})}
 check(!coreDomain.size,"high core missing");
 for(let b=0;b<3;b++)check(profile(24+18+6*b).every(p=>reduc(1,b,...p)),"unexpected rank3 g1");
 const lm=[...Array(8).fill(2),3],la=[];for(let j=0;j<4;j++)for(const v of [[0,1],[1,0],[1,1]])for(let h=0;h<3;h++)la.push([...Array(2*j).fill(0),...v,...Array(6-2*j).fill(0),h]);
 const lp=profile(36,0,0).filter(p=>p[1]>=4);check(lp.length===H.line.length,"line domain");lp.forEach((p,i)=>{bycode([la,lm],p,H.line[i]);counts.high++});
 bycode(core(2,0),[0,2,3],H.special);counts.high++;
 const kinds=new Set(["c4cube","e9","e33"]);
 for(const [k,codes,pure] of H.linked){check(kinds.delete(k),"high linked kind");const m=k==="c4cube"?[4,4,4,3]:k==="e9"?[2,2,2,9]:[2,2,2,3,3];let a;
   if(k==="c4cube"){const rows=prod([[0,2],[0,2],[0,2]]);for(const i of [1,5,24,30]){const v=[Math.floor(i/16),Math.floor(i/4)%4,i%4];rows.push(v,neg(v,[4,4,4]))}a=rows.flatMap(v=>range(3).map(h=>[...v,h]))}
   else a=prod(m.map(range));
   const ps=profile(a.length),step=k==="e9"?3:1;check(codes.length===ps.length,"high linked count");ps.forEach((p,i)=>{bycode(extend(a,m,0,step),p,codes[i]);counts.high++});
   bycode(extend(a,m,2,step),[(a.length+12)/4,0,0],pure);counts.high++
 }
 check(!kinds.size&&counts.high===382,"high count");return counts;
}
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const files=["mixed_unique26.json.zlib.b64","rank2_mixed26.json.zlib.b64","high_macro26.json.zlib.b64"],pins=["37f7770411135e7b6a1aae5d02a98754a4070ccd","909e8cc8224fd250931973b29999556e780cb137","45f11e3c402fb0b1f8c62b534d881ac3fabdc9d3"];
const data=files.map((f,i)=>{const b=fs.readFileSync(path.join(__dirname,f));const sha=crypto.createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex');if(sha!==pins[i])throw Error('wrong blob '+f);return JSON.parse(inflate64(b.toString('ascii')))});
console.log('PASS',review(...data));
