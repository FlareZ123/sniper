import Init

theorem interval_representative (L r : Nat) (hL : 0 < L) (hU : L <= 1008) :
    Exists fun x => 497 <= x /\ x <= 1504 /\ x % L = r % L := by
  let q := r % L
  let s := 497 % L
  let t := (q + L - s) % L
  have hq : q < L := Nat.mod_lt _ hL
  have hs : s < L := Nat.mod_lt _ hL
  have ht : t < L := Nat.mod_lt _ hL
  have hst : (s + t) % L = q := by
    by_cases hsq : s <= q
    · have htv : t = q - s := by
        dsimp [t]
        have hrewrite : q + L - s = (q - s) + L := by omega
        rw [hrewrite, Nat.add_mod_right]
        exact Nat.mod_eq_of_lt (by omega)
      rw [htv]
      have hsum : s + (q - s) = q := by omega
      rw [hsum]
      exact Nat.mod_eq_of_lt hq
    · have htv : t = q + L - s := by
        dsimp [t]
        exact Nat.mod_eq_of_lt (by omega)
      rw [htv]
      have hsum : s + (q + L - s) = q + L := by omega
      rw [hsum, Nat.add_mod_right]
      exact Nat.mod_eq_of_lt hq
  refine ⟨497 + t, by omega, ?_, ?_⟩
  · omega
  · have hadd : (497 + t) % L = (s + t) % L := by
      rw [Nat.add_mod]
      rw [Nat.mod_eq_of_lt ht]
    rw [hadd, hst]
