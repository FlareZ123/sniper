import Std

namespace ResidualHalf

/-- The arithmetic used when restoring a subset of a bag on the opposite side
of a large residual component. -/
theorem restore_arithmetic (r d a : Nat) (heavy : r < 2*d)
    (opposite : 2*d ≤ r+a) : 0 < 2*d-r ∧ 2*d-r ≤ a ∧ r+(2*d-r)=2*d := by
  omega

/-- Padding a rounded-half separator by deleting in its largest component. -/
theorem padding_largest (r d : Nat) (h : d ≤ (r+1)/2) : d-1 ≤ r/2 := by omega

theorem padding_other (r d c : Nat) (h : c ≤ d) (disjoint : c+d ≤ r) : c ≤ r/2 := by omega

/-- Each of two strict majorities of the same finite universe intersects. -/
theorem majority_intersection (r x y : Nat) (hx : r < 2*x) (hy : r < 2*y) : r < x+y := by omega

/-- For the 4-vertex residual criterion, components of size at most two
can be grouped into two sets of size two. -/
theorem residual_four_sizes (a b : Nat) (h : 2*a+b=4) :
    (a=0 ∧ b=4) ∨ (a=1 ∧ b=2) ∨ (a=2 ∧ b=0) := by omega

def countBits (n m : Nat) : Nat := ((List.range n).filter (fun i => m.testBit i)).length

def grow (a : List Nat) (live seen : Nat) : Nat :=
  ((List.range a.length).foldl (fun acc i => if seen.testBit i then acc ||| a[i]! else acc) seen) &&& live

def reachable (a : List Nat) (live seed : Nat) : Nat :=
  (List.range a.length).foldl (fun seen _ => grow a live seen) seed

def goodResidual (a : List Nat) (live : Nat) : Bool :=
  let r := countBits a.length live
  (List.range a.length).all (fun i => !live.testBit i || countBits a.length (reachable a live (2^i)) ≤ (r+1)/2)

def checkAtMost (a : List Nat) (k : Nat) : Bool :=
  (List.range (2^a.length)).any (fun live => a.length - countBits a.length live ≤ k && goodResidual a live)

def sun3 : List Nat := [54,45,27,6,5,3]

def apexSun3 : List Nat := [110,93,59,119,14,13,11]

set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem sun3_lower : checkAtMost sun3 2 = false := by decide

theorem sun3_upper : goodResidual sun3 56 = true := by decide

theorem apexSun3_lower : checkAtMost apexSun3 3 = false := by decide

theorem apexSun3_upper : goodResidual apexSun3 112 = true := by decide

theorem apexSun3_center : apexSun3[3]! = 119 := by decide

/-- Minimal-order construction: one surviving hub must see at least two
of the three leaves, because their omitted hubs are distinct. -/
theorem one_hub_residual (miss : Nat) (h : miss ≤ 1) : 2 < 1+(3-miss) := by omega

/-- Equal facet multiplicities: the surviving hub and all but its own facet
form a component too large for the rounded-half threshold. -/
theorem facet_arithmetic (k t : Nat) (hk : 2 ≤ k) (ht : 1 ≤ t) :
    2*(k*t+1) > (k+1)*t+2 := by
  have h1 : t ≤ (k-1)*t := by
    have hh : 1 ≤ k-1 := by omega
    calc t = 1*t := by simp
      _ ≤ (k-1)*t := Nat.mul_le_mul_right t hh
  have h2 : (k-1)*t+t=k*t := by
    calc (k-1)*t+t = (k-1)*t+1*t := by simp
      _ = ((k-1)+1)*t := by rw [Nat.add_mul]
      _ = k*t := by congr 1; omega
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms restore_arithmetic
#print axioms padding_largest
#print axioms padding_other
#print axioms majority_intersection
#print axioms residual_four_sizes
#print axioms sun3_lower
#print axioms sun3_upper
#print axioms apexSun3_lower
#print axioms apexSun3_upper
#print axioms apexSun3_center
#print axioms one_hub_residual
#print axioms facet_arithmetic

end ResidualHalf
