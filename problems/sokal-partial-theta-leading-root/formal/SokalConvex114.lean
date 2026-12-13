import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace SokalConvex114

-- The coefficient identities for the positive substitution U = J/(1+J).
-- These are polynomial identities in the scalar parameters; omega checks the
-- expanded linear equalities after ring normalizations of the few products.
theorem singleNumerator (R U : Int) :
    1-U = (1-(1+R)*U) + R*U := by
  simp [Int.add_mul, Int.sub_eq_add_neg]
  omega

theorem doubleNumerator (R U : Int) :
    (1-U)*(1-U) = (1+(R-1)*U)*(1-(1+R)*U)+R*R*U*U := by
  simp only [Int.sub_eq_add_neg, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.one_mul, Int.mul_one, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  omega

theorem doubleLinearNonnegative (R : Int) (h : 1 <= R) : 0 <= R-1 := by omega

theorem binaryDecorationIdentity (z : Int) :
    (1-z)*(1-z) = 1-2*z+z*z := by
  simp only [Int.sub_eq_add_neg, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.one_mul, Int.mul_one]
  omega

-- Finite correction bounds for the second-difference primitive orbit lemma.
def w2 (j : Nat) : Nat := [1,2,1][j]?.getD 0

def correction (n : Nat) : Nat := ((List.range (n-1)).map fun i =>
  let d := i+2
  ((List.range 3).map fun j => if (n-j)%d=0 then
    w2 j * 2^((n-j)/d) else 0).sum).sum

theorem correctionFinite : ((List.range 9).map fun i =>
    let n := i+3
    decide (correction n < 2^n)).all id = true := by decide

theorem correctionTailBases : 4*11 < 2^6 ∧ 4*12 < 2^7 := by decide

theorem correctionTailStep (n p : Nat) (hn : 12 <= n) (hp : 4*(n-1) < p) :
    4*((n+2)-1) < 2*p := by omega

theorem degreeTwoPositive (N e : Nat) (hN : 2 <= N) (he : e <= 1) :
    0 < 2*N-2-e := by omega

-- Literal defining theta equation and Euler product for the short prefix.
def coeff (a : List Int) (n : Nat) : Int := a[n]?.getD 0

def mul (N : Nat) (a b : List Int) : List Int :=
  (List.range (N+1)).map fun n =>
    ((List.range (n+1)).map fun k => coeff a k * coeff b (n-k)).sum

def one (N : Nat) : List Int := 1 :: List.replicate N 0

def pw (N : Nat) (a : List Int) : Nat → List Int
  | 0 => one N
  | j+1 => mul N (pw N a j) a

def xi : List Int := [1,1,2,4,9,21,52,133,351,948,2610,7298,20672]

def thetaStep (N : Nat) (a : List Int) : List Int :=
  let terms := (List.range (N+2)).filter fun j => 2 ≤ j && j*(j-1)/2 ≤ N
  let ps := terms.map fun j => (j, pw N a j)
  (List.range (N+1)).map fun n => (if n=0 then 1 else 0) +
    (ps.map fun (j,p) => if j*(j-1)/2 ≤ n then
      (if j%2=0 then 1 else -1) * coeff p (n-j*(j-1)/2) else 0).sum

def target : List Int := [1,1,1,1,2,4,10,25,66,178,490,1370,3881]
def euler : List Int := [0,1,0,0,1,2,6,15,40,110,303,853,2419]

def logNumerator (n : Nat) : Int :=
  ((List.range (n+1)).filter fun d => 0 < d && n%d=0).map
    (fun d => Int.ofNat d * coeff euler d) |>.sum

theorem thetaPrefix : thetaStep 12 xi = xi := by decide

theorem targetPrefix : mul 12 xi target = (xi.map (fun x => 2*x)).set 0 1 := by decide

theorem eulerPrefix : ((List.range 12).map fun i =>
    let n := i+1
    Int.ofNat n * coeff target n == ((List.range n).map fun j =>
      logNumerator (j+1)*coeff target (n-j-1)).sum).all id = true := by decide

def second (a : List Int) (n : Nat) : Int :=
  coeff a n-2*coeff a (n-1)+coeff a (n-2)

theorem secondPrefix : ((List.range 10).map fun i => second euler (i+3)) =
    [1,1,0,3,5,16,45,123,357,1016] := by decide

#print axioms singleNumerator
#print axioms doubleNumerator
#print axioms doubleLinearNonnegative
#print axioms binaryDecorationIdentity
#print axioms correctionFinite
#print axioms correctionTailBases
#print axioms correctionTailStep
#print axioms degreeTwoPositive
#print axioms thetaPrefix
#print axioms targetPrefix
#print axioms eulerPrefix
#print axioms secondPrefix

end SokalConvex114
