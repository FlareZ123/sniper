import Std
set_option warningAsError true

namespace NeutralJuliaDensityDirector
open Lean.Grind

section FieldAlgebra
variable {F : Type} [Field F]

-- Formal first-order jets (constant, linear coefficient).
abbrev Jet (F : Type) := F × F
def mulJet (x y : Jet F) : Jet F := (x.1*y.1, x.1*y.2+x.2*y.1)
def prodJet (a : F) : List F → Jet F
  | [] => (1, 0)
  | e::es => mulJet (a,e) (prodJet a es)
def sumJet : List F → F
  | [] => 0
  | e::es => e+sumJet es

-- First variation of the product of child denominators.
theorem prodJet_linear (a : F) (es : List F) :
    (prodJet a es).1 = a^es.length ∧
    a*(prodJet a es).2 = a^es.length*sumJet es := by
  induction es with
  | nil => simp [prodJet, sumJet, Semiring.pow_zero] <;> grind
  | cons e es ih =>
    rcases ih with ⟨h0,h1⟩
    simp only [prodJet, mulJet, sumJet, List.length_cons, Semiring.pow_succ]
    constructor <;> grind

-- For a=1+p and c=-p/a, reciprocal linearization is c times
-- the sum of child perturbations (cleared denominators).
theorem root_ratio_linear (a p c D eps : F)
    (ha : a ≠ 0) (hc : a*c = -p) (hD : a*D = -p*eps) :
    D = c*eps := by grind

-- The fixed-point multiplier is d times each coordinate derivative.
theorem partial_multiplier (a p c mu d : F)
    (ha : a ≠ 0) (hc : a*c = -p) (hm : a*mu = -d*p) :
    d*c=mu := by grind

-- Every equal-depth leaf contributes the same factor c^h.
def propagate (c e : F) : Nat → F
  | 0 => e
  | h+1 => c * propagate c e h

theorem propagate_pow (c e : F) (h : Nat) :
    propagate c e h = c^h*e := by
  induction h with
  | zero => simp [propagate, Semiring.pow_zero] <;> grind
  | succ h ih => simp only [propagate, ih, Semiring.pow_succ]; grind

theorem sum_propagate (c : F) (h : Nat) (es : List F) :
    sumJet (es.map (fun e => propagate c e h)) = c^h*sumJet es := by
  induction es with
  | nil => simp [sumJet] <;> grind
  | cons e es ih =>
    simp only [List.map_cons, sumJet]
    rw [ih, propagate_pow]
    grind

-- The derivative of the inverse branch of the nth iterate has
-- product 1 with the forward derivative, so the scalar identity is exact.
theorem inverse_branch_derivative (mu inv : F) (h : Nat) (hm : mu*inv=1) :
    mu^h*inv^h=1 := by
  induction h with
  | zero => simp [Semiring.pow_zero] <;> grind
  | succ h ih => simp only [Semiring.pow_succ]; grind

-- Algebra used in the translated-ratio normality bridge. Uniqueness
-- of two limits after the same binary expression implies equality.
theorem ratio_uniqueness (u v w a : F) (hw : w ≠ 0)
    (hu : u*w = -a) (hv : v*w = -a) : u=v := by grind

theorem ratio_multiplicativity (a u v x : F) (ha : a ≠ 0)
    (_hu : u ≠ 0) (_hv : v ≠ 0) (hx : x ≠ 0)
    (h : 1+a/(u*v)=1+a/x) : x=u*v := by grind

end FieldAlgebra

-- Rounding all but the last coefficient of a simplex combination.
-- The analytic proof applies the same floor facts over the real numbers.
def roundDown (scale w : Rat) : Rat := ((scale*w).floor : Rat)
def roundErr (scale w : Rat) : Rat := scale*w-roundDown scale w

theorem round_bounds (scale w : Rat) (hs : 0 ≤ scale) (hw : 0 ≤ w) :
    0 ≤ roundDown scale w ∧ 0 ≤ roundErr scale w ∧ roundErr scale w < 1 := by
  have h : 0 ≤ scale*w := Rat.mul_nonneg hs hw
  have h1 := Rat.floor_monotone h
  have h0 : (0 : Rat).floor = 0 := by decide
  rw [h0] at h1
  have h2 := Rat.floor_le (scale*w)
  have h3 := Rat.lt_floor_add_one (scale*w)
  have h4 : 0 ≤ ((scale*w).floor : Rat) := by exact_mod_cast h1
  have h5 : scale*w < ((scale*w).floor : Rat)+1 := by simpa [Rat.intCast_add] using h3
  simp only [roundDown, roundErr]
  grind

theorem rounding_sum (scale : Rat) (ws : List Rat) :
    (ws.map (roundDown scale)).sum+(ws.map (roundErr scale)).sum = scale*ws.sum := by
  induction ws with
  | nil => simp <;> grind
  | cons w ws ih => simp only [List.map_cons, List.sum_cons, roundErr]; grind

theorem rounding_error_bound (scale : Rat) (ws : List Rat)
    (hs : 0 ≤ scale) (hw : ∀ w ∈ ws, 0 ≤ w) :
    0 ≤ (ws.map (roundDown scale)).sum ∧
    0 ≤ (ws.map (roundErr scale)).sum ∧
    (ws.map (roundErr scale)).sum ≤ (ws.length : Rat) := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have hhead := round_bounds scale w hs (hw w (by simp))
    have htail := ih (fun x hx => hw x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add]
    grind

-- The residual integer count is nonnegative, and its discrepancy is
-- exactly the sum of all earlier rounding discrepancies. Therefore the
-- total absolute coefficient discrepancy in count units is at most 2m.
theorem residual_rounding (scale : Rat) (ws : List Rat)
    (hs : 0 ≤ scale) (hw : ∀ w ∈ ws, 0 ≤ w) (hS : ws.sum ≤ 1) :
    let residual := scale-(ws.map (roundDown scale)).sum
    let error := (ws.map (roundErr scale)).sum
    0 ≤ residual ∧ residual-scale*(1-ws.sum)=error ∧
      0 ≤ error ∧ error+error ≤ 2*(ws.length : Rat) := by
  dsimp
  have h := rounding_sum scale ws
  have hb := rounding_error_bound scale ws hs hw
  have hscale : scale*ws.sum ≤ scale*1 := Rat.mul_le_mul_of_nonneg_left hS hs
  grind

-- Strict covering and contraction margins, with positive denominators
-- cleared (4*d for the derivative and Rouche inequalities, d for centers).
theorem contraction_margins (d r : Rat) (hd : 2 ≤ d) (hr : 0 < r) :
    5 < 3*d ∧ (6/5)*r+(3/4)*(8*r)<8*r ∧ r+r<4*r := by grind

theorem center_margin (r : Rat) (hr : 0 < r) :
    r/100+r/32<r/8 := by grind

#print axioms prodJet_linear
#print axioms root_ratio_linear
#print axioms partial_multiplier
#print axioms propagate_pow
#print axioms sum_propagate
#print axioms inverse_branch_derivative
#print axioms ratio_uniqueness
#print axioms ratio_multiplicativity
#print axioms round_bounds
#print axioms rounding_sum
#print axioms rounding_error_bound
#print axioms residual_rounding
#print axioms contraction_margins
#print axioms center_margin
end NeutralJuliaDensityDirector
