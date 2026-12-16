import Std

theorem adjacent_coprime (q : Nat) (hq : q > 0) : Nat.Coprime (q-1) q := by
  have h : q = (q-1)+1 := by omega
  change Nat.gcd (q-1) q = 1
  calc
    Nat.gcd (q-1) q = Nat.gcd (q-1) ((q-1)+1) := congrArg (Nat.gcd (q-1)) h
    _ = 1 := by simp

theorem last_shift (p : Int) : p*p = (p-1)*(p+1)+1 := by grind

theorem positive_row_unique (q i j : Nat) (hi : i < q-1) (hj : j < q-1)
    (hr : (q-i)%q = (q-j)%q) : i=j := by
  by_cases h0 : i=0
  · subst i
    simp at hr
    by_cases hj0 : j=0
    · omega
    · rw [Nat.mod_eq_of_lt (by omega : q-j < q)] at hr
      omega
  · by_cases hj0 : j=0
    · subst j
      simp at hr
      rw [Nat.mod_eq_of_lt (by omega : q-i < q)] at hr
      omega
    · rw [Nat.mod_eq_of_lt (by omega : q-i < q), Nat.mod_eq_of_lt (by omega : q-j < q)] at hr
      omega

theorem peak_overlap (q i : Nat) (hq : q >= 3) (hi : i < q-2) :
    i <= q-3 ∧ q-3-i < q := by omega

theorem initial_gap (q : Nat) (hq : q >= 4) : 3*q-3 < q*(q-1) := by
  have h : q*(q-1) = q*(q-4)+3*q := by
    have he : q-1=(q-4)+3 := by omega
    rw [he, Nat.mul_add, Nat.mul_comm q 3]
  omega

theorem only_middle_residue (d j : Nat) (hd : d > 0) (hj : j <= 2*d-2)
    (hr : j % d = d-1) : j = d-1 := by
  by_cases h : j < d
  · rwa [Nat.mod_eq_of_lt h] at hr
  · rw [Nat.mod_eq_sub_mod (by omega : j >= d), Nat.mod_eq_of_lt (by omega : j-d < d)] at hr
    omega
