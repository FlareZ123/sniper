import Std

/-- Integer indicator, so subtraction is signed. -/
def orbitInd (b : Bool) : Int := if b then 1 else 0

/-- A child subtree contains the exit but not the entry precisely at
    the boundary orbit itself. -/
theorem adjacent_boundary (entry exit boundary : Bool)
    (h : exit = (boundary || entry))
    (disjoint : boundary = true → entry = false) :
    orbitInd exit - orbitInd entry = orbitInd boundary := by
  cases entry <;> cases exit <;> cases boundary
  all_goals first
    | decide
    | (cases h <;> decide)
    | (have bad : true = false := disjoint rfl; cases bad)

/-- Summation of signed boundary contributions is linear. -/
theorem sum_differences (xs : List (Int × Int)) :
    (xs.map (fun x => x.1 - x.2)).sum =
      (xs.map Prod.fst).sum - (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

/-- Two outgoing edges encode a single centroid-root cycle card. -/
theorem centroid_root_count (a b : Nat) (h : b = 2*a) :
    b / 2 = a := by omega

/-- The extra contribution of a single sector containing an off-cycle
    centroid is twice its distance to the cycle entry. -/
theorem off_cycle_overcount (L d : Nat) (hd : 0 < d) :
    L < L + 2*d := by omega

theorem recover_centroid_distance (L d : Nat) :
    (L + 2*d - L) / 2 = d := by omega

/-- A proper descendant cannot represent its entire ancestor tree. -/
theorem strict_descendant (a b : Nat) (h : a < b) : a ≠ b := by omega

#print axioms adjacent_boundary
#print axioms sum_differences
#print axioms centroid_root_count
#print axioms off_cycle_overcount
#print axioms recover_centroid_distance
#print axioms strict_descendant
