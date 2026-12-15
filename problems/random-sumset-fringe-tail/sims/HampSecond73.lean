import HampRank73

namespace HampSecond73
open HampRank73

/-- In a selected support forest of t row vertices of degree three and c
components, the coordinate vertices number 2t+c. Nonleaf coordinates have
at least two incidences, so the number of degree-one coordinates is at least
 t+2c. A coefficient combination with nonzero row coefficients cannot cancel
any such leaf. This checks the arithmetic, not existence of the forest. -/
theorem forest_leaf_bound (t c v leaf : Nat)
    (hv : v = 2*t+c) (hleaf : leaf ≤ v)
    (hdeg : leaf + 2*(v-leaf) ≤ 3*t) : t+2*c ≤ leaf := by
  omega

/-- A nonzero collision has projected support at most four, while a forest
combination involving t rows and c components retains at least t+2c leaves. -/
theorem forest_collision_support (t c s : Nat) (ht : 0 < t)
    (hc : 0 < c) (hleaf : t+2*c ≤ s) (hs : s ≤ 4) :
    t ≤ 2 ∧ c=1 := by omega

theorem forest_triple_support (t c s : Nat) (ht : 0 < t)
    (hc : 0 < c) (hleaf : t+2*c ≤ s) (hs : s ≤ 3) :
    t=1 ∧ c=1 := by omega

/-- Output-group contribution identity. -/
theorem loss_add (a b : Nat) : maxLoss a + maxLoss b + 2*a*b = maxLoss (a+b) := by
  simp only [maxLoss, Nat.add_mul, Nat.mul_add]
  rw [Nat.mul_comm b a, Nat.mul_assoc]
  omega

theorem loss_partition_bound (ks : List Nat) :
    (ks.map maxLoss).sum ≤ maxLoss ks.sum := by
  induction ks with
  | nil => simp [maxLoss]
  | cons k ks ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := loss_add k ks.sum
    omega

/-- Positive parts a,b satisfy ab >= a+b-1. -/
theorem positive_product (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    a+b ≤ a*b+1 := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hb
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

/-- With at least two nonempty output groups, full-star total loss is below
r(r+1) by at least 2r-2. -/
theorem split_full_star (a : Nat) (ks : List Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ ks.sum) :
    maxLoss a + (ks.map maxLoss).sum + (2*(a+ks.sum)-2) ≤ maxLoss (a+ks.sum) := by
  have h := loss_partition_bound ks
  have he := loss_add a ks.sum
  have hp := positive_product a ks.sum ha hb
  have hm : 2*(a*ks.sum) = 2*a*ks.sum := by rw [Nat.mul_assoc]
  omega

/-- At rank three, given the classified rank-two maximal and loss-five
models, the only other old loss is <=4. A full-star nonmaximal case is
excluded by the output partition bound. -/
theorem rank_three_second (q l ell : Nat)
    (hq : q ≤ 2) (hl : l ≤ maxLoss q) (he : ell ≤ 6)
    (hcentral : q=2 → l=6 → ell=6 ∨ ell≤3)
    (hparallel : q=2 → l=5 → ell≤4)
    (hfull : ell=6 → l+ell=12 ∨ l+ell≤8) :
    l+ell=12 ∨ l+ell≤9 := by
  by_cases h0 : q=0
  · subst q; simp [maxLoss] at hl; omega
  by_cases h1 : q=1
  · subst q; simp [maxLoss] at hl; omega
  have h2 : q=2 := by omega
  subst q
  simp [maxLoss] at hl
  have h6 := hcentral rfl
  have h5 := hparallel rfl
  omega

/-- The nonmaximal sharp second-loss bound propagates from rank r to r+1.
The star and previous-rank alternatives are the exact hypotheses proved
by the structural argument. -/
theorem second_loss_step (r q l ell : Nat) (hr : 3 ≤ r)
    (hq : q ≤ r) (hl : l ≤ maxLoss q) (he : ell ≤ 2*(r+1))
    (hprev : q=r → l=maxLoss r ∨ l≤r*r)
    (hcentral : q=r → l=maxLoss r → ell=2*(r+1) ∨ ell≤3)
    (hfull : ell=2*(r+1) → l+ell=maxLoss (r+1) ∨ l+ell≤maxLoss (r+1)-2*r) :
    l+ell=maxLoss (r+1) ∨ l+ell≤(r+1)*(r+1) := by
  have hs : maxLoss (r+1) = maxLoss r + 2*(r+1) := maxLoss_succ r
  have hsq : (r+1)*(r+1) = r*r+2*r+1 := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega
  have hmr : maxLoss r = r*r+r := by simp [maxLoss, Nat.mul_add]
  by_cases eq : q=r
  · rcases hprev eq with hm | hn
    · rcases hcentral eq hm with h | h <;> omega
    · by_cases ef : ell=2*(r+1)
      · rcases hfull ef with h | h <;> omega
      · omega
  · have hq' : q < r := by omega
    obtain ⟨t, ht⟩ := Nat.exists_eq_succ_of_ne_zero (show r ≠ 0 by omega)
    have hbound := maxLoss_mono (show q ≤ t by omega)
    have h := maxLoss_succ t
    have ht' : t+1=r := by omega
    rw [ht'] at h
    omega

/-- Rank-r symmetric pairs plus their midpoint attain exactly r^2 loss:
2*choose(r,2) from distinct pair axes, and r from midpoint differences.
This is the arithmetic of that classification. -/
theorem midpoint_loss (r : Nat) : r*(r-1)+r = r*r := by
  cases r with
  | zero => simp
  | succ r => simp [Nat.succ_mul, Nat.mul_succ]

/-- Larger-cardinality exclusion for the new predicted-divot family k=r^2+2.
The inequality is equivalent to r^2-3r+1>0 for r>=3. -/
theorem square_family_exclusion (r : Nat) (hr : 3 ≤ r) :
    maxLoss (r+1) < 2*(r*r+2)-1 := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hr
  simp only [maxLoss, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem square_middle_witness_fits (r : Nat) (hr : 3 ≤ r) :
    2*r+4 ≤ r*r+3 := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hr
  simp only [Nat.add_mul, Nat.mul_add]
  omega

#print axioms forest_leaf_bound
#print axioms forest_collision_support
#print axioms forest_triple_support
#print axioms loss_partition_bound
#print axioms split_full_star
#print axioms rank_three_second
#print axioms second_loss_step
#print axioms midpoint_loss
#print axioms square_family_exclusion
#print axioms square_middle_witness_fits
end HampSecond73
