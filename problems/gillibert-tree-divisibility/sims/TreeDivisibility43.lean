import Std

namespace TreeDivisibility43

/-- Exact elementary arithmetic used after the unicyclic double count.
    `twoBeta` is twice the cycle rank, and `d` is the graph valency. -/
theorem coprime_cycleRank_four (n d beta : Nat)
    (hn : 0 < n) (h4 : 4 ∣ n) (hrel : 2 * beta + 2 * n = n * d + 2) :
    n.Coprime beta := by
  obtain ⟨k, hk⟩ := h4
  let g := n.gcd beta
  have gn : g ∣ n := Nat.gcd_dvd_left n beta
  have gb : g ∣ beta := Nat.gcd_dvd_right n beta
  have g2b : g ∣ 2 * beta := Nat.dvd_mul_left_of_dvd gb 2
  have g2n : g ∣ 2 * n := Nat.dvd_mul_left_of_dvd gn 2
  have gnd : g ∣ n * d := Nat.dvd_mul_right_of_dvd gn d
  have gsum : g ∣ n * d + 2 := hrel ▸ Nat.dvd_add g2b g2n
  have g2 : g ∣ 2 := (Nat.dvd_add_iff_right gnd).mpr gsum
  have oddBeta : beta % 2 = 1 := by
    have rel : 2 * beta + 2 * (4 * k) = (4 * k) * d + 2 := hk ▸ hrel
    have fourMul : (4 * k) * d = 4 * (k * d) := Nat.mul_assoc 4 k d
    rw [fourMul] at rel
    omega
  have gle : g ≤ 2 := Nat.le_of_dvd (by decide) g2
  have gpos : 0 < g := Nat.gcd_pos_of_pos_left beta hn
  have gneq : g ≠ 2 := by
    intro h
    have h2 : 2 ∣ beta := h ▸ gb
    have hmod := Nat.dvd_iff_mod_eq_zero.mp h2
    omega
  have gone : g = 1 := by omega
  exact gone

/-- Complete arithmetic conclusion, conditional only on the written graph
    double-counting identity and degree sum identity. -/
theorem tree_divisibility_four (n d beta tau c : Nat)
    (hn : 0 < n) (h4 : 4 ∣ n) (hrel : 2 * beta + 2 * n = n * d + 2)
    (hcount : n * c = beta * tau) : n ∣ tau := by
  have hdiv : n ∣ beta * tau := ⟨c, hcount.symm⟩
  exact (coprime_cycleRank_four n d beta hn h4 hrel).dvd_of_dvd_mul_left hdiv


/-- The arithmetic also gives the exact possible obstruction to divisibility. -/
theorem tree_divisibility_dichotomy (n d beta tau c : Nat)
    (hn : 0 < n) (hrel : 2 * beta + 2 * n = n * d + 2)
    (hcount : n * c = beta * tau) :
    n ∣ tau ∨ (n % 4 = 2 ∧ d % 2 = 1 ∧ tau % 2 = 1) := by
  have hdiv : n ∣ beta * tau := ⟨c, hcount.symm⟩
  have h2div : n ∣ 2 * tau := by
    have a : n ∣ 2 * beta * tau := by
      rw [Nat.mul_assoc]
      exact Nat.dvd_mul_left_of_dvd hdiv 2
    have b : n ∣ 2 * n * tau :=
      Nat.dvd_mul_right_of_dvd (Nat.dvd_mul_left n 2) tau
    have e : 2 * beta * tau + 2 * n * tau = n * d * tau + 2 * tau := by
      simpa only [Nat.add_mul] using congrArg (fun x => x * tau) hrel
    have z : n ∣ n * d * tau + 2 * tau := e ▸ Nat.dvd_add a b
    exact (Nat.dvd_add_iff_right (Nat.dvd_mul_right_of_dvd (Nat.dvd_mul_right n d) tau)).mpr z
  by_cases ht : n ∣ tau
  · exact Or.inl ht
  right
  let g := n.gcd beta
  have gn : g ∣ n := Nat.gcd_dvd_left n beta
  have gb : g ∣ beta := Nat.gcd_dvd_right n beta
  have gsum : g ∣ n * d + 2 := hrel ▸ Nat.dvd_add
    (Nat.dvd_mul_left_of_dvd gb 2) (Nat.dvd_mul_left_of_dvd gn 2)
  have g2 : g ∣ 2 := (Nat.dvd_add_iff_right (Nat.dvd_mul_right_of_dvd gn d)).mpr gsum
  have gpos : 0 < g := Nat.gcd_pos_of_pos_left beta hn
  have gle : g ≤ 2 := Nat.le_of_dvd (by decide) g2
  have gne : g ≠ 1 := by
    intro h
    have hc : n.Coprime beta := h
    exact ht (hc.dvd_of_dvd_mul_left hdiv)
  have ge : g = 2 := by omega
  have hn2 : 2 ∣ n := ge ▸ gn
  have hb2 : 2 ∣ beta := ge ▸ gb
  have hnmod2 := Nat.dvd_iff_mod_eq_zero.mp hn2
  have hbmod2 := Nat.dvd_iff_mod_eq_zero.mp hb2
  have hnmod4 : n % 4 = 2 := by
    by_cases h : n % 4 = 2
    · exact h
    have h0 : n % 4 = 0 := by omega
    exact False.elim (ht (tree_divisibility_four n d beta tau c hn (Nat.dvd_iff_mod_eq_zero.mpr h0) hrel hcount))
  have hdmod : d % 2 = 1 := by
    by_cases h : d % 2 = 1
    · exact h
    have hd0 : d % 2 = 0 := by omega
    obtain ⟨a, ha⟩ := hn2
    obtain ⟨b, hb⟩ := Nat.dvd_iff_mod_eq_zero.mpr hd0
    have hprod : n * d = 4 * (a * b) := by
      rw [ha, hb]
      change (2 * a) * (2 * b) = (2 * 2) * (a * b)
      ac_rfl
    rw [hprod] at hrel
    omega
  refine ⟨hnmod4, hdmod, ?_⟩
  obtain ⟨a, ha⟩ := hn2
  have haodd : a % 2 = 1 := by omega
  obtain ⟨q, hq⟩ := h2div
  have htau : tau = a * q := by
    rw [ha, Nat.mul_assoc] at hq
    exact Nat.mul_left_cancel (by decide) hq
  by_cases h : tau % 2 = 1
  · exact h
  exfalso
  have hte : tau % 2 = 0 := by omega
  have hqe : q % 2 = 0 := by
    rw [htau, Nat.mul_mod, haodd, Nat.one_mul] at hte
    omega
  obtain ⟨s, hs⟩ := Nat.dvd_iff_mod_eq_zero.mpr hqe
  apply ht
  refine ⟨s, ?_⟩
  rw [htau, hs, ha]
  rw [← Nat.mul_assoc, Nat.mul_comm a 2]

#print axioms coprime_cycleRank_four
#print axioms tree_divisibility_four
#print axioms tree_divisibility_dichotomy
end TreeDivisibility43
