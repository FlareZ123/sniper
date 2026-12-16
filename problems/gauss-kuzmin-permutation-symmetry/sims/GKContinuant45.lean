import Std

/- Truncation at degree two of the matching-polynomial normalization of
   a continuant. Coefficients are in Nat; the proof uses arbitrary weights. -/
namespace GKContinuant45
structure Trunc where
  c0 : Nat
  c1 : Nat
  c2 : Nat
  deriving DecidableEq, Repr

def one : Trunc := ⟨1,0,0⟩
def plus (u v : Trunc) : Trunc := ⟨u.c0+v.c0,u.c1+v.c1,u.c2+v.c2⟩
def mul (u v : Trunc) : Trunc :=
  ⟨u.c0*v.c0, u.c0*v.c1+u.c1*v.c0,
    u.c0*v.c2+u.c1*v.c1+u.c2*v.c0⟩
def shift (a : Nat) (u : Trunc) : Trunc := ⟨0,a*u.c0,a*u.c1⟩
def shift2 (a : Nat) (u : Trunc) : Trunc := ⟨0,0,a*u.c0⟩

def adjSum : List Nat → Nat
  | [] => 0
  | [_] => 0
  | a::b::t => a*b + adjSum (b::t)

def matching : List Nat → Trunc
  | [] => one
  | [_] => one
  | a::b::t => plus (matching (b::t)) (shift2 (a*b) (matching t))

theorem matching_coefficients (xs : List Nat) : matching xs = ⟨1,0,adjSum xs⟩ := by
  induction xs using matching.induct with
  | case1 => rfl
  | case2 a => rfl
  | case3 a b t ih₁ ih₂ =>
    rw [matching, ih₁, ih₂, adjSum]
    simp [plus,shift2,Nat.add_comm]

/- For the right endpoint factor apply the left formula to the reversed
   path, using continuant reversal. This is the exact truncated product. -/
def endpointProduct (a b s : Nat) : Trunc :=
  mul (plus ⟨1,0,s⟩ (shift a ⟨1,0,s⟩))
      (plus ⟨1,0,s⟩ (shift b ⟨1,0,s⟩))

theorem endpoint_product_coefficients (a b s : Nat) :
  endpointProduct a b s = ⟨1,a+b,2*s+a*b⟩ := by
  simp [endpointProduct, mul, plus, shift]
  omega

/- Coefficients can be probed by the 0/1 supports of size one and two.
   These abstract coefficient identities do not assume any finite n. -/
def topSignature (u v e : Nat) : Nat := 2*e+u*v

theorem endpoint_probe (a b : Nat) (ha : a ≤ 1) (_hb : b ≤ 1) :
  a+b=1 ↔ (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) := by omega

theorem edge_probe (u v e f : Nat) (h : topSignature u v e = topSignature u v f) : e=f := by
  unfold topSignature at h
  omega

/- Actual integer convergent recurrence and the source denominator. -/
def conv : List Nat → Nat × Nat
  | [] => (0,1)
  | a::t => let (p,q) := conv t; (q,p+a*q)
def K (xs : List Nat) : Nat := (conv xs).2
def den (xs : List Nat) : Nat := (K xs + K xs.tail)*(K xs + K xs.reverse.tail.reverse)

theorem den4 (a b c d : Nat) :
    den [a,b,c,d] =
      (a*b*c*d+a*b+a*d+c*d+1+b*c*d+b+d) *
      (a*b*c*d+a*b+a*d+c*d+1+a*b*c+a+c) := by
  change ((K [a,b,c,d] + K [b,c,d]) * (K [a,b,c,d] + K [a,b,c])) = _
  simp [K, conv]
  grind

theorem den4_reverse (a b c d : Nat) : den [a,b,c,d] = den [d,c,b,a] := by
  rw [den4,den4]
  grind

#print axioms matching_coefficients
#print axioms endpoint_product_coefficients
#print axioms endpoint_probe
#print axioms edge_probe
#print axioms den4
#print axioms den4_reverse
end GKContinuant45
