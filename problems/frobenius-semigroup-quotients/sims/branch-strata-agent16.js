// Exact finite regression of squarefree/repeated-prime branch strata.
function regression(){
 const check=(c,msg)=>{if(!c)throw Error(msg)};
 const factor=n=>{let a=[];for(let q=2;q*q<=n;q++)if(n%q===0){let e=0,v=1;while(n%q===0){n/=q;e++;v*=q}a.push([q,e,v])}if(n>1)a.push([n,1,n]);return a};
 const local=(q,a,v,delta)=>{if(q===2&&delta===1)return v/2;let n=1;for(let s=0;2*s<a;s++){let e=a-2*s;n+=q===2?(e<=2?1:2**(e-3)):(q-1)*q**(e-1)/2}return n};
 let totals={moduli:0,residues:0,triangularPairs:0,surplus:0,groups:0},rows=[];
 for(let p of [...Array.from({length:498},(_,i)=>i+3),729,1024,2310,4096,6561,10007,19683,30030,44100,65536,99991]){
   let f=factor(p),k=f.length,R=2**k,sq=f.filter(([q,e])=>q!==2&&e===1),rep=f.filter(([q,e])=>q!==2&&e>=2);
   let count=[new Int32Array(p),new Int32Array(p)],group=new Int16Array(p).fill(-2),rootCounts=Array(sq.length+1).fill(0);
   for(let u=0;u<p;u++){
     count[0][u*u%p]++;let z=u*(u+1)%p;count[1][z]++;
     let s=rep.some(([q])=>(2*u+1)%q===0)?-1:sq.filter(([q])=>(2*u+1)%q===0).length;
     check(group[z]===-2||group[z]===s,"discriminant group constant");
     group[z]=s;if(s>=0)rootCounts[s]++;
   }
   let coeff=[1n];for(let [q,e,v] of f){if(q===2){coeff=coeff.map(x=>x*BigInt(v));continue}if(e>=2){coeff=coeff.map(x=>x*BigInt(v/q*(q-1)));continue}let next=Array(coeff.length+1).fill(0n);for(let i=0;i<coeff.length;i++){next[i]+=coeff[i]*BigInt(q-1);next[i+1]+=coeff[i]}coeff=next}
   check(rootCounts.every((x,s)=>BigInt(x)===coeff[s]),"CRT exact root group weights");
   let image=[0,0];for(let z=0;z<p;z++){
     for(let delta=0;delta<2;delta++)image[delta]+=count[delta][z]>0;
     if(group[z]>=0)check(count[1][z]===R/2**group[z],"exact group multiplicity");
   }
   check(image.every((v,delta)=>v===f.reduce((a,[q,e,w])=>a*local(q,e,w,delta),1)),"full image CRT");
   let T=Math.max(1,Math.floor(Math.sqrt(p)/4)),A=Array(coeff.length).fill(0),F=Array(coeff.length).fill(0),B=Array(coeff.length).fill(0),branches=new Set(),surplus=0;
   for(let r=0;r<p;r++){
     let j=((r*r-r-1)%p+p)%p,seen=false;
     for(let i=0;i<=T;i++){if(j<=i){if(seen)surplus++;if(i%2===0){let h=i/2,z=(h*(h+1)+j+1)%p,s=group[z];if(s>=0){A[s]++;if(!seen){F[s]++;let key=i*p+j;if(!branches.has(key)){branches.add(key);B[s]++}}}}seen=true}j-=r;if(j<0)j+=p}
   }
   let direct=Array(coeff.length).fill(0);
   for(let i=0;i<=T;i+=2)for(let j=0;j<=i;j++){let h=i/2,z=(h*(h+1)+j+1)%p,s=group[z];if(s>=0)direct[s]+=count[1][z]}
   check(A.every((x,s)=>x===direct[s]),"group incidence equality");
   check(A.reduce((a,x,s)=>a+x-F[s],0)<=surplus,"disjoint nonfirst group incidences");
   check(F.every((x,s)=>x<=B[s]*R/2**s&&x>=A[s]-surplus),"group first-branch bounds");
   totals.moduli++;totals.residues+=p;totals.triangularPairs+=(T+1)*(T+2)/2;totals.surplus+=surplus;totals.groups+=coeff.length;
   if(p>=500)rows.push({p,T,rootCounts,A,F,B,surplus,image})
 }
 return {totals,rows}
}
console.log(JSON.stringify(regression(),null,2));
