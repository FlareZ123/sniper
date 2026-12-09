// Node >= 14, no dependencies. Exact signed footprint Euler DP and support polynomial.
function footprints(m,l){
  const v=m*l;
  if(v>25) throw Error("this replay supports up to 25 cells");
  const neigh=Array.from({length:v},(_,i)=>{
    let x=0;
    for(let j=0;j<v;j++)
      if(Math.floor(i/l)!==Math.floor(j/l)&&i%l!==j%l)x|=1<<j;
    return x;
  });
  let d=new Map([[0,1n]]);
  for(const n of neigh){
    let e=new Map(d);
    for(const [k,w] of d)e.set(k|n,(e.get(k|n)||0n)-w);
    d=new Map([...e].filter(([k,w])=>w!==0n));
  }
  return d;
}
function euler(n,m,l){
  const v=m*l,T=2**v,F=T-1,fp=[...footprints(m,l)];
  let states=new Map([[0,1n]]),sizes=[];
  for(let step=0;step<n-1;step++){
    let out=new Map;
    for(const [k,w] of states){
      const u=k%T,d=Math.floor(k/T);
      for(const [x,z] of fp){
        const U=u|x,D=d|(u&x);
        if(step===n-2&&U!==F)continue;
        const key=U+T*D;
        out.set(key,(out.get(key)||0n)+w*z);
      }
    }
    states=new Map([...out].filter(([k,w])=>w!==0n)); sizes.push(states.size);
  }
  let total=0n;
  for(const [k,w] of states){
    const u=k%T,d=Math.floor(k/T);
    for(const [x,z] of fp)if((d|(u&x))===F)total+=w*z;
  }
  return {total,sizes,footprints:fp.length};
}
const cases=[[3,3,3],[4,3,3],[5,3,3],[4,3,4],[5,3,4],[5,3,5],[4,4,4],[5,4,4],[5,4,5],[5,5,5]];
const expected=[1574,6186,17164,22770,61020,160552,76707,195588,484488,1155664];
const data=new Map;
for(let i=0;i<cases.length;i++){
  const a=cases[i],z=euler(...a);
  if(z.total!==BigInt(expected[i]))throw Error("Euler mismatch");
  data.set([...a].sort((a,b)=>a-b).join(","),z.total);
  console.log(a.join(","),String(z.total),z.footprints,z.sizes.join(","));
}
function choose(n,k){
  if(k<0||k>n)return 0n;
  let r=1n;
  for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);
  return r;
}
function rank(n,m,l){
  [n,m,l]=[n,m,l].sort((a,b)=>a-b);
  if(n===1)return 0n;
  if(n===2)return (BigInt((m-1)*(l-1)*(m*l-2))/2n)**2n;
  return data.get([n,m,l].join(","));
}
function coeff(a,b,c){
  let s=0n;
  for(let i=0;i<=a;i++)for(let j=0;j<=b;j++)for(let k=0;k<=c;k++)
    s+=BigInt((-1)**(a+b+c-i-j-k))*choose(a,i)*choose(b,j)*choose(c,k)*rank(i+1,j+1,k+1);
  return s;
}
const exp=[1,14,36,24,136,288,168,540,288,144,582,756,312,756,288,144,216,0,0,0];
let ix=0; const table=new Map;
for(let a=1;a<=4;a++)for(let b=a;b<=4;b++)for(let c=b;c<=4;c++){
  const d=coeff(a,b,c);
  if(d!==BigInt(exp[ix++]))throw Error("coefficient mismatch");
  table.set([a,b,c].join(","),d);
  console.log("coefficient",a,b,c,String(d));
}
function B(n,m,l){
  let s=0n;
  for(let a=1;a<=4;a++)for(let b=1;b<=4;b++)for(let c=1;c<=4;c++)
    s+=table.get([a,b,c].sort((x,y)=>x-y).join(","))*choose(n-1,a)*choose(m-1,b)*choose(l-1,c);
  return s;
}
for(let n=1;n<=5;n++)for(let m=1;m<=5;m++)for(let l=1;l<=5;l++)
  if(B(n,m,l)!==rank(n,m,l))throw Error("reconstruction");
for(const n of [3,4,5,6,7,10])console.log("uniform",n,String(B(n,n,n)));
const R=[1n,2n,14n,B(3,3,3)];
for(let q=4;q<=14;q++){
  let t=0n;
  for(let s=1;s<=q;s++)
    t+=BigInt(s%2?1:-1)*choose(q,s)*2n**BigInt(s)*R[q-s]**(1n<<BigInt(s));
  if(t<BigInt(2*(q-1))*R[q-1]**2n||t>BigInt(2*q)*R[q-1]**2n)throw Error("ratio");
  R.push(t);
}
if(R[4]!==18906000n||R[5]!==3328970924658592n)throw Error("seed");
if(R[14].toString(2).length-1!==28295)throw Error("rate floor");
if(!(R[14]**1000n>2n**BigInt(1727*2**14)))throw Error("rate inequality");
console.log("PASS 10 Euler cases, 20 sorted coefficients, 125 grid entries, recurrence through q=14");
