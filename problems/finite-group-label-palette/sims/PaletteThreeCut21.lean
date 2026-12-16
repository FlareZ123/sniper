import Std.Tactic

namespace PaletteThreeCut21

-- A proper nonempty shore of size <= h has at least h outgoing
-- edges when every vertex has at least h distinct active neighbors.
-- We use the equivalent product after substituting h = s + t.
theorem small_shore_bound (s t : Nat) (hs : 1 ≤ s) :
    s + t ≤ s * (t + 1) := by
  cases s with
  | zero => omega
  | succ k => simp [Nat.succ_mul, Nat.mul_add]; omega

-- Each root-containing component has boundary >=3.  A deficit <= -4
-- thus restricts the total boundary to at most three times its budget.
theorem finite_boundary_budget (d tau budget : Int)
    (hcut : 3*tau ≤ d) (hbad : d-2*tau ≤ budget) : d ≤ 3*budget := by omega

theorem odd_shore_parity (degreeSum twiceInterior boundary oddRoots : Nat)
    (h : degreeSum = 2*twiceInterior + boundary)
    (hp : degreeSum % 2 = oddRoots % 2) : boundary % 2 = oddRoots % 2 := by omega

theorem separate_component_bounds (d da db dm ma mb mm A B : Nat)
    (h : d = da+db+dm) (ha : ma ≤ da) (hb : mb ≤ db) (hm : mm ≤ dm)
    (ha' : A ≤ da+dm) (hb' : B ≤ db+dm) :
    ma+mb+mm ≤ d ∧ A+mb ≤ d ∧ B+ma ≤ d := by omega

theorem free_root_bound (pins highs free : Nat)
    (hp : pins ≤ 6) (hh : highs ≤ 3)
    (hbad : 4+3*free ≤ pins+2*highs) : pins+free ≤ 8 := by omega

theorem contracted_root_bound (pairs free cost : Nat)
    (hp : pairs ≤ 3) (hc : cost ≤ 4*pairs)
    (hbad : 4+3*free ≤ cost) : 2*pairs+free ≤ 8 := by omega

-- On crossing comparisons, middle bits are both equal for genuine
-- pairs and opposite for caps. Choosing physical highs with the same
-- XOR as the baseline coloring gives precisely the needed high relation.
theorem safe_high_relation (c0 c1 f0 f1 k : Bool) (hf : f0 ≠ f1) :
    ((c0 ^^ f0) = (c1 ^^ f1)) = (c0 ≠ c1) ∧
    ((c0 ^^ k) = (c1 ^^ k)) = (c0 = c1) := by
  revert c0 c1 f0 f1 k
  decide

-- Genuine contraction uses a sum (opposite gauged internal spins);
-- cap contraction uses a difference (equal gauged internal spins).
-- For actual root spins 1+4*a and -1+4*b, this is the exact residue test.
theorem genuine_pin (a b Bu Bv : Int)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1)
    (hu : 0 ≤ Bu ∧ Bu ≤ 1) (hv : 0 ≤ Bv ∧ Bv ≤ 1)
    (h : ((1+4*a)+(-1+4*b)) % 8 = (4*(1+Bu+Bv)) % 8) :
    (Bu+a)%2 ≠ (Bv+b)%2 := by omega

theorem cap_pin (a b Bu Bv : Int)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1)
    (hu : 0 ≤ Bu ∧ Bu ≤ 1) (hv : 0 ≤ Bv ∧ Bv ≤ 1)
    (h : ((1+4*a)-(-1+4*b)) % 8 = (2+4*(Bu+Bv)) % 8) :
    (Bu+a)%2 = (Bv+b)%2 := by omega

#print axioms small_shore_bound
#print axioms finite_boundary_budget
#print axioms odd_shore_parity
#print axioms separate_component_bounds
#print axioms free_root_bound
#print axioms contracted_root_bound
#print axioms safe_high_relation
#print axioms genuine_pin
#print axioms cap_pin

end PaletteThreeCut21
