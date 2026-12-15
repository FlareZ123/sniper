import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace ShiftedAux50

def fac : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

def fall (n : Nat) : Nat -> Nat
  | 0 => 1
  | k+1 => (n-k) * fall n k

def choose (n k : Nat) : Nat := fall n k / fac k

def sign (n : Nat) : Int := if n % 2 = 0 then 1 else -1

def p (t d n : Nat) : Int := Int.ofNat (choose (choose n t) d)

def A (t d k : Nat) : Int := ((List.range (k+1)).map fun j =>
  sign (k-j) * Int.ofNat (choose k j) * p t d j).sum

def hcoef (t d j : Nat) : Int := ((List.range (t*d+1)).map fun k =>
  if j <= t*d-k then A t d k * Int.ofNat (choose (t*d-k) j) * sign (t*d-k-j) else 0).sum

-- Exact Newton-difference reconstructions of the source's three auxiliary counterexamples.
theorem even_real_root_counterexample_coefficients :
  (List.range 9).map (A 4 2) = [0,0,0,0,0,10,45,70,35] := by decide

theorem even_real_root_counterexample_factorization (x : Int) :
  10*x^3 + 45*x^2 + 70*x + 35 = 5*(x+1)*(2*x^2+7*x+7) := by grind

theorem quadratic_discriminant_negative : (7:Int)^2 - 4*2*7 = -7 := by decide

theorem quadratic_completed_square (x : Int) :
  8*(2*x^2+7*x+7) = (4*x+7)^2+7 := by grind

theorem shifted_symmetry_counterexample_coefficients :
  (List.range 7).map (hcoef 3 2) = [1,3,6,0,0,0,0] := by decide

theorem shifted_lc_counterexample_coefficients :
  (List.range 3).map (hcoef 3 8) = [1,140,20485] := by decide

theorem shifted_lc_counterexample_strict_failure :
  hcoef 3 8 1 ^ 2 < hcoef 3 8 0 * hcoef 3 8 2 := by decide

-- For d=2, the independently derived closed coefficient formula is
-- 2 [z^j] h_{t,2}(z) = C(t,j)^2 - (-1)^(t-j) C(t,j).
def twoEdgeH (t j : Nat) : Int :=
  (Int.ofNat (choose t j)^2 - sign (t-j) * Int.ofNat (choose t j)) / 2

theorem two_edge_coefficients_match_newton_through_twelve :
  (List.range 12).all (fun n =>
    let t := n+1
    (List.range (t+1)).all (fun j =>
      2 * hcoef t 2 j =
        Int.ofNat (choose t j)^2 - sign (t-j) * Int.ofNat (choose t j))) = true := by decide

theorem two_edge_coefficients_nonnegative_through_twelve :
  (List.range 12).all (fun n =>
    let t := n+1
    (List.range (t+1)).all (fun j => 0 <= twoEdgeH t j)) = true := by decide

#print axioms even_real_root_counterexample_coefficients
#print axioms even_real_root_counterexample_factorization
#print axioms quadratic_discriminant_negative
#print axioms quadratic_completed_square
#print axioms shifted_symmetry_counterexample_coefficients
#print axioms shifted_lc_counterexample_coefficients
#print axioms shifted_lc_counterexample_strict_failure
#print axioms two_edge_coefficients_match_newton_through_twelve
#print axioms two_edge_coefficients_nonnegative_through_twelve

end ShiftedAux50
