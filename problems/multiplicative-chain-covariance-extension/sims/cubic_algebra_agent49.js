// Agent49: exact symbolic checks for the reviewed degree-three criterion.
// Run with Node.js. Uses BigInt coefficients in Z[u,v,w,z,lambda].
// This is an algebra diagnostic, not a proof of the analytic moment theorem.
const variables = ["u","v","w","z","lambda"];
const zeroKey = "0,0,0,0,0";
const c = n => new Map(n === 0n ? [] : [[zeroKey, n]]);
const variable = i => { const e=[0,0,0,0,0]; e[i]=1; return new Map([[e.join(","),1n]]); };
const add = (...ps) => {
  const r = new Map();
  for (const p of ps) for (const [k,v] of p) r.set(k,(r.get(k)||0n)+v);
  for (const [k,v] of r) if(v===0n) r.delete(k);
  return r;
};
const neg = p => new Map([...p].map(([k,v])=>[k,-v]));
const sub = (p,q) => add(p,neg(q));
const mul = (p,q) => {
  const r=new Map();
  for (const [a,x] of p) for (const [b,y] of q) {
    const aa=a.split(",").map(Number),bb=b.split(",").map(Number);
    const k=aa.map((v,i)=>v+bb[i]).join(",");
    r.set(k,(r.get(k)||0n)+x*y);
  }
  for(const [k,v] of r) if(v===0n) r.delete(k);
  return r;
};
const sq = p => mul(p,p);
const scale = (n,p) => mul(c(n),p);
const [u,v,w,z,l] = variables.map((_,i)=>variable(i));
const one=c(1n), om=sub(one,l), h=mul(l,om);
const P=sub(sub(h,mul(sq(u),om)),mul(sq(v),l));
const Q=sub(sub(h,mul(sq(w),om)),mul(sq(z),l));
const C=add(mul(mul(u,w),om),mul(mul(v,z),l));
const L=sub(scale(2n,mul(sq(w),om)),h);
const U=sub(h,scale(2n,mul(sq(z),l)));
const Delta=sub(mul(u,z),mul(v,w));
const AL=sub(sub(sq(add(u,w)),sq(add(v,z))),scale(4n,sq(w)));
const BL=add(sub(sq(Delta),sq(add(u,w))),
  scale(4n,mul(sq(w),add(one,sq(w),neg(mul(u,w)),mul(v,z)))));
const CL=scale(4n,mul(mul(sq(w),w),sub(u,w)));
const AU=sub(sub(sq(sub(v,z)),sq(sub(u,w))),scale(4n,sq(z)));
const BU=add(scale(2n,sq(sub(u,w))),neg(sq(sub(v,z))),neg(sq(Delta)),
  scale(4n,mul(sq(z),add(one,neg(sq(z)),neg(mul(v,z)),mul(u,w)))));
const CU=sub(sub(sq(Delta),sq(sub(u,w))),scale(4n,mul(mul(u,w),sq(z))));
const JL=add(mul(AL,sq(l)),mul(BL,l),CL);
const JU=add(mul(AU,sq(l)),mul(BU,l),CU);
const checks = [
  ["U_minus_L_equals_2Q",sub(sub(U,L),scale(2n,Q))],
  ["left_distance_factor",sub(sub(mul(P,Q),sq(sub(L,C))),mul(om,JL))],
  ["right_distance_factor",sub(sub(mul(P,Q),sq(sub(C,U))),mul(l,JU))],
  ["palindromic_boundary_factor",
    sub(sub(sq(sub(mul(u,w),sub(scale(2n,sq(w)),one))),
            mul(sub(one,sq(u)),sub(one,sq(w)))),
        mul(sub(u,w),sub(u,sub(scale(4n,mul(sq(w),w)),scale(3n,w)))))]
];
const report={ring:"Z[u,v,w,z,lambda]",method:"sparse exact BigInt coefficient expansion",
  checks:checks.map(([name,p])=>({name,remaining_monomials:p.size,pass:p.size===0}))};
if(checks.some(([,p])=>p.size!==0))throw Error(JSON.stringify(report));
console.log(JSON.stringify(report,null,2));
