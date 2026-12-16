import Std

/-! Core certificates for the all-degree and finite-segment classification.
The manuscript supplies the purely inseparable polynomial-factor lemma.  Here
`cross` is its exact support consequence, and the two linear equations are
the residue components of the inverse image of (X^p-a)(X-1). -/
namespace Agent45

-- A repeated residue forces all available indices in other residues.
def Cross (p n : Nat) (s : Nat → Prop) : Prop :=
  ∀ i j k, i ≤ n → j ≤ n → k ≤ n → s i → s j → i ≠ j →
    i % p = j % p → k % p ≠ i % p → s k

theorem finite_support_dichotomy (p n : Nat) (hp : 2 ≤ p)
    (s : Nat → Prop) (cross : Cross p n s) :
    (∀ i j, i ≤ n → j ≤ n → s i → s j → i % p = j % p → i = j) ∨
    (∀ k, k ≤ n → s k) := by
  classical
  by_cases h : ∀ i j, i ≤ n → j ≤ n → s i → s j → i % p = j % p → i = j
  · exact Or.inl h
  · right
    simp only [Classical.not_forall] at h
    obtain ⟨i,j,hi,hj,hsi,hsj,he,hne⟩ := h
    intro k hk
    by_cases hkr : k % p = i % p
    · have hpn : p ≤ n := by
        apply Classical.byContradiction
        intro hn
        have hi' : i % p = i := Nat.mod_eq_of_lt (by omega)
        have hj' : j % p = j := Nat.mod_eq_of_lt (by omega)
        omega
      by_cases hn : n = p
      · have hb : ∀ a, a ≤ p → a % p = 0 ∨ a % p = a := by
          intro a ha
          by_cases h : a = p
          · left; simp [h]
          · right; exact Nat.mod_eq_of_lt (by omega)
        have h0 : i % p = 0 := by
          apply Classical.byContradiction
          intro h0
          have hj0 : j % p ≠ 0 := by omega
          rcases hb i (by omega) with hh|hh <;> rcases hb j (by omega) with hh'|hh' <;> omega
        have hpairs : ∀ a, a ≤ p → a % p = 0 → a = 0 ∨ a = p := by
          intro a ha hr
          by_cases h : a = p
          · exact Or.inr h
          · left
            have hm : a % p = a := Nat.mod_eq_of_lt (by omega)
            omega
        rcases hpairs i (by omega) h0 with h1|h1 <;>
          rcases hpairs j (by omega) (by omega) with h2|h2 <;>
          rcases hpairs k (by omega) (by omega) with h3|h3 <;>
          subst_vars <;> first | contradiction | assumption
      · have h1p : 1 < p := by omega
        have h1 : 1 % p = 1 := Nat.mod_eq_of_lt h1p
        have h0 : 0 % p = 0 := by simp
        by_cases hr : i % p = 0
        · have hs1 := cross i j 1 hi hj (by omega) hsi hsj hne he (by omega)
          have hpp : (1+p) % p = 1 := by
            rw [Nat.add_mod_right]; exact h1
          have hs2 := cross i j (1+p) hi hj (by omega) hsi hsj hne he (by omega)
          exact cross 1 (1+p) k (by omega) (by omega) hk hs1 hs2 (by omega) (by omega) (by omega)
        · have hs0 := cross i j 0 hi hj (by omega) hsi hsj hne he (by omega)
          have hpp : p % p = 0 := by simp
          have hsp := cross i j p hi hj hpn hsi hsj hne he (by omega)
          exact cross 0 p k (by omega) hpn hk hs0 hsp (by omega) (by omega) (by omega)
    · exact cross i j k hi hj hk hsi hsj hne he hkr

