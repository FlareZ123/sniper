import Std
namespace UniformPrime25

def ps : List Nat := [2,3,5,7,11,13]

theorem factor_small (d : Nat) (h2 : 2 ≤ d) (h15 : d ≤ 15) :
    ∃ p, p ∈ ps ∧ p ∣ d := by
  have h : d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 ∨ d=8 ∨ d=9 ∨
    d=10 ∨ d=11 ∨ d=12 ∨ d=13 ∨ d=14 ∨ d=15 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst d
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨3, by decide, by decide⟩
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨5, by decide, by decide⟩
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨7, by decide, by decide⟩
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨3, by decide, by decide⟩
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨11, by decide, by decide⟩
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨13, by decide, by decide⟩
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨3, by decide, by decide⟩

theorem ps_properties (p : Nat) (hp : p ∈ ps) : 1 < p ∧ p ∣ 30030 := by
  simp [ps] at hp
  rcases hp with h|h|h|h|h|h <;> subst p <;> decide

theorem coprime_small (a d : Nat) (h0 : 0 < d) (h15 : d ≤ 15) :
    Nat.gcd a d = 1 ↔ ∀ p, p ∈ ps → p ∣ d → ¬ p ∣ a := by
  constructor
  · intro h p hp hd ha
    have h' := (Nat.gcd_eq_one_iff.mp h) p ha hd
    have := (ps_properties p hp).1
    omega
  · intro h
    by_cases hn : Nat.gcd a d = 1
    · exact hn
    exfalso
    have hg0 := Nat.gcd_pos_of_pos_right a h0
    have hg2 : 2 ≤ Nat.gcd a d := by omega
    have hg15 := Nat.le_trans (Nat.le_of_dvd h0 (Nat.gcd_dvd_right a d)) h15
    obtain ⟨p,hp,hpg⟩ := factor_small (Nat.gcd a d) hg2 hg15
    exact h p hp (Nat.dvd_trans hpg (Nat.gcd_dvd_right a d))
      (Nat.dvd_trans hpg (Nat.gcd_dvd_left a d))

theorem divides_residue (a b p : Nat) (hp : p ∈ ps)
    (hab : a % 30030 = b % 30030) : p ∣ a ↔ p ∣ b := by
  have hpd := (ps_properties p hp).2
  have hmod : a % p = b % p := by
    rw [← Nat.mod_mod_of_dvd a hpd, ← Nat.mod_mod_of_dvd b hpd, hab]
  rw [Nat.dvd_iff_mod_eq_zero, Nat.dvd_iff_mod_eq_zero, hmod]

theorem interval_edge (a i j : Nat) (hij : i < j) :
    Nat.gcd (a+i) (a+j) = Nat.gcd (a+i) (j-i) := by
  have h : a+j = (j-i)+(a+i) := by omega
  rw [h, Nat.gcd_add_self_right]

theorem interval_period (a b i j : Nat) (hij : i < j) (hj : j < 16)
    (hab : a % 30030 = b % 30030) :
    Nat.gcd (a+i) (a+j) = 1 ↔ Nat.gcd (b+i) (b+j) = 1 := by
  rw [interval_edge a i j hij, interval_edge b i j hij]
  rw [coprime_small (a+i) (j-i) (by omega) (by omega),
      coprime_small (b+i) (j-i) (by omega) (by omega)]
  have hs : (a+i)%30030 = (b+i)%30030 := by rw [Nat.add_mod a i, Nat.add_mod b i,hab]
  constructor <;> intro h p hp hd
  · exact fun hb => h p hp hd ((divides_residue (a+i) (b+i) p hp hs).mpr hb)
  · exact fun ha => h p hp hd ((divides_residue (a+i) (b+i) p hp hs).mp ha)

-- The verifier checks this exact coprimality rule with a bitset of start
-- residues: a prime can obstruct an edge only when it divides the offset
-- difference and the smaller labeled integer.
theorem interval_smallprime_criterion (a i j : Nat) (hij : i < j) (hj : j < 16) :
    Nat.gcd (a+i) (a+j) = 1 ↔
    ∀ p, p ∈ ps → p ∣ (j-i) → ¬ p ∣ (a+i) := by
  rw [interval_edge a i j hij, coprime_small (a+i) (j-i) (by omega) (by omega)]

#print axioms factor_small
#print axioms ps_properties
#print axioms coprime_small
#print axioms divides_residue
#print axioms interval_edge
#print axioms interval_period
#print axioms interval_smallprime_criterion
end UniformPrime25
