// Standalone regression for the all-modulus primitive-basis parameterization.
// node all-modulus-affine-basis-agent16.js
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b){let t=a%b;a=b;b=t}return a};
const mod=(a,m)=>((a%m)+m)%m;
const inv=(x,m)=>{if(m===1)return 0;for(let i=1;i<m;i++)if(mod(i*x,m)===1)return i;throw Error("nonunit")};
const mu=(x)=>{let n=x,s=1;for(let q=2;q*q<=n;q++)if(n%q===0){n/=q;s=-s;if(n%q===0)return 0;}return n>1?-s:s};
const assert=(x,s)=>{if(!x)throw Error(s)};
let bases=0,phase=0,fourier=0,tuples=0,moduli=0;let maxerr=0;
for(let p=2;p<=120;p++){moduli++;let B=Math.floor(2*Math.sqrt(p));
for(let X=1;X<=B;X++)for(let Y=-B;Y<=B;Y++){
let d=gcd(X,Y),a=X/d,b=Y/d;let actual=[];
for(let r=0;r<p;r++)if(mod(r*X+Y,p)===0&&gcd(X,(r*X+Y)/p)===1)actual.push(r);
if(p%d!==0||gcd(a,p/d)!==1){assert(actual.length===0,"nonpermitted tuple");continue;}
let q=p/d,c0=mod(-q*inv(b,a),a), candidates=[];
let k=mod(-b*b*inv(q,a),a), v=(b*b+k*q)/a+b-a;
assert(Number.isInteger(v),"nonintegral phase");
for(let j=0;j<d;j++){let c=c0+j*a;if(gcd(c,d)!==1)continue;let e=(q+b*c)/a;
let rr=[];for(let r=0;r<p;r++)if(mod(r*X+Y,p)===0&&mod(r*c+e,p)===0)rr.push(r);
assert(rr.length===1,"basis not unique");let r=rr[0];candidates.push(r);bases++;
assert(mod(a*(r*r-r-1)-v,q)===0,"phase congruence");phase++;
}
assert(candidates.sort((x,y)=>x-y).join(",")===actual.join(","),"basis lift mismatch");
for(let n=-4;n<=4;n++){let zr=0,zi=0,wr=0,wi=0;
for(let j=0;j<d;j++){let c=c0+j*a;if(gcd(c,d)!==1)continue;let ang=2*Math.PI*n*c/(d*a);zr+=Math.cos(ang);zi+=Math.sin(ang)}
for(let ell=1;ell<=d;ell++)if(d%ell===0&&gcd(ell,a)===1){let D=d/ell;if(n%D!==0)continue;let k0=mod(-q*inv(ell*b,a),a),ang=2*Math.PI*(n/D)*k0/a;wr+=mu(ell)*D*Math.cos(ang);wi+=mu(ell)*D*Math.sin(ang)}
let err=Math.hypot(zr-wr,zi-wi);maxerr=Math.max(err,maxerr);assert(err<1e-8,"Mobius Fourier mismatch");fourier++;
}
tuples++;
}
}
console.log({moduli,tuples,bases,phase,fourier,maxerr});
