function oddMatchingCycles(n,m) {
 if(n<5||n%2!==1||m<2||2*m>=n) throw Error("range");
 let C=[];
 function block(a){C.push([[a+1,a+2],[a+3,a]])}
 if(m%2===0){for(let a=0;a<2*m;a+=4)block(a)}
 else if(n>=2*m+3){C.push([[0,1,3],[2,5,n-3]]);for(let a=6;a<6+2*(m-3);a+=4)block(a)}
 else {
  let j=(n-3)/4;if(j===2)C.push([[1,2,4,7,8],[3,6,10,9,5]]);
  else {let c=j%2===1?2*j+2:2*j;C.push([[1,2,c],[3,2*c-2,n+2-c]]);
   let used=new Set(C[0].flat());let rest=Array.from({length:n-1},(_,i)=>i+1).filter(x=>!used.has(x));
   for(let i=0;i<rest.length;i+=4){if(rest[i+3]!==rest[i]+3)throw Error("nonconsecutive block");block(rest[i])}
  }
 }
 return C;
}
function audit(){
 let cases=0,fullRows=0;const ck=(b,s)=>{if(!b)throw Error(s)};
 for(let n=5;n<=301;n+=2)for(let m=2;m<=(n-1)/2;m++){
  const C=oddMatchingCycles(n,m),used=C.flat(2);ck(used.length===2*m&&new Set(used).size===2*m&&used.every(u=>Number.isInteger(u)&&u>=0&&u<n),"label defect "+n+","+m);
  const V=Array.from({length:n},(_,i)=>2*i%n),S=new Map();
  for(const [A,B] of C)for(let i=0;i<A.length;i++){let a=A[i],b=B[i],c=(a+b)%n;ck(c===2*A[(i+1)%A.length]%n,"midpoint");V[a]=c;ck(2*a%n!==c,"incidences");S.set(a+":"+b,[2*a%n,c]);}
  ck(new Set(V).size===n,"role injection");cases++;
  if(n<=31){let R=V.map(v=>[v]);for(let a=0;a<n;a++)for(let b=a+1;b<n;b++){let c=(a+b)%n;if(S.has(a+":"+b)){let [x,y]=S.get(a+":"+b);R[a].push(x);R[b].push(y)}else if(S.has(b+":"+a)){let [x,y]=S.get(b+":"+a);R[b].push(x);R[a].push(y)}else {R[a].push(c);R[b].push(c)}}for(const row of R)ck(row.length===n&&new Set(row).size===n,"row defect");fullRows+=n;}
 }
 return {cases,fullRows}
}
console.log(audit());
