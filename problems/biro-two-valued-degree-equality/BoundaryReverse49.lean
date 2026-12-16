import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace BoundaryReverse49

/-- The nonzero support of a triangular convolution recurrence with a
    unique resonant index lies among multiples of that index. -/
theorem support_multiples (d N : Nat) (_hd : 0 < d) (s : Nat → Prop)
    (step : ∀ i, 0 < i → i ≤ N → s i → i = d ∨
      ∃ j k, 0 < j ∧ 0 < k ∧ j+k=i ∧ s j ∧ s k) :
    ∀ i, 0 < i → i ≤ N → s i → d ∣ i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi hN hs
    rcases step i hi hN hs with he | ⟨j,k,hj,hk,hjk,hsj,hsk⟩
    · rw [he]
      exact Nat.dvd_refl d
    · have h1 := ih j (by omega) hj (by omega) hsj
      have h2 := ih k (by omega) hk (by omega) hsk
      rw [← hjk]
      exact Nat.dvd_add h1 h2

/-- If the triangular recurrence has no resonance, every positive
    index in range vanishes. -/
theorem support_empty (N : Nat) (s : Nat → Prop)
    (step : ∀ i, 0 < i → i ≤ N → s i →
      ∃ j k, 0 < j ∧ 0 < k ∧ j+k=i ∧ s j ∧ s k) :
    ∀ i, 0 < i → i ≤ N → ¬ s i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi hN hs
    obtain ⟨j,k,hj,hk,hjk,hsj,hsk⟩ := step i hi hN hs
    exact ih j (by omega) hj (by omega) hsj

theorem adjacent_multiples (d i : Nat) (_hd : 0 < d)
    (h0 : d ∣ i) (h1 : d ∣ i+1) : d = 1 := by
  have h := Nat.dvd_sub h1 h0
  have h' : (i+1)-i=1 := by omega
  rw [h'] at h
  exact Nat.dvd_one.mp h

/-- Vieta for two resonances would force the integer below into an
    impossible gap between adjacent multiples of 18. -/
theorem no_two_resonances (r a m j k : Int) (hr : 8 ≤ r)
    (hm : 1 ≤ m ∧ m ≤ 31) (hj : 1 ≤ j ∧ j < r)
    (hk : 1 ≤ k ∧ k < r)
    (eq : (18*a-569)*r = j+k-m) : False := by
  by_cases ha : a ≤ 31
  · have h : 18*a-569 ≤ -11 := by omega
    have H := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ r by omega)
    omega
  · have h : 7 ≤ 18*a-569 := by omega
    have H := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ r by omega)
    omega

/-- The quadratic resonance evaluated at the index r-1. -/
theorem resonance_eval (r : Int) :
    (r-1)*(r-1)+569*r*(r-1)+480*r*r = 1050*r*r-571*r+1 := by grind

/-- Factoring the resonance integer at p=18*g*r+1, and writing the
    cofactor as q*r+1, leaves this scalar equation. -/
theorem factor_cancel (r g q : Int) (hr : 0 < r)
    (h : 1050*r*r-571*r+1 = (18*g*r+1)*(q*r+1)) :
    (1050-18*g*q)*r = 571+18*g+q := by
  have h' : ((1050-18*g*q)*r-(571+18*g+q))*r=0 := by grind
  rcases Int.mul_eq_zero.mp h' with hz | hz
  · omega
  · omega

theorem cofactor_nonzero (r g : Int) : 1050*r ≠ 571+18*g := by omega

/-- Exhaustive arithmetic of the positive cofactor range. -/
def arithmeticOK (g q : Nat) : Bool :=
  if g*q ≤ 58 then
    let den := 1050-18*g*q
    let num := 571+18*g+q
    if den != 0 && num % den == 0 then
      g == 2 && q == 29 && num/den == 106
    else true
  else true

theorem finite_factor_table : (List.range 58).all (fun g =>
    (List.range 58).all (fun q => arithmeticOK (g+1) (q+1))) = true := by decide

theorem finite_factor_apply (g q r : Nat) (hg : 0 < g) (hq : 0 < q)
    (hgq : g*q ≤ 58) (he : (1050-18*g*q)*r=571+18*g+q) :
    g=2 ∧ q=29 ∧ r=106 := by
  have hg58 : g ≤ 58 := Nat.le_trans (Nat.le_mul_of_pos_right g hq) hgq
  have hq58 : q ≤ 58 := Nat.le_trans (Nat.le_mul_of_pos_left q hg) hgq
  have h1 := (List.all_eq_true.mp finite_factor_table) (g-1) (List.mem_range.mpr (by omega))
  have h2 := (List.all_eq_true.mp h1) (q-1) (List.mem_range.mpr (by omega))
  have h3 : arithmeticOK g q = true := by
    have g1 : g-1+1=g := by omega
    have q1 : q-1+1=q := by omega
    simpa only [g1,q1] using h2
  have hprod : 18*g*q ≤ 1044 := by rw [Nat.mul_assoc]; omega
  have hd : 0 < 1050-18*g*q := by omega
  have hh : (571+18*g+q) % (1050-18*g*q) = 0 := by
    rw [← he]
    exact Nat.mod_eq_zero_of_dvd ⟨r,rfl⟩
  have hv : (571+18*g+q)/(1050-18*g*q)=r := by
    rw [← he, Nat.mul_div_cancel_left _ hd]
  simp [arithmeticOK, hgq, show 1050-18*g*q ≠ 0 by omega, hh, hv] at h3
  exact ⟨h3.1.1,h3.1.2,h3.2⟩

theorem sole_composite : 18*2*106+1 = 11*347 := by decide

/-- Low-degree full-group recurrence identities, checked over exact rationals.
    Denominators in these calculations are units at p>=145. -/
theorem h_value : (-2:Int) = -2 := by decide
-- Cleared denominators, in order 9, 81, 81, and 810.
theorem cubic_multiplier : (3:Int)*9+11*(-2) = 5 ∧
    11*(-2)*9+45*(-2)^2 = -18 := by decide
theorem quartic_multiplier : (2:Int)*81+11*(-2)*9+15*(-2)^2 = 24 := by decide
theorem quintic_multiplier : (((5:Int)*9+11*(-2))*2)*18+
    11*(-2)*90+75*(-2)^2*5 = 58*6 := by decide
theorem quadratic_product (h t : Int) : t*t+11*h*t+30*h*h=(t+5*h)*(t+6*h) := by grind

end BoundaryReverse49
#print axioms BoundaryReverse49.support_multiples
#print axioms BoundaryReverse49.support_empty
#print axioms BoundaryReverse49.adjacent_multiples
#print axioms BoundaryReverse49.no_two_resonances
#print axioms BoundaryReverse49.resonance_eval
#print axioms BoundaryReverse49.factor_cancel
#print axioms BoundaryReverse49.cofactor_nonzero
#print axioms BoundaryReverse49.finite_factor_table
#print axioms BoundaryReverse49.finite_factor_apply
#print axioms BoundaryReverse49.sole_composite
#print axioms BoundaryReverse49.h_value
#print axioms BoundaryReverse49.cubic_multiplier
#print axioms BoundaryReverse49.quartic_multiplier
#print axioms BoundaryReverse49.quintic_multiplier
#print axioms BoundaryReverse49.quadratic_product
