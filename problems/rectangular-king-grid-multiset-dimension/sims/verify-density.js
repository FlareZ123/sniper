// Node.js, no dependencies. Finite sanity check of the explicit all-size construction.
for(let h=4;h<=24;h++){
 const L=h-1,g=L%2?L:L-1;
 const lengths=[...Array.from({length:29},(_,i)=>2*h+1+i),4*h+1,5*h+3,100];
 for(const n of lengths){
  const q=2*g*Math.floor((n-2)/(2*g));
  const S=[];
  for(let j=0;j<=q/g;j++)S.push([j*g,j%2?L:0]);
  for(let x=q+1;x<n;x++)S.push([x,0]);
  if(S.length!==q/g+n-q||g*S.length>=n+2*g*g)throw Error('weight');
  const P=new Set();
  for(let x=0;x<n;x++)for(let y=0;y<h;y++){
   const p=S.map(([a,b])=>Math.max(Math.abs(x-a),Math.abs(y-b))).sort((a,b)=>a-b).join(',');
   if(P.has(p))throw Error('collision '+JSON.stringify({h,n,x,y}));
   P.add(p);
  }
 }
}
console.log('PASS 21 heights, 32 lengths per height');
