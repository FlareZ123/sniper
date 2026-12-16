import Std

namespace Q6Residue91

/-- Three defect counts congruent to 2 mod 3 and with total at most 6
    must all equal 2. -/
theorem three_defect_counts (a b c : Nat)
    (ha : a % 3 = 2) (hb : b % 3 = 2) (hc : c % 3 = 2)
    (hs : a + b + c ≤ 6) : a = 2 ∧ b = 2 ∧ c = 2 := by
  have ha2 : 2 ≤ a := by
    calc
      2 = a % 3 := ha.symm
      _ ≤ a := Nat.mod_le a 3
  have hb2 : 2 ≤ b := by
    calc
      2 = b % 3 := hb.symm
      _ ≤ b := Nat.mod_le b 3
  have hc2 : 2 ≤ c := by
    calc
      2 = c % 3 := hc.symm
      _ ≤ c := Nat.mod_le c 3
  have hbc : 4 ≤ b + c := Nat.add_le_add hb2 hc2
  have ha4 : a + 4 ≤ 6 := by
    calc
      a + 4 ≤ a + (b + c) := Nat.add_le_add_left hbc a
      _ = a + b + c := by simp [Nat.add_assoc]
      _ ≤ 6 := hs
  have ha3 : a ≤ 2 :=
    (Nat.add_le_add_iff_right (n := 4)).mp (by simpa using ha4)
  have hae : a = 2 := Nat.le_antisymm ha3 ha2
  have hac : a + c ≥ 4 := Nat.add_le_add ha2 hc2
  have hb4 : b + 4 ≤ 6 := by
    calc
      b + 4 ≤ b + (a + c) := Nat.add_le_add_left hac b
      _ = a + b + c := by simp [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
      _ ≤ 6 := hs
  have hb3 : b ≤ 2 :=
    (Nat.add_le_add_iff_right (n := 4)).mp (by simpa using hb4)
  have hbe : b = 2 := Nat.le_antisymm hb3 hb2
  have hab : a + b ≥ 4 := Nat.add_le_add ha2 hb2
  have hc4 : c + 4 ≤ 6 := by
    calc
      c + 4 ≤ c + (a + b) := Nat.add_le_add_left hab c
      _ = a + b + c := by simp [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
      _ ≤ 6 := hs
  have hc3 : c ≤ 2 :=
    (Nat.add_le_add_iff_right (n := 4)).mp (by simpa using hc4)
  have hce : c = 2 := Nat.le_antisymm hc3 hc2
  exact ⟨hae, hbe, hce⟩

/-- Three defect counts congruent to 1 mod 3 and with total at most 5
    must all equal 1. -/
theorem three_one_mod_counts (a b c : Nat)
    (ha : a % 3 = 1) (hb : b % 3 = 1) (hc : c % 3 = 1)
    (hs : a + b + c ≤ 5) : a = 1 ∧ b = 1 ∧ c = 1 := by
  have ha1 : 1 ≤ a := by
    calc
      1 = a % 3 := ha.symm
      _ ≤ a := Nat.mod_le a 3
  have hb1 : 1 ≤ b := by
    calc
      1 = b % 3 := hb.symm
      _ ≤ b := Nat.mod_le b 3
  have hc1 : 1 ≤ c := by
    calc
      1 = c % 3 := hc.symm
      _ ≤ c := Nat.mod_le c 3
  have hbc : 2 ≤ b + c := Nat.add_le_add hb1 hc1
  have ha2 : a + 2 ≤ 5 := by
    calc
      a + 2 ≤ a + (b + c) := Nat.add_le_add_left hbc a
      _ = a + b + c := by simp [Nat.add_assoc]
      _ ≤ 5 := hs
  have ha3 : a ≤ 3 := (Nat.add_le_add_iff_right (n := 2)).mp (by simpa using ha2)
  have hane : ¬ a = 3 := by
    intro h
    subst a
    simp at ha
  have halt3 : a < 3 := Nat.lt_of_le_of_ne ha3 hane
  have hae : a = 1 := by
    have hmod : a % 3 = a := Nat.mod_eq_of_lt halt3
    rw [hmod] at ha
    exact ha
  have hac : a + c ≥ 2 := Nat.add_le_add ha1 hc1
  have hb2 : b + 2 ≤ 5 := by
    calc
      b + 2 ≤ b + (a + c) := Nat.add_le_add_left hac b
      _ = a + b + c := by simp [Nat.add_comm, Nat.add_left_comm]
      _ ≤ 5 := hs
  have hb3 : b ≤ 3 := (Nat.add_le_add_iff_right (n := 2)).mp (by simpa using hb2)
  have hbne : ¬ b = 3 := by
    intro h
    subst b
    simp at hb
  have hblt3 : b < 3 := Nat.lt_of_le_of_ne hb3 hbne
  have hbe : b = 1 := by
    have hmod : b % 3 = b := Nat.mod_eq_of_lt hblt3
    rw [hmod] at hb
    exact hb
  have hab : a + b ≥ 2 := Nat.add_le_add ha1 hb1
  have hc2 : c + 2 ≤ 5 := by
    calc
      c + 2 ≤ c + (a + b) := Nat.add_le_add_left hab c
      _ = a + b + c := by simp [Nat.add_comm, Nat.add_left_comm]
      _ ≤ 5 := hs
  have hc3 : c ≤ 3 := (Nat.add_le_add_iff_right (n := 2)).mp (by simpa using hc2)
  have hcne : ¬ c = 3 := by
    intro h
    subst c
    simp at hc
  have hclt3 : c < 3 := Nat.lt_of_le_of_ne hc3 hcne
  have hce : c = 1 := by
    have hmod : c % 3 = c := Nat.mod_eq_of_lt hclt3
    rw [hmod] at hc
    exact hc
  exact ⟨hae, hbe, hce⟩

/-- In the residue-two case, three arms and one off-theta third path
    exhaust the six-defect budget one edge each. -/
theorem q6_residue_two_counts (a b c p : Nat)
    (ha : a % 3 = 1) (hb : b % 3 = 1) (hc : c % 3 = 1)
    (hp : p % 3 = 1) (hs : a + b + c + p ≤ 6) :
    a = 1 ∧ b = 1 ∧ c = 1 ∧ p = 1 := by
  omega

/-- If a residue-two arm has an internal triangle, its number of
    triangle-ordinary edges is odd and at least three, so its weight is
    at least eleven and is 5 modulo 6. -/
theorem q6_residue_two_length (m : Nat)
    (hm : 3 ≤ m) (hodd : m % 2 = 1) :
    11 ≤ 3 * m + 2 ∧ (3 * m + 2) % 6 = 5 := by
  omega

/-- Every element of Fin 3 is one of its three canonical values. -/
theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  cases i with
  | mk v hv =>
    cases v with
    | zero => exact Or.inl rfl
    | succ v =>
      cases v with
      | zero => exact Or.inr (Or.inl rfl)
      | succ v =>
        cases v with
        | zero => exact Or.inr (Or.inr rfl)
        | succ v =>
          have hge : 3 ≤ v.succ.succ.succ := by simp
          exact False.elim ((Nat.not_lt_of_ge hge) hv)

/-- Four pairwise distinct indices cannot lie in Fin 3. -/
theorem no_four_fin3 (a b c d : Fin 3)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : False := by
  rcases fin3_cases a with rfl | rfl | rfl
  all_goals
    rcases fin3_cases b with rfl | rfl | rfl
  all_goals
    rcases fin3_cases c with rfl | rfl | rfl
  all_goals
    rcases fin3_cases d with rfl | rfl | rfl
  all_goals simp_all

/-- Two distinct values cannot each have two distinct preimages in a three-slot list. -/
theorem no_two_double_hits {alpha : Type}
    {a b : alpha} (hab : a ≠ b) (f : Fin 3 → alpha)
    (ha : ∃ j k : Fin 3, j ≠ k ∧ f j = a ∧ f k = a)
    (hb : ∃ l m : Fin 3, l ≠ m ∧ f l = b ∧ f m = b) : False := by
  rcases ha with ⟨j, k, hjk, hja, hka⟩
  rcases hb with ⟨l, m, hlm, hlb, hmb⟩
  have hjl : j ≠ l := by
    intro h
    cases h
    exact hab (hja.symm.trans hlb)
  have hjm : j ≠ m := by
    intro h
    cases h
    exact hab (hja.symm.trans hmb)
  have hkl : k ≠ l := by
    intro h
    cases h
    exact hab (hka.symm.trans hlb)
  have hkm : k ≠ m := by
    intro h
    cases h
    exact hab (hka.symm.trans hmb)
  exact no_four_fin3 j k l m hjk hjl hjm hkl hkm hlm

/-- Three distinct values cannot each have two distinct preimages among three slots. -/
theorem no_three_double_hits {alpha : Type}
    (f y : Fin 3 → alpha)
    (hy : Function.Injective y)
    (h : ∀ i : Fin 3, ∃ j k : Fin 3,
      j ≠ k ∧ f j = y i ∧ f k = y i) : False := by
  have h01 : (0 : Fin 3) ≠ 1 := by decide
  have hv : y 0 ≠ y 1 := by
    intro hEq
    exact h01 (hy hEq)
  rcases h 0 with ⟨j, k, hjk, hj, hk⟩
  rcases h 1 with ⟨l, m, hlm, hl, hm⟩
  exact no_two_double_hits hv f ⟨j, k, hjk, hj, hk⟩ ⟨l, m, hlm, hl, hm⟩

/-- The incidence core forced by a hypothetical q=6, L=1 (mod 3) minimum theta.
    y i is the triangle adjacent to the middle ordinary vertex on arm i;
    z j is the second triangle adjacent to the first ordinary vertex on arm j.
    The sector profile forces each y i to occur among the three z values
    at least twice, while the depth-two exclusion forces the three y values
    to be distinct. -/
structure L1IncidenceCore (T : Type) where
  y : Fin 3 → T
  z : Fin 3 → T
  y_injective : Function.Injective y
  y_double : ∀ i : Fin 3, ∃ j k : Fin 3,
    j ≠ k ∧ z j = y i ∧ z k = y i

/-- The q=6, residue-one incidence core is impossible by a three-slot
    pigeonhole argument. -/
theorem no_l1_incidence_core {T : Type} (h : L1IncidenceCore T) : False := by
  exact no_three_double_hits h.z h.y h.y_injective h.y_double

end Q6Residue91
