// Agent 15: exact caterpillar spectrum, independent normalized ternary-word census.
function predicted(m,L,canonical,modified){
  const ans=new Set();
  for(let k=0;k<m;k++){
    const R=m-1-k;
    if(k===0){if(L===3*m-2)ans.add(2*(m-1));continue;}
    const e=canonical?Math.floor(k/2)+1:Math.floor((k-1)/2),o=canonical?Math.ceil(k/2):Math.floor(k/2);
    for(let z=0;z<=Math.min(k,R);z++){
      const p=R-z,ee=Math.max(0,e-z),oo=Math.max(0,o-z),l0=3*m-2-4*k-z;
      if(p<ee+oo)continue;
      if(modified?L!==l0+z:(z===0?L!==l0:L<l0))continue;
      for(let j=oo;j<=p-ee;j++)ans.add(2*Math.abs(p-2*j));
    }
  }
  return [...ans].sort((a,b)=>a-b);
}

function direct(m,L,canonical,modified){
  const ans=new Set();
  for(let q=0;q<3**(m-1);q++){let a=[1],v=q;for(let i=1;i<m;i++){a.push(v%3-1);v=Math.floor(v/3);}
    if(a[m-1]===0)continue;
    let l=0,z=0,w=0,ok=true;
    for(let i=0;i<m;i++){const left=a[i-1]??0,right=a[i+1]??0;if(!a[i]){if(left+right!==0){ok=false;break;}z++;if(modified)l++;}else{const b=1+a[i]*(left+right);if(b<0||(canonical&&(i===0||i===m-1)&&b===0)){ok=false;break;}l+=b;w+=(1-b)*a[i];}}
    if(ok&&(modified||z===0?l===L:l<=L))ans.add(Math.abs(w));
  }
  return [...ans].sort((a,b)=>a-b);
}

function test(){
  let cells=0,mbdfFullSpectrum=0;
  for(let m=2;m<=9;m++)for(let L=0;L<=3*m+5;L++)for(const canonical of [false,true])for(const modified of [false,true]){
    const a=predicted(m,L,canonical,modified),b=direct(m,L,canonical,modified);
    if(JSON.stringify(a)!==JSON.stringify(b))throw Error(JSON.stringify({m,L,canonical,modified,a,b}));
    if(modified&&a.length&&L!==3*m-2){const expect=Array.from({length:a[a.length-1]/2+1},(_,i)=>2*i);if(JSON.stringify(a)!==JSON.stringify(expect))throw Error("spectrum");mbdfFullSpectrum++;}
    cells++;
  }
  return {cells,mbdfFullSpectrum};
}

if (require.main === module) console.log(JSON.stringify(test()));
