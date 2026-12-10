import Std
open Lean.Grind
namespace Monogene48

-- All operations are literal lists of exponents, with 6 denoting additive zero.
abbrev H := Fin 7
def zeroH : H := 6
def oneH : H := 0
def minusH : H := 3

def prod (a b : H) : H :=
  if a = zeroH then zeroH else if b = zeroH then zeroH
  else ⟨(a.val + b.val) % 6, by omega⟩
def opp (a : H) : H := prod minusH a
def recip (a : H) : H :=
  if a = zeroH then zeroH else ⟨(6 - a.val) % 6, by omega⟩
def row (b : H) : List H :=
  match b.val with
  | 0 => [0]
  | 1 => [0,1]
  | 2 => [0,1,2]
  | 3 => [0,1,2,3,4,5,6]
  | 4 => [0,4,5]
  | 5 => [0,5]
  | _ => [6]
def plus (a b : H) : List H :=
  if a = zeroH then [b] else if b = zeroH then [a]
  else (row (prod (recip a) b)).map (prod a)
def M (a b c : H) : Prop := c ∈ plus a b
instance (a b c : H) : Decidable (M a b c) := inferInstanceAs (Decidable (c ∈ plus a b))

-- Extensional list membership, rather than equality of order-sensitive lists.
def HyperfieldAxioms : Prop :=
  oneH ≠ zeroH ∧
  (∀ a, prod a oneH = a ∧ prod a zeroH = zeroH) ∧
  (∀ a b, prod a b = prod b a) ∧
  (∀ a b c, prod (prod a b) c = prod a (prod b c)) ∧
  (∀ a, a ≠ zeroH → recip a ≠ zeroH ∧ prod a (recip a) = oneH) ∧
  (∀ a b, a ≠ zeroH → b ≠ zeroH → prod a b ≠ zeroH) ∧
  (∀ a b, ∃ c, M a b c) ∧
  (∀ a b c, M a b c ↔ M b a c) ∧
  (∀ a c, M zeroH a c ↔ c = a) ∧
  (∀ a b, M a b zeroH ↔ b = opp a) ∧
  (∀ a b c, M a b c ↔ M c (opp a) b) ∧
  (∀ a b c d, (∃ t, M a b t ∧ M t c d) ↔ (∃ t, M b c t ∧ M a t d)) ∧
  (∀ a b c d, (∃ t, M b c t ∧ prod a t = d) ↔ M (prod a b) (prod a c) d)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem hyperfield : HyperfieldAxioms := by
  unfold HyperfieldAxioms
  decide

theorem monogene : ∀ a c : H, a ≠ zeroH → M a (opp a) c := by decide
theorem neg_forced : ∀ a : H, M oneH a zeroH → a = minusH := by decide
theorem one_closed : ∀ c : H, M oneH oneH c → c = oneH := by decide
theorem witness : M oneH 2 1 := by decide
theorem v_cube : prod (prod 2 2) 2 = oneH := by decide
theorem neg_w_cube : prod minusH (prod (prod 1 1) 1) = oneH := by decide
theorem neg_uvw : prod minusH (prod (prod oneH 2) 1) = oneH := by decide
theorem neg_u_square : ∀ a : H, prod minusH (prod oneH (prod a a)) ≠ oneH := by decide

-- Actual quotient semantics: c in the hyperaddition of a and b exactly when
-- field representatives with those labels sum to an element with label c.
-- The quotient projection followed by a hyperfield isomorphism satisfies
-- each of these properties. No normalized strong-row axiom is assumed.
def Represents {K : Type} [CommRing K] (q : K → H) : Prop :=
  q 0 = zeroH ∧ q 1 = oneH ∧
  (∀ a b : K, q (a*b) = prod (q a) (q b)) ∧
  (∀ a b c : H, M a b c ↔ ∃ u v : K, q u = a ∧ q v = b ∧ q (u+v) = c)

theorem homogeneous_identity {K : Type} [CommRing K] (u v : K) :
  (v*v*v + -((u+v)*(u+v)*(u+v))) + -(u*v*(u+v)) =
  -(u*((u+v+v)*(u+v+v))) := by grind

-- The quotient obstruction works already in any commutative ring.
theorem no_representation {K : Type} [CommRing K] (q : K → H)
    (hr : Represents q) : False := by
  obtain ⟨hz, ho, hm, ha⟩ := hr
  have weak (a b : K) : M (q a) (q b) (q (a+b)) :=
    (ha _ _ _).mpr ⟨a,b,rfl,rfl,rfl⟩
  have hn : q (-1 : K) = minusH := by
    apply neg_forced
    have h := weak (1 : K) (-1)
    have he : (1 : K) + (-1) = 0 := by grind
    rwa [ho, he, hz] at h
  have hneg (a : K) : q (-a) = prod minusH (q a) := by
    rw [Ring.neg_eq_neg_one_mul, hm, hn]
  obtain ⟨u,v,hu,hv,hw⟩ := (ha oneH 2 1).mp witness
  have h1 : q (v*v*v) = oneH := by
    rw [hm, hm, hv]
    exact v_cube
  have h2 : q (-((u+v)*(u+v)*(u+v))) = oneH := by
    rw [hneg, hm, hm, hw]
    exact neg_w_cube
  have h3 : q (-(u*v*(u+v))) = oneH := by
    rw [hneg, hm, hm, hu, hv, hw]
    exact neg_uvw
  have h4 : q (v*v*v + -((u+v)*(u+v)*(u+v))) = oneH := by
    apply one_closed
    have h := weak (v*v*v) (-((u+v)*(u+v)*(u+v)))
    rwa [h1,h2] at h
  have h5 : q ((v*v*v + -((u+v)*(u+v)*(u+v))) + -(u*v*(u+v))) = oneH := by
    apply one_closed
    have h := weak (v*v*v + -((u+v)*(u+v)*(u+v))) (-(u*v*(u+v)))
    rwa [h4,h3] at h
  rw [homogeneous_identity, hneg, hm, hm, hu] at h5
  exact neg_u_square _ h5

-- One bundled statement of the existence witness and its obstruction.
theorem massouros_witness : HyperfieldAxioms ∧
    (∀ a c : H, a ≠ zeroH → M a (opp a) c) ∧
    (∀ (K : Type) [CommRing K] (q : K → H), ¬ Represents q) := by
  exact ⟨hyperfield, monogene, fun K _ q hr => no_representation q hr⟩

#print axioms hyperfield
#print axioms monogene
#print axioms homogeneous_identity
#print axioms no_representation
#print axioms massouros_witness
end Monogene48
