// Node.js, no dependencies
function verifyCodedMarkers(){
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  const pop=x=>{let n=0;while(x){x&=x-1;n++}return n};
  const hi=x=>31-Math.clz32(x);
  const all=4095, top=[11,10,9,8], qs=[[],[0,1,2,3],[4,5,6],[7]];
  const M=new Map([[all,11]]);
  for(let i=1;i<4;i++)for(const q of qs[i])M.set(all^(1<<q),top[i]);
  function local(z){
    const i=top.findIndex(p=>!(z&(1<<p)));
    if(i<0)return null;
    if(i===0)return all;
    const q=qs[i].find(q=>!(z&(1<<q)));
    return q===undefined?null:all^(1<<q);
  }
  let e=0;
  for(let z=0;z<=all;z++){
    const w=local(z);
    if(w===null)continue;
    e++;
    assert(!M.has(z)&&M.has(w),"eligibility disjointness");
    assert((z&w)===z && (z^w)!==0 && hi(z^w)===M.get(w),"local label");
  }
  assert(M.size===9&&e===3584,"local probabilities");
  assert(9n**100n<2n**317n&&35n**100n<2n**513n,"exponent inequalities");
  let seed=123456789;
  function rand(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0}
  let pairs=0,translates=0,checks=0;
  for(let t=1;t<=8;t++)for(let trial=0;trial<20;trial++){
    const u=(1<<t)-1,r=Math.ceil(12*t/25);
    const rows=Array.from({length:r},()=>rand()&u);
    const syn=x=>rows.reduce((a,row,i)=>a|((pop(x&row)%2)<<i),0);
    const reps=new Map();
    for(let x=0;x<=u;x++){
      const s=syn(x),y=reps.get(s);
      if(y===undefined||pop(x)<pop(y))reps.set(s,x);
    }
    const D=x=>x^reps.get(syn(x));
    for(let m=0;m<=u;m++){
      if(D(m)!==0)continue;
      const a=u^m;
      for(let E=a;;E=(E-1)&a){
        let size=0;pairs++;
        for(let s=E;;s=(s-1)&E){
          if(syn(s)===0){
            size++;translates++;
            assert(D(m^s)===s,"decoder translation");
            if(s!==0){assert(((m^s)&(1<<hi(s)))!==0,"highest modified marker");checks++}
          }
          if(s===0)break;
        }
        assert(size>=2**(pop(E)-r),"shortening bound");
        if(E===0)break;
      }
    }
  }
  return {markers:M.size,eligible:e,abstract_marker_eligibility_pairs:pairs,codeword_translates:translates,nonzero_label_checks:checks,exact_exponent_inequalities:true};
}
console.log(JSON.stringify(verifyCodedMarkers()));
