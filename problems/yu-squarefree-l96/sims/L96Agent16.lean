import Std

namespace L96Agent16
open Lean.Grind

/-- Coefficient vectors of linear forms in the six-variable squarefree algebra. -/
abbrev Form (R : Type) := Fin 6 → R
abbrev Five (R : Type) := Fin 5 → R

/-- Delete one coordinate; the other five variables retain their natural order. -/
def deleteCoord {R : Type} (f : Form R) (j : Fin 6) : Five R := fun k =>
  if k.val < j.val then f ⟨k.val, by omega⟩ else f ⟨k.val + 1, by omega⟩

/-- Coefficient of x0*x1*x2*x3*x4 in u^2*v^2*w in the five-variable
    squarefree algebra. Choose the w-index and the unordered pair of v-indices;
    the other pair receives u. The two repeated factors give multiplicity 2!*2!=4. -/
def p5 {R : Type} [CommRing R] (u a b : Five R) : R := 4 * (
u 3 * u 4 * a 1 * a 2 * b 0 +
  u 2 * u 4 * a 1 * a 3 * b 0 +
  u 2 * u 3 * a 1 * a 4 * b 0 +
  u 1 * u 4 * a 2 * a 3 * b 0 +
  u 1 * u 3 * a 2 * a 4 * b 0 +
  u 1 * u 2 * a 3 * a 4 * b 0 +
  u 3 * u 4 * a 0 * a 2 * b 1 +
  u 2 * u 4 * a 0 * a 3 * b 1 +
  u 2 * u 3 * a 0 * a 4 * b 1 +
  u 0 * u 4 * a 2 * a 3 * b 1 +
  u 0 * u 3 * a 2 * a 4 * b 1 +
  u 0 * u 2 * a 3 * a 4 * b 1 +
  u 3 * u 4 * a 0 * a 1 * b 2 +
  u 1 * u 4 * a 0 * a 3 * b 2 +
  u 1 * u 3 * a 0 * a 4 * b 2 +
  u 0 * u 4 * a 1 * a 3 * b 2 +
  u 0 * u 3 * a 1 * a 4 * b 2 +
  u 0 * u 1 * a 3 * a 4 * b 2 +
  u 2 * u 4 * a 0 * a 1 * b 3 +
  u 1 * u 4 * a 0 * a 2 * b 3 +
  u 1 * u 2 * a 0 * a 4 * b 3 +
  u 0 * u 4 * a 1 * a 2 * b 3 +
  u 0 * u 2 * a 1 * a 4 * b 3 +
  u 0 * u 1 * a 2 * a 4 * b 3 +
  u 2 * u 3 * a 0 * a 1 * b 4 +
  u 1 * u 3 * a 0 * a 2 * b 4 +
  u 1 * u 2 * a 0 * a 3 * b 4 +
  u 0 * u 3 * a 1 * a 2 * b 4 +
  u 0 * u 2 * a 1 * a 3 * b 4 +
  u 0 * u 1 * a 2 * a 3 * b 4)

/-- Each degree-five monomial omits exactly one of the six variables. -/
def allZero {R : Type} [CommRing R] (u a b : Form R) : Prop :=
  ∀ j : Fin 6, p5 (deleteCoord u j) (deleteCoord a j) (deleteCoord b j) = 0

def fullSupport {R : Type} [CommRing R] (f : Form R) : Prop := ∀ j, f j ≠ 0

/-- Exact degree-five coefficient formulation of Yu L9.6. Swapping a,b in
    the second product gives u^2*w^2*v, equal to u^2*v*w^2 by commutativity. -/
def conjectureL96 (R : Type) [CommRing R] : Prop :=
  ∀ u v w : Form R, fullSupport u → fullSupport v → fullSupport w →
    ¬ (allZero u v w ∧ allZero u w v)

def unitForm {R : Type} [CommRing R] : Form R := fun _ => 1
def unitFive {R : Type} [CommRing R] : Five R := fun _ => 1

