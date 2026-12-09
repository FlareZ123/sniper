import Std
namespace DowkerRank14

-- Degree deficiency and the planar intersection's total budget.
theorem intersect_deficiency (dP dQ dI : Int) (h : dP + dQ - dI ≤ 4) :
  4-dI ≤ (4-dP)+(4-dQ) := by omega

theorem overlap_budget (components defect p q : Nat)
    (hc : 1 ≤ components) (hd : 8*components ≤ defect)
    (hbudget : defect ≤ p+q) (hp : p ≤ 4) (hq : q ≤ 4) :
    components=1 ∧ defect=8 ∧ p=4 ∧ q=4 := by omega

-- Parity and absence of distance-two identifications in the flat square grid.
theorem mobius_glide_width_even (w p : Nat) (hp : p=2) (hb : (p+w)%2=0) :
  w%2=0 := by omega

theorem horizontal_glide_length (p q : Nat) (hp : 0 < p)
    (hpar : (p+q)%2=0) (hsimple : 4 ≤ p+q%2) : 3 ≤ p := by omega

theorem diagonal_glide_length (p : Nat) (hp : 0 < p) (hpar : p%2=0)
    (hsimple : p ≠ 2) : 4 ≤ p := by omega

theorem four_cycle_winding (p k : Int) (hp : 3 ≤ p)
    (hl : -4 ≤ k*p) (hu : k*p ≤ 4) : -1 ≤ k ∧ k ≤ 1 := by
  constructor
  · by_cases h : -1 ≤ k
    · exact h
    · have h1 : k*p ≤ (-2)*p := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      omega
  · by_cases h : k ≤ 1
    · exact h
    · have h1 : 2*p ≤ k*p := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      omega

-- Minimum order, including balanced side sizes for regular graphs.
theorem regular_minimum (r n : Nat) (hn : 17*r ≤ n) (he : n%2=0) :
    17*r+r%2 ≤ n := by omega

theorem side_allocation (a b r : Nat) (ha : 8*r ≤ a) (hb : 8*r ≤ b)
    (hn : 17*r ≤ a+b) :
    ∃ k : Nat, k ≤ r ∧ 8*r+k ≤ a ∧ 9*r-k ≤ b := by
  refine ⟨min r (a-8*r), Nat.min_le_left .., ?_, ?_⟩
  · have := Nat.min_le_right r (a-8*r)
    omega
  · by_cases h : r ≤ a-8*r
    · rw [Nat.min_eq_left h]; omega
    · rw [Nat.min_eq_right (by omega : a-8*r ≤ r)]; omega

-- Literal port incidence on the sharp 17-vertex block. A new simplex on
-- any subset of the four ports intersects the old Dowker complex in a
-- disjoint union of subfaces of the two edges {5,6}, {7,8}.
def rows : Array Nat := #[240,204,60,43,23,146,138,97,69]
def edge (i j : Nat) : Bool := rows[i]!.testBit (7-j)
def ports : List Nat := [5,6,7,8]
def common (i j : Nat) : Bool := (List.range 8).any fun k => edge i k && edge j k

theorem ports_pair_intersection :
    ports.all (fun i => ports.all (fun j =>
      common i j == (i==j || (i<=6 && j<=6) || (7<=i && 7<=j)))) = true := by decide

theorem literal_port_neighbors :
    (List.range 8).map (fun j => ports.filter (fun i => edge i j)) =
       [[5,6],[7,8],[7],[5],[6],[8],[5,6],[7,8]] := by decide

#print axioms intersect_deficiency
#print axioms overlap_budget
#print axioms mobius_glide_width_even
#print axioms horizontal_glide_length
#print axioms diagonal_glide_length
#print axioms four_cycle_winding
#print axioms regular_minimum
#print axioms side_allocation
#print axioms ports_pair_intersection
#print axioms literal_port_neighbors
end DowkerRank14
