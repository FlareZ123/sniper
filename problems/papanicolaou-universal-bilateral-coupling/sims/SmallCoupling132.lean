import Lean
namespace SmallCoupling132

-- A pair represents a+b*k in Z[k]/(k^2-21).
abbrev Pair := Int × Int
def pairMul (x y : Pair) : Pair :=
  (x.1*y.1+21*x.2*y.2, x.1*y.2+x.2*y.1)
def pairAdd (x y : Pair) : Pair := (x.1+y.1,x.2+y.2)
def B : Int := 6891453815400
-- B/(n(n+k)) = B(n-k)/(n(n^2-21)).
def scaledInv (n : Int) : Pair :=
  let c := B / (n*(n*n-21))
  (n*c,-c)
def words : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => (words n).map (fun w => 2::w) ++ (words n).map (fun w => (-3)::w)
def sums (a : Int) : List Int → List Int
  | [] => []
  | x::xs => (a+x)::sums (a+x) xs
def primitive (w : List Int) : Bool :=
  let ss := sums 0 w
  ss.getLast? == some 0 && ss.dropLast.all (· != 0)
def returns (n : Nat) := (words n).filter primitive
def pathValue (w : List Int) : Pair :=
  ((sums 0 w).dropLast.map scaledInv).foldl pairMul (1,0)
def coeff (n : Nat) : Pair := ((returns n).map pathValue).foldl pairAdd (0,0)
def validScale (n : Int) : Bool :=
  n != 0 && n*(n*n-21) != 0 && B % (n*(n*n-21)) == 0

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem counts : (returns 5).length=10 ∧ (returns 10).length=110 := by decide

theorem valid_scales : (returns 5 ++ returns 10).all
    (fun w => ((sums 0 w).dropLast).all validScale) = true := by decide

theorem exceptional_first_return : coeff 5 = (0,0) := by decide

theorem exceptional_second_return : (coeff 10).1 * 1880239500 = -1001 * B^9 ∧ (coeff 10).2 = 0 := by decide

theorem exceptional_second_nonzero : (coeff 10).1 ≠ 0 := by decide

-- The rational inverse formula for each nonzero intermediate index.
theorem invFactor_identity (n k : Rat) (h : k*k=21) :
  (n*(n+k))*(n-k)=n*(n*n-21) := by grind

-- Finite polynomial arithmetic, coefficient lists in ascending order.
def pAdd : List Int → List Int → List Int
  | [], ys => ys
  | xs, [] => xs
  | x::xs, y::ys => (x+y)::pAdd xs ys
def pScale (a : Int) (xs : List Int) := xs.map (a*·)
def pProd (ns : List Int) : List Int :=
  ns.foldl (fun p n => pAdd (pScale n p) (0::p)) [1]
def allNodes : List Int := [-6,-4,-3,-2,-1,1,2,3,4,6]
def numeratorTerm (w : List Int) : List Int :=
  let path := (sums 0 w).dropLast
  let rest := allNodes.filter (fun n => !(path.contains n))
  pScale (144 / path.prod) (pProd rest)
def numerator := ((returns 5).map numeratorTerm).foldl pAdd []

theorem common_numerator : numerator = [-423360,0,20160,0,0,0,0] := by decide

theorem common_nodes : (returns 5).all (fun w => ((sums 0 w).dropLast).all (fun n => allNodes.contains n)) = true := by decide

theorem numerator_valid_scales : (returns 5).all (fun w => 144 % (sums 0 w).dropLast.prod == 0) = true := by decide

theorem degree_identity (p q : Nat) (hp : 0 < p) (hq : 0 < q) :
    (p+1)*(q+1) = 2 + 2*(p+q-1)+(p-1)*(q-1) := by
  cases p with
  | zero => omega
  | succ p =>
    cases q with
    | zero => omega
    | succ q =>
      simp [Nat.add_mul, Nat.mul_add]
      omega

#print axioms counts
#print axioms valid_scales
#print axioms exceptional_first_return
#print axioms exceptional_second_return
#print axioms exceptional_second_nonzero
#print axioms invFactor_identity
#print axioms common_numerator
#print axioms common_nodes
#print axioms numerator_valid_scales
#print axioms degree_identity
end SmallCoupling132
