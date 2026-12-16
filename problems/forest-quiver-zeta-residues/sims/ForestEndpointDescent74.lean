import Std

namespace ForestEndpointDescent74

-- Positive representative of the residue of a positive generator count.
theorem positive_representative_min (m l k : Nat)
    (hm : 0 < m) (hl : 0 < l) (hk : 0 < k) (hkm : k <= m)
    (hmod : l % m = k % m) : k <= l := by
  by_cases h : k < m
  · rw [Nat.mod_eq_of_lt h] at hmod
    exact hmod ▸ Nat.mod_le l m
  · have he : k = m := by omega
    subst k
    rw [Nat.mod_self] at hmod
    exact Nat.le_of_dvd hl (Nat.dvd_of_mod_eq_zero hmod)

-- If the sum of the maximal positive labels has not wrapped twice,
-- its residue contains only the top pair, and possibly the constant.
theorem no_wrap_top_pair (m U V i j : Nat)
    (hm : 0 < m) (hu : 0 < U) (hv : 0 < V)
    (hi : i <= U) (hj : j <= V) (hs : U + V <= m)
    (hmod : (i+j) % m = (U+V) % m) :
    (i = U ∧ j = V) ∨ (i = 0 ∧ j = 0 ∧ U+V = m) := by
  by_cases h : U+V < m
  · have h' : i+j < m := by omega
    rw [Nat.mod_eq_of_lt h', Nat.mod_eq_of_lt h] at hmod
    left; omega
  · have he : U+V = m := by omega
    rw [he, Nat.mod_self] at hmod
    by_cases h' : i+j < m
    · rw [Nat.mod_eq_of_lt h'] at hmod
      right; omega
    · left; omega

-- Exact mass margins for the extended competitor window.
theorem correction_margins (a b u v B1 B S M c g : Nat)
    (hu : u < b) (hb : b+v < B1) (hBB : B1 <= B)
    (hs : S = a+b) (hm : M = S+B+c) (hc : 0 < c)
    (ha : 0 < a) (hg : g <= u) (hv : g <= v)
    (hBS : B+B1 <= S+g) :
    u+v < B1 ∧ B < S ∧ B < M-(a+u) ∧
    B < M-(b+v) ∧ B < M-S+a ∧ B < M-B+b := by omega

theorem mass_and_field_bounds (M S B B1 Q H g d f c : Nat)
    (hM : M = S+B+c) (hc : 0 < c)
    (hQB : Q*B1 <= S+g) (hBH : H < B1) (hB : B1 <= B)
    (hd : 0 < d) (hg : 0 < g) (hH : d+g <= H)
    (hfd : M = f*d) : (Q+1)*H < M+g ∧ Q+1 < f := by
  have hQ : Q*H <= Q*B1 := Nat.mul_le_mul_left Q (by omega)
  have hmass : (Q+1)*H < M+g := by
    rw [Nat.add_mul]; omega
  have hprod := Nat.mul_le_mul_left (Q+1) hH
  rw [Nat.mul_add] at hprod
  have hgg : g <= (Q+1)*g := by
    simpa [Nat.add_mul] using Nat.mul_le_mul_right g (show 1 <= Q+1 by omega)
  have hlt : (Q+1)*d < f*d := by omega
  exact ⟨hmass, Nat.lt_of_mul_lt_mul_right hlt⟩

-- The semigroup width bound forces the reduced first gap below f/(Q+1).
theorem reduced_gap_bound (M H g d f Q eta m n : Nat)
    (heta : 0 < eta) (hm : 0 < m)
    (hd : d = eta*m) (hg : g = eta*n) (hM : M = f*d)
    (hH : (m+1)*g <= H) (hMass : (Q+1)*H < M+g) :
    (Q+1)*n < f := by
  have hprod := Nat.mul_le_mul_left (Q+1) hH
  have hlt : (Q+1)*((m+1)*g) < M+g := Nat.lt_of_le_of_lt hprod hMass
  rw [hM, hd, hg] at hlt
  have h1 : (Q+1)*((m+1)*(eta*n)) = eta*((Q+1)*((m+1)*n)) := by
    simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have h2 : f*(eta*m)+eta*n = eta*(f*m+n) := by
    rw [Nat.mul_add]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  rw [h1, h2] at hlt
  have h3 := Nat.lt_of_mul_lt_mul_left hlt
  have h4 : (Q+1)*((m+1)*n) = ((Q+1)*n)*m + (Q+1)*n := by
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    omega
  rw [h4] at h3
  have hn : n <= (Q+1)*n := by
    simpa [Nat.add_mul] using Nat.mul_le_mul_right n (show 1 <= Q+1 by omega)
  have h5 : ((Q+1)*n)*m < f*m := by omega
  exact Nat.lt_of_mul_lt_mul_right h5

-- The endpoint deletion order k is larger than d, and has no large multiples.
theorem deletion_order_bounds (M a b B c S g Q H d k : Nat)
    (hM : M = S+B+c) (hS : S = a+b) (hk : k = M-a)
    (hc : 0 < c) (hg : 0 < g) (hB : H < B) (hH : d+g <= H)
    (hQB : S+g <= Q*B) : d < k ∧ M < (Q+1)*k := by
  have hke : k = B+c+b := by omega
  have hBk : B <= k := by omega
  have hprod := Nat.mul_le_mul_left Q hBk
  rw [Nat.add_mul]
  omega

theorem short_multiples (M k Q f P j : Nat)
    (hk : 0 < k) (hM : M < (Q+1)*k)
    (hf : Q+1 < f) (hP : 2*f < P) (hj : j*k < M) :
    j+1 < P := by
  have h : j*k < (Q+1)*k := Nat.lt_trans hj hM
  have h' := Nat.lt_of_mul_lt_mul_right h
  omega

theorem full_multiple_small (M k Q f P j : Nat)
    (hk : 0 < k) (hM : M < (Q+1)*k)
    (hf : Q+1 < f) (hP : 2*f < P) (hj : j*k = 2*M) : j < P := by
  have h := Nat.mul_lt_mul_of_pos_left hM (show 0 < 2 by omega)
  rw [← Nat.mul_assoc, ← hj] at h
  have h' := Nat.lt_of_mul_lt_mul_right h
  omega

theorem primitive_ratio (k d G t v P : Nat)
    (hk : k = G*t) (hd : d = G*v) (hkd : d < k) (ht : t < P) : v < P := by
  rw [hk, hd] at hkd
  exact Nat.lt_trans (Nat.lt_of_mul_lt_mul_left hkd) ht

theorem order_two_exception (k d G v : Nat)
    (hG : 0 < G) (hv : 0 < v) (hk : k = G*2)
    (hd : d = G*v) (hlt : d < k) : k = 2*d := by
  rw [hk, hd] at hlt
  have h := Nat.lt_of_mul_lt_mul_left hlt
  have hv1 : v = 1 := by omega
  simp [hk, hd, hv1, Nat.mul_comm]

theorem small_index_of_carry_le_gap (d g eta m n f Q : Nat)
    (heta : 0 < eta) (hd : d = eta*m) (hg : g = eta*n)
    (hle : d <= g) (hfn : (Q+1)*n < f) : m <= 2*f := by
  rw [hd, hg] at hle
  have hmn := Nat.le_of_mul_le_mul_left hle heta
  have hn : n <= (Q+1)*n := by
    simpa [Nat.add_mul] using Nat.mul_le_mul_right n (show 1 <= Q+1 by omega)
  omega

#print axioms positive_representative_min
#print axioms no_wrap_top_pair
#print axioms correction_margins
#print axioms mass_and_field_bounds
#print axioms reduced_gap_bound
#print axioms deletion_order_bounds
#print axioms short_multiples
#print axioms full_multiple_small
#print axioms primitive_ratio
#print axioms order_two_exception
#print axioms small_index_of_carry_le_gap

end ForestEndpointDescent74
