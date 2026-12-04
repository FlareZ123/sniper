import Std

/-!
# Exact attainable areas of binary paths

For a chronological list of zero/one increments, area is the sum of
the heights after each increment, starting at height zero.
-/

namespace BinaryPathAreas

def ones : List Bool → Nat
  | [] => 0
  | false :: xs => ones xs
  | true :: xs => ones xs + 1

def zeros : List Bool → Nat
  | [] => 0
  | false :: xs => zeros xs + 1
  | true :: xs => zeros xs

def area : List Bool → Nat
  | [] => 0
  | false :: xs => area xs
  | true :: xs => area xs + xs.length + 1

def triangular : Nat → Nat
  | 0 => 0
  | n + 1 => triangular n + (n + 1)

/-- Successive heights, with the initial height excluded and final height
included, exactly as in the balanced-block construction. -/
def heights : Nat → List Bool → List Nat
  | _, [] => []
  | a, false :: xs => a :: heights a xs
  | a, true :: xs => (a + 1) :: heights (a + 1) xs

def finalHeight : Nat → List Bool → Nat
  | a, [] => a
  | a, false :: xs => finalHeight a xs
  | a, true :: xs => finalHeight (a + 1) xs

theorem finalHeight_eq (a : Nat) (xs : List Bool) :
    finalHeight a xs = a + ones xs := by
  induction xs generalizing a with
  | nil => simp [finalHeight, ones]
  | cons b xs ih =>
      cases b <;> simp only [finalHeight, ones, ih] <;> omega

theorem heights_sum (a : Nat) (xs : List Bool) :
    (heights a xs).sum = a * xs.length + area xs := by
  induction xs generalizing a with
  | nil => simp [heights, area]
  | cons b xs ih =>
      cases b <;>
        simp only [heights, List.sum_cons, List.length_cons, area, ih,
          Nat.mul_succ, Nat.add_mul, Nat.one_mul] <;> omega

