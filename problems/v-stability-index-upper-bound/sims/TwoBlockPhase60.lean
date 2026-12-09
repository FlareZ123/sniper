import Std

/-! Independent integer-cap, one-way transfer, and rectangle lemmas for the
    two-mixed Artinian phase extension. No Mathlib or extra axioms. The
    monomial capacity and cyclic zero-sum interpretation is analytic. -/
set_option linter.unusedSimpArgs false
namespace TwoBlockPhase60

def cap (d r z : Int) : Int := (z-r+d-1)/d

def CapSpec (d r z c : Int) : Prop := d*(c-1) < z-r ∧ z-r ≤ d*c

theorem cap_spec (d r z : Int) (hd : 0 < d) : CapSpec d r z (cap d r z) := by
  have h := Int.mul_ediv_add_emod (z-r+d-1) d
  have hlo := Int.emod_nonneg (z-r+d-1) (show d ≠ 0 by omega)
  have hhi := Int.emod_lt_of_pos (z-r+d-1) hd
  unfold CapSpec cap
  rw [Int.mul_sub, Int.mul_one]
  omega

theorem cap_unique (d r z a b : Int) (hd : 0 < d)
    (ha : CapSpec d r z a) (hb : CapSpec d r z b) : a = b := by
  unfold CapSpec at ha hb
  by_cases he : a=b
  · exact he
  · have ht : a<b ∨ b<a := by omega
    rcases ht with h | h
    · have h' : a ≤ b-1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ d by omega)
      omega
    · have h' : b ≤ a-1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ d by omega)
      omega

theorem cap_mono (d r z z' : Int) (hd : 0 < d) (hz : z ≤ z') :
    cap d r z ≤ cap d r z' := by
  have h1 := cap_spec d r z hd
  have h2 := cap_spec d r z' hd
  unfold CapSpec at h1 h2
  by_cases h : cap d r z ≤ cap d r z'
  · exact h
  · have h' : cap d r z' ≤ cap d r z - 1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ d by omega)
    omega

theorem cap_period (d r z delta : Int) (hd : 0 < d) :
    cap d r (z+d*delta) = cap d r z+delta := by
  unfold cap
  have he : z+d*delta-r+d-1 = (z-r+d-1)+d*delta := by omega
  rw [he, Int.add_mul_ediv_left _ _ (show d ≠ 0 by omega)]

-- The exact hit equation uses the cap itself, including c=0 at a pure carry.
def Hit (d r z : Int) : Prop := z-r = d*(cap d r z-1)+1

theorem hit_period (d r z delta : Int) (hd : 0 < d) :
    Hit d r (z+d*delta) ↔ Hit d r z := by
  unfold Hit
  rw [cap_period d r z delta hd]
  have h : d*(cap d r z+delta-1) = d*(cap d r z-1)+d*delta := by
    rw [show cap d r z+delta-1 = (cap d r z-1)+delta by omega, Int.mul_add]
  rw [h]
  omega

