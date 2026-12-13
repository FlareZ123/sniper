import Std

namespace OffRayStructureA2
set_option maxRecDepth 4096
set_option maxHeartbeats 0

-- A finite vector is represented by its low bits. The 3-dimensional chart
-- has two action coordinates and one quadratic coefficient coordinate.
def bit (x i : Nat) : Bool := x.testBit i
def det (x y : Nat) : Bool :=
  (bit x 0 && bit y 1) != (bit x 1 && bit y 0)
def triple (x y z : Nat) : Bool :=
  (bit x 2 && det y z) != (bit y 2 && det x z)
def elements (m n : Nat) : List Nat :=
  (List.range n).filter (fun x => m.testBit x)
def linear (m n : Nat) : Bool :=
  m.testBit 0 && (elements m n).all (fun x =>
    (elements m n).all (fun y => m.testBit (Nat.xor x y)))
def good (m n : Nat) : Bool :=
  linear m n && (elements m n).all (fun x =>
    (elements m n).all (fun y => (elements m n).all (fun z => !triple x y z)))
def good3 (k : Nat) : Nat :=
  ((List.range 256).filter (fun m => good m 8 && (elements m 8).length == k)).length

theorem chart_counts : [good3 1, good3 2, good3 4, good3 8] = [1,7,4,0] := by
  decide

-- The three good planes containing the theta-axis, plus theta=0.
def prescribedGood (m : Nat) : Bool :=
  linear m 8 && ((elements m 8).all (fun x => !bit x 2) ||
    (elements m 8).all (fun x => (elements m 8).all (fun y => !det x y)))

theorem chart_characterization :
    (List.range 256).all (fun m => good m 8 == prescribedGood m) = true := by
  decide

-- Degenerate 2D chart: theta is a nonzero linear form in delta.
def embed2 (x t : Nat) : Nat := x + if ((bit x 0 && bit t 0) != (bit x 1 && bit t 1)) then 4 else 0
def good2 (m t : Nat) : Bool :=
  linear m 4 && (elements m 4).all (fun x =>
    (elements m 4).all (fun y => (elements m 4).all (fun z =>
      !triple (embed2 x t) (embed2 y t) (embed2 z t))))

theorem rank_two_chart :
    [1,2,3].all (fun t => (List.range 16).all (fun m =>
      good2 m t == (linear m 4 && (elements m 4).length <= 2))) = true := by
  decide

-- The count polynomials in the two charts have exactly one extra factor 2
-- for d>=2, since X=2^d is divisible by four.
theorem chart_two_residue (x : Int) (hx : x % 4 = 0) : (3*x-2) % 4 = 2 := by
  omega

theorem chart_three_residue (x : Int) (hx : x % 4 = 0) :
    (4*x*x-5*x+2) % 4 = 2 := by
  have h : (4*x*x) % 4 = 0 := by
    rw [Int.mul_emod, Int.mul_emod]
    simp [hx]
  have h' : (4*x*x-5*x+2) % 4 = ((4*x*x)%4+(-5*x+2)%4)%4 := by
    rw [show 4*x*x-5*x+2 = 4*x*x+(-5*x+2) by omega, Int.add_emod]
  rw [h',h]
  omega

-- Square polar-space Fourier tie: both odd parts are 3 modulo 4,
-- or both are 1 for the dimension-two base case. The next carry is exact.
theorem square_tie_three (a b : Int) (ha : a % 4 = 3) (hb : b % 4 = 3) :
    (a+b) % 4 = 2 := by omega

theorem square_tie_one (a b : Int) (ha : a % 4 = 1) (hb : b % 4 = 1) :
    (a+b) % 4 = 2 := by omega

#print axioms chart_counts
#print axioms chart_characterization
#print axioms rank_two_chart
#print axioms chart_two_residue
#print axioms chart_three_residue
#print axioms square_tie_three
#print axioms square_tie_one
end OffRayStructureA2
