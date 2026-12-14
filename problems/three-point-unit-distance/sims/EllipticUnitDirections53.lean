import Lean

/-! Elementary pole separation and exact finite field counts for a fixed
quadratic-field unit-direction curve. The Mordell--Lang and elliptic
curve arguments are proved in the accompanying manuscript, not here. -/
namespace EllipticUnitDirections53

theorem poleIsolationZero (n m : Nat) (hm : 0 < m) (hmn : m < n) :
    (2*n*2) % (4*n) = 0 ∧ (2*m*2) % (4*n) ≠ 0 := by
  have hn : 0 < n := by omega
  have h1 : 2*n*2 = 4*n := by omega
  have h2 : 2*m*2 < 4*n := by omega
  rw [h1, Nat.mod_self, Nat.mod_eq_of_lt h2]
  omega

theorem poleIsolationHalf (n m : Nat) (hmn : m < n) :
    (2*n) % (4*n) = 2*n ∧ (2*m) % (4*n) ≠ 2*n := by
  have h1 : 2*n < 4*n := by omega
  have h2 : 2*m < 4*n := by omega
  rw [Nat.mod_eq_of_lt h1, Nat.mod_eq_of_lt h2]
  omega

-- The coefficient matrices are 68 times the rational Gram coefficient
-- matrices in the manuscript. These are homogeneous quadratic forms.
def q0 (a b c d : Int) : Int := -68*a*a + 68*(b*b+c*c+d*d) - 24*b*c - 68*b*d - 60*c*d
def q1 (b c d : Int) : Int := 64*b*c - 34*b*d - 10*c*d

def point (p : Nat) (a b c d : Nat) : Bool :=
  q0 a b c d % (Int.ofNat p) == 0 && q1 b c d % (Int.ofNat p) == 0

def count (p : Nat) : Nat :=
  let r := List.range p
  let x := (r.flatMap fun b => r.flatMap fun c => r.map fun d => point p 1 b c d)
  let y := (r.flatMap fun c => r.map fun d => point p 0 1 c d)
  let z := r.map fun d => point p 0 0 1 d
  ((x ++ y ++ z ++ [point p 0 0 0 1]).filter id).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem count7 : count 7 = 9 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem count11 : count 11 = 15 := by decide +kernel

theorem countGcd : Nat.gcd (count 7) (count 11) = 3 := by
  rw [count7, count11]
  decide

end EllipticUnitDirections53
#print axioms EllipticUnitDirections53.poleIsolationZero
#print axioms EllipticUnitDirections53.poleIsolationHalf
#print axioms EllipticUnitDirections53.count7
#print axioms EllipticUnitDirections53.count11
#print axioms EllipticUnitDirections53.countGcd