-- A zero cap increase across an arm prevents a positive integral cap shift
-- of size no larger than that arm's exponent increase.
theorem zero_arm_no_positive_shift (d r z z' delta : Int)
    (hd : 0 < d) (hcap : cap d r z' = cap d r z) (hshift : d*delta ≤ z'-z) : delta ≤ 0 := by
  have h1 := cap_spec d r z hd
  have h2 := cap_spec d r z' hd
  unfold CapSpec at h1 h2
  rw [hcap] at h2
  rw [Int.mul_sub, Int.mul_one] at h1
  by_cases h : delta ≤ 0
  · exact h
  · have hm := Int.mul_le_mul_of_nonneg_left (show 1 ≤ delta by omega) (show 0 ≤ d by omega)
    rw [Int.mul_one] at hm
    omega

-- For Q=2 the sum of the beta weights on shared rows is g; each
-- shared beta lies strictly between 0 and g. A congruence with an
-- arbitrary inverse multiplier mu then gives a nonpositive shift.
theorem shared_phase_nonpos (g beta mu alpha delta : Int)
    (hg : 0 < g) (_hb : 0 ≤ beta) (hbg : beta < g)
    (hm : 0 ≤ mu) (ha : 0 ≤ alpha) (he : beta-mu*alpha=g*delta) : delta ≤ 0 := by
  have hma := Int.mul_nonneg hm ha
  by_cases hn : delta ≤ 0
  · exact hn
  · have hm' := Int.mul_le_mul_of_nonneg_left (show 1 ≤ delta by omega) (show 0 ≤ g by omega)
    rw [Int.mul_one] at hm'
    omega

theorem shared_cap_nonincrease (d r z g beta mu alpha delta : Int)
    (hd : 0 < d) (hg : 0 < g) (hb : 0 ≤ beta) (hbg : beta < g)
    (hm : 0 ≤ mu) (ha : 0 ≤ alpha) (he : beta-mu*alpha=g*delta) :
    cap d r (z+d*delta) ≤ cap d r z := by
  rw [cap_period d r z delta hd]
  have h := shared_phase_nonpos g beta mu alpha delta hg hb hbg hm ha he
  omega

-- Exact cap formulas and hit parities at the unique v-exclusive row.
theorem cap_half_low (m b e : Int) (hm : 0 < m) (he : e=0 ∨ e=1) :
    cap (2*m) (m-1) ((2*b+e)*m) = b+e := by
  apply cap_unique _ _ _ _ _ (by omega) (cap_spec _ _ _ (by omega))
  unfold CapSpec
  rcases he with rfl | rfl <;> simp [Int.add_mul, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_comm b m] <;>
    have h : 0 < m := hm <;> omega

theorem cap_half_high (m b e : Int) (hm : 0 < m) (he : e=0 ∨ e=1) :
    cap (2*m) (2*m-1) ((2*b+e)*m) = b := by
  apply cap_unique _ _ _ _ _ (by omega) (cap_spec _ _ _ (by omega))
  unfold CapSpec
  rcases he with rfl | rfl <;> simp [Int.add_mul, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_comm b m] <;>
    have h : 0 < m := hm <;> omega

theorem hit_half_low (m b e : Int) (hm : 0 < m) (he : e=0 ∨ e=1) :
    Hit (2*m) (m-1) ((2*b+e)*m) ↔ e=1 := by
  unfold Hit
  rw [cap_half_low m b e hm he]
  rcases he with rfl | rfl <;> simp [Int.add_mul, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_comm b m] <;> omega

theorem hit_half_high (m b e : Int) (hm : 0 < m) (he : e=0 ∨ e=1) :
    Hit (2*m) (2*m-1) ((2*b+e)*m) ↔ e=0 := by
  unfold Hit
  rw [cap_half_high m b e hm he]
  rcases he with rfl | rfl <;> simp [Int.add_mul, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_comm b m] <;> omega

-- Pigeonhole bound on a list of distinct residues; apply to partial sums
-- of a zero-sum-free sequence in the common subgroup of order g.
theorem distinct_prefix_bound (g : Nat) (xs : List Nat)
    (hn : xs.Nodup) (hr : ∀ x ∈ xs, x < g) : xs.length ≤ g := by
  have hsub : xs ⊆ List.range g := by
    intro x hx
    exact List.mem_range.mpr (hr x hx)
  simpa using hn.length_le_of_subset hsub

theorem zero_sum_free_block_bound (g a b : Nat) (xs : List Nat)
    (hlen : xs.length=a+b+1) (hn : xs.Nodup) (hr : ∀ x ∈ xs, x < g) : a+b+1≤g := by
  simpa [hlen] using distinct_prefix_bound g xs hn hr

-- Weighted rectangle: a,b are the floor block counts of an irreducible
-- witness. The t-maximum is no more than 2*b+1.
theorem rectangle (P g a b S T : Int) (hp : 2 ≤ P) (hb : 0 ≤ b)
    (hab : a+b+1 ≤ g) (hs : S ≤ P*(a+1)-1) (ht : T ≤ 2*b+1) : S+T ≤ g*P := by
  have hmul := Int.mul_le_mul_of_nonneg_left hab (show 0 ≤ P by omega)
  have hpb := Int.mul_le_mul_of_nonneg_right hp hb
  rw [Int.mul_comm P b] at hpb
  rw [Int.mul_add, Int.mul_add, Int.mul_one, Int.mul_comm P a, Int.mul_comm P b, Int.mul_comm P g] at hmul
  rw [Int.mul_add, Int.mul_one, Int.mul_comm P a] at hs
  omega

theorem rectangle_slack (P g a b S T e : Int) (hp : 2 ≤ P) (hb : 0 ≤ b)
    (hab : a+b+1 ≤ g) (hs : S ≤ P*(a+1)-1) (ht : T ≤ 2*b+1+e) : S+T ≤ g*P+e := by
  have h := rectangle P g a b S (T-e) hp hb hab hs (by omega)
  omega

-- For the third descent case, the unique maximum t state is v-exclusive,
-- not u-exclusive. Therefore the corrected staircase saving is >=2.
theorem descent_rectangle (P g a q S T k saving : Int)
    (hp : 2 ≤ P) (hq : 0 ≤ q) (hs : S ≤ P*(a+1)-1)
    (hstair : k ≤ S+T+1-saving) (hsave : 1 ≤ saving)
    (hcases : (a+q+1≤g ∧ T≤2*q+1) ∨
      (a+q+2≤g ∧ T≤2*q+2) ∨
      (a+q+1≤g ∧ T≤2*q+2 ∧ 2≤saving)) : k ≤ g*P := by
  rcases hcases with h | h | h
  · have hh := rectangle P g a q S T hp hq h.1 hs h.2
    omega
  · have hh := rectangle P g a (q+1) S T hp (by omega) (by omega) hs (by omega)
    omega
  · have hh := rectangle_slack P g a q S T 1 hp hq h.1 hs (by omega)
    omega

-- Blocker rectangles in the low/high half-residue cases.
theorem blocker_rectangle (P g a q S T : Int)
    (hp : 2 ≤ P) (hq : 0 ≤ q) (hs : S ≤ P*(a+1)-1)
    (hcases : (a+q+1≤g ∧ T≤2*q+2) ∨
      (0<q ∧ a+q≤g ∧ T≤2*q+2) ∨
      (a+q+1≤g ∧ T≤2*q+3)) : S+T ≤ g*P+3 := by
  rcases hcases with h | h | h
  · have hh := rectangle_slack P g a q S T 1 hp hq h.1 hs (by omega)
    omega
  · have hh := rectangle_slack P g a (q-1) S T 3 hp (by omega) (by omega) hs (by omega)
    omega
  · have hh := rectangle_slack P g a q S T 2 hp hq h.1 hs (by omega)
    omega

-- If the max s witness cannot perform the transfer, this shortfall gives
-- a uniform upper bound, which equals R under the phase condition.
theorem below_transfer_threshold (P g mu S T : Int)
    (hs : S < mu*P) (ht : T ≤ 2*g-1) : S+T ≤ mu*P+2*g-2 := by omega

theorem phase_condition (P g mu : Int) (h : 2*g-2 ≤ (g-mu)*P) :
    mu*P+2*g-2 ≤ g*P := by
  rw [Int.sub_mul] at h
  omega

theorem no_late_blockers (R K S T k n : Int)
    (hRK : R≤K) (hk : K≤k) (hn : 4≤n)
    (hrect : S+T≤K ∨ S+T≤R+3) (hstairs : k+2*n≤S+T+1) : False := by
  rcases hrect with h | h <;> omega

-- When P=Q=2, if neither directional exchange is available, both
-- count maxima have the corresponding strict threshold bounds.
theorem symmetric_below (mu lam S T : Int)
    (hs : S<2*mu) (ht : T<2*lam) : S+T≤2*(mu+lam)-2 := by omega

theorem symmetric_phase_condition (g mu lam : Int)
    (h : mu+lam≤g+1) : 2*(mu+lam)-2≤2*g := by omega

#print axioms cap_spec
#print axioms cap_unique
#print axioms cap_mono
#print axioms cap_period
#print axioms hit_period
#print axioms zero_arm_no_positive_shift
#print axioms shared_phase_nonpos
#print axioms shared_cap_nonincrease
#print axioms cap_half_low
#print axioms cap_half_high
#print axioms hit_half_low
#print axioms hit_half_high
#print axioms zero_sum_free_block_bound
#print axioms rectangle
#print axioms rectangle_slack
#print axioms descent_rectangle
#print axioms blocker_rectangle
#print axioms below_transfer_threshold
#print axioms phase_condition
#print axioms no_late_blockers
#print axioms symmetric_below
#print axioms symmetric_phase_condition
end TwoBlockPhase60
