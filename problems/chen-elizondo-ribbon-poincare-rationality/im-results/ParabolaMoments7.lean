import Std

namespace ParabolaMoments7

def sqSum (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

theorem sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    have hs := ih ht
    simp only [List.sum_cons]
    omega

theorem sqSum_le_sum_sq (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) :
    sqSum xs ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp [sqSum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    have hs := sum_nonneg xs ht
    have hb := ih ht
    have hm := Int.mul_nonneg ha hs
    simp only [sqSum, List.map_cons, List.sum_cons] at *
    grind

theorem sqSum_le_cap_mul_sum (xs : List Int) (b : Int)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ b) : sqSum xs ≤ b * xs.sum := by
  induction xs with
  | nil => simp [sqSum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ b := fun x hx => h x (by simp [hx])
    have hb := ih ht
    have hm := Int.mul_nonneg ha.1 (show 0 ≤ b-a by omega)
    simp only [sqSum, List.map_cons, List.sum_cons] at *
    grind

theorem square_gap (xs : List Int) (M C D : Int)
    (hC : 0 ≤ C) (hD : 0 ≤ D)
    (hM : (2*C+1)*(2*C+1)+D+2 < M)
    (hcap : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ M-1)
    (hs : xs.sum ≤ M+C) : sqSum xs + D < M*M := by
  have hM0 : 1 ≤ M := by
    have hx := Int.mul_nonneg (show 0 ≤ 2*C+1 by omega) (show 0 ≤ 2*C+1 by omega)
    omega
  have hb : 0 ≤ M-C-2 := by
    have hx := Int.mul_nonneg (show 0 ≤ 2*C by omega) (show 0 ≤ 2*C+1 by omega)
    grind
  by_cases hex : ∃ x ∈ xs, M-C-1 ≤ x
  · obtain ⟨a, ha, hal⟩ := hex
    obtain ⟨l, r, hr, _⟩ := List.eq_append_cons_of_mem ha
    subst xs
    have hc := hcap a (by simp)
    have hrest : ∀ x ∈ l++r, 0 ≤ x := by
      intro x hx
      have hmem : x ∈ l ++ a :: r := by
        simp only [List.mem_append, List.mem_cons] at hx ⊢
        exact hx.elim Or.inl (fun h => Or.inr (Or.inr h))
      exact (hcap x hmem).1
    have hnon := sum_nonneg (l++r) hrest
    have hsq := sqSum_le_sum_sq (l++r) hrest
    simp only [List.sum_append, List.sum_cons] at hs hnon hsq
    have hrb : l.sum + r.sum ≤ 2*C+1 := by omega
    have hm1 := Int.mul_nonneg (show 0 ≤ M-1-a by omega) (show 0 ≤ M-1+a by omega)
    have hm2 := Int.mul_nonneg (show 0 ≤ 2*C+1-(l.sum+r.sum) by omega) (show 0 ≤ 2*C+1+(l.sum+r.sum) by omega)
    have ha2 : a*a ≤ (M-1)*(M-1) := by grind
    have hr2 : (l.sum+r.sum)*(l.sum+r.sum) ≤ (2*C+1)*(2*C+1) := by grind
    have hid : (M-1)*(M-1) = M*M-2*M+1 := by grind
    simp only [sqSum, List.map_append, List.map_cons, List.sum_append, List.sum_cons] at hsq ⊢
    omega
  · have hsmall : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ M-C-2 := by
      intro x hx
      have hn := (hcap x hx).1
      have hlt : ¬ M-C-1 ≤ x := fun hh => hex ⟨x,hx,hh⟩
      omega
    have hsq := sqSum_le_cap_mul_sum xs (M-C-2) hsmall
    have hmul := Int.mul_le_mul_of_nonneg_left hs hb
    have hnon := Int.mul_nonneg hC (show 0 ≤ C+2 by omega)
    have hsqnon := Int.mul_nonneg (show 0 ≤ 2*C+1 by omega) (show 0 ≤ 2*C+1 by omega)
    have hid : (M-C-2)*(M+C) = M*M-2*M-C*(C+2) := by grind
    omega

-- A large index cannot exceed M in a coefficient of y^(M^2+L).
theorem higher_index_impossible (m M L : Int) (hM : 0 ≤ M)
    (hm : M < m) (hL : L < 2*M+1) : M*M+L < m*m := by
  have h := Int.mul_nonneg (show 0 ≤ m-(M+1) by omega) (show 0 ≤ m+M+1 by omega)
  grind

-- Nor can two copies of M occur in that coefficient.
theorem double_index_impossible (M L : Int) (hL : L < M*M) :
    M*M+L < M*M+M*M := by omega

#print axioms sum_nonneg
#print axioms sqSum_le_sum_sq
#print axioms sqSum_le_cap_mul_sum
#print axioms square_gap
#print axioms higher_index_impossible
#print axioms double_index_impossible

end ParabolaMoments7
