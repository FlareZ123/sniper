import Lean
open Lean.Grind
namespace BernsteinML118

theorem floorCarry (x y d : Nat) (hd : 0<d) :
    x/d+y/d ≤ (x+y)/d ∧ (x+y)/d ≤ x/d+y/d+1 := by
  have hx := Nat.div_add_mod x d
  have hy := Nat.div_add_mod y d
  have hs : x+y = d*(x/d+y/d)+(x%d+y%d) := by
    rw [Nat.mul_add]
    omega
  have he : (x+y)/d = x/d+y/d+(x%d+y%d)/d := calc
    _ = (d*(x/d+y/d)+(x%d+y%d))/d := congrArg (fun z : Nat => z/d) hs
    _ = _ := Nat.mul_add_div hd _ _
  have hx' := Nat.mod_lt x hd
  have hy' := Nat.mod_lt y hd
  have hm : (x%d+y%d)/d < 2 := (Nat.div_lt_iff_lt_mul hd).2 (by omega)
  constructor
  · calc
      x/d+y/d ≤ x/d+y/d+(x%d+y%d)/d := Nat.le_add_right _ _
      _ = (x+y)/d := he.symm
  · calc
      (x+y)/d = x/d+y/d+(x%d+y%d)/d := he
      _ ≤ x/d+y/d+1 := Nat.add_le_add_left (Nat.le_of_lt_succ hm) _

theorem outsideFactor (l r p : Rat) (h : l<r)
    (h' : p<l ∨ r<p) : 0 < (l-p)/(r-p) := by
  rcases h' with h' | h'
  · have hl : 0 < l-p := by grind
    have hr : 0 < r-p := by grind
    rw [Rat.div_def]
    exact Rat.mul_pos hl (Rat.inv_pos.mpr hr)
  · have hl : 0 < p-l := by grind
    have hr : 0 < p-r := by grind
    have he : (l-p)/(r-p) = (p-l)/(p-r) := by grind
    rw [he,Rat.div_def]
    exact Rat.mul_pos hl (Rat.inv_pos.mpr hr)

theorem productPositive (xs : List Rat) (h : ∀ x ∈ xs, 0<x) :
    0 < xs.prod := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    rw [List.prod_cons]
    exact Rat.mul_pos (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem negativeResidue (l r : Rat) (h : l<r) (xs : List Rat)
    (hp : ∀ x ∈ xs, 0<x) : (l-r)*xs.prod < 0 := by
  have h1 : 0 < r-l := by grind
  have h2 := Rat.mul_pos h1 (productPositive xs hp)
  grind

section field
variable {K : Type} [Field K]
def H (c t : K) := t*(t+c)/(t*t+2*c*t+1)
theorem pairIdentity (c t : K) (ht : t≠0)
    (hd : t*t+2*c*t+1≠0) (hd' : t⁻¹*t⁻¹+2*c*t⁻¹+1≠0) :
    H c t + H c t⁻¹ = 1 := by
  unfold H
  grind
theorem monotoneDifference (c d t : K) :
    t*(t+d)*(t*t+2*c*t+1)-t*(t+c)*(t*t+2*d*t+1)=
      t*(d-c)*(1-t*t) := by grind
end field

theorem expTaylor18 :
    (1:Rat) + 9/5 + (9/5)^2/2 + (9/5)^3/6 +
    (9/5)^4/24 + (9/5)^5/120 + (9/5)^6/720 > 6 := by grind
theorem derivativeBound : (7/5:Rat)*(7/5)/6 < 1/3 := by grind
theorem piSqrtBound : (113/200:Rat)^2*(157/50)>1 := by grind
theorem cutGlobal : (113/200:Rat)+(22/7)/36 < 2/3 := by grind
theorem expTaylor225 :
    (1:Rat)+9/4+(9/4)^2/2+(9/4)^3/6+(9/4)^4/24+(9/4)^5/120 > 9 := by grind
theorem cutNode : (2/81:Rat)+(22/7)/36 < 1/8 := by grind
theorem signBudget (M : Rat) (h : 1≤M) :
    (M+2/3)/2 < M-1/8 := by grind

theorem middleMajorant (s : Rat) (hs : 2≤s) (hs' : s≤4) :
    s*s*(s+2) < 18*(s-1)*(s-1) := by
  let u := s-2
  have hu : 0≤u := by dsimp [u]; grind
  have hu' : 0≤2-u := by dsimp [u]; grind
  have hsq := Rat.mul_nonneg hu hu
  have hcube := Rat.mul_nonneg hsq hu'
  have hlin := Rat.mul_nonneg (show (0:Rat)≤16 by decide) hu
  have hsq8 := Rat.mul_nonneg (show (0:Rat)≤8 by decide) hsq
  have he : 18*(s-1)*(s-1)-s*s*(s+2) =
     2+16*u+8*u*u+u*u*(2-u) := by dsimp [u]; grind
  grind

#print axioms floorCarry
#print axioms outsideFactor
#print axioms productPositive
#print axioms negativeResidue
#print axioms pairIdentity
#print axioms monotoneDifference
#print axioms expTaylor18
#print axioms derivativeBound
#print axioms piSqrtBound
#print axioms cutGlobal
#print axioms expTaylor225
#print axioms cutNode
#print axioms signBudget
#print axioms middleMajorant
end BernsteinML118
