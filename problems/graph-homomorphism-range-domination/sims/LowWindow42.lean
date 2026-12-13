import Std
namespace LowWindow42

theorem covariance_margin (b d : Rat) (hb : 0 ≤ b) (hd : 1/3 ≤ d) : b/16 ≤ b*d/4 := by
  have h := Rat.mul_nonneg hb (by grind : 0 ≤ d-1/3)
  grind

theorem ratio_margin (g e f : Rat) (hg : 0 ≤ g) (hg1 : g ≤ 1) (_he : 0 ≤ e) (_hf : 0 ≤ f) (he1 : e ≤ g/8) (hf1 : f ≤ g/8) :
  (1+g/2)*(1+f) ≤ (1-e)*(1+g) := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ g/8-e) (by grind : 0 ≤ 1+g)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ g/8-f) (by grind : 0 ≤ 1+g/2)
  have h3 := Rat.mul_nonneg hg (by grind : 0 ≤ 1-g)
  grind

theorem subtract_preceding (g e : Rat) (hg : 0 < g) (hg1 : g ≤ 1) (_he : 0 ≤ e) (he1 : e ≤ g/8) :
  1 < (1-e)*(1+g/2) := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ g/8-e) (by grind : 0 ≤ 1+g/2)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ g) (by grind : 0 ≤ 1-g)
  grind

theorem trig_prefactor (m : Nat) (hm : 4 ≤ m) : (m+1)^3 ≤ 2*m^3 := by
  have h : m = 4+(m-4) := by omega
  have he : 2*m^3 = (m+1)^3 + (m-4)^3 + 9*(m-4)^2 + 21*(m-4) + 3 := by
    grind
  grind

theorem spectral_ratio_clear (m : Nat) (hm : 4 ≤ m) : (m+1)^2 ≤ 2*m^2 := by
  have h : m = 4+(m-4) := by omega
  have he : 2*m^2 = (m+1)^2 + (m-4)^2 + 6*(m-4) + 7 := by grind
  grind

theorem constants : (2*193+1:Nat)*5 < 4096/2 ∧ 4*(2*193+1) < 4096 ∧ 288*8 = (2304:Nat) := by decide

#print axioms covariance_margin
#print axioms ratio_margin
#print axioms subtract_preceding
#print axioms trig_prefactor
#print axioms spectral_ratio_clear
#print axioms constants
end LowWindow42
