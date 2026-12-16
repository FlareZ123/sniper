import Std

-- Squaring 1-F, when F has constant coefficient 1, forces two marked stubs.
theorem two_marked_factor (z q F : Int) (h : F=1+z*q) :
  (1-F)^2=z^2*q^2 := by grind

-- For positive counts, equality at two consecutive positive exponents is impossible
-- whenever the corresponding ratios differ. This is the cross-multiplied step.
theorem cancel_bad_step (a b x y : Nat) (ha : 0<a)
    (hx : 0<x) (h1 : a*x=b*y) (h2 : a*x*x=b*y*y) : x=y := by
  have h3 : (a*x)*x=(a*x)*y := by rw [← h1] at h2; exact h2
  exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos ha hx) h3

theorem marker_count (m d k : Nat) (hd : d=2*m+10) (hk : k≤2*d+4) : k≤4*m+24 := by omega

theorem augmented_order (n m k : Nat) (hm : 2*m≤3*n) (hk : k≤4*m+24) : n+2*k≤13*n+48 := by omega

theorem exponent_budget (L : List (Nat × Nat)) (h : ∀ x ∈ L, x.1≤x.2+1) :
    (L.map Prod.fst).sum ≤ (L.map Prod.snd).sum+L.length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ L, x.1≤x.2+1 := by
      intro x hx
      exact h x (List.mem_cons_of_mem _ hx)
    have hh := ih ht
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem sqrt_h (h : Nat) (hh : 4≤h) : h≤(h-2)^2 := by
  have he : h-2≥2 := by omega
  have hm : 2*(h-2)≤(h-2)*(h-2) := Nat.mul_le_mul_right (h-2) he
  simp [Nat.pow_succ]
  omega

theorem marking_error : (4:Nat)*24<2^8 := by decide

theorem ring_error (r : Nat) : 24*r<2^(4*r+4) := by
  induction r with
  | zero => decide
  | succ r ih =>
    have he : 4*(r+1)+4=(4*r+4)+4 := by omega
    rw [he,Nat.pow_add]
    have hp : 16≤2^(4*r+4) := by
      calc
        16 = 2^4 := by decide
        _ ≤ 2^(4*r+4) := Nat.pow_le_pow_right (by decide) (by omega)
    have hpow : 2^4=16 := by decide
    rw [hpow]
    omega

#print axioms two_marked_factor
#print axioms cancel_bad_step
#print axioms marker_count
#print axioms augmented_order
#print axioms exponent_budget
#print axioms sqrt_h
#print axioms marking_error
#print axioms ring_error
