import Std
namespace HeatDefect24

-- A multiplicity m gives floor(m/2) upper roots in the local backward
-- heat model. The sum of their squared scaled heights is m*(m-1).
def pairs (m : Nat) : Nat := m / 2
def excess (m : Nat) : Nat := m - 1
def energy (m : Nat) : Nat := m * (m - 1)

theorem excess_le_twice_pairs (m : Nat) : excess m <= 2 * pairs m := by
  unfold excess pairs
  omega

theorem energy_ge_twice_pairs (m : Nat) : 2 * pairs m <= energy m := by
  unfold pairs energy
  by_cases hm : m <= 1
  · omega
  · have hh : 1 <= m - 1 := by omega
    have h := Nat.mul_le_mul_left m hh
    simp only [Nat.mul_one] at h
    omega

theorem energy_gt_twice_pairs (m : Nat) (hm : 3 <= m) :
    2 * pairs m < energy m := by
  unfold pairs energy
  have hh : 2 <= m - 1 := by omega
  have h := Nat.mul_le_mul_left m hh
  omega

def pSum (ms : List Nat) : Nat := (ms.map pairs).sum
def eSum (ms : List Nat) : Nat := (ms.map excess).sum
def hSum (ms : List Nat) : Nat := (ms.map energy).sum

theorem defect_sum (ms : List Nat) : eSum ms <= 2 * pSum ms := by
  induction ms with
  | nil => simp [eSum, pSum]
  | cons m ms ih =>
    have h := excess_le_twice_pairs m
    simp only [eSum, pSum, List.map_cons, List.sum_cons] at *
    omega

theorem energy_sum (ms : List Nat) : 2 * pSum ms <= hSum ms := by
  induction ms with
  | nil => simp [hSum, pSum]
  | cons m ms ih =>
    have h := energy_ge_twice_pairs m
    simp only [hSum, pSum, List.map_cons, List.sum_cons] at *
    omega

theorem energy_sum_strict (ms : List Nat) (hm : ∃ m ∈ ms, 3 <= m) :
    2 * pSum ms < hSum ms := by
  induction ms with
  | nil => simp at hm
  | cons m ms ih =>
    have h := energy_ge_twice_pairs m
    have hs := energy_sum ms
    simp only [hSum, pSum, List.map_cons, List.sum_cons] at *
    obtain ⟨k, hk, h3⟩ := hm
    rcases List.mem_cons.mp hk with heq | hmem
    · subst k
      have hh := energy_gt_twice_pairs m h3
      omega
    · have hh := ih ⟨k, hmem, h3⟩
      omega

theorem all_double_defect (ms : List Nat)
    (hm : ∀ m ∈ ms, m <= 2) : eSum ms = pSum ms := by
  induction ms with
  | nil => rfl
  | cons m ms ih =>
    have h := hm m (by simp)
    have hrest := ih (fun k hk => hm k (by simp [hk]))
    have he : excess m = pairs m := by
      unfold excess pairs
      omega
    simp only [eSum, pSum, List.map_cons, List.sum_cons] at *
    omega

-- The exact integral budget: if total collision count saturates K, all
-- nonreal pairs disappear and all real multiplicities are at most two.
theorem integer_envelope (K N : Nat) (ms : List Nat)
    (hbudget : N + pSum ms <= K)
    (hstrict : N > 0 ∨ (∃ m ∈ ms, 3 <= m) -> N + pSum ms < K) :
    2 * N + eSum ms <= if K = 1 then 1 else 2 * (K - 1) := by
  have hdef := defect_sum ms
  by_cases hlt : N + pSum ms < K
  · split <;> omega
  · have hN : N = 0 := by
      by_cases hn : N = 0
      · exact hn
      · exact False.elim (hlt (hstrict (Or.inl (by omega))))
    have hall : ∀ m ∈ ms, m <= 2 := by
      intro m hm
      by_cases h3 : m <= 2
      · exact h3
      · exact False.elim (hlt (hstrict (Or.inr ⟨m, hm, by omega⟩)))
    have hd := all_double_defect ms hall
    split <;> omega

-- For a non-integral budget, the integer floor alone suffices.
theorem floor_envelope (K N : Nat) (ms : List Nat)
    (hbudget : N + pSum ms <= K) : 2 * N + eSum ms <= 2 * K := by
  have h := defect_sum ms
  omega

-- Strict integrated loss when at least two pairs survive gives the
-- sharpened integer collision envelope (including K=0).
theorem integer_pair_envelope (K C : Nat) (hbudget : C <= K)
    (hstrict : 2 <= C -> C < K) : C <= if K = 1 then 1 else K-1 := by
  by_cases hk : K = 1
  · simp [hk]; omega
  · simp [hk]
    by_cases hc : 2 <= C
    · have h := hstrict hc
      omega
    · omega

-- A selected upper root and the conjugate of another selected root
-- make a uniformly positive contribution to the dissipated energy.
-- Cross-multiplied form of 4*y*(y+v)/den >= 8*c*c/M.
theorem cross_loss (c y v den M : Rat)
    (hc : 0 < c) (hy : c <= y) (hv : c <= v)
    (hd : 0 < den) (hM : den <= M) :
    8*c*c*den <= 4*y*(y+v)*M := by
  have hy0 : 0 <= y := by grind
  have hc0 : 0 <= c := by grind
  have hs : 2*c <= y+v := by grind
  have hs0 : 0 <= y+v := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hy hs0
  have h2 := Rat.mul_le_mul_of_nonneg_left hs hc0
  have h3 : 2*c*c <= y*(y+v) := by grind
  have hM0 : 0 <= M := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hM0
  have hcc : 0 <= c*c := Rat.mul_nonneg hc0 hc0
  have h5 := Rat.mul_le_mul_of_nonneg_left hM hcc
  grind

-- The two pieces of the optimized barrier ratio are monotone. These
-- cross-multiplied identities avoid division and hold for all rationals.
theorem ratio_left (k E d s : Rat) (_hd : 0 < d) (hs : 0 <= s)
    (h : E <= (k+1)*d) : E*(d+s) <= (E+(k+1)*s)*d := by
  have hh := Rat.mul_le_mul_of_nonneg_right h hs
  grind

theorem ratio_right (k E d s : Rat) (_hd : 0 < d) (hs : 0 <= s)
    (h : k*d <= E) : E*(d-s) <= (E-k*s)*d := by
  have hh := Rat.mul_le_mul_of_nonneg_right h hs
  grind

#print axioms excess_le_twice_pairs
#print axioms energy_ge_twice_pairs
#print axioms energy_gt_twice_pairs
#print axioms defect_sum
#print axioms energy_sum
#print axioms energy_sum_strict
#print axioms all_double_defect
#print axioms integer_envelope
#print axioms floor_envelope
#print axioms integer_pair_envelope
#print axioms cross_loss
#print axioms ratio_left
#print axioms ratio_right
end HeatDefect24
