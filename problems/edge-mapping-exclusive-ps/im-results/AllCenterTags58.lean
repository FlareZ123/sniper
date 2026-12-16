import Std

namespace AllCenterTags58

-- Group c a b means a,b lie in one local saturated five-clique at c.
-- In particular Group c a a means that a is a nonresidual leaf at c.
variable {V : Type} (Group Hit : V → V → V → Prop)

def Extra (v a b : V) : Prop := Group a v b ∧ v ≠ b ∧ ¬ Hit a v b

def Unmatched (v a b : V) : Prop := Extra Group Hit v a b ∧ ¬ Extra Group Hit v b a

def Tagged (v a b : V) : Prop := Hit a b v ∧ Group a b b ∧ ¬ Group b a a

-- Every unmatched extra, for every center (including deficient centers),
-- is exactly one image slot on an edge residual at its target center and
-- nonresidual at its source leaf. The inverse uses the same ordered triple.
theorem exactTag (v a b : V)
    (symHit : ∀ c d e, Hit c d e → Hit d c e)
    (distinctHit : ∀ c d e, Hit c d e → e ≠ c ∧ e ≠ d)
    (symGroup : ∀ c d e, Group c d e → Group c e d)
    (selfGroup : ∀ c d e, Group c d e → Group c e e)
    (closedGroup : ∀ c d e, Group c d d → Hit c d e → Group c d e)
    (uniqueHit : ∀ c d e, Group c d e → d ≠ e →
      (Hit c d e ∨ Hit c e d) ∧ ¬ (Hit c d e ∧ Hit c e d)) :
    Unmatched Group Hit v a b ↔ Tagged Group Hit v a b := by
  constructor
  · rintro ⟨⟨hg, hne, hnh⟩, hno⟩
    have hp := uniqueHit a v b hg hne
    have hhit : Hit a b v := by
      rcases hp.1 with h | h
      · exact False.elim (hnh h)
      · exact h
    refine ⟨hhit, selfGroup a v b hg, ?_⟩
    intro hnon
    have hs := symHit a b v hhit
    have hgrp := symGroup b a v (closedGroup b a v hnon hs)
    have hna := (distinctHit a b v hhit).1
    have huniq := (uniqueHit b v a hgrp hna).2
    exact hno ⟨hgrp, hna, fun h => huniq ⟨h,hs⟩⟩
  · rintro ⟨hhit, hnon, hr⟩
    have hg := symGroup a b v (closedGroup a b v hnon hhit)
    have hn := (distinctHit a b v hhit).2
    have hu := (uniqueHit a v b hg hn).2
    exact ⟨⟨hg,hn,fun h => hu ⟨h,hhit⟩⟩, fun h => hr (selfGroup b v a h.1)⟩

-- If a mixed paired cycle uses all of the pure five-group on one side,
-- its other side uses r leaves of the exceptional c-group and 5-r of
-- another five-group. All nonempty cycle remainders must have size >=3.
theorem mixedCycleRemainder (c r : Nat) (hc : c = 3 ∨ c = 4)
    (hr : 1 ≤ r ∧ r ≤ c)
    (hremC : c-r = 0 ∨ 3 ≤ c-r)
    (hremG : r = 0 ∨ 3 ≤ r) : r = c := by omega

-- The all-saturated residual leaf case, two k=1 centers: each shared
-- leaf has two memberships and cannot be an external source twice.
theorem twoCleanParity (r e u : Nat) (hr : r ≤ 2) (he : e ≤ 1)
    (hue : u = r+e) (even : u % 2 = 0)
    (hzero : r=0 → e=0) : u ≤ 2 := by omega

-- One-way residual edge: every shared leaf receives one internal tag
-- from the clean tournament; the other center cannot send to it from
-- its deficient source, so at most two internal tags there.
theorem asymmetricShared (i u : Nat) (hi : 1 ≤ i ∧ i ≤ 2)
    (hu : u=i+1) (even : u%2=0) : u=2 := by omega

-- Mutual residual edge, two shared and two unique saturated leaves.
-- e0 counts odd unexposed saturated vertices. The two shared leaves
-- receive at least two internal tags in total (one per K4).
theorem mutualCase (u1 u2 v1 v2 w i1 i2 e1 e2 e3 e4 e0 : Nat)
    (hB : u1+u2+v1+v2+w ≤ 8)
    (hE1 : e1 ≤ 1) (hE2 : e2 ≤ 1) (hE3 : e3 ≤ 1) (hE4 : e4 ≤ 1)
    (hU1 : 2+2*e1 ≤ u1) (hU2 : 2+2*e2 ≤ u2)
    (hW : 4*e0 ≤ w)
    (hi1 : i1 ≤ v1) (hi2 : i2 ≤ v2) (hi : 2 ≤ i1+i2)
    (hv1 : e3=0 ∨ (v1=2 ∧ i1=0) ∨ 4≤v1)
    (hv2 : e4=0 ∨ (v2=2 ∧ i2=0) ∨ 4≤v2) :
    e1+e2+e3+e4+e0 ≤ 1 := by omega

-- Parity of intrinsic total deficit and number of odd vertices turns
-- at most one extra odd saturated site into K>=O when K=2.
theorem deficitTwo (d s O : Nat) (hd : d≤2) (hs : s≤1)
    (hO : O=d+s) (hpar : O%2=0) : O≤2 := by omega

#print axioms exactTag
#print axioms mixedCycleRemainder
#print axioms twoCleanParity
#print axioms asymmetricShared
#print axioms mutualCase
#print axioms deficitTwo

end AllCenterTags58
