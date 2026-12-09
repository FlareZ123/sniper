import Std

/-- A sufficient arithmetic certificate for a primitive three-coordinate
difference, invariant under adding the same even amount to the two
non-marker coordinates. -/
def GoodInvariant (a b c : Int) : Prop :=
  Int.gcd a (b-c) = 1 ∨
    ((Int.gcd a (b-c) = 2 ∨ Int.gcd a (b-c) = 4 ∨ Int.gcd a (b-c) = 8) ∧
      (a % 2 = 1 ∨ b % 2 = 1 ∨ c % 2 = 1))

theorem shifted_gcd_one (a b c t : Int)
    (h : Int.gcd a (b - c) = 1) :
    Int.gcd (Int.gcd a (b + 2*t)) (c + 2*t) = 1 := by
  let d := Int.gcd (Int.gcd a (b + 2*t)) (c + 2*t)
  have hda : (d : Int) ∣ a := by
    dsimp [d]
    exact Int.dvd_trans (Int.gcd_dvd_left _ _) (Int.gcd_dvd_left _ _)
  have hdb1 : (d : Int) ∣ b + 2*t := by
    dsimp [d]
    exact Int.dvd_trans (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)
  have hdc : (d : Int) ∣ c + 2*t := by
    dsimp [d]
    exact Int.gcd_dvd_right _ _
  have hdb : (d : Int) ∣ b - c := by
    have hsub := Int.dvd_sub hdb1 hdc
    have heq : b + 2*t - (c + 2*t) = b - c := by omega
    simpa [heq] using hsub
  have hdiv : d ∣ Int.gcd a (b-c) := Int.dvd_gcd hda hdb
  have hdiv1 : d ∣ 1 := by simpa [h] using hdiv
  exact Nat.dvd_one.mp hdiv1

