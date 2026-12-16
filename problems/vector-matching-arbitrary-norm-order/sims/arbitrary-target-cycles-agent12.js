// Agent12 exact finite diagnostic. Run: node arbitrary-target-cycles-agent12.js
function diagnostic() {
  function ck(ok, msg) { if (!ok) throw Error(msg); }
  let cases=0, full=0, random=0, witnesses=0;
  let seed=123456789;
  function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
  function run(m,L,q,a,b,D,norm,exhaustive){
    ck(L%2===1&&L>=3&&q%2===1&&q>=1,"parameters");
    ck(a*L>=(D+b)*m,"gap");
    ck(norm==="inf"?Math.max(a,b)<=D:a*a+b*b<=D*D,"unit labels");
    const s=L*q,n=m*s;
    function idx(x){return [Math.floor(x/s),Math.floor(x/q)%L,x%q];}
    function label(x,y){const [i,j]=idx(x),[I,J]=idx(y);
      return i!==I?0:j===J?i+1:(j+1)%L===J?-(i+1):0;
    }
    function check(p,expectExact=false) {
      ck(new Set(p).size===n,"permutation");
      let B=0,sign=Array(m).fill(0), touched=Array(m).fill(0);
      for(let x=0;x<n;x++){const z=label(x,p[x]);if(z===0){B++;touched[Math.floor(x/s)]++;}else sign[Math.abs(z)-1]+=Math.sign(z);}
      const e0=(D+b)*B, T=(D+b)*m;
      ck(e0>=T||sign.some(z=>Math.abs(a*z)>=T),"lower bound");
      ck(B===touched.reduce((x,y)=>x+y,0),"count");
      for(let i=0;i<m;i++)if(!touched[i])ck(Math.abs(sign[i])>=L&&sign[i]%L===0,"cycle conservation");
      if(expectExact)ck(e0===T&&sign.every(z=>z===0),"attainment");
    }
    let p=Array(n);const cut=(L+1)/2;
    for(let i=0;i<m;i++)for(let j=0;j<L;j++)for(let c=0;c<q;c++){
      let J=c<(q-1)/2?j:c<q-1?(j+1)%L:j===0?cut:j<cut?j:(j+1)%L;
      p[i*s+j*q+c]=i*s+J*q+c;
    }
    check(p,true);witnesses++;
    // Verify every row/column for small n, 8 chosen rows/columns otherwise.
    for(let i=0;i<Math.min(n,8);i++){
      let x=n<=8?i:Math.floor(i*n/8),rp=0,rm=0,cp=0,cm=0;
      for(let j=0;j<n;j++){
        let r=label(x,j),c=label(j,x);
        rp+=r>0;rm+=r<0;cp+=c>0;cm+=c<0;
      }
      ck(rp===q&&rm===q&&cp===q&&cm===q,"fractional degrees");
    }
    cases++;
    if(exhaustive){
      let z=Array.from({length:n},(_,i)=>i);
      function gen(i){if(i===n){check(z);full++;return;}for(let j=i;j<n;j++){[z[i],z[j]]=[z[j],z[i]];gen(i+1);[z[i],z[j]]=[z[j],z[i]];}}
      gen(0);
    }
    for(let j=0;j<20;j++){
      let z=Array.from({length:n},(_,i)=>i);
      for(let i=n-1;i>0;i--){let j=rng(i+1);[z[i],z[j]]=[z[j],z[i]];}check(z);random++;
    }
    for(let c=0;c<=q;c++){let z=Array.from({length:n},(_,i)=>{let [g,j,l]=idx(i);return g*s+((j+(l<c?1:0))%L)*q+l;});check(z);random++;}
  }
  run(1,3,1,1,1,1,"inf",true);
  run(1,7,1,3,4,5,"two",true);
  run(2,3,1,1,0,1,"two",true);
  for(let m=1;m<=12;m++)for(let q of [1,3,5]){
    for(let [a,b,D,norm] of [[1,1,1,"inf"],[3,4,5,"two"],[5,12,13,"two"],[1,9,10,"two"]]){
      let L=Math.max(3,Math.ceil((D+b)*m/a));if(L%2===0)L++;
      run(m,L,q,a,b,D,norm,false);
    }
  }
  return {cases,full,random,witnesses};
}
console.log(JSON.stringify(diagnostic()));
