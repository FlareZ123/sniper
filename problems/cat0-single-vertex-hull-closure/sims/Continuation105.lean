import Std

theorem outerTightDominates (a b g : Rat) (h : a+b=0)
    (ha : 0 ≤ g+a) (hb : 0 ≤ g+b) : a ≤ g ∧ -a ≤ g := by
  grind

theorem innerTightDominates (a b g : Rat) (h : a+b=0)
    (ha : g+a ≤ 0) (hb : g+b ≤ 0) : g ≤ a ∧ g ≤ -a := by
  grind

theorem outerZeroTie (a b g : Rat) (h : a+b=0)
    (_ha : 0 ≤ g+a) (_hb : 0 ≤ g+b) (he : g = a ∨ g = -a) :
    g+a=0 ∨ g+b=0 := by
  grind

theorem innerZeroTie (a b g : Rat) (h : a+b=0)
    (_ha : g+a ≤ 0) (_hb : g+b ≤ 0) (he : g = a ∨ g = -a) :
    g+a=0 ∨ g+b=0 := by
  grind

theorem minEnergyPropagation (estar epair ein : Rat) (hm : estar ≤ epair)
    (hi : epair ≤ ein) (he : ein = estar) : epair = estar := by
  grind

#print axioms outerTightDominates
#print axioms innerTightDominates
#print axioms outerZeroTie
#print axioms innerZeroTie
#print axioms minEnergyPropagation