theorem shifted_gcd_one_of_even_invariant (a b c t : Int)
    (hg : Int.gcd a (b-c) = 2 ∨ Int.gcd a (b-c) = 4 ∨ Int.gcd a (b-c) = 8)
    (hodd : a % 2 = 1 ∨ b % 2 = 1 ∨ c % 2 = 1) :
    Int.gcd (Int.gcd a (b + 2*t)) (c + 2*t) = 1 := by
  let d := Int.gcd (Int.gcd a (b + 2*t)) (c + 2*t)
  have hda : (d : Int) ∣ a := by
    dsimp [d]
    exact Int.dvd_trans (Int.gcd_dvd_left _ _) (Int.gcd_dvd_left _ _)
  have hdb1 : (d : Int) ∣ b + 2*t := by
    dsimp [d]
    exact Int.dvd_trans (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)
  have hdc : (d : Int) ∣ c + 2*t := by
    dsimp [d]
    exact Int.gcd_dvd_right _ _
  have hdb : (d : Int) ∣ b - c := by
    have hsub := Int.dvd_sub hdb1 hdc
    have heq : b + 2*t - (c + 2*t) = b - c := by omega
    simpa [heq] using hsub
  have hdiv : d ∣ Int.gcd a (b-c) := Int.dvd_gcd hda hdb
  have hpos : 0 < Int.gcd a (b-c) := by
    rcases hg with h | h | h <;> rw [h] <;> omega
  have hle : d ≤ 8 := by
    rcases hg with h | h | h
    · have hle' := Nat.le_of_dvd (by omega) hdiv
      rw [h] at hle'
      omega
    · have hle' := Nat.le_of_dvd (by omega) hdiv
      rw [h] at hle'
      omega
    · have hle' := Nat.le_of_dvd (by omega) hdiv
      rw [h] at hle'
      omega
  have htwo : (2 : Int) ∣ (Int.gcd a (b-c) : Int) := by
    rcases hg with h | h | h
    · rw [h]
      exact Int.dvd_refl 2
    · rw [h]
      exact ⟨2, by omega⟩
    · rw [h]
      exact ⟨4, by omega⟩
  have htwoA : (2 : Int) ∣ a := Int.dvd_trans htwo (Int.gcd_dvd_left a (b-c))
  have htwoBC : (2 : Int) ∣ b-c := Int.dvd_trans htwo (Int.gcd_dvd_right a (b-c))
  have haeven : a % 2 = 0 := Int.dvd_iff_emod_eq_zero.mp htwoA
  have hbcEven : (b-c) % 2 = 0 := Int.dvd_iff_emod_eq_zero.mp htwoBC
  have hbodd : b % 2 = 1 := by
    rcases hodd with ha | hb | hc <;> omega
  have hbplusodd : (b + 2*t) % 2 = 1 := by omega
  have hdodd : d % 2 = 1 := by
    have hnot : d % 2 ≠ 0 := by
      intro heven
      have h2d : 2 ∣ d := Nat.dvd_of_mod_eq_zero heven
      have h2dInt : (2 : Int) ∣ (d : Int) := Int.natCast_dvd_natCast.mpr h2d
      have h2b : (2 : Int) ∣ b + 2*t := Int.dvd_trans h2dInt hdb1
      have h2bmod := Int.dvd_iff_emod_eq_zero.mp h2b
      omega
    omega
  have hcase : d = 1 ∨ d = 3 ∨ d = 5 ∨ d = 7 := by omega
  have hdEq : d = 1 := by
    rcases hcase with h1 | h3 | h5 | h7
    · exact h1
    · exfalso
      rw [h3] at hdiv
      rcases hg with h | h | h
      · rw [h] at hdiv
        exact (by decide : ¬ (3 : Nat) ∣ 2) hdiv
      · rw [h] at hdiv
        exact (by decide : ¬ (3 : Nat) ∣ 4) hdiv
      · rw [h] at hdiv
        exact (by decide : ¬ (3 : Nat) ∣ 8) hdiv
    · exfalso
      rw [h5] at hdiv
      rcases hg with h | h | h
      · rw [h] at hdiv
        exact (by decide : ¬ (5 : Nat) ∣ 2) hdiv
      · rw [h] at hdiv
        exact (by decide : ¬ (5 : Nat) ∣ 4) hdiv
      · rw [h] at hdiv
        exact (by decide : ¬ (5 : Nat) ∣ 8) hdiv
    · exfalso
      rw [h7] at hdiv
      rcases hg with h | h | h
      · rw [h] at hdiv
        exact (by decide : ¬ (7 : Nat) ∣ 2) hdiv
      · rw [h] at hdiv
        exact (by decide : ¬ (7 : Nat) ∣ 4) hdiv
      · rw [h] at hdiv
        exact (by decide : ¬ (7 : Nat) ∣ 8) hdiv
  simpa [d] using hdEq

theorem shifted_gcd_one_of_good_invariant (a b c t : Int)
    (h : GoodInvariant a b c) :
    Int.gcd (Int.gcd a (b + 2*t)) (c + 2*t) = 1 := by
  rcases h with h | h
  · exact shifted_gcd_one a b c t h
  · exact shifted_gcd_one_of_even_invariant a b c t h.1 h.2

