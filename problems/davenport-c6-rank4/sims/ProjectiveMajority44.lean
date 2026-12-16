import Std.Tactic

-- The integer second-moment inequality, with denominator 6 removed.
theorem capped_second_moment : ∀ z : Fin 13,
    6 * min z.val 2 + z.val*(z.val-1) >= 6*z.val := by decide

-- k distinct directions, r repeated, k+r positions after capping at two.
-- Three times the bound (including the six good-triple annihilators) > 3*169.
theorem large_support_score : ∀ k r : Fin 13,
    6 <= k.val -> 1 <= r.val -> r.val <= k.val -> k.val+r.val <= 12 ->
    3*(k.val+r.val)*(32-(k.val+r.val))+18 > 507+25*r.val := by decide

def sameRowTriples : List (List Nat) := (List.range 3).flatMap fun r =>
  [[4*r,4*r+1,4*r+2],[4*r,4*r+1,4*r+3],[4*r,4*r+2,4*r+3],[4*r+1,4*r+2,4*r+3]]
def crossTriples : List (List Nat) := (List.range 4).flatMap fun i =>
  (List.range 4).map fun j => [i,4+j,8+(i ^^^ j)]
def goodTriples := sameRowTriples ++ crossTriples

theorem good_count : goodTriples.length = 28 := by decide
theorem pair_completes : ∀ i j : Fin 12, i ≠ j ->
    goodTriples.any (fun t => t.contains i.val && t.contains j.val) = true := by decide

-- For p=5, after one and two known zero singletons, the upper
-- bounds with zero matched equal pairs contradict the lower bounds.
theorem rank3_after_first : 65 < 31+31+2*6 := by decide
theorem rank2_after_second : 13 < 6+2*6+1 := by decide

#print axioms capped_second_moment
#print axioms large_support_score
#print axioms good_count
#print axioms pair_completes
#print axioms rank3_after_first
#print axioms rank2_after_second
