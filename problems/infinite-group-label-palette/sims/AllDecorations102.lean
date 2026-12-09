import Std

namespace AllDecorations102

/-- The selected decorated midpoint has the profile `(2,1,l-1)`.
    Each adjacent hub has marker count one. A marker leaf sees marker
    difference one; every other leaf (if present) sees the singleton
    nonmarker coordinate. The formulas hold for every positive l. -/
theorem selected_center (l : Nat) (hl : 1 ≤ l) :
    2 + 1 + (l - 1) = l + 2 ∧
    (2 : Int) - 1 = 1 ∧
    (1 : Int) - 0 = 1 := by
  omega

/-- With no selected port, the center has profile `(0,l+1,1)`.
    Its hub comparisons use the marker and all leaf comparisons the
    last singleton coordinate. -/
theorem unselected_center (l : Nat) :
    0 + (l+1) + 1 = l+2 ∧
    (1 : Int) - 0 = 1 := by omega

/-- A common divisor of an odd integer and two is one. -/
theorem odd_dvd_two (c q : Nat) (hodd : q % 2 = 1)
    (hc : c ∣ q) (h2 : c ∣ 2) : c = 1 := by
  have hle : c ≤ 2 := Nat.le_of_dvd (by decide) h2
  have hp : c ≠ 0 := by
    intro h; subst c; simp at h2
  have h : c = 1 ∨ c = 2 := by omega
  rcases h with h | h
  · exact h
  · subst c
    have hm := Nat.mod_eq_zero_of_dvd hc
    omega

/-- A common divisor of an odd integer and four is one. -/
theorem odd_dvd_four (c q : Nat) (hodd : q % 2 = 1)
    (hc : c ∣ q) (h4 : c ∣ 4) : c = 1 := by
  have hle : c ≤ 4 := Nat.le_of_dvd (by decide) h4
  have hp : c ≠ 0 := by
    intro h; subst c; simp at h4
  have h : c = 1 ∨ c = 2 ∨ c = 3 ∨ c = 4 := by omega
  rcases h with h | h | h | h
  · exact h
  · subst c
    have hm := Nat.mod_eq_zero_of_dvd hc
    omega
  · subst c; exact False.elim ((by decide : ¬ (3 ∣ 4)) h4)
  · subst c
    have hm := Nat.mod_eq_zero_of_dvd hc
    omega

/-- A near-midpoint choice coprime to every positive n. The width-two
    interval around the midpoint suffices, even for n=1 or n=2. -/
theorem midpoint_choice (n : Nat) (_hn : 0 < n) :
    ∃ q : Nat, n / 2 ≤ q ∧ q ≤ n / 2 + 2 ∧ Nat.gcd q n = 1 := by
  let m := n / 2
  by_cases ho : n % 2 = 1
  · refine ⟨m, by omega, by omega, ?_⟩
    have heq : n = 1 + 2 * m := by omega
    rw [heq, Nat.gcd_add_mul_right_right, Nat.gcd_one_right]
  · have heq : n = 2 * m := by omega
    by_cases hm : m % 2 = 0
    · refine ⟨m+1, by omega, by omega, ?_⟩
      apply Nat.gcd_eq_one_iff.mpr
      intro c hc hd
      have htw : c ∣ 2*(m+1) := Nat.dvd_mul_left_of_dvd hc 2
      have hsub := Nat.dvd_sub htw hd
      have hh : 2*(m+1) - n = 2 := by omega
      rw [hh] at hsub
      exact odd_dvd_two c (m+1) (by omega) hc hsub
    · refine ⟨m+2, by omega, by omega, ?_⟩
      apply Nat.gcd_eq_one_iff.mpr
      intro c hc hd
      have htw : c ∣ 2*(m+2) := Nat.dvd_mul_left_of_dvd hc 2
      have hsub := Nat.dvd_sub htw hd
      have hh : 2*(m+2) - n = 4 := by omega
      rw [hh] at hsub
      exact odd_dvd_four c (m+2) (by omega) hc hsub

/-- A returning triangle seed uses one marker port. The other r-1
    triangles contribute one of each nonmarker; d-2r+1 slots remain
    free. There is a feasible nonmarker count coprime to d-2 whenever
    at least one incidence lies outside the r triangles. -/
theorem returning_seed_count (d r : Nat) (hr : 1 ≤ r)
    (hd : 2*r+1 ≤ d) :
    ∃ q : Nat, r-1 ≤ q ∧ q ≤ d-r ∧ Nat.gcd q (d-2) = 1 := by
  have hn : 0 < d-2 := by omega
  obtain ⟨q,hlo,hhi,hg⟩ := midpoint_choice (d-2) hn
  exact ⟨q, by omega, by omega, hg⟩

/-- The chosen q can be implemented by the free ports after the
    r-1 ordinary returning triangles. -/
theorem seed_slot_count (d r q : Nat) (hr : 1 ≤ r)
    (hd : 2*r+1 ≤ d) (hlo : r-1 ≤ q) (hhi : q ≤ d-r) :
    ∃ s t : Nat, s+t = d-2*r+1 ∧ q = r-1+s ∧ d-1-q = r-1+t := by
  refine ⟨q-(r-1), (d-r)-q, ?_, ?_, ?_⟩ <;> omega

/-- An exceptional selected internal L3 has profile (1,0,1) at
    the root-side internal vertex. With marker count one and one
    incidence in the other nonmarker, the comparison is unit. -/
theorem internal_l3_seed (d : Nat) (hd : 2 ≤ d) :
    1+1+(d-2) = d ∧ (1 : Int) - 0 = 1 := by omega

/-- The selected triangle's exceptional edge has difference
    `(0,q,d-2-q)`, where the last entry may be negative. -/
theorem signed_seed_gcd (d q : Nat) (hd : 2 ≤ d)
    (hg : Nat.gcd q (d-2) = 1) : Int.gcd (q : Int) ((d : Int)-2-(q : Int)) = 1 := by
  rw [Int.gcd_sub_self_right]
  have heq : (d : Int) - 2 = ((d-2 : Nat) : Int) := by omega
  rw [heq]
  exact hg

#print axioms signed_seed_gcd
#print axioms selected_center
#print axioms unselected_center
#print axioms odd_dvd_two
#print axioms odd_dvd_four
#print axioms midpoint_choice
#print axioms returning_seed_count
#print axioms seed_slot_count
#print axioms internal_l3_seed
end AllDecorations102
