import Std

namespace AxisOmega71

-- Only arithmetic lemmas; the monoid membership normalization is in the manuscript.

theorem sum_ge_mul (xs : List Nat) (v : Nat)
    (h : ∀ q ∈ xs, v + 1 ≤ q) : xs.length * (v + 1) ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons q qs ih =>
    have hq : v + 1 ≤ q := h q (by simp)
    have ht : ∀ p ∈ qs, v + 1 ≤ p := fun p hp => h p (by simp [hp])
    have hh := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.add_mul]
    omega

theorem some_noncritical (xs : List Nat) (n v : Nat)
    (hl : n < xs.length) (hs : xs.sum = n + v) : ∃ q ∈ xs, q ≤ v := by
  classical
  by_cases hn : ∃ q ∈ xs, q ≤ v
  · exact hn
  exfalso
  have h : ∀ q ∈ xs, v + 1 ≤ q := by
    intro q hq
    by_cases hq' : v + 1 ≤ q
    · exact hq'
    · exact False.elim (hn ⟨q,hq,by omega⟩)
  have hh := sum_ge_mul xs v h
  have hmul := Nat.mul_le_mul_right (v+1) (show n+1 ≤ xs.length by omega)
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one] at hmul
  omega

theorem two_noncritical_excess (δ d₁ d₂ B : Nat)
    (hd : d₁+d₂ ≤ δ) (h₁ : δ ≤ B+d₁) (h₂ : δ ≤ B+d₂) : δ ≤ 2*B := by omega

theorem one_noncritical_excess (B c a E p : Nat)
    (hE : E ≤ B) (ha : 1 ≤ a) (hc : a ≤ c)
    (hp : a ≤ p) (hpb : p ≤ max c (B+1)) : E+(p-a) ≤ max (2*B) (B+c-a) := by
  by_cases h : c ≤ B+1
  · rw [Nat.max_eq_right h] at hpb
    have hb : E+(p-a) ≤ 2*B := by omega
    exact Nat.le_trans hb (Nat.le_max_left ..)
  · have h' : B+1 ≤ c := by omega
    rw [Nat.max_eq_left h'] at hpb
    have hb : E+(p-a) ≤ B+c-a := by omega
    exact Nat.le_trans hb (Nat.le_max_right ..)

theorem reduce_critical_count (r v w n : Nat)
    (hr : 1 ≤ r) (hw : w ≤ v) (h : r*(v+1) ≤ n+v) : r*(w+1) ≤ n+w := by
  have hm := Nat.mul_le_mul_right (v-w) hr
  rw [Nat.one_mul] at hm
  have he : v+1 = (w+1)+(v-w) := by omega
  rw [he, Nat.mul_add] at h
  omega

theorem count_zero_default (L Q D : Nat) (h : Q+D < L) (numPos numExc : Nat)
    (hp : numPos ≤ Q) (he : numExc ≤ D) : numPos+numExc < L := by omega

-- Exact maximum-capacity choice of the number of high default terms.
theorem upper_monotone (N t t' low high B : Nat)
    (ht : t ≤ t') (ht' : t' ≤ N) (hh : low ≤ high) :
    B+(N-t)*low+t*high ≤ B+(N-t')*low+t'*high := by
  have hn : N-t = (N-t')+(t'-t) := by omega
  have ht'' : t' = t+(t'-t) := by omega
  conv => lhs; rw [hn, Nat.add_mul]
  have hh2 : t' * high = t*high+(t'-t)*high := by rw [← Nat.add_mul, ← ht'']
  rw [hh2]
  have hm := Nat.mul_le_mul_left (t'-t) hh
  omega

#print axioms some_noncritical
#print axioms two_noncritical_excess
#print axioms one_noncritical_excess
#print axioms reduce_critical_count
#print axioms count_zero_default
#print axioms upper_monotone

end AxisOmega71
