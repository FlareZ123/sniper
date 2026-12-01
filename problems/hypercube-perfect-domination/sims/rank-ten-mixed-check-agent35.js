// Dependency-free exact integer Farkas certificates. Run with Node.
function checkMixed(){
 const assert=(b,m)=>{if(!b)throw Error(m)};
 const dot=(a,b)=>a.reduce((s,x,i)=>s+BigInt(x)*BigInt(b[i]),0n);
 const cert=(name,cats,b,y,extra,bounds)=>{
  const vals=cats.map(c=>dot(c,y));let mn=vals.reduce((m,x)=>x<m?x:m);
  assert(mn>=0n,name+" negative category");let rhs=dot(b,y);
  const ex=extra.map(c=>dot(c,y));let upper=rhs+ex.reduce((s,x,i)=>s+(x<0n?-x*BigInt(bounds[i]):0n),0n);
  assert(upper<0n,name+" nonnegative RHS");return {name,categories:cats.length,minColumn:String(mn),baseRhs:String(rhs),extra:ex.map(String),worstRhs:String(upper)};
 };
 // Case B: one full rank-three codim13 fiber; 32 codim15 points and 20 high points.
 let B=[];
 for(let w=1;w<=13;w++)if(w!==10)for(let k=-32;k<=32;k+=8){
  if(w>9&&k)continue;let num=24+2*k,den=10-w;if(num%den)continue;let p=-8+num/den;if(p%2||Math.abs(p)>52)continue;let z=13-2*w;
  B.push([1,w,w*(w-1),k,p,k*k,p*p,k*p,z*k,z*p,z*p*p,z*z*p*p,z*k*p,z*k*k,z*z*k*p]);
 }
 let bB=[127,832,4992,-32,-52,3072,3952,2432,-416,-676,-12112,155888,-1152,7168,83328];
 let yB=[4900,-100,-100,-8942,-5227,1473,-100,-100,-352,-838,-366,-25,100,-86,-100];
 let eB=Array(15).fill(0);eB[13]=128;eB[14]=512;
 // Case C1: full rank-three codim13 fiber and a rank-four codim13 component,
 // plus one rank-three codim15 component. a,b are the two partial class transforms.
 let C=[];
 for(let w=1;w<=13;w++)if(w!==10)for(let a of [-16,0,16])for(let b of [-8,0,8]){
  if((w>7&&a)||(w>9&&b))continue;let num=24+3*a+2*b,den=10-w;if(num%den)continue;let p=-8+num/den;if(p%2||Math.abs(p)>52)continue;let z=13-2*w;
  C.push([1,w,w*(w-1),a,a*a,z*a,b,b*b,z*b,p,p*p,z*p,a*b,a*p,b*p,z*p*p,z*z*p*p,z*a*p,z*b*p,z*a*a,z*b*b,z*a*b,z*z*a*p,z*z*b*p]);
 }
 let bC=[127,832,4992,-16,1792,-208,-8,960,-104,-52,3952,-676,-128,1216,608,-12112,180464,3520,-288,11008,4288,-1664,58048,20832];
 let yC=[540,-100,19,-261,-100,-317,-586,84,100,-126,-57,-70,100,201,-100,-9,0,-100,-115,131,45,100,-22,-11];
 let eC=[[128,128,-128,256,-256],[128,0,0,768,0],[0,128,0,0,512]].map(v=>[...Array(19).fill(0),...v]);
 // Case C2: three parallel full codim13 fibers; one partial codim15 component.
 let D=[];
 for(let w=1;w<=13;w++)if(w!==10)for(let a of [-1,1,3])for(let b of [-8,0,8]){
  if(w>9&&b)continue;let num=24*a+2*b,den=10-w;if(num%den)continue;let p=-8*a+num/den;if(p%2||Math.abs(p)>36)continue;let z=13-2*w;
  D.push([1,w,w*(w-1),+(a===3),+(a===-1),a,a*a,z*a,z*z*a,b,b*b,z*b,z*z*b,p,p*p,z*p,z*z*p,a*b,a*p,b*p,z*a*a,z*z*a*a,z*a*b,z*z*a*b,z*a*p,z*z*a*p,z*p*p,z*z*p*p,z*b*p,z*b*b,z*z*b*p]);
 }
 let bD=[127,832,4992,31,32,125,375,-39,1157,-8,960,-104,-1352,-36,3312,-468,-6084,-24,-108,736,-117,3471,-312,-4056,-1404,-18252,-8144,219760,1376,4288,42464];
 let yD=[-9976,-10000,2738,250000,-10000,5001,-10000,1,-10000,-4004,-10000,3979,-244,10000,3061,-7654,-1269,6278,10000,18049,10000,-10000,-33164,-59879,-84768,-81054,-69720,-10000,-10000,30441,-7610];
 let eD=[...Array(29).fill(0),128,512];
 const r=[cert("B",B,bB,yB,[eB],[20]),cert("C1",C,bC,yC,eC,[8,16,8]),cert("C2",D,bD,yD,[eD],[8])];
 assert(JSON.stringify(r.map(x=>[x.categories,x.worstRhs]))===JSON.stringify([[38,"-2087072"],[28,"-199932"],[41,"-133654"]]),"certificate totals");return r;
}
console.log(JSON.stringify(checkMixed(),null,2));
