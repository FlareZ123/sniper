import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace AffineProjection65

def bit (x i : Nat) : Bool := (x / 2^i) % 2 == 1

def weight (n x : Nat) : Nat :=
  (List.range n).foldl (fun s i => s + if bit x i then 1 else 0) 0

def pairActive (x i : Nat) : Bool := bit x (2*i) == bit x (2*i+1)

def active (x : Nat) : Nat :=
  (List.range 4).foldl (fun s i => s + if pairActive x i then 1 else 0) 0

def activeOnes (x : Nat) : Nat :=
  (List.range 4).foldl (fun s i => s + if pairActive x i && bit x (2*i) then 1 else 0) 0

/-- Pair cancellation is exact for all eight-bit strings. -/
theorem pair_balance : (List.range 256).all
    (fun x => (weight 8 x == 4) == (active x == 2 * activeOnes x)) = true := by
  decide

/-- The second elementary symmetric parity is the second bit of the weight. -/
def secondMoment (x : Nat) : Nat :=
  (List.range 8).foldl (fun s i => s +
    (List.range 8).foldl (fun t j => t + if i < j && bit x i && bit x j then 1 else 0) 0) 0

theorem second_moment : (List.range 256).all
    (fun x => secondMoment x % 2 == (weight 8 x / 2) % 2) = true := by
  decide

/-- For a fixed exterior monomial of degree m, c encodes its eight ANF
    coefficients on the three distinguished variables. Multiplication by
    each coordinate being degree <= d+1 implies the adjacent equalities. -/
def glueHyp (d m c : Nat) : Bool :=
  (List.range 8).all fun a => (List.range 3).all fun i =>
    if bit a i && (d+2 <= m+weight 3 a) then
      bit c a == bit c (a-2^i)
    else true

def glueConclusion (d m c : Nat) : Bool :=
  (List.range 8).all fun a => (List.range 8).all fun b =>
    if d < m+weight 3 a && d < m+weight 3 b then bit c a == bit c b
    else true

/-- The coefficient gluing property for degree-one and degree-two central
    differences, with four exterior coordinates. This is the finite
    coefficient implication, not a formalization of the full group theorem. -/
theorem glue_coefficients : ([1,2] : List Nat).all
    (fun d => (List.range 5).all (fun m => (List.range 256).all
      (fun c => !glueHyp d m c || glueConclusion d m c))) = true := by
  decide

#print axioms pair_balance
#print axioms second_moment
#print axioms glue_coefficients
end AffineProjection65
