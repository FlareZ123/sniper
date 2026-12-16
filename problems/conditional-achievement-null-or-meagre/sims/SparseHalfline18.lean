import Std

namespace SparseHalfline18

def depth (c : Int) : Int := if 0 ≤ c then c else -c-1

theorem depth_zero (c : Int) : depth c = 0 ↔ c=0 ∨ c = -1 := by
  unfold depth
  split <;> omega

theorem depth_nonneg (c : Int) : 0 ≤ depth c := by
  unfold depth
  split <;> omega

-- No small-carry or convergence hypothesis is used.
theorem zero_depth (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (hmd : m ≤ r-1-n) (hmd' : -m ≤ r-1-n)
    (heq : c = r*(a+m)+n) :
    depth a ≤ depth c ∧
    (((0 ≤ a ∧ c < 0) ∨ (a < 0 ∧ 0 ≤ c)) → depth a+1 ≤ depth c) := by
  by_cases hp : 0 ≤ a+m
  · have hprod := Int.mul_le_mul_of_nonneg_right (show 1 ≤ r by omega) hp
    rw [Int.one_mul] at hprod
    have hc : 0 ≤ c := by omega
    by_cases ha : 0 ≤ a
    · simp [depth,ha,hc]
      omega
    · simp [depth,ha,hc]
      omega
  · have hq : 0 ≤ -(a+m)-1 := by omega
    have hprod := Int.mul_le_mul_of_nonneg_right (show 1 ≤ r by omega) hq
    rw [Int.one_mul] at hprod
    have hident : r*(-(a+m)-1) = -(r*(a+m))-r := by grind
    rw [hident] at hprod
    have hc : ¬ 0 ≤ c := by omega
    by_cases ha : 0 ≤ a
    · simp [depth,ha,hc]
      omega
    · simp [depth,ha,hc]
      omega

theorem depth_step (c : Int) : depth c - 1 ≤ depth (c-1) := by
  unfold depth
  split <;> split <;> omega

theorem one_digit_depth (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (hmd : m ≤ r-1-n) (hmd' : -m ≤ r-1-n)
    (heq : c = r*(a+m)+n-1) : depth a - 1 ≤ depth c := by
  have h := (zero_depth r a m n (c+1) hr hn hnr hmn hmn' hmd hmd' (by omega)).1
  have h2 := depth_step (c+1)
  have he : c+1-1=c := by omega
  rw [he] at h2
  omega

-- If the output is a legal ordinary radix digit, the coarse carry is zero.
theorem digit_branch (r a m n c : Int)
    (hr : 0 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hc : 0 ≤ c) (hcr : c < r)
    (heq : c = r*(a+m)+n) : a+m=0 ∧ c=n := by
  by_cases hp : 0 ≤ a+m
  · by_cases hp0 : a+m=0
    · rw [hp0,Int.mul_zero,Int.zero_add] at heq
      exact ⟨hp0,heq⟩
    · have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ a+m by omega) (Int.le_of_lt hr)
      rw [Int.mul_one] at h
      omega
  · have h := Int.mul_le_mul_of_nonneg_left (show a+m ≤ -1 by omega) (Int.le_of_lt hr)
    have he : r*(-1)= -r := by omega
    rw [he] at h
    omega

theorem one_to_low (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (heq : c = r*(a+m)+n-1) (hlow : depth c=0) :
    -1 ≤ a ∧ a ≤ 1 ∧ m= -a ∧ (a≠0 → c=0) := by
  have hc := (depth_zero c).mp hlow
  have h := digit_branch r a m n (c+1) (by omega) hn hnr (by omega) (by omega) (by omega)
  omega

theorem positive_one_persists (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (hmd : m ≤ r-1-n) (hmd' : -m ≤ r-1-n)
    (heq : c = r*(a+m)+n) (ha : a=1) (hc : depth c ≤ 1) : c=1 ∧ m= -1 := by
  have h := zero_depth r a m n c hr hn hnr hmn hmn' hmd hmd' heq
  have hd : depth a=1 := by simp [depth,ha]
  have hcp : 0 ≤ c := by
    by_cases hpos : 0 ≤ c
    · exact hpos
    · have hs := h.2 (Or.inl ⟨by omega,by omega⟩)
      omega
  have hdc : depth c=c := by simp [depth,hcp]
  have hce : c=1 := by omega
  have hb := digit_branch r a m n c (by omega) hn hnr hcp (by omega) heq
  omega

theorem zero_to_one (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (heq : c = r*(a+m)+n) (ha : depth a=0) (hc : c=1) :
    (a=0 ∧ m=0) ∨ (a= -1 ∧ m=1) := by
  have hd := (depth_zero a).mp ha
  have h := digit_branch r a m n c (by omega) hn hnr (by omega) (by omega) heq
  omega

theorem low_zero_step (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (hmd : m ≤ r-1-n) (hmd' : -m ≤ r-1-n)
    (heq : c = r*(a+m)+n) (hc : depth c=0) :
    a=c ∧ m=0 := by
  rcases (depth_zero c).mp hc with h0|h1
  · have h := digit_branch r a m n c (by omega) hn hnr (by omega) (by omega) heq
    omega
  · have hh : r-1-c = r := by omega
    -- Complement carries and digits, making c=-1 into zero.
    have he : -c-1 = r*((-a-1)+(-m))+(r-1-n) := by
      have he1 : r*((-a-1)+(-m)) = -(r*(a+m))-r := by grind
      rw [he1]
      omega
    have h := digit_branch r (-a-1) (-m) (r-1-n) (-c-1) (by omega) (by omega) (by omega) (by omega) (by omega) he
    omega

-- The finite-run conclusion used in the sparse gaps: once the square
-- recurrence and strictly increasing run starts give K^2 <= t*S^2 and t<=K,
-- the run cannot reach K>S^2.
theorem finite_run_end (K t S : Int) (hK : 0 < K) (ht : t ≤ K)
    (h : K*K ≤ t*S*S) : K ≤ S*S := by
  have hS : 0 ≤ S*S := by
    by_cases hs : 0 ≤ S
    · exact Int.mul_nonneg hs hs
    · have hh : S*S = (-S)*(-S) := by grind
      rw [hh]
      exact Int.mul_nonneg (by omega) (by omega)
  have h1 := Int.mul_le_mul_of_nonneg_right ht hS
  have he1 : t*S*S = t*(S*S) := by grind
  rw [he1] at h
  have h2 : K*K ≤ K*(S*S) := Int.le_trans h h1
  by_cases hh : K ≤ S*S
  · exact hh
  · have h3 := Int.mul_lt_mul_of_pos_left (show S*S < K by omega) hK
    omega

#print axioms depth_zero
#print axioms zero_depth
#print axioms one_digit_depth
#print axioms digit_branch
#print axioms one_to_low
#print axioms positive_one_persists
#print axioms zero_to_one
#print axioms low_zero_step
#print axioms finite_run_end

end SparseHalfline18
