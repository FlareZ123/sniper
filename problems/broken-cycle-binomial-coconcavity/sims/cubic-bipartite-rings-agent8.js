// Exact independent arithmetic and graph checks; Node.js, no dependencies.
function exactRingChecks(){
 const bi=(n)=>BigInt(n), P=(a)=>a.map(bi);
 function trim(a){while(a.length>1&&a[a.length-1]===0n)a.pop();return a}
 function add(a,b){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n)))}
 function scale(a,s){return trim(a.map(x=>x*s))}
 function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}
 function pow(a,n){let r=[1n];while(n-- >0)r=mul(r,a);return r}
 function eq(a,b){return trim([...a]).join(",")===trim([...b]).join(",")}
 function assert(v,msg){if(!v)throw new Error(msg)}
 function nbc(n,edges){
   const N=Array(n).fill(0);for(const [a,b] of edges){N[a]|=1<<b;N[b]|=1<<a}
   const lim=1<<n,indep=new Uint8Array(lim);indep[0]=1;
   for(let s=1;s<lim;s++){let bit=s&-s,i=31-Math.clz32(bit);indep[s]=indep[s^bit]&&!(N[i]&s)?1:0}
   const memo=new Map([[0,[1n]]]);
   function f(s){if(memo.has(s))return memo.get(s);let b=s&-s,u=s^b,out=Array(n+1).fill(0n);for(let t=u;;t=(t-1)&u){if(indep[t|b]){let g=f(u^t);for(let i=0;i<g.length;i++)out[i+1]+=g[i]}if(!t)break}trim(out);memo.set(s,out);return out}
   const S=f(lim-1);let chi=[0n],p=[1n];for(let k=0;k<=n;k++){chi=add(chi,scale(p,S[k]||0n));p=mul(p,[-bi(k),1n])}
   return trim(Array.from({length:n+1},(_,i)=>(chi[n-i]||0n)*(i%2?-1n:1n)))
 }
 function contraction(n,edges,a,b){let v=[];for(let i=0;i<n;i++)if(i!==b)v.push(i);let get=i=>v.indexOf(i===b?a:i);return edges.map(([x,y])=>[get(x),get(y)])}
 function ring(n,edges,a,b,m){let all=[];for(let k=0;k<m;k++){for(let [x,y] of edges)all.push([k*n+x,k*n+y]);all.push([k*n+b,((k+1)%m)*n+a])}return all}
 function checkConnectivity(n,edges){const N=Array.from({length:n},()=>[]);for(let [x,y] of edges){N[x].push(y);N[y].push(x)}assert(N.every(v=>v.length===3&&new Set(v).size===3),"not simple cubic");for(let del=-1;del<n;del++){let s=del===0?1:0,q=[s],seen=new Set(q);for(let i=0;i<q.length;i++)for(let j of N[q[i]])if(j!==del&&!seen.has(j)){seen.add(j);q.push(j)}assert(seen.size===n-(del>=0?1:0),"not 2conn")}}
 function homog(a,x,y){let d=a.length-1;return a.reduce((s,c,i)=>s+c*x**bi(i)*y**bi(d-i),0n)}
 const blocks=[
 {name:"K33-minus-edge",edges:Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>[i,j+3])).flat().filter(([x,y])=>x!==0||y!==3),a:0,b:3,D:P([1,9,36,79,98,64,17]),E:P([0,0,0,0,4,16,17]),pnum:283,pden:456,R:P([-2765614653575,-8571852404212,-2965468809018,13344324680300,10946445988681]),factor:304},
 {name:"Director-subdivided-K4",edges:[[0,3],[1,2],[1,3],[2,3],[0,4],[1,4],[0,5],[2,5]],a:4,b:5,D:P([1,9,35,75,92,60,16]),E:P([0,0,0,1,7,18,16]),pnum:89,pden:144,R:P([-3278041487,-16430365732,-25905054522,-11496554212,1642377169]),factor:288},
 {name:"prism-minus-rung",edges:[[0,1],[1,2],[2,0],[3,4],[4,5],[5,3],[1,4],[2,5]],a:0,b:3,D:P([1,9,34,69,79,48,12]),pnum:38,pden:63,R:P([-15874043,-57426973,1927635,173160776,134507020]),factor:63}
 ];
 let count=0,result=[];
 for(const b of blocks){
  const A=nbc(6,b.edges),C=nbc(5,contraction(6,b.edges,b.a,b.b));
  assert(eq(mul(P([1,1]),A),b.D),b.name+" D");
  const rhs=mul(P([0,0,1]),add(A,scale(C,-1n)));
  if(!b.E){let e=[rhs[0]];for(let i=1;i<rhs.length-1;i++)e.push(rhs[i]-e[i-1]);b.E=trim(e)}
  assert(eq(mul(P([1,1]),b.E),rhs),b.name+" E");
  assert(b.E.every((x,i)=>x>=0n&&x<=b.D[i]),"coefficient bounds");
  const S=b.D.reduce((s,x)=>s+x,0n),M=b.D.reduce((s,x,i)=>s+bi(i)*x,0n);
  assert(M*bi(b.pden)===6n*S*bi(b.pnum),b.name+" mean");
  assert(eq(add(scale(b.D,bi(b.pden)**6n),scale(pow(P([b.pden-b.pnum,b.pnum]),6),-S)),scale(mul(P([1,-2,1]),b.R),-bi(b.factor))),b.name+" crossing");
  assert(b.R.reduce((s,x)=>s+x,0n)>0n||b.name==="Director-subdivided-K4","R(1)");
  const ring2=ring(6,b.edges,b.a,b.b,2);
  const E2=pow(b.E,2);assert(E2[0]===0n,"E2 constant");const formula=add(pow(b.D,2),scale(add(E2,E2.slice(1)),-1n));
  assert(eq(nbc(12,ring2),formula),b.name+" direct ring");
  for(let m=2;m<=16;m++){checkConnectivity(6*m,ring(6,b.edges,b.a,b.b,m));count++}
  result.push({name:b.name,A:A.join(","),C:C.join(","),D:b.D.join(","),E:b.E.join(",")});
 }
 const R=blocks[0].R,K=456n**6n;
 const x=80n,y=81n,b=100n,rx=homog(R,x,b),ry=homog(R,y,b);
 assert(rx<0n&&ry>0n,"bracket");
 assert(-rx<210000000000n*b**4n&&ry<210000000000n*b**4n,"R endpoints");
 let deriv=4n*R[4]*x**3n+3n*R[3]*x**2n*b+2n*R[2]*y*b**2n+R[1]*b**3n;
 assert(deriv>33000000000000n*b**3n,"R' lower");
 assert((-rx)*(b-x)**2n*2000000n>K*b**6n,"W left margin");
 assert(ry*(b-y)**2n*2000000n>K*b**6n,"W right margin");
 assert((19n**2n*33000000000000n-2n*20n*100n*210000000000n)*100000n>=12n*K*10000n,"W' margin");
 assert(20n**2n*210000000000n*1000000n<K*10000n,"W magnitude");
 const Rdir=blocks[1].R;
 assert(homog(Rdir,8n,1n)===-951703329071n&&homog(Rdir,9n,1n)===145187835904n,"Director root signs");
 assert(homog(blocks[2].R,0n,1n)<0n&&homog(blocks[2].R,1n,1n)>0n,"prism root signs");
 return {result,regularityConnectivityCases:count,exactDirectRingCases:3,intervalCertificates:"PASS"};
}
console.log(JSON.stringify(exactRingChecks(),null,2));
