import Std

/-- All vertex orders of a K4 whose degree sequence is weakly increasing.
    For a nonconstant degree multiset, each unoriented monotone path has
    exactly one increasing orientation. -/
def k4MonotoneOrders (d : Fin 4 → Nat) :
    Finset (Equiv.Perm (Fin 4)) :=
  Finset.univ.filter fun p =>
    d (p 0) ≤ d (p 1) ∧
    d (p 1) ≤ d (p 2) ∧
    d (p 2) ≤ d (p 3)

def m14MatchingDegrees (i : Fin 4) : Nat :=
  if i.val < 2 then 28 else if i.val = 2 then 29 else 30

def m14StarDegrees (i : Fin 4) : Nat :=
  if i.val = 0 then 32 else if i.val = 1 then 31
  else if i.val = 2 then 29 else 27

theorem m14_matching_k4_has_two_monotone_paths :
    (k4MonotoneOrders m14MatchingDegrees).card = 2 := by
  decide

theorem m14_star_k4_has_one_monotone_path :
    (k4MonotoneOrders m14StarDegrees).card = 1 := by
  decide

#print axioms m14_matching_k4_has_two_monotone_paths
#print axioms m14_star_k4_has_one_monotone_path
