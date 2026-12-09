import Std

namespace ElevenWeightedEmpty56

/-- The classical 11-point profiles contribute 0, 5 or 15 pairs.
    A size-11 slice with at most three extra unordered collisions must
    therefore be unweighted if all its profiles are classical. -/
theorem classical_collision (a b c : Nat) (hc : c ≤ 3)
    (h : 5*a + 15*b = 55 + 11*c) : c = 0 := by omega

/-- Each of the two classical high-count directions has six points. -/
theorem three_B_impossible (c : Nat) (hc : c ≤ 3) :
    3*6 > 11 + 3 + c := by omega

/-- In a line arrangement in the exceptional slice, even one low-residue
    profile supplies a mass-11 line rather than a mass-7 centre line. -/
theorem exceptional_low (r c : Nat) (hr : 1 ≤ r) (hr' : r ≤ 5)
    (hc : c ≤ 3) : 11*r + 7*(5-r) > 22 + 10 + c := by omega

theorem exceptional_six (c : Nat) (hc : c ≤ 3) :
    6*7 > 22 + 15 + c := by omega

theorem exceptional_concurrent (w : Nat) (hw : w ≤ 3) :
    5*7 > 22 + 4*w := by omega

/-- Pair count on an unweighted slice with two B-directions. -/
theorem five_A_two_B (a b : Nat) (ha : a ≤ 5) (hb : b ≤ 2)
    (h : 5*a + 15*b = 55) : a = 5 ∧ b = 2 := by omega

/-- At the plane-blocking boundary w_u ≤ 6; the normal defect is at
    least W. At e=8 its extra over W would be at most four. -/
theorem excess_upper (e j d : Nat) (hj : j ≤ 6)
    (h : 84 + 11*e ≤ d) (hd : d + 44*e ≤ 11*(42+j)) : e ≤ 8 := by omega

theorem excess_eight_extra (j d : Nat) (hj : j ≤ 6)
    (h : 172 ≤ d) (hd : d + 44*8 ≤ 11*(42+j)) : d - 172 ≤ 4 := by omega

theorem intermediate_cost : ∀ i : Fin 6, i.val > 0 →
    i.val * (6-i.val) ≥ 5 := by decide
theorem full_weight_not_divisible : 172 % 6 ≠ 0 := by decide

/-- For D+6c*x^5 (c=±1), the only least-residue sums ≤22
    have sum 11 and centre 6, or sum 22 and centre 7. -/
def prof (d c : Fin 11) (s : Nat) : Nat :=
    (d.val + 6*c.val*(s^5 % 11)) % 11

def total (d c : Fin 11) : Nat := ((List.range 11).map (prof d c)).sum

theorem exceptional_residues : ∀ d c : Fin 11,
    (c.val = 1 ∨ c.val = 10) → total d c ≤ 22 →
    (total d c = 11 ∧ d.val = 6) ∨ (total d c = 22 ∧ d.val = 7) := by decide

/-- After normalizing two of four vectors to a basis, equal nonzero
    determinant squares force all coordinates of the other two to ±1.
    Their determinant cannot then have square 1. -/
def sign (n : Fin 2) : Nat := if n.val = 0 then 1 else 10
def det (a b c d : Fin 2) : Nat :=
    (sign a * sign d + 11 - (sign b * sign c % 11)) % 11
theorem four_vector_obstruction : ∀ a b c d : Fin 2,
    det a b c d ^ 2 % 11 ≠ 1 := by decide

/-- A selected-point projection from AG(4,11) can allow ≤3 unordered
    collisions after the known forbidden-kernel bound. -/
theorem projection_arithmetic :
    76 + 76*75/10 = 646 ∧ 1464 - 646 = 818 ∧
    77*76/2 < 4*818 := by decide

#print axioms classical_collision
#print axioms three_B_impossible
#print axioms exceptional_low
#print axioms exceptional_six
#print axioms exceptional_concurrent
#print axioms five_A_two_B
#print axioms excess_upper
#print axioms excess_eight_extra
#print axioms intermediate_cost
#print axioms full_weight_not_divisible
#print axioms exceptional_residues
#print axioms four_vector_obstruction
#print axioms projection_arithmetic

end ElevenWeightedEmpty56
