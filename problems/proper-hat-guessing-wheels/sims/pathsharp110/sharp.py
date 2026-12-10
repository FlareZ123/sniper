#!/usr/bin/env python3
"""Exact witnesses and Lean generator for optimal 4s-color paths, s=4..7."""
from pathlib import Path
CASES = {
4: [15742,18942,43862,510],
5: [899950,425574,699734,2046],
6: [3915502,3535790,4890542,11187542,8190],
7: [32898782,7857918,22929266,80641230,178967894,32766],
}

def matrices(s, masks):
    q=4*s
    A=[{a for a in range(q) if m>>a&1} for m in masks]
    t=3*s-1
    for a in A:
        assert 0 not in a and len(a)==t
        t=q-1-q*s//t
    assert len(A[-1])==2*s and A[-1]==set(range(1,2*s+1))
    for a,b in zip(A,A[1:]):
        d=set(range(1,q))-b
        assert all(sum((r-x)%q in a for x in d)<=s for r in range(q))
    e=lambda c:(c+2*s*(c%2))%q
    pi=lambda c:c//2+2*s*(c%2)
    L=[[[int((e(a)-e(c))%q in state) for a in range(q)] for c in range(q)] for state in A[:-1]]
    L.append([[int(a!=c and (e(a)-c)%q<=2*s) for a in range(q)] for c in range(q)])
    R=[[[M[pi(c)][pi(a)] for a in range(q)] for c in range(q)] for M in L]
    for X in (L,R):
        assert all(not M[c][c] for M in X for c in range(q))
        assert all(sum(row)==3*s-1 for row in X[0])
        for U,V in zip(X,X[1:]):
            assert all(sum(b!=c and U[b][a] and not V[c][b] for b in range(q))<=s for a in range(q) for c in range(q))
    assert all(sum(L[-1][c][a]*R[-1][c][b] for c in range(q))==s for a in range(q) for b in range(q))
    return L,R

HEADER='''import Std

/-! Literal strategy certificates: at most s guesses for 4s colors, and
    every proper path coloring has a correct guess. No native_decide. -/
namespace PathSharp110
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Rel (q : Nat) := Fin q → Fin q → Bool

def maskRel {q : Nat} (ms : List Nat) : Rel q := fun c a => (ms[c.val]?.getD 0).testBit a.val

def endpoint {q : Nat} (X : Rel q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun a => decide (a ≠ c) && !(X c a))

def interior {q : Nat} (X Y : Rel q) (a c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c) && X b a && !(Y c b))

def central {q : Nat} (X Y : Rel q) (a b : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun c => X c a && Y c b)

theorem first_step {q : Nat} (X : Rel q) (a c : Fin q)
    (hne : a ≠ c) (hm : a ∉ endpoint X c) : X c a = true := by
  cases h : X c a with
  | false => exact False.elim (hm (by simp [endpoint, hne, h]))
  | true => rfl

theorem next_step {q : Nat} (X Y : Rel q) (a b c : Fin q)
    (hne : b ≠ c) (hx : X b a = true) (hm : b ∉ interior X Y a c) : Y c b = true := by
  cases h : Y c b with
  | false => exact False.elim (hm (by simp [interior, hne, hx, h]))
  | true => rfl

theorem center_hit {q : Nat} (X Y : Rel q) (a b c : Fin q)
    (hx : X c a = true) (hy : Y c b = true) : c ∈ central X Y a b := by
  simp [central, hx, hy]
'''

def lean_case(s, masks):
    q=4*s; L,R=matrices(s,masks); K=len(masks)-1; n=2*K+3
    out=[]
    for name, seq in [('L',L),('R',R)]:
        for i,M in enumerate(seq):
            bits=[sum(v<<a for a,v in enumerate(row)) for row in M]
            out.append(f'def {name}{s}_{i} : Rel {q} := maskRel {bits}')
        out.append(f'theorem cap{name}{s}_end : ∀ c : Fin {q}, (endpoint {name}{s}_0 c).length ≤ {s} := by decide')
        for i in range(1,K+1):
            out.append(f'theorem cap{name}{s}_{i} : ∀ a c : Fin {q}, (interior {name}{s}_{i-1} {name}{s}_{i} a c).length ≤ {s} := by decide')
    out.append(f'theorem capC{s} : ∀ a b : Fin {q}, (central L{s}_{K} R{s}_{K} a b).length ≤ {s} := by decide')
    terms=[f'x0 ∈ endpoint L{s}_0 x1']; args=[f'(x{i} : Fin {q})' for i in range(n)]; ne=[f'(h{i} : x{i} ≠ x{i+1})' for i in range(n-1)]
    steps=[f'  have tL0 := first_step L{s}_0 x0 x1 h0 mL0']
    for i in range(1,K+1):
        terms.append(f'x{i} ∈ interior L{s}_{i-1} L{s}_{i} x{i-1} x{i+1}')
        steps.append(f'  have tL{i} := next_step L{s}_{i-1} L{s}_{i} x{i-1} x{i} x{i+1} h{i} tL{i-1} mL{i}')
    terms.append(f'x{n-1} ∈ endpoint R{s}_0 x{n-2}')
    steps.append(f'  have tR0 := first_step R{s}_0 x{n-1} x{n-2} h{n-2}.symm mR0')
    for i in range(1,K+1):
        j=n-1-i
        terms.append(f'x{j} ∈ interior R{s}_{i-1} R{s}_{i} x{j+1} x{j-1}')
        steps.append(f'  have tR{i} := next_step R{s}_{i-1} R{s}_{i} x{j+1} x{j} x{j-1} h{j-1}.symm tR{i-1} mR{i}')
    terms.append(f'x{K+1} ∈ central L{s}_{K} R{s}_{K} x{K} x{K+2}')
    out.append(f'theorem path{n}_s{s} '+ ' '.join(args)+'\n    '+' '.join(ne)+' :\n    '+' ∨\n    '.join(terms)+' := by')
    for j,(term,step) in enumerate(zip(terms,steps)):
        name=f'mL{j}' if j<=K else f'mR{j-K-1}'
        out+= [f'  by_cases {name} : {term}',f'  · exact Or.inl {name}','  right',step]
    out.append(f'  exact center_hit L{s}_{K} R{s}_{K} x{K} x{K+2} x{K+1} tL{K} tR{K}')
    out += [f'#print axioms path{n}_s{s}',f'#print axioms capC{s}']
    return '\n'.join(out)+'\n'

if __name__=='__main__':
    for s,ms in CASES.items():
        matrices(s,ms)
        n=2*len(ms)+1
        print(f's={s}: K={len(ms)-1}, optimal length {n}; exact finite matrix checks PASS')
    Path('PathSharp110.lean').write_text(HEADER+'\n'.join(lean_case(s,ms) for s,ms in CASES.items())+'\nend PathSharp110\n')
