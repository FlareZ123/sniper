#!/usr/bin/env node
"use strict";

// Exact F_2 linear algebra for every aligned field-core offset at k=7.
// Node.js, no dependencies. Add --basis to print all normal-form vectors.
function fieldCoreNormalForm() {
  function mul(a,b) {
    let r=0;
    while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}
    return r;
  }
  const sq=a=>mul(a,a);
  const tr=a=>a^sq(a)^sq(sq(a))^sq(sq(sq(a)));
  const X=Array.from({length:16},(_,i)=>i).filter(x=>tr(x)===0);
  function assert(ok,msg){if(!ok)throw Error(msg);}
  function inverse(a){for(let b=1;b<16;b++)if(mul(a,b)===1)return b;throw Error("inverse");}
  const bit=i=>1n<<BigInt(i);
  const parity=x=>{let p=0;for(;x;x&=x-1n)p^=1;return p;};
  function add(piv,input) {
    let x=input;
    while(x){
      const p=x.toString(2).length-1;
      if(piv.has(p))x^=piv.get(p);
      else{piv.set(p,x);return true;}
    }
    return false;
  }
  function span(vectors){const p=new Map();for(const v of vectors)add(p,v);return p;}
  function reduce(v,piv) {
    for(const [p,row] of [...piv].sort((a,b)=>b[0]-a[0]))
      if(v&bit(p))v^=row;
    return v;
  }
  const hex=v=>v.toString(16).padStart(64,"0");
  const equations=[];
  for(let a=0;a<16;a++)for(let b=a+1;b<16;b++){
    const w=inverse(a^b);let row=0n;
    for(const c of [a,b])for(let j=0;j<4;j++)if(w&(1<<j))
      for(let z=0;z<4;z++)if(tr(mul(w,1<<z)))row^=bit(16*c+4*j+z);
    equations.push(row);
  }
  function canonical(c) {
    let f=0n;
    for(let a=0;a<16;a++)for(let j=0;j<4;j++)
      f^=BigInt(mul(c,mul(sq(a),1<<j)))<<BigInt(16*a+4*j);
    return f;
  }
  const origin=canonical(8);
  assert(tr(8)===1,"origin trace");
  assert(equations.every(row=>parity(row&origin)===1),"affine origin");
  const rowPiv=span(equations),rref=new Map(rowPiv);
  const pivotIndices=[...rref.keys()].sort((a,b)=>a-b);
  for(const p of pivotIndices)for(const q of pivotIndices)
    if(q>p&&(rref.get(q)&bit(p)))rref.set(q,rref.get(q)^rref.get(p));
  const nullBasis=[];
  for(let free=0;free<256;free++)if(!rref.has(free)){
    let v=bit(free);
    for(const [p,row] of rref)if(row&bit(free))v^=bit(p);
    nullBasis.push(v);
  }
  assert(rowPiv.size===108,"edge rank");
  assert(nullBasis.length===148&&span(nullBasis).size===148,"independent null certificate");
  assert(nullBasis.every(v=>equations.every(row=>parity(v&row)===0)),"null annihilation");
  // All alternating K -> K maps, represented by their trace-pairing matrix.
  const alternating=[];
  for(let mask=0;mask<64;mask++){
    const mat=Array.from({length:4},()=>Array(4).fill(0));let pos=0;
    for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)
      mat[i][j]=mat[j][i]=(mask>>pos++)&1;
    const columns=[];
    for(let j=0;j<4;j++){
      const possible=[];
      for(let y=0;y<16;y++)
        if([0,1,2,3].every(i=>tr(mul(y,1<<i))===mat[j][i]))possible.push(y);
      assert(possible.length===1,"trace pairing");
      columns.push(possible[0]);
    }
    let packed=0;
    for(let j=0;j<4;j++)packed|=columns[j]<<(4*j);
    const images=[];
    for(let w=0;w<16;w++){
      let y=0;for(let j=0;j<4;j++)if(w&(1<<j))y^=columns[j];
      assert(tr(mul(w,y))===0,"alternation");
      images.push(y);
    }
    alternating.push({mask,packed,nonsingular:new Set(images).size===16});
  }
  const nonsingularMasks=alternating.filter(v=>v.nonsingular).map(v=>v.mask);
  assert(nonsingularMasks.length===28,"28 differences");
  const localAlternating=[];
  for(let a=0;a<16;a++)for(let j=0;j<6;j++)
    localAlternating.push(BigInt(alternating[1<<j].packed)<<BigInt(16*a));
  const allShears=[],fixedHighShears=[];
  // T has seven input coordinates (w,z), seven outputs (y,x).
  for(let input=0;input<7;input++)for(let output=0;output<7;output++){
    let f=0n;
    for(let a=0;a<16;a++)for(let j=0;j<4;j++){
      const w=1<<j,z=mul(a,w)>>1,point=w|(z<<4);
      if(!(point&(1<<input)))continue;
      const value=output<4?(1<<output):mul(a,X[1<<(output-4)]);
      f^=BigInt(value)<<BigInt(16*a+4*j);
    }
    allShears.push(f);
    if(!(input>=4&&output>=4))fixedHighShears.push(f);
  }
  assert(span(localAlternating).size===96,"local alternating dimension");
  assert(span(fixedHighShears).size===40,"fixed-high shear dimension");
  assert(span(allShears).size===49,"all shear dimension");
  for(const v of localAlternating.concat(allShears))
    assert(equations.every(row=>parity(v&row)===0),"homogeneous deformation");
  const normalPiv=span(fixedHighShears),alternatingComplement=[];
  for(const v of localAlternating)if(add(normalPiv,v))alternatingComplement.push(v);
  assert(normalPiv.size===118&&alternatingComplement.length===78,"fixed-high combined space");
  const coupledComplement=[];
  for(const v of nullBasis)if(add(normalPiv,v))coupledComplement.push(v);
  assert(normalPiv.size===148&&coupledComplement.length===30,"coupled complement");
  const allCombined=span(allShears.concat(localAlternating));
  assert(allCombined.size===124,"moving-high combined space");
  const fixedCombined=span(fixedHighShears.concat(localAlternating));
  const traceOne=Array.from({length:16},(_,i)=>i).filter(c=>tr(c)===1);
  const oldFixedResidues=traceOne.map(c=>reduce(canonical(c)^origin,fixedCombined));
  const oldMovingResidues=traceOne.map(c=>reduce(canonical(c)^origin,allCombined));
  assert(new Set(oldFixedResidues.map(String)).size===8,"eight fixed-high old classes");
  assert(span(oldFixedResidues).size===3,"three old coefficient bits");
  assert(oldMovingResidues.every(v=>v===0n),"old coefficients when high offset moves");
  return {
    field_polynomial:"T^4+T+1",
    equations:120, equation_rank:108, affine_offset_dimension:148,
    local_alternating_dimension:96,
    fixed_high_shear_dimension:40,
    fixed_high_shear_alternating_intersection_dimension:18,
    fixed_high_combined_dimension:118,
    retained_offset_bits_after_genuine_shears:108,
    retained_local_alternating_bits:78,
    retained_coupled_bits:30,
    moving_high_shear_dimension:49,
    moving_high_shear_alternating_intersection_dimension:21,
    moving_high_combined_dimension:124,
    moving_high_coupled_quotient_dimension:24,
    independent_difference_choices_per_pair:28,
    low_pairs:16,
    old_common_coefficient_classes_with_high_fixed:8,
    old_common_coefficient_classes_with_high_moving:1,
    nonsingular_alternating_masks:nonsingularMasks,
    basis:{
      affine_origin:hex(origin),
      local_alternating_complement:alternatingComplement.map(hex),
      coupled_complement:coupledComplement.map(hex),
      encoding:"256 bits; block a has 16 bits; block nibble j is F_a(2^j) in polynomial coordinates; a=0..15,j=0..3"
    },
    result:"PASS"
  };
}
const result=fieldCoreNormalForm();
if(!process.argv.includes("--basis"))delete result.basis;
console.log(JSON.stringify(result,null,2));