-- The finite lemma is sufficient for the infinite support dichotomy.
theorem infinite_support_dichotomy (p : Nat) (hp : 2 ≤ p)
    (s : Nat → Prop) (cross : ∀ n, Cross p n s) :
    (∀ i j, s i → s j → i % p = j % p → i = j) ∨ (∀ k, s k) := by
  classical
  by_cases h : ∀ i j, s i → s j → i % p = j % p → i = j
  · exact Or.inl h
  · simp only [Classical.not_forall] at h
    obtain ⟨i,j,hi,hj,he,hn⟩ := h
    right
    intro k
    let n := i+j+k
    rcases finite_support_dichotomy p n hp s (cross n) with hf|ha
    · exact False.elim (hn (hf i j (by dsimp [n]; omega) (by dsimp [n]; omega) hi hj he))
    · exact ha k (by dsimp [n]; omega)

open Lean.Grind
variable {F : Type} [Field F]

-- If the two linear residue components of the inverse image vanish
-- at a common Y, their coefficient ratios agree. All quantities are
-- the literal four coefficients after clearing nonzero denominators.
theorem two_blocks_common_ratio (a y g0 g1 gp gp1 : F)
    (ha : a ≠ 0) (h0 : y*g0 = a*gp) (h1 : y*g1 = a*gp1) :
    gp1*g0 = gp*g1 := by
  have h : a*(gp1*g0-gp*g1)=0 := by grind
  have hz := (Field.of_mul_eq_zero h).resolve_left ha
  grind

-- Neighboring cross-products force one common ratio on every index
-- where both k and k+p are available.
theorem common_ratio_prefix (p n : Nat) (g : Nat → F) (c : F)
    (hnz : ∀ k, k ≤ n → g k ≠ 0)
    (hbase : g p = c*g 0)
    (hcross : ∀ k, k+p+1 ≤ n → g (k+p+1)*g k = g (k+p)*g (k+1)) :
    ∀ k, k+p ≤ n → g (k+p)=c*g k := by
  intro k
  induction k with
  | zero => intro _; simpa using hbase
  | succ k ih =>
    intro hk
    have hb : k+p ≤ n := by omega
    have hx : k+p+1 ≤ n := by omega
    have h := hcross k hx
    have hy := ih hb
    have hne := hnz k (by omega)
    have he : g (k+1+p)*g k = (c*g (k+1))*g k := by
      have hh : k+1+p = k+p+1 := by omega
      rw [hh, h, hy]
      grind
    have hm : (g (k+1+p)-c*g (k+1))*g k=0 := by grind
    have hz := (Field.of_mul_eq_zero hm).resolve_right hne
    grind

-- A finite sequence satisfying a common ratio has the canonical global
-- extension given by its first p values and the quotient/remainder.
def extend (p : Nat) (g : Nat → F) (c : F) (k : Nat) : F :=
  g (k % p) * c^(k/p)

theorem extend_period (p : Nat) (hp : 0 < p) (g : Nat → F) (c : F) (k : Nat) :
    extend p g c (k+p)=c*extend p g c k := by
  unfold extend
  rw [Nat.add_mod_right, Nat.add_div_right k hp]
  rw [Semiring.pow_succ]
  grind

theorem extend_matches_prefix (p n : Nat) (hp : 0 < p) (g : Nat → F) (c : F)
    (hrec : ∀ k, k+p ≤ n → g (k+p)=c*g k) :
    ∀ k, k ≤ n → extend p g c k = g k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hk
    by_cases hs : k < p
    · unfold extend
      rw [Nat.mod_eq_of_lt hs, Nat.div_eq_of_lt hs, Semiring.pow_zero, Semiring.mul_one]
    · have hkp : k-p+p=k := by omega
      have hlt : k-p<k := by omega
      have hle : k-p≤n := by omega
      have hr := hrec (k-p) (by omega)
      have he := extend_period p hp g c (k-p)
      rw [hkp, ih (k-p) hlt hle] at he
      rw [hkp] at hr
      exact he.trans hr.symm

#print axioms finite_support_dichotomy
#print axioms infinite_support_dichotomy
#print axioms two_blocks_common_ratio
#print axioms common_ratio_prefix
#print axioms extend_period
#print axioms extend_matches_prefix
end Agent45
