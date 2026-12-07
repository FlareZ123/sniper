import Std

namespace C55BalancedRankThree23

-- The actual subspaces, rank axioms, quotient and graph constructions are
-- supplied by the analytic proof; this file checks the scalar and logical core.
theorem nullityOneUniquenessBound (d1 d2 i s r1 r2 ri rs : Nat)
    (h1 : r1 + 1 = d1) (h2 : r2 + 1 = d2) (hi : ri = i)
    (hd : s + i = d1 + d2) (hsub : rs + ri <= r1 + r2) :
    rs + 2 <= s := by omega

theorem loopLiftHole (ell c : Nat) (hell : 2 <= ell) (hc : 2 <= c)
    (hIndependentDual : ell + c <= 3) : False := by omega

theorem rankThreeSmallCocircuit (ell h d : Nat) (hH : ell + 2 <= h)
    (hDim : h + d = 6) : d <= 4 - ell := by omega

theorem loopThreeCircuitHyperplane (h i : Nat) (hi : 1 <= i)
    (hDimension : h + 2 = 6 + i) (hProper : h < 6) : h = 5 := by omega

theorem loopTwoCircuitHyperplane (h i : Nat) (hi : 2 <= i)
    (hDimension : h + 3 = 6 + i) (hProper : h < 6) : h = 5 := by omega

theorem twoPlaneDifference (k t : Nat) (hRankNullity : k + t = 2)
    (hSmallRank : k <= 1) (hN : t ≠ 1) : k = 0 := by omega

theorem sharedLiftEquality {M L : Type} (P Q : M -> Prop)
    (rankDiff : M -> M -> Nat) (l : L)
    (modEq : L -> M -> M -> Prop)
    (liftP : ∀ g, Q g -> ∃ f, P f ∧ modEq l f g)
    (liftQ : ∀ f, P f -> ∃ g, Q g ∧ modEq l f g)
    (small : ∀ f g, modEq l f g -> rankDiff f g <= 1)
    (noOne : ∀ f g, P f -> Q g -> rankDiff f g ≠ 1)
    (rankZero : ∀ f g, rankDiff f g = 0 -> f = g) : ∀ f, P f ↔ Q f := by
  intro f
  constructor
  · intro hp
    obtain ⟨g, hq, he⟩ := liftQ f hp
    have hs := small f g he
    have hn := noOne f g hp hq
    have hfg := rankZero f g (by omega)
    exact hfg.symm ▸ hq
  · intro hq
    obtain ⟨g, hp, he⟩ := liftP f hq
    have hs := small g f he
    have hn := noOne g f hp hq
    have hgf := rankZero g f (by omega)
    exact hgf ▸ hp

theorem threePlaneCircuitImpossible {B H : Type} (contained : B -> H -> Prop)
    (h1 h2 h3 : H) (inC : B -> Prop)
    (unique : ∀ a b, inC a -> inC b -> a = b)
    (first : ∃ a, inC a ∧ contained a h1)
    (second : ∃ a, inC a ∧ contained a h2)
    (third : ∃ a, inC a ∧ contained a h3)
    (empty : ∀ a, contained a h1 -> contained a h2 -> contained a h3 -> False) : False := by
  obtain ⟨a, ha, ha1⟩ := first
  obtain ⟨b, hb, hb2⟩ := second
  obtain ⟨c, hc, hc3⟩ := third
  have hab := unique a b ha hb
  have hac := unique a c ha hc
  exact empty a ha1 (hab.symm ▸ hb2) (hac.symm ▸ hc3)

-- If a common nonzero vector lies in every nonzero orbit of an invertible
-- right action, each such orbit is all nonzero vectors.
theorem orbitTransitive {V D : Type} (nz : V -> Prop) (act : V -> D -> V)
    (inv : D -> D) (mul : D -> D -> D) (u : V)
    (_hu : nz u) (reach : ∀ v, nz v -> ∃ a, act v a = u)
    (undo : ∀ v a, act (act v a) (inv a) = v)
    (assoc : ∀ v a b, act (act v a) b = act v (mul a b)) :
    ∀ v w, nz v -> nz w -> ∃ a, act v a = w := by
  intro v w hv hw
  obtain ⟨a, ha⟩ := reach v hv
  obtain ⟨b, hb⟩ := reach w hw
  refine ⟨mul a (inv b), ?_⟩
  rw [← assoc, ha, ← hb, undo]

#print axioms nullityOneUniquenessBound
#print axioms loopLiftHole
#print axioms rankThreeSmallCocircuit
#print axioms loopThreeCircuitHyperplane
#print axioms loopTwoCircuitHyperplane
#print axioms twoPlaneDifference
#print axioms sharedLiftEquality
#print axioms threePlaneCircuitImpossible
#print axioms orbitTransitive
end C55BalancedRankThree23
