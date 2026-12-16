import Std

-- Arithmetic kernels for the proof, not a formalization of KK or Reed--Muller theory.

theorem crossing_gap (a : Nat → Nat) (r i j : Nat)
    (step : ∀ n, a (n+1) ≤ a n + 1)
    (hij : i ≤ j) (hi : a i < r) (hj : r < a j) :
    ∃ k, i ≤ k ∧ k ≤ j ∧ a k = r := by
  have aux : ∀ l, a (i+l) > r → ∃ k, i ≤ k ∧ k ≤ i+l ∧ a k = r := by
    intro l
    induction l with
    | zero => intro h; simp at h; omega
    | succ l ih =>
      intro h
      by_cases hlt : a (i+l) < r
      · have hs := step (i+l)
        have he : a (i + (l+1)) = a ((i+l)+1) := by rw [Nat.add_assoc]
        rw [he] at h
        omega
      · by_cases he : a (i+l) = r
        · exact ⟨i+l, by omega, by omega, he⟩
        · have hh : r < a (i+l) := by omega
          obtain ⟨k,hk1,hk2,hk3⟩ := ih hh
          exact ⟨k,hk1,by omega,hk3⟩
  obtain ⟨k,hk1,hk2,hk3⟩ := aux (j-i) (by rwa [Nat.add_sub_of_le hij])
  exact ⟨k,hk1,by omega,hk3⟩

theorem pow_two_ge_succ (n : Nat) : n+1 ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

theorem power_gap (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) : 2^a+b < 2^(a+b) := by
  have hx : 2 ≤ 2^a := by have := pow_two_ge_succ a; omega
  obtain ⟨c,hc⟩ : ∃ c, b = c+1 := ⟨b-1, by omega⟩
  rw [hc]
  clear hb hc b
  induction c with
  | zero => simp [Nat.pow_succ]; omega
  | succ c ih =>
    have he : a + (c+1+1) = (a+(c+1))+1 := by omega
    rw [show a + (c.succ+1) = (a+(c+1))+1 by omega, Nat.pow_succ]
    omega

theorem small_window (w q t d b : Int)
    (dim : 2*q+2*b-2*t ≤ w) (support : w ≤ q+1+d)
    (cut : d+t+3 < 3*b) : w < 4*b := by omega

theorem threshold_flat (w q t d b : Int)
    (dim : 2*q+2*b-2*t ≤ w) (support : w ≤ q+1+d)
    (cut : d=2*b-t-1) (span : t ≤ q) : q=t ∧ w=2*b := by omega

theorem second_threshold (w q t d b : Int)
    (weight : 3*b ≤ w) (span : q ≤ t+2) (support : w ≤ q+1+d) :
    3*b-t-3 ≤ d := by omega

theorem second_threshold_eq (w q t d b : Int)
    (weight : 3*b ≤ w) (span : q ≤ t+2) (support : w ≤ q+1+d)
    (eq : d=3*b-t-3) : w=3*b ∧ q=t+2 ∧ w=q+1+d := by omega

#print axioms crossing_gap
#print axioms pow_two_ge_succ
#print axioms power_gap
#print axioms small_window
#print axioms threshold_flat
#print axioms second_threshold
#print axioms second_threshold_eq
