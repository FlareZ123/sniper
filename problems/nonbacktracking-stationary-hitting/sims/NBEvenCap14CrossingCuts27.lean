import Std

namespace NBEvenCap14CrossingCuts27

/-- Two crossing 4-cuts in a graph of edge-connectivity at least four
force the six inter-region multiplicities shown in the theorem. -/
theorem crossing_four_cut_counts (xy xz yw zw xw yz : Nat)
    (hA : xz + xw + yz + yw = 4)
    (hB : xy + xw + yz + zw = 4)
    (hX : xy + xz + xw >= 4)
    (hY : xy + yz + yw >= 4)
    (hZ : xz + yz + zw >= 4)
    (hW : xw + yw + zw >= 4) :
    xw = 0 /\ yz = 0 /\ xy = 2 /\ xz = 2 /\ yw = 2 /\ zw = 2 := by
  omega

/-- Full effective resistance of a path of resistance ell in the contracted
four-cycle after all other paths have been shortened to unit resistance. -/
def crossingResistance (ell : Rat) : Rat := 3 * ell / (3 + 5 * ell)

/-- Corresponding UST leverage (effective resistance divided by path length). -/
def crossingLeverage (ell : Rat) : Rat := 3 / (3 + 5 * ell)
def parallelResistance (r s : Rat) : Rat := r * s / (r + s)

def genericFourCutFloor : Rat := 1 / 3
def genericVirtualFloor : Rat := 6 / 17
def crossingAlternativeResistance : Rat := parallelResistance 1 (3 / 2)
def classBonusMultiplier : Rat := 43 / 200
def crossingClassBonusGain : Rat := classBonusMultiplier * (crossingAlternativeResistance - genericVirtualFloor)

theorem unit_path_resistance : crossingResistance 1 = 3 / 8 := by
  decide +kernel

theorem unit_path_leverage : crossingLeverage 1 = 3 / 8 := by
  decide +kernel

theorem strict_improvement_over_generic_unit_floor :
    crossingResistance 1 - genericFourCutFloor = 1 / 24 := by
  decide +kernel

theorem virtual_path_full_resistance : crossingResistance 2 = 6 / 13 := by
  decide +kernel

theorem crossing_alternative_resistance :
    crossingAlternativeResistance = 3 / 5 := by
  decide +kernel

theorem virtual_alternative_resistance_improves_generic_floor :
    crossingAlternativeResistance - genericVirtualFloor = 21 / 85 := by
  decide +kernel

theorem exact_series_class_bonus_gain : crossingClassBonusGain = 903 / 17000 := by
  decide +kernel

/-- Clearing positive denominators, the unit-path resistance floor is valid
for every integral path length at least one. -/
theorem unit_resistance_floor_crossmul (ell : Nat) (h : 1 <= ell) :
    3 * (3 + 5 * ell) <= 24 * ell := by
  omega

/-- The improved full-resistance bound is uniform for every integral
virtual-path length at least two. -/
theorem virtual_path_full_resistance_floor_crossmul (ell : Nat) (h : 2 <= ell) :
    6 * (3 + 5 * ell) <= 39 * ell := by
  omega

#print axioms crossing_four_cut_counts
#print axioms product_lower_bound
#print axioms region_deficit_floor
#print axioms region_deficit_plus_special_paths
#print axioms crossing_profile_constraint
#print axioms product_lower_bound
#print axioms region_deficit_plus_special_paths
#print axioms crossing_profile_constraint
#print axioms all_six_quotient_cuts
#print axioms opposite_pair_cut_size
#print axioms unit_path_resistance
#print axioms unit_path_leverage
#print axioms strict_improvement_over_generic_unit_floor
#print axioms virtual_path_full_resistance
#print axioms crossing_alternative_resistance
#print axioms virtual_alternative_resistance_improves_generic_floor
#print axioms exact_series_class_bonus_gain
#print axioms unit_resistance_floor_crossmul
#print axioms virtual_path_full_resistance_floor_crossmul

end NBEvenCap14CrossingCuts27
