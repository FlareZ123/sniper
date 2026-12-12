import Std
namespace Star87

def PairEq (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem pair_cancel_left {a b c : Nat} (h : PairEq a b c b) : a = c := by
  unfold PairEq at h
  omega

theorem pair_cancel_middle {a b c : Nat} (h : PairEq a b b c) : a = c := by
  unfold PairEq at h
  omega

theorem private_parity (a b c d e f : Nat) (gb gc g2 g3 : Bool)
    (h12 : PairEq a b b c) (h23 : PairEq b c c d)
    (hb : PairEq a (if gb then c else b) c d)
    (hc : PairEq a (if gc then c else b) c d)
    (h2 : PairEq b (if g2 then d else c) d e)
    (h3 : PairEq c (if g3 then e else d) e f)
    (up2 : gb = false → g2 = false) (up3 : gb = false → g3 = false)
    (hn : ¬ (a = b ∧ b = c ∧ c = d ∧ d = e ∧ e = f)) :
    a = c ∧ c = e ∧ b = d ∧ d = f ∧ a ≠ b ∧ gb = false ∧ gc = false := by
  have hac := pair_cancel_middle h12
  have hbd := pair_cancel_middle h23
  have hab : a ≠ b := by
    intro eq
    apply hn
    have he : d = e := by
      cases g2 <;> simp [PairEq] at h2 <;> omega
    have hf : e = f := by
      cases g3 <;> simp [PairEq] at h3 <;> omega
    omega
  have hgb : gb = false := by
    cases gb <;> simp [PairEq] at hb ⊢ <;> omega
  have hgc : gc = false := by
    cases gc <;> simp [PairEq] at hc ⊢ <;> omega
  have hg2 := up2 hgb
  have hg3 := up3 hgb
  have hce : c = e := by
    simp [hg2, PairEq] at h2
    rcases h2 with h|h <;> omega
  have hdf : d = f := by
    simp [hg3, PairEq] at h3
    rcases h3 with h|h <;> omega
  exact ⟨hac,hce,hbd,hdf,hab,hgb,hgc⟩

def cost (exact : Bool) : Nat := if exact then 1 else 2
def extra (e1 e2 e3 : Bool) : Nat := if e1 || e2 || e3 then 0 else 1
def centerCost (x1 x2 x3 e1 e2 e3 : Bool) : Nat :=
  cost x1 + cost x2 + cost x3 + extra e1 e2 e3

theorem center_lower (x1 x2 x3 e1 e2 e3 : Bool) (k1 k2 k3 k0 : Nat)
    (h1 : cost x1 ≤ k1) (h2 : cost x2 ≤ k2) (h3 : cost x3 ≤ k3)
    (hunit : k0 = 0 → k1 = cost x1 → k2 = cost x2 → k3 = cost x3 →
      (e1 || e2 || e3) = true) :
    centerCost x1 x2 x3 e1 e2 e3 ≤ k1+k2+k3+k0 := by
  unfold centerCost extra
  split
  · omega
  · rename_i h
    by_cases hn : cost x1 + cost x2 + cost x3 + 1 ≤ k1+k2+k3+k0
    · exact hn
    · exfalso
      have hk0 : k0 = 0 := by omega
      have hk1 : k1 = cost x1 := by omega
      have hk2 : k2 = cost x2 := by omega
      have hk3 : k3 = cost x3 := by omega
      exact h (hunit hk0 hk1 hk2 hk3)

theorem at_least_one_exact (x1 x2 x3 e1 e2 e3 : Bool)
    (h : centerCost x1 x2 x3 e1 e2 e3 ≤ 5) : (x1 || x2 || x3) = true := by
  cases x1 <;> cases x2 <;> cases x3 <;> cases e1 <;> cases e2 <;> cases e3 <;>
    simp_all [centerCost, cost, extra]

theorem center_only_at_most_one_deficit (x1 x2 x3 : Bool)
    (h : centerCost x1 x2 x3 false false false ≤ 5) :
    (x1 = true ∧ x2 = true) ∨ (x1 = true ∧ x3 = true) ∨ (x2 = true ∧ x3 = true) := by
  cases x1 <;> cases x2 <;> cases x3 <;> simp_all [centerCost, cost, extra]

theorem center_only_exactly_one_deficit (x1 x2 x3 : Bool)
    (h : centerCost x1 x2 x3 false false false ≤ 5)
    (hno : ¬ (x1 = true ∧ x2 = true ∧ x3 = true)) :
    centerCost x1 x2 x3 false false false = 5 := by
  cases x1 <;> cases x2 <;> cases x3 <;> simp_all [centerCost, cost, extra]

theorem two_deficits_min_five (e1 e2 e3 : Bool) :
    5 ≤ centerCost false false true e1 e2 e3 := by
  cases e1 <;> cases e2 <;> cases e3 <;> decide

theorem all_exact_center_only : centerCost true true true false false false = 4 := by decide

theorem scalar_five_conflict (r4 r5 s : Nat) (hne : r4 ≠ r5) :
    ¬ PairEq r4 s r5 r5 := by
  unfold PairEq
  omega

#print axioms pair_cancel_left
#print axioms pair_cancel_middle
#print axioms private_parity
#print axioms center_lower
#print axioms at_least_one_exact
#print axioms center_only_at_most_one_deficit
#print axioms center_only_exactly_one_deficit
#print axioms two_deficits_min_five
#print axioms all_exact_center_only
#print axioms scalar_five_conflict
end Star87