theorem twice_triangular (m : Nat) :
    2 * triangular m = m * (m + 1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
      simp only [triangular, Nat.mul_add, Nat.add_mul,
        Nat.mul_one, Nat.one_mul] at *
      omega

theorem triangular_eq (m : Nat) :
    triangular m = m * (m + 1) / 2 := by
  have h := twice_triangular m
  omega

theorem triangular_pair (m : Nat) :
    triangular m + triangular (m - 1) = m * m := by
  cases m with
  | zero => rfl
  | succ m =>
      have h := twice_triangular m
      simp only [Nat.add_sub_cancel, triangular, Nat.add_mul, Nat.mul_add,
        Nat.one_mul, Nat.mul_one] at *
      omega

theorem triangular_predecessor_eq (m : Nat) :
    triangular (m - 1) = m * (m - 1) / 2 := by
  cases m with
  | zero => rfl
  | succ m =>
      simpa only [Nat.add_sub_cancel, Nat.mul_comm] using triangular_eq m

theorem upper_endpoint_eq (L m : Nat) (hm : m ≤ L) :
    triangular m + m * (L - m) = m * L - m * (m - 1) / 2 := by
  have hp := triangular_pair m
  have hm' := Nat.mul_le_mul_left m hm
  rw [Nat.mul_sub_left_distrib]
  rw [← triangular_predecessor_eq]
  omega

theorem length_eq_counts (xs : List Bool) :
    xs.length = ones xs + zeros xs := by
  induction xs with
  | nil => simp [ones, zeros]
  | cons b xs ih =>
      cases b <;> simp only [List.length_cons, ones, zeros] <;> omega

theorem ones_replicate_true (m : Nat) :
    ones (List.replicate m true) = m := by
  induction m with
  | zero => rfl
  | succ m ih => simpa [List.replicate_succ, ones] using congrArg Nat.succ ih

theorem area_replicate_true (m : Nat) :
    area (List.replicate m true) = triangular m := by
  induction m with
  | zero => rfl
  | succ m ih =>
      simp only [List.replicate_succ, area, List.length_replicate, triangular, ih]
      omega

theorem ones_replicate_false (k : Nat) :
    ones (List.replicate k false) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simpa [List.replicate_succ, ones] using ih

theorem area_replicate_false (k : Nat) :
    area (List.replicate k false) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simpa [List.replicate_succ, area] using ih

/-- Every excess area from zero through m*k is realized by a path
with m one-increments and k zero-increments. -/
theorem realize_excess (k m t : Nat) (ht : t ≤ m * k) :
    ∃ xs : List Bool,
      xs.length = m + k ∧ ones xs = m ∧
      area xs = triangular m + t := by
  induction k generalizing m t with
  | zero =>
      have ht0 : t = 0 := by simpa using ht
      subst t
      exact ⟨List.replicate m true, by simp,
        ones_replicate_true m, by simp [area_replicate_true]⟩
  | succ k ihk =>
      induction m generalizing t with
      | zero =>
          have ht0 : t = 0 := by simpa using ht
          subst t
          exact ⟨List.replicate (k + 1) false, by simp,
            ones_replicate_false (k + 1), by
              simp [area_replicate_false, triangular]⟩
      | succ m ihm =>
          by_cases hsmall : t ≤ (m + 1) * k
          · obtain ⟨xs, hlen, hone, harea⟩ := ihk (m + 1) t hsmall
            refine ⟨false :: xs, ?_, ?_, ?_⟩
            · simp only [List.length_cons]
              omega
            · simpa only [ones] using hone
            · simpa only [area] using harea
          · have hk : k ≤ (m + 1) * k := by
              simp only [Nat.add_mul, Nat.one_mul]
              omega
            have htlarge : k + 1 ≤ t := by omega
            have hsub : t - (k + 1) ≤ m * (k + 1) := by
              simp only [Nat.add_mul, Nat.one_mul] at ht
              omega
            obtain ⟨xs, hlen, hone, harea⟩ := ihm (t - (k + 1)) hsub
            refine ⟨true :: xs, ?_, ?_, ?_⟩
            · simp only [List.length_cons]
              omega
            · simp only [ones]
              omega
            · simp only [area, triangular]
              omega

/-- The two endpoint bounds hold for every binary path. -/
theorem area_bounds (xs : List Bool) :
    triangular (ones xs) ≤ area xs ∧
    area xs ≤ triangular (ones xs) + ones xs * zeros xs := by
  induction xs with
  | nil => simp [ones, zeros, area, triangular]
  | cons b xs ih =>
      obtain ⟨hlo, hhi⟩ := ih
      have hlen := length_eq_counts xs
      cases b with
      | false =>
          simp only [ones, zeros, area, Nat.mul_succ]
          constructor <;> omega
      | true =>
          simp only [ones, zeros, area, triangular, Nat.add_mul, Nat.one_mul]
          constructor <;> omega

/-- Complete characterization of attainable integer areas at fixed
length and fixed number of one-increments. -/
theorem exists_path_iff (L m S : Nat) :
    (∃ xs : List Bool, xs.length = L ∧ ones xs = m ∧ area xs = S) ↔
      m ≤ L ∧ triangular m ≤ S ∧
        S ≤ triangular m + m * (L - m) := by
  constructor
  · rintro ⟨xs, hlen, hone, harea⟩
    have hc := length_eq_counts xs
    have hb := area_bounds xs
    have hz : zeros xs = L - m := by omega
    rw [hone, harea, hz] at hb
    exact ⟨by omega, hb⟩
  · rintro ⟨hm, hlo, hhi⟩
    have ht : S - triangular m ≤ m * (L - m) := by omega
    obtain ⟨xs, hlen, hone, harea⟩ :=
      realize_excess (L - m) m (S - triangular m) ht
    exact ⟨xs, by omega, hone, by omega⟩

/-- The exact interval for the sum of successive heights with a prescribed
nonnegative initial height. No positivity or strict-interior assumption
on the number of increments is needed. -/
theorem exists_shifted_path_iff (a L m S : Nat) :
    (∃ xs : List Bool,
      xs.length = L ∧ ones xs = m ∧ (heights a xs).sum = S) ↔
      m ≤ L ∧ a * L + triangular m ≤ S ∧
        S ≤ a * L + triangular m + m * (L - m) := by
  constructor
  · rintro ⟨xs, hlen, hone, hsum⟩
    have h := (exists_path_iff L m (area xs)).mp ⟨xs, hlen, hone, rfl⟩
    rw [heights_sum, hlen] at hsum
    exact ⟨h.1, by omega, by omega⟩
  · rintro ⟨hm, hlo, hhi⟩
    have hbase : a * L ≤ S := by omega
    have harea :
        m ≤ L ∧ triangular m ≤ S - a * L ∧
          S - a * L ≤ triangular m + m * (L - m) := by
      exact ⟨hm, by omega, by omega⟩
    obtain ⟨xs, hlen, hone, hsum⟩ :=
      (exists_path_iff L m (S - a * L)).mpr harea
    refine ⟨xs, hlen, hone, ?_⟩
    rw [heights_sum, hlen, hsum]
    omega

/-- Fixed nonnegative endpoints and an exact prescribed integer area. -/
theorem exists_fixed_endpoints_iff (a b L S : Nat) :
    (∃ xs : List Bool,
      xs.length = L ∧ finalHeight a xs = b ∧ (heights a xs).sum = S) ↔
      a ≤ b ∧ b - a ≤ L ∧
        a * L + triangular (b - a) ≤ S ∧
        S ≤ a * L + triangular (b - a) + (b - a) * (L - (b - a)) := by
  constructor
  · rintro ⟨xs, hlen, hend, hsum⟩
    rw [finalHeight_eq] at hend
    have hab : a ≤ b := by omega
    have hone : ones xs = b - a := by omega
    exact ⟨hab,
      (exists_shifted_path_iff a L (b - a) S).mp ⟨xs, hlen, hone, hsum⟩⟩
  · rintro ⟨hab, hrest⟩
    obtain ⟨xs, hlen, hone, hsum⟩ :=
      (exists_shifted_path_iff a L (b - a) S).mpr hrest
    refine ⟨xs, hlen, ?_, hsum⟩
    rw [finalHeight_eq, hone]
    omega

#print axioms finalHeight_eq
#print axioms heights_sum
#print axioms triangular_eq
#print axioms upper_endpoint_eq
#print axioms realize_excess
#print axioms area_bounds
#print axioms exists_path_iff
#print axioms exists_shifted_path_iff
#print axioms exists_fixed_endpoints_iff

end BinaryPathAreas