/-- If two profiles have the same marker count and the same non-marker
imbalance, and their total degrees differ by 4t, then their two
non-marker coordinates differ by 2t each. -/
theorem high_profile_shift (a b c a' b' c' t : Int)
    (ha : a' = a)
    (hz : b' - c' = b - c)
    (ht : (a' + b' + c') - (a + b + c) = 4*t) :
    b' = b + 2*t ∧ c' = c + 2*t := by
  omega

def cap6 (n : Nat) : Nat := if n < 6 then n else 6 + (n - 6) % 4

theorem cap6_mod (n : Nat) : cap6 n % 4 = n % 4 := by
  unfold cap6
  by_cases hn : n < 6
  · simp [hn]
  · have h6 : 6 ≤ n := Nat.le_of_not_gt hn
    simp only [if_neg hn]
    calc
      (6 + (n - 6) % 4) % 4 = (6 + (n - 6)) % 4 := Nat.add_mod_mod 6 (n - 6) 4
      _ = (n - 6 + 6) % 4 := by rw [Nat.add_comm 6 (n - 6)]
      _ = n % 4 := by rw [Nat.sub_add_cancel h6]

theorem cap6_bounds (n : Nat) (hn : 6 ≤ n) : 6 ≤ cap6 n ∧ cap6 n < 10 := by
  unfold cap6
  have hmod : (n - 6) % 4 < 4 := Nat.mod_lt _ (by omega)
  simp [Nat.not_lt_of_ge hn]
  omega

theorem cap6_add (x y : Nat) : cap6 (cap6 x + cap6 y) = cap6 (x+y) := by
  by_cases hxy : x+y < 6
  · have hx : x < 6 := by omega
    have hy : y < 6 := by omega
    simp [cap6, hx, hy, hxy]
  · have hxy6 : 6 ≤ x+y := by omega
    have hsum6 : 6 ≤ cap6 x + cap6 y := by
      by_cases hx : x < 6
      · by_cases hy : y < 6
        · simp [cap6, hx, hy]
          omega
        · have hy6 : 6 ≤ y := by omega
          have hxcap : cap6 x = x := by simp [cap6, hx]
          rw [hxcap]
          have hycap := (cap6_bounds y hy6).1
          omega
      · have hx6 : 6 ≤ x := by omega
        have hxcap := (cap6_bounds x hx6).1
        omega
    have hmod : (cap6 x + cap6 y) % 4 = (x+y) % 4 := by
      calc
        (cap6 x + cap6 y) % 4 = (cap6 x % 4 + cap6 y % 4) % 4 := Nat.add_mod _ _ _
        _ = (x % 4 + y % 4) % 4 := by simp only [cap6_mod]
        _ = (x+y) % 4 := (Nat.add_mod x y 4).symm
    have hmodout : cap6 (cap6 x + cap6 y) % 4 = cap6 (x+y) % 4 := by
      calc
        cap6 (cap6 x + cap6 y) % 4 = (cap6 x + cap6 y) % 4 := cap6_mod _
        _ = (x+y) % 4 := hmod
        _ = cap6 (x+y) % 4 := (cap6_mod _).symm
    have hb1 := cap6_bounds (cap6 x + cap6 y) hsum6
    have hb2 := cap6_bounds (x+y) hxy6
    omega

def HighProfile (r : Fin 4) (a z : Nat) : Nat × Nat × Nat :=
  let d := 6 + r.val
  (a, (d-a+z)/2, (d-a-z)/2)

def HighProfileValid (r : Fin 4) (a z : Nat) : Prop :=
  a ≤ 2 ∧ z ≤ 4 ∧ z ≤ 6 + r.val - a ∧
  (6 + r.val - a + z) % 2 = 0 ∧
  (6 + r.val - a - z) % 2 = 0

def HubZ0 (r0 r2 : Fin 4) : Nat :=
  if r0.val % 2 = r2.val % 2 then
    if r0.val % 4 = r2.val % 4 then r0.val % 2 else r0.val % 2 + 2
  else r0.val % 2

def HubZ1 (r1 : Fin 4) : Nat := 1 - r1.val % 2

def HubZ2 (r2 : Fin 4) : Nat := r2.val % 2

def PairGood (p q : Nat × Nat × Nat) : Prop :=
  GoodInvariant ((p.1 : Int) - (q.1 : Int))
    ((p.2.1 : Int) - (q.2.1 : Int))
    ((p.2.2 : Int) - (q.2.2 : Int))

/-- For each triple of high-degree residue classes 6,7,8,9, choose
three high profiles with a common marker color and pairwise robust
high-high compatibility. The three marker counts are 0,1,2. -/
theorem three_hub_profile_assignment :
    ∀ r0 r1 r2 : Fin 4,
      HighProfileValid r0 0 (HubZ0 r0 r2) ∧
      HighProfileValid r1 1 (HubZ1 r1) ∧
      HighProfileValid r2 2 (HubZ2 r2) ∧
      PairGood (HighProfile r0 0 (HubZ0 r0 r2)) (HighProfile r1 1 (HubZ1 r1)) ∧
      PairGood (HighProfile r0 0 (HubZ0 r0 r2)) (HighProfile r2 2 (HubZ2 r2)) ∧
      PairGood (HighProfile r1 1 (HubZ1 r1)) (HighProfile r2 2 (HubZ2 r2)) := by
  decide