def sum5 {R : Type} [CommRing R] (a : Five R) : R := a 0 + a 1 + a 2 + a 3 + a 4
def square5 {R : Type} [CommRing R] (a : Five R) : R := a 0 * a 0 + a 1 * a 1 + a 2 * a 2 + a 3 * a 3 + a 4 * a 4
def dot5 {R : Type} [CommRing R] (a b : Five R) : R := a 0 * b 0 + a 1 * b 1 + a 2 * b 2 + a 3 * b 3 + a 4 * b 4
def mixed5 {R : Type} [CommRing R] (a b : Five R) : R := a 0 * a 0 * b 0 + a 1 * a 1 * b 1 + a 2 * a 2 * b 2 + a 3 * a 3 * b 3 + a 4 * a 4 * b 4
def sum6 {R : Type} [CommRing R] (a : Form R) : R := a 0 + a 1 + a 2 + a 3 + a 4 + a 5
def square6 {R : Type} [CommRing R] (a : Form R) : R := a 0 * a 0 + a 1 * a 1 + a 2 * a 2 + a 3 * a 3 + a 4 * a 4 + a 5 * a 5
def dot6 {R : Type} [CommRing R] (a b : Form R) : R := a 0 * b 0 + a 1 * b 1 + a 2 * b 2 + a 3 * b 3 + a 4 * b 4 + a 5 * b 5
def mixed6 {R : Type} [CommRing R] (a b : Form R) : R := a 0 * a 0 * b 0 + a 1 * a 1 * b 1 + a 2 * a 2 * b 2 + a 3 * a 3 * b 3 + a 4 * a 4 * b 4 + a 5 * a 5 * b 5

set_option maxHeartbeats 0 in
theorem coeff_moments {R : Type} [CommRing R] (a b : Five R) :
  p5 unitFive a b = 2 * ((sum5 a * sum5 a - square5 a) * sum5 b
                    - 2 * sum5 a * dot5 a b + 2 * mixed5 a b) := by
  simp only [p5, unitFive, sum5, square5, dot5, mixed5]
  grind

-- The deletion identities are proved by exhaustively splitting six omitted indices.

set_option maxHeartbeats 0 in
theorem omit_sum {R : Type} [CommRing R] (a : Form R) (j : Fin 6) :
  sum5 (deleteCoord a j) = sum6 a - a j := by
  have h : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
  rcases h with h | h | h | h | h | h <;> subst j <;>
    simp (config := {decide := true}) [sum5, sum6, deleteCoord] <;> grind

set_option maxHeartbeats 0 in
theorem omit_square {R : Type} [CommRing R] (a : Form R) (j : Fin 6) :
  square5 (deleteCoord a j) = square6 a - a j * a j := by
  have h : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
  rcases h with h | h | h | h | h | h <;> subst j <;>
    simp (config := {decide := true}) [square5, square6, deleteCoord] <;> grind

set_option maxHeartbeats 0 in
theorem omit_dot {R : Type} [CommRing R] (a : Form R) (b : Form R) (j : Fin 6) :
  dot5 (deleteCoord a j) (deleteCoord b j) = dot6 a b - a j * b j := by
  have h : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
  rcases h with h | h | h | h | h | h <;> subst j <;>
    simp (config := {decide := true}) [dot5, dot6, deleteCoord] <;> grind

theorem omit_unit {R : Type} [CommRing R] (j : Fin 6) :
  deleteCoord (unitForm : Form R) j = unitFive := by
  funext k
  simp [deleteCoord, unitForm, unitFive]

set_option maxHeartbeats 0 in
theorem mixed_relation {R : Type} [CommRing R] (a b : Five R)
  (h : ∀ i, a i * b i = a i + b i) : mixed5 a b = square5 a + dot5 a b := by
  simp only [mixed5, square5, dot5]
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  grind

