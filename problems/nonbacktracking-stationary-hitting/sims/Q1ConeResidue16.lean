import Std

namespace ConeResidue16

/-- Five-clique incidence gate: each outside vertex sends three edges. -/
theorem clique_incidence (outside : Nat) (h : 3 * outside = 20) : False := by omega

/-- A symmetric nonzero residue labeling cannot alternate signs on a triangle. -/
theorem signed_triangle (a b c : Int)
    (ha : 0 < a) (ha' : a < 313)
    (h1 : (a+b) % 313 = 0) (h2 : (a+c) % 313 = 0)
    (h3 : (b+c) % 313 = 0) : False := by omega

/-- Balance of six residues ±141 cannot cancel exactly one of ±1. -/
theorem unpaired_small_weight (a b : Int) (ha : a = 1 ∨ a = -1)
    (hb : -3 <= b) (hb' : b <= 3) : (a+141*b) % 313 ≠ 0 := by omega

/-- Unequal degrees in a regular extension cannot have equal external counts. -/
theorem equal_outside_degree (x y d a b : Nat)
    (hx : x+a=d) (hy : y+b=d) (hab : a=b) : x=y := by omega

#print axioms clique_incidence
#print axioms signed_triangle
#print axioms unpaired_small_weight
#print axioms equal_outside_degree
end ConeResidue16
