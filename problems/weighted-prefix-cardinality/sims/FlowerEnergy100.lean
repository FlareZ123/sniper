import Std

set_option warningAsError true
set_option maxHeartbeats 0
namespace FlowerEnergy100

-- All analytic limits and word/automaton bridges are in the manuscript.
-- These are exact scalar and finite-telescoping identities.

theorem square_step (p q v a b d : Rat) (hpq : p+q=1)
    (hdrift : p*a+q*b=v-d) :
    p*(a-v)*(a-v)+q*(b-v)*(b-v) = p*a*a+q*b*b-v*v+2*v*d := by
  grind

theorem corrected_step_scaled (p q a b d : Rat) (hpq : p+q=1)
    (hdrift : p*a+q*b= -d) :
    q*(p*a*a+q*b*b) = p*(a+d)*(a+d)+q*d*d := by
  grind

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a:=0) (b:=x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hh : 0 ≤ -x := by grind
    have H := Rat.mul_nonneg hh hh
    grind

theorem weighted_square (x t r c : Rat) (htr : t*r=1) (hr : 0≤r) :
    0 ≤ r*x*x-2*c*x+c*c*t := by
  have h := Rat.mul_nonneg hr (square_nonneg (x-c*t))
  grind

-- A finite Cauchy proof by summing completed squares.
def totalX (L : List (Rat × Rat × Rat)) : Rat := (L.map fun z => z.1).sum
def totalT (L : List (Rat × Rat × Rat)) : Rat := (L.map fun z => z.2.1).sum
def totalE (L : List (Rat × Rat × Rat)) : Rat := (L.map fun z => z.2.2*z.1*z.1).sum

theorem complete_squares (L : List (Rat × Rat × Rat)) (c : Rat)
    (h : ∀ z ∈ L, z.2.1*z.2.2=1 ∧ 0≤z.2.2) :
    0 ≤ totalE L-2*c*totalX L+c*c*totalT L := by
  induction L with
  | nil => simp [totalE,totalX,totalT]; grind
  | cons z zs ih =>
    obtain ⟨x,t,r⟩ := z
    have hz := h (x,t,r) (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    have hw := weighted_square x t r c hz.1 hz.2
    simp only [totalE,totalX,totalT,List.map_cons,List.sum_cons] at ht ⊢
    grind

theorem weighted_cauchy (L : List (Rat × Rat × Rat))
    (h : ∀ z ∈ L, z.2.1*z.2.2=1 ∧ 0≤z.2.2)
    (hT : 0 < totalT L) :
    totalX L * totalX L ≤ totalE L * totalT L := by
  let T := totalT L
  let X := totalX L
  let E := totalE L
  have hTi : T*T⁻¹=1 := Rat.mul_inv_cancel _ (Rat.ne_of_gt hT)
  have hs : 0 ≤ E-2*(X*T⁻¹)*X+(X*T⁻¹)*(X*T⁻¹)*T := complete_squares L (X*T⁻¹) h
  have hpos : 0 ≤ T := Rat.le_of_lt hT
  have ht := Rat.mul_nonneg hs hpos
  have heq : (E-2*(X*T⁻¹)*X+(X*T⁻¹)*(X*T⁻¹)*T)*T=E*T-X*X := by grind
  rw [heq] at ht
  change X*X≤E*T
  grind

-- Finite telescoping of a sequence of expected square potentials.
def sumPairDiff (L : List Rat) : Rat :=
  match L with
  | [] => 0
  | [_] => 0
  | a::b::t => b-a+sumPairDiff (b::t)

theorem telescoping (a : Rat) (L : List Rat) :
    sumPairDiff (a::L) = (L.getLastD a)-a := by
  induction L generalizing a with
  | nil => simp [sumPairDiff,List.getLastD]; grind
  | cons b t ih =>
    simp [sumPairDiff,List.getLastD] at ih ⊢
    cases t with
    | nil => simp [sumPairDiff]; grind
    | cons c t =>
      have h := ih b
      simp [sumPairDiff] at h
      grind

-- Two-sided overlap orientation: the split weights may be summed with no
-- double charge when forward and reverse overlap flags cannot both hold.
theorem overlap_sum (x y w : Rat) (hx : 0≤x ∧ x≤1) (hy : 0≤y ∧ y≤1)
    (hw : 0≤w) (hxy : x=0 ∨ y=0) :
    w*x+w*y≤w := by
  rcases hxy with h | h
  · have h' := Rat.mul_le_mul_of_nonneg_left hy.2 hw
    grind
  · have h' := Rat.mul_le_mul_of_nonneg_left hx.2 hw
    grind

-- Algebra for a root's chain: if C is the total probability multiplier of
-- the roots and C*q<=1, its terminal-ray charge bounds q times chain mass.
theorem chain_mass_bound (q w pL C F : Rat)
    (hw : 0≤w) (hp : 0≤pL) (hc : C*q≤1) :
    q*(w*C)*pL*(F*F) ≤ w*pL*(F*F) := by
  have hs := square_nonneg F
  have H := Rat.mul_le_mul_of_nonneg_right hc (Rat.mul_nonneg (Rat.mul_nonneg hw hp) hs)
  grind

#print axioms square_step
#print axioms corrected_step_scaled
#print axioms complete_squares
#print axioms weighted_cauchy
#print axioms telescoping
#print axioms overlap_sum
#print axioms chain_mass_bound

end FlowerEnergy100
