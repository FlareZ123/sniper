// Generate exact scalar expressions from three six-edge tree orientations.
// This generator is only a convenience: the emitted Lean file uses `decide`
// (kernel reduction), not an external evaluator or native decision axiom.
function makeLean() {
  const out = [`import Std
open Lean.Grind
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MareG2Screen141

-- The G2 seven-weight trace identity.
theorem weightQuartic {K : Type} [CommRing K] (a b : K) :
    4*(2*(a^4+b^4+(a+b)^4)) = (2*(a^2+b^2+(a+b)^2))^2 := by grind

-- Scalar inequalities used after the incidence-matrix degree estimates.
theorem excludeEight (r u : Nat) (hr : r ≥ 22) (hu : u ≥ 6) :
    2*(r+2*u) ≠ 64 := by omega
theorem excludeTen (r u : Nat) (hr : r ≥ 34) (hu : u ≥ 22) :
    2*(r+2*u) ≠ 100 := by omega
theorem excludeTwelve (r u : Nat) (hr : r ≥ 48) (hu : u ≥ 48) :
    2*(r+2*u) ≠ 144 := by omega

-- The rest is exact integer arithmetic: every one of the 64 orientations
-- per tree shape fails at least one of the three quartic trace identities.
-- Each expression below is literal matrix arithmetic with zero terms omitted.
`];
  const zero=()=>Array.from({length:7},()=>Array(7).fill("0"));
  const add=(a,b)=>a==="0"?b:b==="0"?a:`(${a} + ${b})`;
  const sub=(a,b)=>b==="0"?a:a==="0"?`(-${b})`:`(${a} - ${b})`;
  const mul=(a,b)=>a==="0"||b==="0"?"0":a==="1"?b:b==="1"?a:`(${a} * ${b})`;
  const sum=xs=>xs.filter(x=>x!=="0").join(" + ")||"0";
  const matrix=f=>Array.from({length:7},(_,i)=>Array.from({length:7},(_,j)=>f(i,j)));
  const wrap=x=>x==="0"?x:`(${x})`;
  const mm=(A,B,i,j)=>sum(Array.from({length:7},(_,k)=>mul(A[i][k],B[k][j])));
  const bind=(lines,A,p,sym)=>{
    const B=zero();
    for(let i=0;i<7;i++)for(let j=sym?i:0;j<7;j++)if(A[i][j]!=="0"){
      const v=`${p}${i}${j}`;lines.push(`  let ${v} : Int := ${A[i][j]}`);
      B[i][j]=v;if(sym)B[j][i]=v;
    }
    return B;
  };
  const shapes=[[1,1,4],[1,2,3],[2,2,2]];
  for(let shape=0;shape<3;shape++){
    const legs=shapes[shape],edges=[];let v=1;
    for(const len of legs){let old=0;for(let i=0;i<len;i++){edges.push([old,v]);old=v++;}}
    out.push(`-- Shape ${shape}: leg lengths ${legs.join(", ")}; edges ${edges.map(x=>`(${x.join(",")})`).join(", ")}.`);
    for(const kind of shape===1?["H","SH","T"]:["H","SH"]){
      const l=[`def r${kind}${shape} (bits : Fin 64) : Int :=`],U=zero(),S=zero();
      edges.forEach(([a,b],k)=>{
        l.push(`  let e${k} : Int := if bits.val.testBit ${k} then 1 else 0`);
        U[a][b]=`e${k}`;U[b][a]=`(1-e${k})`;S[a][b]=S[b][a]="1";
      });
      const D=matrix((i,j)=>U[j][i]);
      const H=bind(l,matrix((i,j)=>sub(wrap(mm(U,D,i,j)),wrap(mm(D,U,i,j)))),"h",true);
      let A=H;
      if(kind==="SH")A=matrix((i,j)=>add(S[i][j],H[i][j]));
      if(kind==="T"){
        const K=bind(l,matrix((i,j)=>sub(U[i][j],D[i][j])),"k",false);
        A=bind(l,matrix((i,j)=>add(H[i][j],sub(wrap(mm(K,H,i,j)),wrap(mm(H,K,i,j))))),"a",true);
      }
      const B=bind(l,matrix((i,j)=>mm(A,A,i,j)),"q",true);
      const squares=[];
      for(let i=0;i<7;i++)squares.push(mul(B[i][i],B[i][i]));
      for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)if(B[i][j]!=="0")squares.push(`(2 * ${mul(B[i][j],B[i][j])})`);
      l.push(`  let t : Int := ${sum(B.map((r,i)=>r[i]))}`);
      l.push(`  4 * (${sum(squares)}) - t*t`);
      out.push(l.join("\n"),"");
    }
    const pred=`rH${shape} b ≠ 0 ∨ rSH${shape} b ≠ 0`+(shape===1?` ∨ rT${shape} b ≠ 0`:"");
    out.push(`theorem noOrientation${shape} : ∀ b : Fin 64, ${pred} := by decide`,"");
  }
  out.push("#print axioms weightQuartic","#print axioms excludeEight","#print axioms excludeTen","#print axioms excludeTwelve","#print axioms noOrientation0","#print axioms noOrientation1","#print axioms noOrientation2","end MareG2Screen141","");
  return out.join("\n");
}
if (typeof module !== "undefined") module.exports = makeLean;
if (typeof require !== "undefined" && require.main === module) process.stdout.write(makeLean());
