import Std

namespace Mask50Closure91

-- A marked row has two internal actual tags and at most three incoming
-- sources. In the mixed branch r<=3. With u=4, the marked-charge lower
-- bound c>=6 cannot hold, even allowing zero-tag memberships.
theorem oddMarkedImpossible (r j x z : Nat)
    (hr : 2 <= r ∧ r <= 3) (hj : 2 <= j ∧ j <= 3)
    (hz : z + 1 <= r) (hc : 6 <= 4 + z)
    (hall : r = 3 → x = 0)
    (hzero : z = 2 → 4 = x + j) : False := by
  have hr3 : r = 3 := by omega
  have hz2 : z = 2 := by omega
  have hx := hall hr3
  have he := hzero hz2
  omega

-- The single path has both marked endpoints in the same group.
-- Number of good vertices in A is one more than in B. The total
-- saturated-centre independence number is even, all other paths/cycles
-- use even vertex counts, hence r is odd; there are two or three holes.
theorem evenMarkedCapacity (r hA hB a b : Nat)
    (hr : 2 <= r ∧ r <= 3) (hpar : r % 2 = 1)
    (hholes : hA + hB = r) (hA' : a + hA = 5)
    (hB' : b + hB = 5) (hcount : a = b + 1) :
    r = 3 ∧ hA = 1 ∧ hB = 2 ∧ a = 4 ∧ b = 3 := by omega

-- A same-group ordinary step a->b with two distinct image targets b,z
-- forces the image on ab to hit z and not v. If z were also hit by vb,
-- at saturated b the nonresidual leaves a and v must share its group.
-- The unique pair orientation at b then forces ab to hit v, impossible.
theorem noCommonOutneighbor {V : Type} (F : V → V → V → Prop)
    (G : V → V → V → Prop) (v a b z : V)
    (habz : F a b z) (hnot : ¬ F a b v) (hvaz : F v a b)
    (hone : F v a b → ¬ F v b a)
    (himga : F a b z → G b a z)
    (himgv : F v b z → G b v z)
    (hgroup : G b a z → G b v z → G b v a)
    (htourn : G b v a → ¬ F v b a → F a b v) :
    ¬ F v b z := by
  intro hvbz
  exact hnot (htourn (hgroup (himga habz) (himgv hvbz)) (hone hvaz))

-- Four good leaves on a path cannot form a directed 4-cycle if the
-- first and third ordinary steps have no common outneighbor.
theorem fourCycleImpossible {V : Type} (E : V → V → Prop)
    (a b c d : V) (hac : E a c ∨ E c a)
    (hbc : E b c) (hda : E d a)
    (hfirst : ∀ z, E a z → E b z → False)
    (hthird : ∀ z, E c z → E d z → False) : False := by
  rcases hac with h | h
  · exact hfirst c h hbc
  · exact hthird a h hda

-- At the source K5 the two distinct incoming hits at b from v,p
-- preclude any additional hit at b. In particular b must hit each of
-- the two remaining leaves q,z, because each pair has an orientation.
theorem forcedSecondTarget {V : Type} (E : V → V → Prop)
    (b q z : V) (hcapq : ¬ E q b) (hcapz : ¬ E z b)
    (hq : E q b ∨ E b q) (hz : E z b ∨ E b z) :
    E b q ∧ E b z := by
  exact ⟨hq.resolve_left hcapq, hz.resolve_left hcapz⟩

-- Counterexample threshold from the actual global ledger: K=4 gives
-- Q=16 and sum u=32-4B, not 16. The exact 2O+2H bound is at most that
-- total unless an additional restriction has been proved.
theorem actualTagBudget (O H B U : Nat)
    (htotal : U + 4*B = 32) (hmin : 2*O + 2*H <= U) :
    O + H + 2*B <= 16 := by omega

#print axioms oddMarkedImpossible
#print axioms evenMarkedCapacity
#print axioms noCommonOutneighbor
#print axioms fourCycleImpossible
#print axioms forcedSecondTarget
#print axioms actualTagBudget
end Mask50Closure91
