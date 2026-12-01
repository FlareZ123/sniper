// Agent 47: independent finite checks of the subcubic density ingredients.
"use strict";
function check(b,msg){if(!b)throw Error(msg);}
function flow(n,E){
  const ans=Array(E.length+1).fill(0);
  for(let mask=0;mask<2**E.length;mask++){
    const p=Array.from({length:n},(_,i)=>i);
    function root(a){while(p[a]!==a)a=p[a];return a;}
    let c=n,k=0;
    for(let i=0;i<E.length;i++)if(mask&(1<<i)){
      k++;const a=root(E[i][0]),b=root(E[i][1]);
      if(a!==b){p[a]=b;c--;}
    }
    ans[k-n+c]+=(E.length-k)%2?-1:1;
  }
  while(ans.length>1&&ans.at(-1)===0)ans.pop();
  return ans;
}
function mul(a,b){const c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;}
function add(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0)+(b[i]||0));}
function pow(a,n){let r=[1];while(n--)r=mul(r,a);return r;}
function eq(a,b){return JSON.stringify(a)===JSON.stringify(b);}
function prism(n){let e=[];for(let i=0;i<n;i++){for(let r=0;r<2;r++)e.push([2*i+r,2*((i+1)%n)+r]);e.push([2*i,2*i+1]);}return e;}
function quotient(n,E,h){
  const key=(a,b)=>a<b?a+","+b:b+","+a;
  const rep=new Map(),vertices=[];
  for(let a=0;a<n;a++){
    check(h(h(a))===a&&h(a)!==a,"vertex freeness");
    const b=Math.min(a,h(a));if(!rep.has(b)){rep.set(b,vertices.length);vertices.push(b);}
  }
  const unseen=new Set(E.map(([a,b])=>key(a,b))),edges=[];
  for(const [a,b] of E){
    const k=key(a,b);if(!unseen.has(k))continue;
    const mate=key(h(a),h(b));check(mate!==k&&unseen.has(mate),"edge freeness");
    unseen.delete(k);unseen.delete(mate);
    edges.push([rep.get(Math.min(a,h(a))),rep.get(Math.min(b,h(b)))]);
  }
  return [vertices.length,edges];
}
function gp(n){let e=[];for(let i=0;i<n;i++)e.push([i,(i+1)%n],[i,n+i],[n+i,n+(i+2)%n]);return e;}
const p=flow(10,gp(5));check(eq(p,[240,-620,624,-325,95,-15,1]),"Petersen");
const d=quotient(20,gp(10),a=>a<10?(a+5)%10:10+(a-10+5)%10);
check(d[0]===10&&d[1].length===15&&eq(flow(...d),p),"dodecahedron quotient");
let exact=0;
for(const n of [4,6]){
  const m=n/2-1,E=prism(n);
  const formula=add(add(pow([-2,1],n),mul([-1,1],pow([-3,1],n))),[1,-3,1]);
  check(eq(flow(2*n,E),formula),"prism formula");
  const q=quotient(2*n,E,a=>2*(n-1-Math.floor(a/2))+(1-a%2));
  check(eq(flow(...q),mul([-1,1],pow([-2,1],m+1))),"ladder quotient");
  exact+=2;
}
const tetra=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]],theta=[[0,1],[0,1],[0,1]];
const sum=tetra.slice(1).concat(theta.slice(1).map(([a,b])=>[a+4,b+4]),[[0,4],[1,5]]);
check(eq(flow(6,sum),mul(flow(4,tetra),[-2,1])),"two-edge sum theta");
function sign(x){return x>0n?1:x<0n?-1:0;}
// Sign of F_X R_H + F_Q, multiplied by a common positive denominator.
function bracket(m,b,a,d){
  a=BigInt(a);d=BigInt(d);m=BigInt(m);b=BigInt(b);
  const n=2n*m+2n,z=a-2n*d,w=3n*d-a;
  const pg=d*z**n+(a-d)*w**n+(a*a-3n*a*d+d*d)*d**(n-1n);
  return sign(pg*z*(-w)**b+(a-d)*z**(m+1n)*d**(m+b+2n));
}
let brackets=0, rows=[];
for(const a of [2100,2200,2400,2500,2600,2650,2700,2800,2900]){
  const t=a/1000,r=Math.log(t-2)/Math.log(3-t),parity=t*t-3*t+1>0?1:0;
  let found=false;
  for(let m=16;m<=4096;m*=2){
    let b=Math.max(1,Math.round(m*r));if(b%2!==parity)b++;
    if(bracket(m,b,a-2,1000)*bracket(m,b,a+2,1000)===-1){
      rows.push([t,m,b]);brackets++;found=true;break;
    }
  }
  check(found,"middle interval bracket "+a);
}
console.log(JSON.stringify({petersen:p,prism_and_quotient:exact,two_edge_sum:1,middle_brackets:brackets,rows}));
