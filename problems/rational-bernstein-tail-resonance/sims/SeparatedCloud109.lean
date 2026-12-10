import Std
namespace SeparatedCloud109

-- Critical exponents of the exterior and fractional-source estimates.
theorem highMultipole (k h d l : Nat) (hd : k+h=d) (hl : h ≤ l) :
    d+h ≤ k+l+h := by omega

theorem oddBorder (k h d j a : Nat) (hd : k+h=d)
    (hh : h%2=1) (hj : j+2*a=h) : j%2=1 ∧ k+j+2*a=d := by omega

theorem sourceScale (beta h d : Rat) :
    (beta+h)-(d+h)=beta-d ∧ (beta+h)+(d-beta)=d+h := by grind

-- x=d/q, beta=d/p. The interval for the fractional moment exponent
-- is genuinely nonempty, including when the individual groups are not Lp.
theorem momentInterval (d beta k h s x : Rat)
    (hk : k+h=d) (hh : 0<h) (hx : beta<x)
    (hx' : x<beta+s) (hx'' : x<d) (hdg : x<d+beta-k) :
    ∃ z : Rat, 0<z ∧ beta-k+d-x<z ∧ z<h ∧
      beta<k+z ∧ d-s<k+z ∧ 0<d+beta-k-x := by
  by_cases ha : beta-k+d-x ≤ 0
  · refine ⟨h/2, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind
  · refine ⟨(beta-k+d-x+h)/2, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem tailSummationMargin (beta k d s : Rat) (hk : d≤k) (hs : 0<s) :
    beta-k+d-(beta+s)<0 := by grind

-- Finite profile budget: this is the allocation in critical Holder,
-- not a formalization of any analytic norm comparison.
theorem powSuperadd (a b k : Nat) : a^(k+1)+b^(k+1) ≤ (a+b)^(k+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ a (k+1), Nat.pow_succ b (k+1), Nat.pow_succ (a+b) (k+1)]
    have h1 := Nat.mul_le_mul_right (a+b) ih
    have h2 := Nat.mul_le_mul_left (a^(k+1)) (show a≤a+b by omega)
    have h3 := Nat.mul_le_mul_left (b^(k+1)) (show b≤a+b by omega)
    rw [Nat.add_mul] at h1
    omega

theorem profileBudget (xs : List Nat) (k : Nat) :
    (xs.map (fun m => m^(k+1))).sum ≤ xs.sum^(k+1) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := powSuperadd a xs.sum k
    omega

#print axioms highMultipole
#print axioms oddBorder
#print axioms sourceScale
#print axioms momentInterval
#print axioms tailSummationMargin
#print axioms powSuperadd
#print axioms profileBudget
end SeparatedCloud109
