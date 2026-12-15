#!/usr/bin/env python3
"""Generate and kernel-check semantic Cartan/Bianchi field contradictions.
Requires Python 3, SymPy 1.14, and Lean 4.36.0-rc2.
The untrusted generator supplies candidate Lean source, not axioms.
Usage: python bv10_semantic_agent100.py --stratum four --out /tmp/bv10-four
Strata: four, three, two-pos, two-neg; --generate-only omits compilation.
"""
from bv10_review_agent100 import *
from collections import Counter
import argparse, os, subprocess
from pathlib import Path

def poly_expr(p):
    terms=[]
    for mon,c in sorted(p.items(),reverse=True):
        assert c.denominator==1
        coef=int(c)
        factors=[f"{x}^{e}" if e>1 else x for x,e in zip('abcd',mon) if e]
        if abs(coef)!=1 or not factors: factors.insert(0,str(abs(coef)))
        st=" * ".join(factors)
        terms.append(("-" if coef<0 else "")+"("+st+")")
    return " + ".join(terms) or "0"

def row_expr(row):
    return " + ".join(f"({poly_expr(p)}) * g {masks[q]}" for q,p in sorted(row.items())) or "0"

def hdr(imports):
    return "\n".join("import "+s for s in imports)+'''
open Lean.Grind
namespace BV10Review100
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
variable {K : Type} [Field K] [IsCharP K 0]
'''

def make_prelude():
    out=hdr(["Lean"])+'''
def mask3 (i j k : Nat) : Nat := 2^i + 2^j + 2^k
def mask4 (i j k l : Nat) : Nat := 2^i + 2^j + 2^k + 2^l
def inversions3 (i j k : Nat) : Nat :=
  (if i > j then 1 else 0) + (if i > k then 1 else 0) + (if j > k then 1 else 0)
def inversions4 (i j k l : Nat) : Nat :=
  inversions3 i j k + (if i > l then 1 else 0) + (if j > l then 1 else 0) + (if k > l then 1 else 0)
def alternating3 (i j k : Nat) (v : K) : K :=
  if i = j ∨ i = k ∨ j = k then 0 else
    if inversions3 i j k % 2 = 0 then v else -v
def alternating4 (i j k l : Nat) (v : K) : K :=
  if i = j ∨ i = k ∨ i = l ∨ j = k ∨ j = l ∨ k = l then 0 else
    if inversions4 i j k l % 2 = 0 then v else -v
def beta (a b c d : K) (i j k : Nat) : K :=
  alternating3 i j k (match mask3 i j k with
'''
    bm=sorted((sum(2**i for i in q),t) for t,C in zip("abcd",classes) for q in C)
    out+="".join(f"    | {m} => {t}\n" for m,t in bm)+"    | _ => 0)\n"
    out+=f'''
def gamma (g : Nat → K) (i j k l : Nat) : K :=
  alternating4 i j k l (g (mask4 i j k l))
def pairs : List (Nat × Nat) := {str(pairs)}
def Dfull (a b c d : K) (g : Nat → K) (i j k : Nat) : K :=
  pairs.foldl (fun s pq => s + beta a b c d i pq.1 pq.2 * gamma g j k pq.1 pq.2) 0
def support (i : Nat) : List (Nat × Nat) := match i with
'''
    B=tensor(v)
    for i in V:
        s=[pq for pq in pairs if at(B,(i,*pq))]
        out+=f"  | {i} => {str(s)}\n"
    out+="  | _ => []\n"
    out+=f'''
def D (a b c d : K) (g : Nat → K) (i j k : Nat) : K :=
  (support i).foldl (fun s pq => s + beta a b c d i pq.1 pq.2 * gamma g j k pq.1 pq.2) 0
def EqD (a b c d : K) (g : Nat → K) (i j k : Nat) : Prop :=
  D a b c d g i j k + D a b c d g j i k = 0
def quadMasks : List Nat := {[masks[q] for q in quads]}
def allowedMasks : List Nat := {[masks[q] for q in allowed]}
def allowedBool (m : Nat) : Bool := match m with
'''
    out+="".join(f"  | {masks[q]} => true\n" for q in allowed)+"  | _ => false\n"
    out+="def restrict (g : Nat → K) (m : Nat) : K := if allowedBool m then g m else 0\n"
    for i in V:
        out+=f'''theorem Dfull_eq_D_{i} (a b c d : K) (g : Nat → K) (j k : Nat) : Dfull a b c d g {i} j k = D a b c d g {i} j k := by
  simp [Dfull, D, support, pairs, beta, alternating3, mask3, inversions3, List.foldl, Semiring.zero_mul, Semiring.add_zero, AddCommMonoid.zero_add, AddCommGroup.neg_zero]
'''
    out+='''theorem Dfull_eq_D (a b c d : K) (g : Nat → K) (i j k : Nat) (hi : i < 9) :
    Dfull a b c d g i j k = D a b c d g i j k := by
  have hh : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 := by omega
  rcases hh with h | h | h | h | h | h | h | h | h
'''
    out+="".join(f"  · subst i; exact Dfull_eq_D_{i} a b c d g j k\n" for i in V)
    return out+"end BV10Review100\n"

