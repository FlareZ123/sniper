// Jacobsthal arithmetic and independent folded dual repeated-pair diagnostic.
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function factors(o){const a=[];for(let p=3;p*p<=o;p+=2)if(o%p===0){a.push(p);while(o%p===0)o/=p}if(o>1)a.push(o);return a}
let checks=0,rough=0,small=0,maxq=0,examples=[];
for(let o=1;o<=1201;o+=2){
 const ps=factors(o),k=ps.length;let gap=0;
 for(let t=0;t<o;t++){
  let q=0;while(gcd(o,t+q)!==1)q++;
  gap=Math.max(gap,q+1);checks++;
 }
 if(gap>2**k)throw Error("Kanold");
 if(k===0||ps[0]>=k+1){if(gap!==k+1)throw Error("rough formula");rough++}
 if(k===3){if(gap!==(ps[0]===3?5:4))throw Error("k3 formula");small++}
 maxq=Math.max(maxq,gap-1)
}
let graphs=0,vertices=0;
for(let b=4;b<=260;b+=2){
 let o=b;while(o%2===0)o/=2;
 for(let h=0;h<9;h++){
  let n=2*b+1+4*((b*17+h*37)%1200);
  let q=0;while(gcd(b,n+1+4*q)!==2)q++;
  const threshold=2*(3*b-2)*q+2*b+1;
  if(n<threshold)n+=4*o*Math.ceil((threshold-n)/(4*o));
  let cuts=[];for(let j=0;j<q;j++){cuts.push(b+1+(3*b-2)*j);cuts.push(3*b-1+(3*b-2)*j)}
  let m=(n-1)/2,par=Array.from({length:m+1},(_,i)=>i),color=new Uint8Array(m+1),c=0;
  for(let i=0;i<=m;i++){while(c<cuts.length&&i>=cuts[c])c++;color[i]=(i+c)%2}
  const root=i=>{while(par[i]!==i){par[i]=par[par[i]];i=par[i]}return i};
  let ec=0,cc=m+1;
  for(const d of [1,b-1,b]){
   let edges=new Set;
   for(let i=0;i<=m;i++)for(const raw of [i+d,i-d]){
    let j=(raw+n)%n;j=Math.min(j,n-j);if(i===j||color[i]!==color[j])continue;
    let a=Math.min(i,j),z=Math.max(i,j),key=a*(m+1)+z;if(edges.has(key))continue;edges.add(key);ec++;
    let x=root(a),y=root(z);if(x!==y){par[x]=y;cc--}
   }
  }
  if(ec!==m-1||cc!==2)throw Error(JSON.stringify({n,b,q,ec,cc,m}));
  graphs++;vertices+=m+1;
  if(b>100&&n<2*b*b+5&&q>0&&examples.length<6)examples.push({b,n,q})
 }
}
console.log(JSON.stringify({checks,rough,small,maxq,graphs,vertices,examples,PASS:true}));