set_option maxHeartbeats 0 in
theorem moment_suffices {R : Type} [CommRing R] (a b : Form R)
  (ha : sum6 a = 3) (hb : sum6 b = 3) (hc : square6 a = 3) (he : dot6 a b = 6)
  (hrel : ∀ i, a i * b i = a i + b i) : allZero unitForm a b := by
  intro j
  rw [omit_unit, coeff_moments, omit_sum, omit_sum, omit_square, omit_dot, mixed_relation]
  · rw [omit_square, omit_dot, ha, hb, hc, he]
    have h := hrel j
    grind
  · intro k
    unfold deleteCoord
    split <;> apply hrel

/-- Original witness, as elements of any characteristic-zero field containing
    roots of I^2+1 and T^2+3T+1. The proof never uses numerical approximation. -/
def vForm {R : Type} [CommRing R] (I T : R) : Form R := fun j =>
  if j.val < 2 then 1+I else if j.val < 4 then 1-I else if j.val = 4 then 1+T else -2-T

def wForm {R : Type} [CommRing R] (I T : R) : Form R := fun j =>
  if j.val < 2 then 1-I else if j.val < 4 then 1+I else if j.val = 4 then -2-T else 1+T

set_option maxHeartbeats 0 in
theorem witness_moments {R : Type} [CommRing R] (I T : R)
  (hI : I*I = -1) (hT : T*T+3*T+1=0) :
  sum6 (vForm I T) = 3 ∧ sum6 (wForm I T) = 3 ∧
  square6 (vForm I T) = 3 ∧ square6 (wForm I T) = 3 ∧
  dot6 (vForm I T) (wForm I T) = 6 ∧ dot6 (wForm I T) (vForm I T) = 6 := by
  simp (config := {decide := true}) [sum6,square6,dot6,vForm,wForm]
  grind

set_option maxHeartbeats 0 in
theorem witness_relation {R : Type} [CommRing R] (I T : R)
  (hI : I*I = -1) (hT : T*T+3*T+1=0) :
  ∀ j, vForm I T j * wForm I T j = vForm I T j + wForm I T j := by
  intro j
  have h : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
  rcases h with h | h | h | h | h | h <;> subst j <;>
    simp (config := {decide := true}) [vForm,wForm] <;> grind

set_option maxHeartbeats 0 in
theorem witness_support {R : Type} [CommRing R] [IsCharP R 0] (I T : R)
  (hI : I*I = -1) (hT : T*T+3*T+1=0) :
  fullSupport (unitForm : Form R) ∧ fullSupport (vForm I T) ∧ fullSupport (wForm I T) := by
  have h1 : (1 : R) ≠ 0 := by
    intro h
    have h' := (IsCharP.ofNat_eq_zero_iff (α := R) 0 1).mp h
    omega
  have h2 : (2 : R) ≠ 0 := by
    intro h
    have h' := (IsCharP.ofNat_eq_zero_iff (α := R) 0 2).mp h
    omega
  have hpos : 1+I ≠ 0 := by grind
  have hneg : 1-I ≠ 0 := by grind
  have htpos : 1+T ≠ 0 := by grind
  have htneg : -2-T ≠ 0 := by grind
  refine ⟨fun _ => h1, ?_, ?_⟩
  all_goals
    intro j
    have h : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
    rcases h with h | h | h | h | h | h <;> subst j <;>
      simp (config := {decide := true}) [vForm,wForm,hpos,hneg,htpos,htneg]

set_option maxHeartbeats 0 in
theorem counterexample {R : Type} [CommRing R] [IsCharP R 0] (I T : R)
  (hI : I*I = -1) (hT : T*T+3*T+1=0) : ¬ conjectureL96 R := by
  obtain ⟨ha,hb,hc,hd,he,hf⟩ := witness_moments I T hI hT
  obtain ⟨hu,hv,hw⟩ := witness_support I T hI hT
  have hrel := witness_relation I T hI hT
  intro hyp
  apply hyp unitForm (vForm I T) (wForm I T) hu hv hw
  refine ⟨moment_suffices _ _ ha hb hc he hrel, moment_suffices _ _ hb ha hd hf ?_⟩
  intro j
  have h := hrel j
  grind

#print axioms coeff_moments
#print axioms moment_suffices
#print axioms counterexample
end L96Agent16
