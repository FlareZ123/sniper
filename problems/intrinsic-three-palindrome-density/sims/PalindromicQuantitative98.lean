import Std

namespace PalindromicQuantitative98

-- Integer occupancies: the local cap and the total cap can be combined
-- without replacing the minimum by a weaker geometric-mean estimate.
theorem member_le_sum (xs : List Nat) (x : Nat) (hx : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons a t ih =>
    rw [List.mem_cons] at hx
    simp only [List.sum_cons]
    rcases hx with h | h
    · omega
    · have := ih h
      omega

theorem sum_squares_le (xs : List Nat) (U : Nat)
    (hU : ∀ x ∈ xs, x ≤ U) :
    (xs.map (fun x => x*x)).sum ≤ xs.sum * U := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    have ha := Nat.mul_le_mul_left a (hU a (by simp))
    have ht := ih (fun x hx => hU x (by simp [hx]))
    omega

theorem occupancy_min_cap (xs : List Nat) (U T : Nat)
    (hU : ∀ x ∈ xs, x ≤ U) (hT : xs.sum ≤ T) :
    (xs.map (fun x => x*x)).sum ≤ T * min U T := by
  have hmin : ∀ x ∈ xs, x ≤ min U T := by
    intro x hx
    exact Nat.le_min.mpr ⟨hU x hx, Nat.le_trans (member_le_sum xs x hx) hT⟩
  exact Nat.le_trans (sum_squares_le xs (min U T) hmin)
    (Nat.mul_le_mul_right (min U T) hT)

-- Common eligibility over an entire short interval, with strict upper endpoint.
theorem common_eligible (Y H n m : Nat) (hY : H ≤ Y)
    (hn : Y ≤ n) (hn' : n ≤ Y+H)
    (hm : m*m ≤ H) (hm' : Y+H < m*m*m) :
    m*m ≤ n ∧ n < m*m*m := by omega

-- Count the initial segment of the allowed middle digits.
theorem count_range_lt (n t : Nat) :
    ((List.range n).filter (fun k => decide (k<t))).length = min n t := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.filter_append, List.length_append, ih]
    by_cases h : n < t
    · simp [h, Nat.min_eq_left (by omega : n ≤ t), Nat.min_eq_left (by omega : n+1 ≤ t)]
    · simp [h, Nat.min_eq_right (by omega : t ≤ n), Nat.min_eq_right (by omega : t ≤ n+1)]

-- If the leading digit is r, its last digit is r and the middle digit k
-- has k*m+r <= u, where u is the remainder after the leading digit.
theorem middle_bound (m r u k : Nat) (hm : 0 < m) (hr : r < m) :
    k*m+r ≤ u ↔ k < (u+m-r)/m := by
  have h : k < (u+m-r)/m ↔ (k+1)*m ≤ u+m-r := by
    rw [show (k < (u+m-r)/m) = (k+1 ≤ (u+m-r)/m) from propext (by omega)]
    exact Nat.le_div_iff_mul_le hm
  rw [h, Nat.add_mul, Nat.one_mul]
  omega

theorem middle_cap (m r u : Nat) (hm : 0 < m) (hr : r < m)
    (hu : u < m*m) : (u+m-r)/m ≤ m := by
  have h : (u+m-r)/m < m+1 := by
    apply (Nat.div_lt_iff_lt_mul hm).2
    rw [Nat.add_mul, Nat.one_mul]
    omega
  omega

-- Number of pairs (positive leading digit j, arbitrary middle digit k)
-- which give a three-digit palindrome <= x in base m.
def MiddleCount (x m j : Nat) : Nat :=
  ((List.range m).filter (fun k => decide (j*m*m+k*m+j ≤ x))).length

def PairCount (x m : Nat) : Nat :=
  ((List.range (m-1)).map (fun i => MiddleCount x m (i+1))).sum

theorem middle_count_formula (m r u j : Nat)
    (hm : 2 ≤ m) (hr : r < m) (hu : u < m*m) (hj : j < m) :
    MiddleCount (r*m*m+u) m j =
      if j<r then m else if j=r then (u+m-r)/m else 0 := by
  unfold MiddleCount
  by_cases hlt : j<r
  · have hfull : ∀ k ∈ List.range m, decide (j*m*m+k*m+j ≤ r*m*m+u) = true := by
      intro k hk
      have hk' := List.mem_range.mp hk
      apply decide_eq_true_eq.mpr
      have hkM : (k+1)*m ≤ m*m := Nat.mul_le_mul_right m (by omega)
      rw [Nat.add_mul, Nat.one_mul] at hkM
      have hjM : (j+1)*m*m ≤ r*m*m :=
        Nat.mul_le_mul_right m (Nat.mul_le_mul_right m (by omega))
      rw [Nat.add_mul, Nat.one_mul, Nat.add_mul] at hjM
      omega
    rw [List.filter_eq_self.mpr hfull, List.length_range]
    simp [hlt]
  · by_cases he : j=r
    · subst j
      have hfilter :
          ((List.range m).filter (fun k => decide (r*m*m+k*m+r ≤ r*m*m+u))) =
          ((List.range m).filter (fun k => decide (k < (u+m-r)/m))) := by
        apply List.filter_congr
        intro k hk
        have hiff : (r*m*m+k*m+r ≤ r*m*m+u) ↔ k < (u+m-r)/m := by
          have hmid := middle_bound m r u k (by omega) hr
          omega
        by_cases h : k < (u+m-r)/m
        · simp [h, hiff.mpr h]
        · have hh : ¬ (r*m*m+k*m+r ≤ r*m*m+u) := fun hp => h (hiff.mp hp)
          simp [h, hh]
      rw [hfilter, count_range_lt]
      simp only [ite_eq_right (Nat.lt_irrefl r)]
      exact Nat.min_eq_right (middle_cap m r u (by omega) hr hu)
    · have hnone : ∀ k ∈ List.range m, ¬decide (j*m*m+k*m+j ≤ r*m*m+u) = true := by
        intro k hk hh
        have hp := decide_eq_true_eq.mp hh
        have hjM : (r+1)*m*m ≤ j*m*m :=
          Nat.mul_le_mul_right m (Nat.mul_le_mul_right m (by omega))
        rw [Nat.add_mul, Nat.one_mul, Nat.add_mul] at hjM
        omega
      rw [List.filter_eq_nil_iff.mpr hnone]
      simp [hlt, he]

theorem sum_step (n k m t : Nat) :
    ((List.range n).map (fun i => if i<k then m else if i=k then t else 0)).sum =
      min n k * m + (if k<n then t else 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    by_cases h : n<k
    · simp [h, Nat.min_eq_left (by omega : n≤k), Nat.min_eq_left (by omega : n+1≤k),
        show ¬k<n by omega, show ¬k<n+1 by omega, Nat.add_mul]
    · by_cases e : n=k
      · subst n
        simp
      · have hk : k<n := by omega
        simp [h, e, hk, show k<n+1 by omega,
          Nat.min_eq_right (by omega : k≤n), Nat.min_eq_right (by omega : k≤n+1)]

theorem pair_count_formula (m r u : Nat) (hm : 2≤m)
    (hr0 : 1≤r) (hr : r<m) (hu : u<m*m) :
    PairCount (r*m*m+u) m = (r-1)*m + (u+m-r)/m := by
  unfold PairCount
  have hmap :
      (List.range (m-1)).map (fun i => MiddleCount (r*m*m+u) m (i+1)) =
      (List.range (m-1)).map (fun i => if i<r-1 then m else if i=r-1 then (u+m-r)/m else 0) := by
    apply List.map_congr_left
    intro i hi
    have hi' := List.mem_range.mp hi
    rw [middle_count_formula m r u (i+1) hm hr hu (by omega)]
    have h1 : i+1<r ↔ i<r-1 := by omega
    have h2 : i+1=r ↔ i=r-1 := by omega
    by_cases h : i<r-1
    · simp [h, h1.mpr h]
    · by_cases e : i=r-1
      · subst i
        have hr1 : r-1+1=r := by omega
        simp [hr1]
      · simp [h, e, show ¬i+1<r from fun p => h (h1.mp p), show ¬i+1=r from fun p => e (h2.mp p)]
  rw [hmap, sum_step]
  simp [Nat.min_eq_right (by omega : r-1≤m-1), show r-1<m-1 by omega]

-- The positive leading and allowed middle digits encode distinct integers.
theorem digit_pair_injective (m j k j' k' : Nat) (hm : 2≤m)
    (hj : j<m) (hj' : j'<m) (_hk : k<m) (_hk' : k'<m)
    (he : j*m*m+k*m+j = j'*m*m+k'*m+j') : j=j' ∧ k=k' := by
  have mod_digit (a b : Nat) (ha : a<m) : (a*m*m+b*m+a)%m=a := by
    rw [← Nat.add_mul, Nat.add_mod, Nat.mul_mod_left, Nat.mod_eq_of_lt ha]
    simp [Nat.mod_eq_of_lt ha]
  have hemod := congrArg (fun n : Nat => n%m) he
  rw [mod_digit j k hj, mod_digit j' k' hj'] at hemod
  subst j'
  exact ⟨rfl, Nat.mul_right_cancel (by omega : 0<m) (by omega)⟩

-- The exact correction is a residue comparison, not a heuristic.
theorem partial_count_residue (m r u : Nat) (hm : 2≤m)
    (hr0 : 1≤r) (hr : r<m) (hu : u<m*m) :
    PairCount (r*m*m+u) m + m + (if u%m<r then 1 else 0) =
      (r*m*m+u)/m+1 := by
  rw [pair_count_formula m r u hm hr0 hr hu]
  have hdiv : (r*m*m+u)/m = r*m + u/m := by
    rw [Nat.add_comm (r*m*m) u, Nat.add_mul_div_right u (r*m) (by omega)]
    omega
  rw [hdiv]
  have hdecomp : (r-1)*m + m = r*m := by
    have he : r-1+1=r := by omega
    calc
      (r-1)*m + m = (r-1+1)*m := by rw [Nat.add_mul, Nat.one_mul]
      _ = r*m := by rw [he]
  have hrem := Nat.div_add_mod u m
  have haux : u+m-r = (u%m+m-r)+(u/m)*m := by
    rw [Nat.mul_comm (u/m) m]
    omega
  rw [haux, Nat.add_mul_div_right _ _ (by omega : 0<m)]
  by_cases hh : u%m<r
  · have hh' : u%m+m-r<m := by omega
    rw [Nat.div_eq_of_lt hh']
    simp [hh]
    omega
  · have hh' : (u%m+m-r)/m=1 := by
      have hmrem := Nat.mod_lt u (by omega : 0<m)
      apply Nat.le_antisymm
      · have : (u%m+m-r)/m<2 := (Nat.div_lt_iff_lt_mul (by omega : 0<m)).2 (by omega)
        omega
      · apply (Nat.le_div_iff_mul_le (by omega : 0<m)).2
        omega
    rw [hh']
    simp [hh]
    omega

#print axioms occupancy_min_cap
#print axioms common_eligible
#print axioms middle_bound
#print axioms middle_cap
#print axioms pair_count_formula
#print axioms digit_pair_injective
#print axioms partial_count_residue
end PalindromicQuantitative98