def bianchi_terms(qq):
    out=Counter()
    for i,j,k,l,mult in [(0,1,5,8,2),(0,5,8,1,-1),(0,8,1,5,-1)]:
        for p,q in pairs:
            s=parity((i,j,p,q))*parity((k,l,p,q))
            if s:
                q1=tuple(sorted((i,j,p,q))); q2=tuple(sorted((k,l,p,q)))
                if q1 in qq and q2 in qq:
                    out[tuple(sorted((q1,q2)))]+=mult*s
    return {k:v for k,v in sorted(out.items()) if v}

def bc_expr(qq):
    return " + ".join(f"({v}) * ((g {masks[q]}) * (g {masks[r]}))" for (q,r),v in bianchi_terms(qq).items()) or "0"

def make_bianchi():
    out=hdr(["BV100Prelude"])+'''
def Bterm (a b c d : K) (i j k l : Nat) : K :=
  ([0,1,2,3,4,5,6,7,8] : List Nat).foldl
    (fun s m => s + beta a b c d i j m * beta a b c d k l m) 0
def Cterm (g : Nat → K) (i j k l : Nat) : K :=
  pairs.foldl (fun s pq => s + gamma g i j pq.1 pq.2 * gamma g k l pq.1 pq.2) 0
def BianchiB (a b c d : K) : K :=
  2 * Bterm a b c d 0 1 5 8 - Bterm a b c d 0 5 8 1 - Bterm a b c d 0 8 1 5
def BianchiC (g : Nat → K) : K :=
  2 * Cterm g 0 1 5 8 - Cterm g 0 5 8 1 - Cterm g 0 8 1 5
theorem BianchiB_eq (a b c d : K) : BianchiB a b c d = 2*a*b := by
  simp [BianchiB, Bterm, beta, alternating3, mask3, inversions3, List.foldl]
  grind
'''
    for name,gg,qq,s in [("Full","g",quads,""),("Restrict","(restrict g)",allowed,", restrict, allowedBool")]:
        out+=f'''theorem BianchiC_{name} (g : Nat → K) : BianchiC {gg} = {bc_expr(qq)} := by
  simp [BianchiC, Cterm, pairs, gamma, alternating4, mask4, inversions3, inversions4, List.foldl{s}]
  grind
'''
    return out+"end BV10Review100\n"

