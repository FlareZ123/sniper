import Std

namespace Agent107Transform
open Lean.Grind
open Std

section Ring
variable {F : Type} [CommRing F]

/-- A value/first derivative jet; the product is the ordinary Leibniz rule. -/
structure Jet (F : Type) where
  value : F
  derivative : F

def mulJet (x y : Jet F) : Jet F :=
  ⟨x.value*y.value, x.derivative*y.value+x.value*y.derivative⟩

def splitJet (x : F) : List F → Jet F
  | [] => ⟨1,0⟩
  | a::as => mulJet ⟨x-a,1⟩ (splitJet x as)

/-- The diagonal of cI+(X-a)D acts by this triangular coefficient rule. -/
def eulerCoeff (c a : F) (idx f : Nat → F) (j : Nat) : F :=
  (c+idx j)*f j - a*idx (j+1)*f (j+1)

def sumThrough (v : Nat → F) : Nat → F
  | 0 => v 0
  | n+1 => sumThrough v n+v (n+1)

/-- General finite telescoping identity, with no division, for inversion at X=0.
    The recurrence is satisfied by the rising-factorial weights used in the proof. -/
theorem weighted_euler_telescopes (c a : F) (idx f w : Nat → F)
    (h0 : w 0*(c+idx 0) = 1)
    (hw : ∀ j : Nat, w (j+1)*(c+idx (j+1)) = w j*a*idx (j+1))
    (n : Nat) :
    sumThrough (fun j => w j*eulerCoeff c a idx f j) n =
      f 0-w n*a*idx (n+1)*f (n+1) := by
  induction n with
  | zero =>
    simp [sumThrough,eulerCoeff]
    grind
  | succ n ih =>
    rw [sumThrough, ih]
    unfold eulerCoeff
    have hh := hw n
    grind

/-- The linear limiting factor in the degree-lowering argument. -/
theorem limiting_linear (M lambda c : F)
    (h : lambda*(M+2) = -2*(M+1)) :
    (M+2)*(lambda*(c+2)+2*(c+1)) = 2*(c-M) := by
  grind

/-- Exact cancellation of the constant and linear terms when the center
    is chosen by a corrected Newton step. -/
theorem newton_cancel (h0 h1 h2 e lambda k : F)
    (he : h0+e*h1=0) (hk : k*h1=e*h1+lambda*e^2*h2) :
    h0+k*h1=lambda*e^2*h2 := by grind

end Ring

section Field
variable {F : Type} [Field F]

def reciprocalSum (x : F) (xs : List F) : F :=
  (xs.map (fun a : F => (x-a)⁻¹)).sum

/-- Logarithmic derivative identity for an arbitrary finite product of
    linear factors, including repeated poles. -/
theorem log_derivative (x : F) (xs : List F)
    (h : ∀ a ∈ xs, x ≠ a) :
    (splitJet x xs).derivative = (splitJet x xs).value*reciprocalSum x xs := by
  induction xs with
  | nil => simp [splitJet,reciprocalSum] <;> grind
  | cons a xs ih =>
    have ha : x-a ≠ 0 := by
      have hh := h a (by simp)
      grind
    have hh : ∀ b ∈ xs, x ≠ b := by
      intro b hb
      exact h b (by simp [hb])
    have ht := ih hh
    simp only [splitJet,mulJet,reciprocalSum,List.map_cons,List.sum_cons]
    unfold reciprocalSum at ht
    rw [ht]
    have hi : (x-a)*(x-a)⁻¹=1 := by grind
    grind

/-- An exact positive integer reciprocal relation gives a derivative root.
    Multiplicities are represented by repetitions in xs; no analytic hypothesis. -/
theorem reciprocal_relation_derivative_zero (x : F) (xs : List F)
    (h : ∀ a ∈ xs, x ≠ a) (hs : reciprocalSum x xs = 0) :
    (splitJet x xs).derivative = 0 := by
  rw [log_derivative x xs h,hs]
  grind

/-- If the inverse multiplier weights satisfy the rising-factorial recurrence,
    zero weighted sum is exactly the vanishing constant coefficient. -/
theorem inverse_root_zero (c a : F) (idx f w : Nat → F)
    (h0 : w 0*(c+idx 0) = 1)
    (hw : ∀ j : Nat, w (j+1)*(c+idx (j+1)) = w j*a*idx (j+1))
    (n : Nat) (hf : f (n+1)=0)
    (hz : sumThrough (fun j => w j*eulerCoeff c a idx f j) n=0) : f 0=0 := by
  have hh := weighted_euler_telescopes c a idx f w h0 hw n
  rw [hz,hf] at hh
  grind

end Field

section OrderedField
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

/-- Strictly increasing index times nondecreasing positive ratio. -/
theorem increasing_threshold (a b k l : F)
    (ha : 0 < a) (hab : a ≤ b) (hk : 0 ≤ k) (hkl : k < l) :
    k*a < l*b := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hab hk
  have hb : 0 < b := Std.lt_of_lt_of_le ha hab
  have h2 := OrderedRing.mul_lt_mul_of_pos_right hkl hb
  exact Std.lt_of_le_of_lt h1 h2

/-- In a negative-parameter block the sign is determined by the threshold. -/
theorem sign_threshold (c r g : F) (hg : 0 < g) :
    (g*(c+r)<0 ↔ c+r<0) ∧ (0<g*(c+r) ↔ 0<c+r) := by
  constructor
  · constructor
    · intro h
      apply Classical.byContradiction
      intro hn
      have hnn : 0 ≤ c+r := by grind
      have hp := OrderedRing.mul_nonneg (Std.le_of_lt hg) hnn
      grind
    · intro h
      have hh := OrderedRing.mul_lt_mul_of_pos_left h hg
      grind
  · constructor
    · intro h
      apply Classical.byContradiction
      intro hn
      have hnn : c+r ≤ 0 := by grind
      have hp := OrderedRing.mul_le_mul_of_nonneg_left hnn (Std.le_of_lt hg)
      grind
    · intro h
      have hp := OrderedRing.mul_pos hg h
      exact hp

end OrderedField

#print axioms weighted_euler_telescopes
#print axioms limiting_linear
#print axioms newton_cancel
#print axioms log_derivative
#print axioms reciprocal_relation_derivative_zero
#print axioms inverse_root_zero
#print axioms increasing_threshold
#print axioms sign_threshold

end Agent107Transform
