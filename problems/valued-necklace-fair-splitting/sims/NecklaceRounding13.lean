import Lean

namespace NecklaceRounding13

theorem near_step (p m x y : Rat)
    (hp : p ≤ x) (hm : m ≤ y) (hrow : x+y ≤ 1) : p ≤ 1/2 ∨ m ≤ 1/2 := by
  grind

theorem cycle_drift (d R a b : Rat) (hd0 : 0 ≤ d) (hd : d ≤ 1/2)
    (hR : 0 ≤ R) (hlo : -R ≤ a-b) (hhi : a-b ≤ R) :
    -(R/2) ≤ d*(a-b) ∧ d*(a-b) ≤ R/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hlo hd0
  have h2 := Rat.mul_le_mul_of_nonneg_left hhi hd0
  have h3 := Rat.mul_le_mul_of_nonneg_right hd hR
  grind

theorem accumulated (f : Nat → Rat) (R : Rat) (hR : 0 ≤ R)
    (hstep : ∀ i, -(R/2) ≤ f (i+1)-f i ∧ f (i+1)-f i ≤ R/2) :
    ∀ n : Nat, -((n : Rat)*R/2) ≤ f n-f 0 ∧ f n-f 0 ≤ (n : Rat)*R/2 := by
  intro n
  induction n with
  | zero => grind
  | succ n ih =>
    have h := hstep n
    grind

theorem pair_range (f g : Nat → Rat) (R : Rat) (hR : 0 ≤ R)
    (hfg : f 0 = g 0)
    (hf : ∀ i, -(R/2) ≤ f (i+1)-f i ∧ f (i+1)-f i ≤ R/2)
    (hg : ∀ i, -(R/2) ≤ g (i+1)-g i ∧ g (i+1)-g i ≤ R/2) (n : Nat) :
    -((n : Rat)*R) ≤ f n-g n ∧ f n-g n ≤ (n : Rat)*R := by
  have hf' := accumulated f R hR hf n
  have hg' := accumulated g R hR hg n
  grind

#print axioms near_step
#print axioms cycle_drift
#print axioms accumulated
#print axioms pair_range
end NecklaceRounding13
