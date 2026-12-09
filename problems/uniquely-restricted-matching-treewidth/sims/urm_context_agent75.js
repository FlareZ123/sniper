// Node.js, direct capped-permanent verification of the identity context matrix.
// The all-order proof is analytic; this is a finite independent diagnostic.
function perms(n){const out=[];function go(a,u){if(a.length===n){out.push(a);return}for(let i=0;i<n;i++)if(!(u>>i&1))go([...a,i],u|1<<i)}go([],0);return out}
function adj(p,q){let m=p.length,n=2*m,a=Array.from({length:n},(_,i)=>1<<i);for(let i=0;i<m;i++)a[i]|=1<<(m+i);for(let i=1;i<m;i++){a[p[i-1]]|=1<<p[i];a[m+q[i-1]]|=1<<q[i]}return a}
function count(a){let n=a.length;const memo=new Map();function f(i,s){if(i===n)return 1;if(memo.has(s))return memo.get(s);let avail=a[i]&~s,t=0;while(avail&&t<2){let b=avail&-avail;avail^=b;t+=f(i+1,s|b)}t=Math.min(t,2);memo.set(s,t);return t}return f(0,0)}
let checks=0;for(let m=1;m<=7;m++){let P=perms(m);let n=0;for(let p of (m<=4?P:[P[0]]))for(let q of P){let c=count(adj(p,q));if((c===1)!==(p.join(",")===q.join(",")))throw Error(JSON.stringify({p,q,c}));n++;}checks+=n;console.log({m,checks:n})}console.log({pass:checks})