def gen_units(branch,tr):
    n,sgn=branch
    params,qq,nodes,piv,tail,sel,needed=tr
    tag = "Four" if n==4 else "Three" if n==3 else "TwoPos" if sgn==1 else "TwoNeg"
    parNames='abcd'[:n] if n>2 else ''
    parBind=f" ({' '.join(parNames)} : K)" if parNames else ""
    parCall=(' '.join(parNames)+' ') if parNames else ""
    nonBind=''.join(f" (h{x} : {x} ≠ 0)" for x in parNames)
    nonCall=(' '.join('h'+x for x in parNames)+' ') if parNames else ""
    paramExpr=' '.join('('+poly_expr(t)+')' for t in params)
    gexpr="g" if n>2 else "(restrict g)"
    hb=f"{parBind} (g : Nat → K){nonBind} (H : ∀ i j k : Nat, i < 9 → j < 9 → k < 9 → EqD {paramExpr} {gexpr} i j k)"
    hc=f"{parCall}g {nonCall}H"
    units=[]
    def idn(i): return f"row{tag}{i}"
    factors=sorted(set([poly_expr(nodes[i].m) for i in needed if nodes[i].parent is not None]+[poly_expr(nodes[i].row[q]) for i,q in piv]))
    fns={f:f"nz{tag}{j}" for j,f in enumerate(factors)}
    for f,fn in fns.items():
        units.append(f"theorem {fn}{parBind}{nonBind} : ({f} : K) ≠ 0 := by grind")
    def nzcall(f):return f"{fns[f]} {parCall}{nonCall}".strip()
    for i in sorted(needed):
        no=nodes[i]; e=row_expr(no.row)
        if no.triple is not None:
            ijk=' '.join(map(str,no.triple))
            units.append(f"""theorem {idn(i)}{hb} : {e} = 0 := by
  have h := H {ijk} (by decide) (by decide) (by decide)
  clear H
  simp [EqD, D, support, beta, gamma, alternating3, alternating4, mask3, mask4, inversions3, inversions4, List.foldl{", restrict, allowedBool" if n==2 else ""}] at h
  grind""")
        else:
            e1=row_expr(nodes[no.parent].row);e2=row_expr(nodes[no.pivot].row)
            m,p0,c0=map(poly_expr,(no.m,no.p,no.c))
            units.append(f"""theorem {idn(i)}{hb} : {e} = 0 := by
  have h1 := {idn(no.parent)} {hc}
  have h2 := {idn(no.pivot)} {hc}
  clear H
  have hm : ({m} : K) ≠ 0 := {nzcall(m)}
  apply (Field.of_mul_eq_zero (a := ({m})) (b := ({e})) ?_).resolve_left hm
  calc
    ({m}) * ({e}) = ({p0}) * ({e1}) - ({c0}) * ({e2}) := by grind
    _ = 0 := by rw [h1,h2]; grind""")
    free=sorted(set(qq)-{q for _,q in piv})
    if n==3:
        forced=sorted(set(next(iter(nodes[i].row)) for i in sel))
        assert len(forced)==3
        free=[q for q in free if q not in forced]
    assert len(free)==1
    free=free[0]
    extra=" (hne : a^2 ≠ b^2 ∨ a^2 ≠ c^2 ∨ b^2 ≠ c^2)" if n==3 else ""
    zhb=hb+extra+f" (hfree : g {masks[free]} = 0)"
    zhc=hc+(" hne" if n==3 else "")+" hfree"
    ml="quadMasks" if n>2 else "allowedMasks"
    zeros={free:"hfree"}
    if n==3:
        for q in forced:
            which=[i for i in sel if q in nodes[i].row]
            assert len(which)==3
            name=f"zero{tag}{masks[q]}"
            stm=f"theorem {name}{zhb} : g {masks[q]} = 0 := by\n"
            stm+="\n".join(f"  have h{j} := {idn(i)} {hc}" for j,i in enumerate(which))
            stm+="\n  clear H\n  grind"
            units.append(stm)
            zeros[q]=f"{name} {zhc}"
    for i,q in reversed(piv):
        co=poly_expr(nodes[i].row[q])
        other=[t for t in sorted(nodes[i].row) if t!=q]
        name=f"zero{tag}{masks[q]}"
        stm=f"""theorem {name}{zhb} : g {masks[q]} = 0 := by
  have h := {idn(i)} {hc}
  have hp : ({co} : K) ≠ 0 := {nzcall(co)}"""
        for j,t in enumerate(other): stm+=f"\n  have z{j} : g {masks[t]} = 0 := {zeros[t]}"
        simp="["+", ".join([f"z{j}" for j in range(len(other))]+["Semiring.mul_zero","Semiring.add_zero","AddCommMonoid.zero_add"])+"]"
        stm+=f"\n  have he : ({co}) * g {masks[q]} = 0 := by simpa {simp} using h\n  exact (Field.of_mul_eq_zero he).resolve_left hp"
        units.append(stm)
        zeros[q]=f"{name} {zhc}"
    assert len(zeros)==len(qq)
    stm=f"""theorem rank{tag}{zhb} : ∀ q ∈ {ml}, g q = 0 := by
  intro q hq
  simp [{ml}] at hq
  rcases hq with """+" | ".join("h" for _ in qq)
    for q in qq: stm+=f"\n  · subst q; exact {zeros[q]}"
    units.append(stm+f"\n\n#print axioms rank{tag}")
    return tag, units, free

