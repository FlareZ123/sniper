import Lean

/-!
Scalar core for Agent 69's two-independent-order-p directions theorem.
Lean 4.36.0-rc2; no Mathlib dependency.

This file checks the two terminal arithmetic contradictions in the
carry-rigidity argument and the p-power coprimality used in the final case.
It does NOT formalize the finite-group character expansion or the
prime-field triangular lemma.
-/

namespace TwoIndependentOrderP

theorem strict_product_contradiction
    (bBig bSmall aBig aSmall : Nat)
    (hb : bSmall < bBig) (ha : aSmall <= aBig) (haPos : 0 < aBig)
    (heq : bBig * aBig = bSmall * aSmall) : False := by
  have h1 : bSmall * aSmall <= bSmall * aBig := Nat.mul_le_mul_left bSmall ha
  have h2 : bSmall * aBig < bBig * aBig := Nat.mul_lt_mul_of_pos_right hb haPos
  have hlt : bSmall * aSmall < bBig * aBig := Nat.lt_of_le_of_lt h1 h2
  exact (Nat.ne_of_lt hlt) heq.symm

theorem coprime_primePower_minus_two
    (p e : Nat) (hp : 3 <= p) (he : 0 < e) :
    Nat.Coprime (p - 1) (p ^ e - 2) := by
  apply (Nat.coprime_iff_gcd_eq_one).2
  apply (Nat.gcd_eq_one_iff).2
  intro c hcq hcm
  have hsub : p - (p - 1) = 1 := by grind
  have hlt : 1 < p - 1 := by grind
  have hpmod : p % (p - 1) = 1 := by
    rw [Nat.mod_eq_sub_mod (by grind), hsub]
    exact Nat.mod_eq_of_lt hlt
  have hpowmod : p ^ e % (p - 1) = 1 := by
    rw [Nat.pow_mod, hpmod]
    simpa using (Nat.mod_eq_of_lt hlt)
  have hdivEq : 1 + (p - 1) * (p ^ e / (p - 1)) = p ^ e := by
    simpa [hpowmod] using Nat.mod_add_div (p ^ e) (p - 1)
  have hqdiv : p - 1 ∣ p ^ e - 1 := by
    refine ⟨p ^ e / (p - 1), ?_⟩
    grind
  have hcPow : c ∣ p ^ e - 1 := Nat.dvd_trans hcq hqdiv
  have hpowGe : 2 <= p ^ e := by
    have hpLe : p <= p ^ e := Nat.le_pow (by grind)
    exact Nat.le_trans (by grind) hpLe
  have hdiff : (p ^ e - 1) - (p ^ e - 2) = 1 := by
    have hpos : 1 <= p ^ e - 1 := Nat.sub_pos_of_lt (by grind)
    have hsub : p ^ e - 2 = (p ^ e - 1) - 1 := by
      calc
        p ^ e - 2 = (p ^ e - 1).pred := by rw [Nat.sub_succ]
        _ = (p ^ e - 1) - 1 := (Nat.sub_one (p ^ e - 1)).symm
    rw [hsub]
    exact Nat.sub_sub_self hpos
  have hc1 : c ∣ 1 := by
    simpa [hdiff] using Nat.dvd_sub hcPow hcm
  exact Nat.dvd_one.mp hc1

theorem coprime_final_case_impossible
    (q m u s : Nat)
    (hq : 0 < q) (hcop : Nat.Coprime q m)
    (heq : u * m = q * s) (hu : u < q) (hs : 0 < s) : False := by
  have hdiv : q ∣ m * u := by
    refine ⟨s, ?_⟩
    calc
      m * u = u * m := Nat.mul_comm _ _
      _ = q * s := heq
  have huDiv : q ∣ u := Nat.Coprime.dvd_of_dvd_mul_left hcop hdiv
  by_cases hu0 : u = 0
  · subst u
    have hprod : q * s = 0 := by simpa using heq.symm
    rcases Nat.mul_eq_zero.mp hprod with hq0 | hs0
    · exact (Nat.ne_of_gt hq) hq0
    · exact (Nat.ne_of_gt hs) hs0
  · have huPos : 0 < u := Nat.pos_of_ne_zero hu0
    have hle : q <= u := Nat.le_of_dvd huPos huDiv
    exact (Nat.not_lt_of_ge hle) hu

theorem carry_final_case_no_solution
    (p e s u : Nat) (hp : 3 <= p) (he : 0 < e)
    (hu : u < p - 1) (hs : 0 < s)
    (heq : u * (p ^ e - 2) = (p - 1) * s) : False := by
  apply coprime_final_case_impossible (p - 1) (p ^ e - 2) u s
  · grind
  · exact coprime_primePower_minus_two p e hp he
  · exact heq
  · exact hu
  · exact hs

#print axioms strict_product_contradiction
#print axioms coprime_primePower_minus_two
#print axioms coprime_final_case_impossible
#print axioms carry_final_case_no_solution

end TwoIndependentOrderP
