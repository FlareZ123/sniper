import Std

/-! Semantic involution conjugation and exact algebraic wedge for prescribed
exponential tail rates. The analytic pgf positivity and coefficient estimates
are established in the accompanying manuscript, not assumed as Lean claims. -/
namespace MinimaxRatePair38

def involutive {X : Type u} (R : X → X) : Prop := ∀ x, R (R x) = x

def directPgf {X : Type u} (D H Hi K : X → X) (x : X) : X :=
  H (K (D (Hi (D x))))

theorem direct_conjugate_involution {X : Type u} (D H Hi K : X → X)
    (hD : involutive D) (hL : ∀ x, Hi (H x) = x)
    (hR : ∀ x, H (Hi x) = x)
    (hK : involutive (fun x => D (K x))) :
    involutive (fun x => D (directPgf D H Hi K x)) := by
  unfold involutive at hD hK ⊢
  have hKD (y : X) : K (D (K y)) = D y := by
    have e := congrArg D (hK y)
    simpa only [hD] using e
  intro x
  simp only [directPgf, hD, hL, hKD, hR]

/-- The denominator of K at x, after setting the desired pole t. -/
def geomAtPole (t x : Rat) : Rat := ((t-1)*x)/(t-x)

theorem wedge_iff (r t : Rat) (hr : 1 < r) (ht : r < t) :
    t+1 < geomAtPole t r ↔ t < 2*r-1 := by
  unfold geomAtPole
  rw [Rat.lt_div_iff (by grind : 0 < t-r)]
  by_cases h : t < 2*r-1
  · have hp := Rat.mul_pos (by grind : 0<t) (by grind : 0<2*r-1-t)
    constructor <;> intro h0 <;> grind
  · have hp := Rat.mul_le_mul_of_nonneg_left (by grind : 2*r-1-t ≤ 0) (by grind : 0 ≤ t)
    constructor <;> intro h0 <;> grind

/-- Algebraic relation for choosing q from the exact pole of J. -/
theorem direct_pole_eval (x y : Rat) (h : 1 < x) (hxy : x < y) :
    (1-1/y)*x/(1-(1/y)*x) = (y-1)*x/(y-x) := by
  have hy : y ≠ 0 := by grind
  have hd : y-x ≠ 0 := by grind
  have e1 : (1-1/y)*y = y-1 := by grind
  have e2 : (1-(1/y)*x)*y = y-x := by grind
  have e3 : 1-(1/y)*x ≠ 0 := by
    intro h0
    rw [h0, Rat.zero_mul] at e2
    exact hd e2.symm
  grind

#print axioms direct_conjugate_involution
#print axioms wedge_iff
#print axioms direct_pole_eval
end MinimaxRatePair38
