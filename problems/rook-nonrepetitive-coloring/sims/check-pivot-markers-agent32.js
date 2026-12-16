// Node.js, no dependencies
function verifyPivotMarkers(){
 const A=(x,s)=>{if(!x)throw Error(s)};
 const results=[];
 for(const [b,m] of [[9,5],[10,6]]){
  const u=(1<<b)-1,low=b-m,mask=u^((1<<low)-1),M=new Map();
  for(let i=0;i<m;i++)M.set(mask|i,b-1-i);
  let e=0,eline=0;
  for(let z=0;z<=u;z++){
   const j=Array.from({length:m},(_,i)=>i).find(i=>!(z&(1<<(b-1-i))));
   if(j===undefined)continue;
   const w=mask|j,d=z^w,p=31-Math.clz32(d);
   A(!M.has(z)&&p===b-1-j&&!(z&(1<<p))&&M.get(w)===p,"pivot rule");
   e++;if(!M.has(d))eline++;
  }
  A(e===(1<<b)-(1<<low)&&eline===e-m,"counts");
  results.push({b,m,markerCount:M.size,eligible:e,lineEligible:eline});
 }
 A(5n*100n<512n,"rook sqrt upper bound");
 A(33n**832n<2n**4197n,"rook good exponent");
 A(6n**832n<5n**832n*2n**219n,"rook bad exponent");
 A(6n*400n<49n**2n,"line sqrt upper bound");
 A(523n**400n<2n**3613n,"line good exponent");
 A(369n**400n<320n**400n*2n**83n,"line bad exponent");
 return {results,exactPowerChecks:4};
}
console.log(JSON.stringify(verifyPivotMarkers()));
