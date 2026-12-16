import Init

/-- Every residue class modulo a positive period at most 1002 occurs in
[500,1501], whose 1002 integers contain at least one full period. -/
theorem interval_representative (L r : Nat) (hL : 0 < L) (hU : L <= 1002) :
    Exists fun x => 500 <= x /\ x <= 1501 /\ x % L = r % L := by
  let q := r % L
  let s := 500 % L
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
  refine ⟨500 + t, by omega, ?_, ?_⟩
  · omega
  · have hadd : (500 + t) % L = (s + t) % L := by
      rw [Nat.add_mod]
      rw [Nat.mod_eq_of_lt ht]
    rw [hadd, hst]

/-- Every literal row of length 4..9 and modulus 201..629 contains
the common interval [500,1501]. -/
theorem candidate_span_contains_common
    (a d k : Nat)
    (ha : 1 <= a) (had : a <= d)
    (hdlo : 201 <= d) (hdhi : d <= 629)
    (hklo : 4 <= k) (hkhi : k <= 9)
    (hmax : k = 1 + (2000 - a) / d) :
    a <= 500 /\ 1501 <= a + (k - 1) * d := by
  have hqmul : ((2000 - a) / d) * d <= 2000 - a := Nat.div_mul_le_self _ _
  have hkm1 : k - 1 = (2000 - a) / d := by omega
  have hlast : a + (k - 1) * d <= 2000 := by
    rw [hkm1]
    omega
  constructor
  · by_cases h : d <= 500
    · omega
    · have hd501 : 501 <= d := by omega
      have hk3 : 3 <= k - 1 := by omega
      have h3d : 3 * d <= (k - 1) * d := Nat.mul_le_mul_right d hk3
      omega
  · by_cases h : d <= 500
    · let r := (2000 - a) % d
      have hr : r < d := Nat.mod_lt _ (by omega)
      have hdecomp : r + d * ((2000 - a) / d) = 2000 - a := by
        dsimp [r]
        exact Nat.mod_add_div _ _
      rw [hkm1]
      have hdecomp' : r + ((2000 - a) / d) * d = 2000 - a := by
        calc
          r + ((2000 - a) / d) * d = r + d * ((2000 - a) / d) := by rw [Nat.mul_comm]
          _ = 2000 - a := hdecomp
      omega
    · have hd501 : 501 <= d := by omega
      have hk3 : 3 <= k - 1 := by omega
      have h3d : 3 * d <= (k - 1) * d := Nat.mul_le_mul_right d hk3
      have hprod : 1503 <= 3 * d := by omega
      omega

/-- The arithmetic split above is kernel checked without non-core axioms. --/