def gen_relations(branch,tr,generated):
    n,sgn=branch
    params,qq,nodes,piv,tail,sel,needed=tr
    tag,units,free=generated
    S=wedge_sigma(tensor(params))
    parNames='abcd'[:n] if n>2 else ''
    parBind=f" ({' '.join(parNames)} : K)" if parNames else ""
    parCall=(' '.join(parNames)+' ') if parNames else ""
    nonBind=''.join(f" (h{x} : {x} ≠ 0)" for x in parNames)
    nonCall=(' '.join('h'+x for x in parNames)+' ') if parNames else ""
    paramExpr=' '.join('('+poly_expr(t)+')' for t in params)
    gexpr="g" if n>2 else "(restrict g)"
    hb=f"{parBind} (g : Nat → K){nonBind} (H : ∀ i j k : Nat, i < 9 → j < 9 → k < 9 → EqD {paramExpr} {gexpr} i j k)"
    hc=f"{parCall}g {nonCall}H"
    extra=" (hne : a^2 ≠ b^2 ∨ a^2 ≠ c^2 ∨ b^2 ≠ c^2)" if n==3 else ""
    rhb=hb+extra; rhc=hc+(" hne" if n==3 else "")
    factors=sorted(set([poly_expr(nodes[i].m) for i in needed if nodes[i].parent is not None]+[poly_expr(nodes[i].row[q]) for i,q in piv]))
    fns={f:f"nz{tag}{j}" for j,f in enumerate(factors)}
    def nzcall(f):return f"{fns[f]} {parCall}{nonCall}".strip()
    def idn(i):return f"row{tag}{i}"
    def se(q):return poly_expr(S.get(q,R.zero))
    s0=se(free); m0=masks[free]
    def rel(q):return f"({s0}) * g {masks[q]} = g {m0} * ({se(q)})"
    def diff(q):return f"(({s0}) * g {masks[q]} - g {m0} * ({se(q)}))"
    relnames={free:"(by grind)"}
    out=[]
    if n==3:
        forced=sorted(set(next(iter(nodes[i].row)) for i in sel))
        for q in forced:
            assert not S.get(q,R.zero)
            which=[i for i in sel if q in nodes[i].row]
            name=f"rel{tag}{masks[q]}"
            stm=f"theorem {name}{rhb} : {rel(q)} := by\n"
            stm+="\n".join(f"  have h{j} := {idn(i)} {hc}" for j,i in enumerate(which))
            stm+="\n  clear H\n  grind"
            out.append(stm)
            relnames[q]=f"{name} {rhc}"
    for i,q in reversed(piv):
        co=poly_expr(nodes[i].row[q])
        other=[t for t in sorted(nodes[i].row) if t!=q]
        name=f"rel{tag}{masks[q]}"
        stm=f"""theorem {name}{rhb} : {rel(q)} := by
  have h := {idn(i)} {hc}
  have hp : ({co} : K) ≠ 0 := {nzcall(co)}"""
        for j,t in enumerate(other): stm+=f"\n  have z{j} : {rel(t)} := {relnames[t]}"
        expr=" + ".join(f"({poly_expr(nodes[i].row[t])}) * {diff(t)}" for t in other) or "0"
        stm+=f"""
  have hz : ({co}) * {diff(q)} = 0 := by
    calc
      ({co}) * {diff(q)} = ({s0}) * ({row_expr(nodes[i].row)}) - ({expr}) := by grind
      _ = 0 := by rw [h{''.join(', z'+str(j) for j in range(len(other)))}]; grind
  have hh := (Field.of_mul_eq_zero hz).resolve_left hp
  grind"""
        out.append(stm)
        relnames[q]=f"{name} {rhc}"
    assert len(relnames)==len(qq)
    sp=f"sigma{tag}"
    sf=f"def {sp}{parBind} (q : Nat) : K := match q with\n"
    for q,p in sorted(S.items()):sf+=f"  | {masks[q]} => {poly_expr(p)}\n"
    sf+="  | _ => 0"
    out.insert(0,sf)
    ml="quadMasks" if n>2 else "allowedMasks"
    stm=f"""theorem proportional{tag}{rhb} : ∀ q ∈ {ml}, ({s0}) * g q = g {m0} * {sp} {parCall}q := by
  intro q hq
  simp [{ml}] at hq
  rcases hq with """+" | ".join("h" for _ in qq)
    for q in qq: stm+=f"\n  · subst q; simpa [{sp}] using (show {rel(q)} from {relnames[q]})"
    out.append(stm+f"\n\n#print axioms proportional{tag}")
    return out

