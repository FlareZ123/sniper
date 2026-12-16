// Exact diagnostic for norm-cone-factor-rigidity-agent47.md. Run node norm_cone_agent47.js.
// Prime q finite fields: first polynomial whose x has a full nonzero cycle gives exact field arithmetic.
function check() {
  function field(q,n) {
    const N=q**n, order=N-1;
    const digits=Array.from({length:N},(_,x)=>{let a=[];for(let i=0;i<n;i++){a.push(x%q);x=Math.floor(x/q)}return a});
    const add=(a,b)=>{let c=0,p=1;for(let i=0;i<n;i++){c+=((digits[a][i]+digits[b][i])%q)*p;p*=q}return c};
    const neg=a=>{let c=0,p=1;for(let i=0;i<n;i++){c+=((q-digits[a][i])%q)*p;p*=q}return c};
    let exp,log,poly;
    for(let f=1;f<N;f++){if(f%q===0)continue;let e=[],l=new Int32Array(N).fill(-1),x=1;
      for(let j=0;j<order;j++){if(x===0||l[x]>=0)break;l[x]=j;e.push(x);let top=digits[x][n-1],z=(x*q)%N;if(top){let red=0,p=1;for(let i=0;i<n;i++){red+=((q-top*digits[f][i]%q)%q)*p;p*=q}z=add(z,red)}x=z}
      if(e.length===order&&x===1){exp=e;log=l;poly=f;break}
    }
    if(!exp)throw Error("no primitive polynomial");
    const mul=(a,b)=>a&&b?exp[(log[a]+log[b])%order]:0;
    const pow=(a,b)=>b===0?1:a?exp[((log[a]*b)%order+order)%order]:0;
    return {q,n,N,order,add,neg,sub:(a,b)=>add(a,neg(b)),exp,log,mul,pow,poly};
  }
  function assert(x,msg){if(!x)throw Error(msg)}
  function coneTest(q,r){
    let f=field(q,2*r),Q=q**r,h=(Q-1)/(q-1),e=Q+1,H=Array.from({length:h},(_,i)=>f.exp[i*e*(q-1)]),seen=new Set(),classes=new Set(),fixed=0;
    const canonical=a=>{let best=null;for(let z of a){let k=a.map(x=>(x-z+e)%e).sort((a,b)=>a-b).join(",");if(best===null||k<best)best=k}return best};
    for(let t=1;t<f.N;t++){if(f.log[t]%e===0||seen.has(t))continue;
      let orbit=new Set(H.flatMap(hh=>[f.mul(t,hh),f.mul(f.pow(t,-1),hh)]));assert(orbit.size===2*h,"theta orbit");for(let x of orbit)seen.add(x);
      let rays=H.map(hh=>f.log[f.add(1,f.mul(t,hh))]%e),key=canonical(rays);assert(new Set(rays).size===h,"ray size");assert(!classes.has(key),"duplicate cone");classes.add(key);
      let direct=canonical(rays.map(x=>(e-x)%e))===key,conj=orbit.has(f.pow(t,Q));
      assert(direct===conj,"inversion criterion");
      if(conj)fixed++;
    }
    let N=(f.N-Q)/(2*h),F=((q%2&&r%2===0?Q-1:0)+(Q+1-(q%2?2:1))*h)/(2*h);
    assert(classes.size===N&&fixed===F,"orbit formula");
    return {q,r,poly:f.poly,theta_count:seen.size,marked:N,fixed,unmarked:(N+F)/2};
  }
  function normGraph(q,r){
    let f=field(q,r),Q=f.N,h=(Q-1)/(q-1),count=0,expected=0;
    const xs=f.exp.slice(0,h), powers=xs.map(x=>Array.from({length:r},(_,j)=>f.pow(x,q**j)));
    for(let z=0;z<Q**r;z++){
      let coeff=[],a=z;for(let j=0;j<r;j++){coeff.push(a%Q);a=Math.floor(a/Q)}
      let slopes=new Set(),good=true;
      for(let i=0;i<h;i++){let v=0;for(let j=0;j<r;j++)v=f.add(v,f.mul(coeff[j],powers[i][j]));
        if(!v){good=false;break}let l=(f.log[v]-f.log[xs[i]]+Q-1)%(Q-1);if(l%(q-1)||slopes.has(l)){good=false;break}slopes.add(l)}
      if(good){count++;let inds=coeff.map((a,i)=>a?i:-1).filter(i=>i>=0);assert(inds.length===1&&gcd(inds[0],r)===1&&f.log[coeff[inds[0]]]%(q-1)===0,"nonmonomial norm graph")}
    }
    expected=h*Array.from({length:r},(_,i)=>i).filter(i=>gcd(i,r)===1).length;
    assert(count===expected,"norm graph count");return {q,r,poly:f.poly,maps:Q**r,valid:count};
  }
  function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
  function factorTest(){
    let f=field(2,6),spaces=new Map([["0",[0]]]);
    for(let d=0;d<3;d++){let nxt=new Map();for(let s of spaces.values())for(let x=1;x<64;x++)if(!s.includes(x)){let t=s.concat(s.map(a=>a^x)).sort((a,b)=>a-b);nxt.set(t.join(","),t)}spaces=nxt}
    const reps=new Map();for(let s of spaces.values()){let t=s.slice(1),key=null;for(let z of t){let a=t.map(x=>f.mul(x,f.pow(z,-1))).sort((a,b)=>a-b).join(",");if(key===null||a<key)key=a}reps.set(key,key.split(",").map(Number))}
    let E=new Set(Array.from({length:7},(_,i)=>f.exp[i*9])),uniq=0,inv=0,arr=[...reps.values()];
    for(let i=0;i<arr.length;i++)for(let j=i;j<arr.length;j++){let A=arr[i],B=arr[j],P=new Set(A.flatMap(a=>B.map(b=>f.mul(a,b))));if(P.size!==49)continue;uniq++;
      if([...P].every(x=>[...E].every(e=>P.has(f.mul(x,e))))){inv++;assert(A.every(a=>E.has(a))||B.every(b=>E.has(b)),"factor rigidity")}}
    assert(spaces.size===1395,"Grassmann count");return {q:2,r:3,n:6,poly:f.poly,spaces:spaces.size,homothety_classes:arr.length,unique_pairs:uniq,invariant_pairs:inv};
  }
  function weightTest(q,r,s){
    let f=field(q,r),Q=f.N,h=(Q-1)/(q-1),xs=f.exp.slice(0,h);
    const powers=xs.map(x=>Array.from({length:r},(_,j)=>f.pow(x,q**((j*s)%r))));
    let tags=r===3?[[1]]:r===4?[...Array.from({length:Q},(_,i)=>[1,i]),[0,1]]:[[1,...Array(r-3).fill(0)],[...Array(r-3).fill(0),1],Array(r-2).fill(1)];
    const bin2=(Q-1)*(Q-q)/((q*q-1)*(q*q-q));let count=0,rankOneTags=0,sparse=0;
    for(let tag of tags){let hist=Array(r+1).fill(0),rhs=powers.map(p=>{let z=0;for(let j=2;j<r;j++)z=f.add(z,f.mul(tag[j-2],p[j]));return z});
      for(let a=0;a<Q;a++)for(let b=0;b<Q;b++){let roots=0;for(let i=0;i<h;i++)if(f.add(rhs[i],f.add(f.mul(a,powers[i][0]),f.mul(b,powers[i][1])))===0)roots++;
        let w=0;while((q**w-1)/(q-1)<roots)w++;assert((q**w-1)/(q-1)===roots,"root count");hist[w]++;count++}
      assert(hist.reduce((a,b)=>a+b,0)===Q*Q&&hist[r]===0,"coset count");
      if(r===4){let [c,d]=tag,rankOne=!!(c&&d&&((f.log[d]-f.log[c])%(q-1)===0));assert(hist[3]===+rankOne,"rank-one coset");if(rankOne)rankOneTags++;assert(hist[2]===bin2-(q*q+q+1)*hist[3],"second moment")}
      if(tag.filter(x=>x).length===1&&(tag[0]||tag[r-3])){sparse++;assert(hist.slice(3).every(x=>!x)&&hist[2]===bin2&&hist[1]===h*Q-(q+1)*bin2,"sparse weight formula")}
    }
    return {q,r,s,poly:f.poly,tags:tags.length,maps:count,rankOneTags,sparse};
  }
  let prefix=0;for(let r=3;r<=70;r++){let seen=new Map();for(let s=1;s<r;s++)if(gcd(s,r)===1){let S=[0];for(let k=2;k<r;k++){S.push((k-1)*s%r);let key=S.slice().sort((a,b)=>a-b).join(",");assert(!seen.has(key),"prefix overlap");seen.set(key,s);prefix++}}}
  return {prefix,cones:[[2,3],[2,4],[2,5],[3,3],[3,4],[5,3]].map(([q,r])=>coneTest(q,r)),norm:[[2,3],[2,4],[3,3]].map(([q,r])=>normGraph(q,r)),factors:factorTest(),weights:[[2,3,1],[3,3,1],[5,3,2],[2,4,1],[2,4,3],[3,4,1],[2,5,2]].map(a=>weightTest(...a))};
}
console.log(JSON.stringify(check(),null,2));
