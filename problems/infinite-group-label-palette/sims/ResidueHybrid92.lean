import Std

namespace ResidueHybrid92

/-- A common divisor of two marker differences of magnitude at most three,
    not both zero, divides six. -/
theorem small_divisor_six (a b d : Nat) (ha : a ≤ 3) (hb : b ≤ 3)
    (hn : 0 < a ∨ 0 < b) (hda : d ∣ a) (hdb : d ∣ b) : d ∣ 6 := by
  have hd : d ≤ 3 := by
    rcases hn with h | h
    · exact Nat.le_trans (Nat.le_of_dvd h hda) ha
    · exact Nat.le_trans (Nat.le_of_dvd h hdb) hb
  have hc : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by omega
  rcases hc with h | h | h | h
  · subst d
    simp at hda hdb
    omega
  · subst d; decide
  · subst d; decide
  · subst d; decide

/-- Exact residue bridge: a nonzero pair of small signed marker differences
    and a coprime total-degree difference modulo six exclude every common
    positive divisor of the actual incidence differences. -/
theorem residue_divisor (a b total : Int) (d : Nat)
    (ha : a.natAbs ≤ 3) (hb : b.natAbs ≤ 3)
    (hn : 0 < a.natAbs ∨ 0 < b.natAbs)
    (h : Nat.gcd (Nat.gcd a.natAbs b.natAbs) (total % 6).natAbs = 1)
    (hda : (d : Int) ∣ a) (hdb : (d : Int) ∣ b)
    (hdt : (d : Int) ∣ total) : d = 1 := by
  have da := Int.ofNat_dvd_left.mp hda
  have db := Int.ofNat_dvd_left.mp hdb
  have d6 := small_divisor_six _ _ _ ha hb hn da db
  have d6i : (d : Int) ∣ (6 : Int) := by exact Int.ofNat_dvd.mpr d6
  have ht : total % (d : Int) = 0 := Int.dvd_iff_emod_eq_zero.mp hdt
  have hr : (total % 6) % (d : Int) = 0 := by
    rw [Int.emod_emod_of_dvd total d6i, ht]
  have dr : d ∣ (total % 6).natAbs :=
    Int.ofNat_dvd_left.mp (Int.dvd_iff_emod_eq_zero.mpr hr)
  have dg := Nat.dvd_gcd (Nat.dvd_gcd da db) dr
  rw [h] at dg
  exact Nat.dvd_one.mp dg

/-- Two shared markers (same bulk, or a full small-neighbor comparison). -/
theorem primitive_two (a b c : Int)
    (ha : a.natAbs ≤ 3) (hb : b.natAbs ≤ 3)
    (hn : 0 < a.natAbs ∨ 0 < b.natAbs)
    (h : Nat.gcd (Nat.gcd a.natAbs b.natAbs) ((a+b+c) % 6).natAbs = 1) :
    Nat.gcd (Nat.gcd a.natAbs b.natAbs) c.natAbs = 1 := by
  let d := Nat.gcd (Nat.gcd a.natAbs b.natAbs) c.natAbs
  have dh : d ∣ Nat.gcd a.natAbs b.natAbs := Nat.gcd_dvd_left _ _
  have da : (d : Int) ∣ a := Int.ofNat_dvd_left.mpr (Nat.dvd_trans dh (Nat.gcd_dvd_left _ _))
  have db : (d : Int) ∣ b := Int.ofNat_dvd_left.mpr (Nat.dvd_trans dh (Nat.gcd_dvd_right _ _))
  have dc : (d : Int) ∣ c := Int.ofNat_dvd_left.mpr (Nat.gcd_dvd_right _ _)
  exact residue_divisor a b (a+b+c) d ha hb hn h da db (Int.dvd_add (Int.dvd_add da db) dc)

/-- One shared marker (different bulks). No bound on either other coordinate. -/
theorem primitive_one (a b c : Int)
    (ha : a.natAbs ≤ 3) (hn : 0 < a.natAbs)
    (h : Nat.gcd a.natAbs ((a+b+c) % 6).natAbs = 1) :
    Nat.gcd (Nat.gcd a.natAbs b.natAbs) c.natAbs = 1 := by
  let d := Nat.gcd (Nat.gcd a.natAbs b.natAbs) c.natAbs
  have dh : d ∣ Nat.gcd a.natAbs b.natAbs := Nat.gcd_dvd_left _ _
  have da : (d : Int) ∣ a := Int.ofNat_dvd_left.mpr (Nat.dvd_trans dh (Nat.gcd_dvd_left _ _))
  have db : (d : Int) ∣ b := Int.ofNat_dvd_left.mpr (Nat.dvd_trans dh (Nat.gcd_dvd_right _ _))
  have dc : (d : Int) ∣ c := Int.ofNat_dvd_left.mpr (Nat.gcd_dvd_right _ _)
  apply residue_divisor a 0 (a+b+c) d ha (by decide) (Or.inl hn)
  · simpa using h
  · exact da
  · exact Int.dvd_zero _
  · exact Int.dvd_add (Int.dvd_add da db) dc

/-- Using the two degree residues instead of the actual degrees is exact. -/
theorem degree_residue (d e : Int) : (d-e) % 6 = (d%6-e%6) % 6 := Int.sub_emod _ _ _

/-- Generic literal walk of the finite boundary automaton. Each transition
    is existential; its witness can record the chosen port allocation. -/
def Walk {S L : Type} (step : L → S → S → Prop) (acc : S → Prop) : List L → S → Prop
  | [], s => acc s
  | l :: ls, s => ∃ t, step l s t ∧ Walk step acc ls t

/-- Universal two-label acceptance plus one-step closure imply every longer
    word, not merely a bounded path census. -/
theorem closed_two_all {S L : Type} (step : L → S → S → Prop) (acc R : S → Prop)
    (base : ∀ s, R s → ∀ a b, Walk step acc [a,b] s)
    (close : ∀ s, R s → ∀ a, ∃ t, step a s t ∧ R t)
    (word : List L) (s : S) (h : R s) (len : 2 ≤ word.length) :
    Walk step acc word s := by
  induction word generalizing s with
  | nil => simp at len
  | cons a rest ih =>
    cases rest with
    | nil => simp at len
    | cons b tail =>
      cases tail with
      | nil => exact base s h a b
      | cons c tail =>
        obtain ⟨t, hst, ht⟩ := close s h a
        exact ⟨t, hst, ih t ht (by simp)⟩

/-- One additional universal predecessor permits all words with at least
    three internal labels (long connectors of length at least four). -/
theorem universal_long {S L : Type} (step : L → S → S → Prop) (acc R : S → Prop)
    (base : ∀ s, R s → ∀ a b, Walk step acc [a,b] s)
    (close : ∀ s, R s → ∀ a, ∃ t, step a s t ∧ R t)
    (word : List L) (s : S) (h : ∀ a, ∃ t, step a s t ∧ R t)
    (len : 3 ≤ word.length) : Walk step acc word s := by
  cases word with
  | nil => simp at len
  | cons a rest =>
    obtain ⟨t, hst, ht⟩ := h a
    exact ⟨t, hst, closed_two_all step acc R base close rest t ht (by simp at len; omega)⟩

#print axioms small_divisor_six
#print axioms residue_divisor
#print axioms primitive_two
#print axioms primitive_one
#print axioms degree_residue
#print axioms closed_two_all
#print axioms universal_long
end ResidueHybrid92