def gen_contradiction(branch,tr,generated):
    n,sgn=branch
    params,qq,nodes,piv,tail,sel,needed=tr
    tag,units,free=generated; S=wedge_sigma(tensor(params))
    parNames='abcd'[:n] if n>2 else ''
    parBind=f" ({' '.join(parNames)} : K)" if parNames else ""
    parCall=(' '.join(parNames)+' ') if parNames else ""
    nonBind=''.join(f" (h{x} : {x} ≠ 0)" for x in parNames)
    nonCall=(' '.join('h'+x for x in parNames)+' ') if parNames else ""
    paramExpr=' '.join('('+poly_expr(t)+')' for t in params)
    gexpr="g" if n>2 else "(restrict g)"
    hb=f"{parBind} (g : Nat → K){nonBind} (H : ∀ i j k : Nat, i < 9 → j < 9 → k < 9 → EqD {paramExpr} {gexpr} i j k)"
    hc=f"{parCall}g {nonCall}H"
    extra=" (hne : a^2 ≠ b^2 ∨ a^2 ≠ c^2 ∨ b^2 ≠ c^2)" if n==3 else ""
    rhb=hb+extra; rhc=hc+(" hne" if n==3 else "")
    m0=masks[free]; s0=poly_expr(S[free]); se=lambda q:poly_expr(S.get(q,R.zero))
    terms=bianchi_terms(qq)
    involved=sorted(set(q for pair in terms for q in pair))
    out=f"""theorem BianchiC_zero{tag}{rhb} : BianchiC {gexpr} = 0 := by
  have prop := proportional{tag} {rhc}
  clear H
"""
    for q in involved:
        out+=f"  have r{masks[q]} : ({s0}) * g {masks[q]} = g {m0} * ({se(q)}) := by simpa [sigma{tag}] using prop {masks[q]} (by decide)\n"
    names=[]
    for j,(q,r) in enumerate(terms):
        nm=f"t{j}";names.append(nm)
        out+=f"""  have {nm} : ({s0})^2 * (g {masks[q]} * g {masks[r]}) = (g {m0})^2 * (({se(q)}) * ({se(r)})) := by
    calc
      _ = (({s0}) * g {masks[q]}) * (({s0}) * g {masks[r]}) := by grind
      _ = _ := by rw [r{masks[q]}, r{masks[r]}]; grind
"""
    lhs=" + ".join(f"({v}) * (({s0})^2 * (g {masks[q]} * g {masks[r]}))" for (q,r),v in terms.items()) or "0"
    out+=f"""  have hs : ({s0} : K)^2 ≠ 0 := by grind
  have hz : ({s0})^2 * BianchiC {gexpr} = 0 := by
    rw [BianchiC_{"Full" if n>2 else "Restrict"}]
    calc
      _ = {lhs} := by grind
      _ = 0 := by rw [{", ".join(names)}]; grind
  exact (Field.of_mul_eq_zero hz).resolve_left hs

"""
    if n>2:
        out+=f"""theorem contradiction{tag}{rhb} (hB : BianchiB {paramExpr} + BianchiC g = 0) : False := by
  have hC := BianchiC_zero{tag} {rhc}
  rw [BianchiB_eq, hC] at hB
  grind

#print axioms contradiction{tag}
"""
    else:
        bs="a" if sgn==1 else "(-a)"
        out+=f"""theorem contradiction{tag} (a : K) (ha : a ≠ 0){rhb}
    (hB : BianchiB a {bs} 0 0 + BianchiC (restrict g) = 0) : False := by
  have hC := BianchiC_zero{tag} {rhc}
  rw [BianchiB_eq, hC] at hB
  grind

#print axioms contradiction{tag}
"""
    return out

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stratum", choices=["four","three","two-pos","two-neg"], required=True)
    parser.add_argument("--out",type=Path,required=True)
    parser.add_argument("--generate-only",action="store_true")
    args=parser.parse_args()
    branch={"four":(4,None),"three":(3,None),"two-pos":(2,1),"two-neg":(2,-1)}[args.stratum]
    tr=selected_trace(*branch); generated=gen_units(branch,tr)
    tag,units,free=generated
    units=units+gen_relations(branch,tr,generated)
    dest=args.out.resolve();dest.mkdir(parents=True,exist_ok=True)
    paths=[]
    def write(name,source):
        p=dest/(name+".lean");p.write_text(source,encoding="utf-8");paths.append(p)
    write("BV100Prelude",make_prelude())
    write("BV100Bianchi",make_bianchi())
    imp="BV100Prelude";chunk=30
    for k in range(0,len(units),chunk):
        name=f"BV100{tag}{k//chunk:02}"
        write(name,hdr([imp])+"\n\n".join(units[k:k+chunk])+"\nend BV10Review100\n")
        imp=name
    write("BV100Finish"+tag,hdr([imp,"BV100Bianchi"])+gen_contradiction(branch,tr,generated)+"\nend BV10Review100\n")
    print("Generated",len(paths),"modules for",tag,flush=True)
    if not args.generate_only:
        for path in paths:
            print("Checking",path.name,flush=True)
            subprocess.run(["lean","--trust=0","-DwarningAsError=true","--error=hasSorry","-o",str(path.with_suffix(".olean")),str(path)],cwd=dest,env={**os.environ,"LEAN_PATH":str(dest)},check=True)
        print("SEMANTIC FIELD CONTRADICTION PASS",tag,flush=True)

if __name__=="__main__":
    main()
