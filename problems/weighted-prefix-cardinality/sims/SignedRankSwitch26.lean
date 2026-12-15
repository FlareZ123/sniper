import Std

/-! Finite integer inequalities in the signed-comparison rank-three
    switch. The analytic norm, core pressure and prefix-tree construction
    are mathematical dependencies, not kernel-formalized here. -/
namespace SignedRankSwitch26

/-- Virtual injection removes the negative part of the signed rank-two
    stock; the source rank-three count itself is nonnegative. -/
theorem corrected_rank_two (v f : Int) (hv : 0 ≤ v) :
    0 ≤ v + f + max 0 (-f) := by omega

theorem corrected_seed (f : Int) : 0 ≤ f + max 0 (-f) := by omega

/-- The signed tail at rank one can be negative, but only by the mass
    of the unique rank-zero axis. -/
theorem rank_one_tail (delta inject axis unit : Int)
    (hd : 0 ≤ delta) (hi : 0 ≤ inject) (ha : axis ≤ unit) :
    -unit ≤ delta + inject - axis := by omega

/-- Comparing to a signed tail with a controlled negative part. -/
theorem signed_tail_comparison (A B W E err neg afterA afterB : Int)
    (hE : 0 ≤ E) (hn : 0 ≤ neg) (hA : A ≤ B+E)
    (ha : afterA ≤ max 0 (A-W)+err)
    (hb : B-W ≤ afterB) (hbneg : -neg ≤ afterB) :
    afterA ≤ afterB+E+err+neg := by omega

/-- First overload repair, after the quadratic discriminant bound
    g >= d^2/4 has implied g >= 2*d-4. -/
theorem overload_mass (d g : Int) (hd : 1 ≤ d)
    (hg : 2*d-4 ≤ g) (hg0 : 0 ≤ g) :
    let x := max 0 (2-d)
    let y := g-2*max 0 (d-2)
    0 ≤ x ∧ 0 ≤ y ∧ 2*x+y = 4-2*d+g ∧ y ≤ g := by omega

theorem overload_tail (d g unit : Int) (hd : 1 ≤ d)
    (hg : 2*d-4 ≤ g) (hg0 : 0 ≤ g) (hu : 0 ≤ unit) :
    let x := max 0 (2-d)
    let y := g-2*max 0 (d-2)
    2*x*unit+y*unit = (4-2*d+g)*unit ∧ y*unit ≤ g*unit := by
  have h := overload_mass d g hd hg hg0
  dsimp at h ⊢
  constructor
  · rw [← Int.add_mul, h.2.2.1]
  · exact Int.mul_le_mul_of_nonneg_right h.2.2.2 hu

/-- Whole-unit payment after the small fractional residue. Protected
    tail mass and unused residue contribute only bounded local error. -/
theorem residue_then_bundle (T W guard rem residue u paid : Int)
    (hr : 0 ≤ residue)
    (hpay : min (W-rem) (T-guard-residue)-u ≤ paid) :
    min (W-rem) (T-guard)-u ≤ residue+paid := by omega

theorem whole_bundle_tail (T W guard rem u payTail : Int)
    (hp : 0 ≤ guard) (hr : 0 ≤ rem) (_hu : 0 ≤ u)
    (hpay : min (W-rem) (T-guard) - u ≤ payTail) :
    T-payTail ≤ max 0 (T-W) + guard+rem+u := by omega

theorem mixed_reset_loss (T W guard unit retained : Int)
    (hT : T-guard < W) (hp : guard ≤ unit) (hu : 0 ≤ unit)
    (hr : retained ≤ max 0 (T-W)+4*unit) :
    retained ≤ 5*unit := by omega

/-- A uniformly bounded accumulated discard leaves a positive slack
    and at least half the residual at low ranks before the switch. -/
theorem low_mass_signed (delta total discarded high : Int)
    (hd : 0 ≤ delta) (h1 : 4*discarded ≤ delta)
    (h2 : total ≥ 2*high+2*delta) :
    2*(total-discarded-high) ≥ total := by omega

/-- The binomial-versus-cubic comparison forces a constant gap. -/
theorem signed_switch (total Z delta low : Int)
    (h1 : 2*Z ≤ low) (h2 : low ≤ total) (h3 : total ≤ delta+Z) :
    Z ≤ delta ∧ total ≤ 2*delta := by omega

#print axioms corrected_rank_two
#print axioms corrected_seed
#print axioms rank_one_tail
#print axioms signed_tail_comparison
#print axioms overload_mass
#print axioms overload_tail
#print axioms residue_then_bundle
#print axioms whole_bundle_tail
#print axioms mixed_reset_loss
#print axioms low_mass_signed
#print axioms signed_switch
end SignedRankSwitch26
