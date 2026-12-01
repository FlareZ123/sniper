// Independent exhaustive orbit counts over Z/k, plus exact rational brackets.
function states(k,z,a,b){
 let S=[""];
 for(let j=0;j<a+b;j++){
  const opts=[];
  for(let u=1;u<k;u++){const v=(z-u+k)%k;if(v && (j>=a || u<=v))opts.push(u+","+v);}
  S=S.flatMap(s=>opts.map(v=>s+";"+v));
 }
 return S.map(s=>z+":"+s);
}
let n=0;
for(const k of [5,7,11]) for(const [a,b] of [[1,0],[0,1],[1,1],[2,0],[0,2]]){
 const S=Array.from({length:k},(_,z)=>z?states(k,z,a,b):[]);
 const orbits=new Set();
 for(let x=1;x<k;x++)for(let y=1;y<k;y++){
  const z=(2*k-x-y)%k;if(!z)continue;
  for(const u of S[x])for(const v of S[y])for(const w of S[z])orbits.add([u,v,w].sort().join("|"));
 }
 const C=((k-1)/2)**a*(k-2)**b, expected=(k-1)*C*C*((k-2)*C+3)/6;
 if(orbits.size!==expected)throw Error(JSON.stringify({k,a,b,got:orbits.size,expected}));
 n++;
}
function sign(p,q,a,b){
 const P=BigInt(p),Q=BigInt(q),A=BigInt(a),B=BigInt(b);
 const N=(Q-P)**A*(2n*Q-P)**(B+1n)-3n*2n**A*Q**(A+B+1n);
 return N>0n?1:N<0n?-1:0;
}
let brackets=[];
for(let p=-9;p<=9;p++){
 const t=p/10,r=Math.log(2/(1-t))/Math.log(2-t);let found=false;
 for(let a=32;a<=131072;a*=2){let b=Math.max(2,Math.round(r*a/2)*2);
  if(sign(p*10-1,100,a,b)>0&&sign(p*10+1,100,a,b)<0){brackets.push({target:t,a,b});found=true;break;}
 }
 if(!found)throw Error("No bracket "+p);
}
console.log(JSON.stringify({orbitChecks:n,brackets}));
