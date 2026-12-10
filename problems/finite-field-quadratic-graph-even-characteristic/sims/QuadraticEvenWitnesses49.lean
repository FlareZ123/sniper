import Std
open Lean.Grind

namespace QuadraticEvenWitnesses49

-- Polynomial-basis multiplication over F2, reducing modulo the displayed
-- degree-m monic polynomial. Inputs are natural bit encodings.
def mulAux (m modp : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b =>
    let a2 := a <<< 1
    let a3 := if a2.testBit m then a2 ^^^ modp else a2
    (if b.testBit 0 then a else 0) ^^^ mulAux m modp k a3 (b >>> 1)

def mul (m modp a b : Nat) : Nat := mulAux m modp m a b

def sq (m modp a : Nat) : Nat := mul m modp a a

def q (m modp beta x y : Nat) : Nat := sq m modp x ^^^ mul m modp beta (mul m modp x y) ^^^ sq m modp y

def clique (m modp beta : Nat) (V C : List Nat) : Bool :=
  C.all (fun x => C.all (fun y => (x==y) || V.contains (q m modp beta x y)))

def closedAdd (V : List Nat) : Bool := V.all (fun x => V.all (fun y => V.contains (x ^^^ y)))

def polyRem (p f : Nat) : Nat := (List.range (p.log2+1)).reverse.foldl (fun r k =>
  if f.log2≤k && r.testBit k then r ^^^ (f <<< (k-f.log2)) else r) p

def irreducibleCheck (m modp : Nat) : Bool :=
  (List.range (2^(m/2+1))).all (fun f => f<2 || polyRem modp f != 0)

-- X^5+X^2+1, n=5>2d, d=2 and 2 does not divide 5.
def v32 : List Nat := [0,6,9,15]
def c32 : List Nat := [25,26,27,29]
theorem irreducible32 : irreducibleCheck 5 37=true := by decide
theorem space32 : closedAdd v32=true ∧ v32.Nodup ∧ v32.length=4 := by decide
theorem clique32 : clique 5 37 19 v32 c32=true ∧ c32.Nodup ∧ c32.length=4 := by decide

-- X^4+X+1; embed the witness from F16 into F256 to have n=8>2d
-- and 3 does not divide 8.
def v16 : List Nat := [0,1,2,3,8,9,10,11]
def c16 : List Nat := [3,4,5,7,14]
theorem irreducible16 : irreducibleCheck 4 19=true := by decide
theorem space16 : closedAdd v16=true ∧ v16.Nodup ∧ v16.length=8 := by decide
theorem clique16 : clique 4 19 6 v16 c16=true ∧ c16.Nodup ∧ c16.length=5 := by decide

-- Petersen graph: edge bits 0..4 outer O_i O_(i+1), 5..9 inner
-- I_i I_(i+2), 10..14 spokes O_i I_i. A perfect matching has exactly
-- one selected edge at every vertex. Two disjoint perfect matchings
-- cannot exist; in particular a 3-edge-coloring is impossible.
def oneOf3 (a b c : Bool) : Bool :=
  (a && !b && !c) || (!a && b && !c) || (!a && !b && c)

def outer (o s : BitVec 5) : Bool :=
  oneOf3 o[0] o[4] s[0] && oneOf3 o[1] o[0] s[1] &&
  oneOf3 o[2] o[1] s[2] && oneOf3 o[3] o[2] s[3] && oneOf3 o[4] o[3] s[4]

def inner (i s : BitVec 5) : Bool :=
  oneOf3 i[0] i[3] s[0] && oneOf3 i[1] i[4] s[1] &&
  oneOf3 i[2] i[0] s[2] && oneOf3 i[3] i[1] s[3] && oneOf3 i[4] i[2] s[4]

def outerCases : List (Nat×Nat) := [(1,10),(2,20),(4,9),(7,8),(8,18),(14,16),(16,5),(19,4),(25,2),(28,1),(31,0)]
def innerCases : List (Nat×Nat) := [(1,6),(2,12),(4,24),(8,17),(11,4),(13,16),(16,3),(21,2),(22,8),(26,1),(31,0)]
def pmMasks : List Nat := [1226,2452,4873,8754,16485,31744]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem outer_complete : ∀ o s : Fin 32, outer (BitVec.ofNat 5 o.val) (BitVec.ofNat 5 s.val)=true →
    (s.val,o.val)∈outerCases := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem inner_complete : ∀ i s : Fin 32, inner (BitVec.ofNat 5 i.val) (BitVec.ofNat 5 s.val)=true →
    (s.val,i.val)∈innerCases := by decide

theorem join_complete : outerCases.all (fun a => innerCases.all (fun b => a.1 != b.1 || pmMasks.contains (a.2+32*b.2+1024*a.1)))=true := by decide

def code (o i s : BitVec 5) : Nat := o.toNat+32*i.toNat+1024*s.toNat

theorem pm_complete (o i s : BitVec 5) (ho : outer o s=true) (hi : inner i s=true) : code o i s∈pmMasks := by
  have hO := outer_complete ⟨o.toNat,o.isLt⟩ ⟨s.toNat,s.isLt⟩
  have hI := inner_complete ⟨i.toNat,i.isLt⟩ ⟨s.toNat,s.isLt⟩
  simp at hO hI
  have h := List.all_eq_true.mp (List.all_eq_true.mp join_complete _ (hO ho)) _ (hI hi)
  simp [code] at h ⊢
  exact h

theorem pm_pair_intersect : pmMasks.all (fun a => pmMasks.all (fun b => a &&& b != 0))=true := by decide

theorem petersen_no_disjoint_pm (o i s o' i' s' : BitVec 5)
    (ho : outer o s=true) (hi : inner i s=true) (ho' : outer o' s'=true) (hi' : inner i' s'=true) :
    code o i s &&& code o' i' s' ≠ 0 := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp pm_pair_intersect _ (pm_complete o i s ho hi)) _ (pm_complete o' i' s' ho' hi')
  simpa using h

-- Four-point cancellation in the literal quadratic graph, characteristic two.
def Q {K : Type} [CommRing K] (b x y : K) : K := x*x+b*x*y+y*y

theorem four_cancel {K : Type} [CommRing K] (h2 : (2:K)=0) (b x y z w : K) :
  Q b x z+Q b x w+Q b y z+Q b y w=b*(x+y)*(z+w) := by
  unfold Q
  grind

-- Scalar-equivalence of two binary 2-spaces when 1,a,c,ac are dependent
-- with 1,a,c independent. This is the nontrivial case of the reduction.
theorem inverse_ratio {K : Type} [Field K] (h2 : (2:K)=0) (a c r0 r1 r2 : K)
    (hr0 : r0=0 ∨ r0=1) (hr1 : r1=0 ∨ r1=1) (hr2 : r2=0 ∨ r2=1)
    (ha0 : a≠0) (ha1 : a≠1) (hc0 : c≠0) (hc1 : c≠1)
    (h : a*c=r0+r1*a+r2*c) : (a+r2)*(c+r1)=1 := by
  have hA : a+r2≠0 := by rcases hr2 with h|h <;> rw [h] <;> grind
  have hC : c+r1≠0 := by rcases hr1 with h|h <;> rw [h] <;> grind
  have he : (a+r2)*(c+r1)=r0+r1*r2 := by grind
  have hne : r0+r1*r2≠0 := by rw [← he]; grind
  rcases hr0 with e0|e0 <;> rcases hr1 with e1|e1 <;> rcases hr2 with e2|e2 <;> grind

#print axioms irreducible32
#print axioms space32
#print axioms clique32
#print axioms irreducible16
#print axioms space16
#print axioms clique16
#print axioms outer_complete
#print axioms inner_complete
#print axioms join_complete
#print axioms pm_complete
#print axioms pm_pair_intersect
#print axioms petersen_no_disjoint_pm
#print axioms four_cancel
#print axioms inverse_ratio
end QuadraticEvenWitnesses49
