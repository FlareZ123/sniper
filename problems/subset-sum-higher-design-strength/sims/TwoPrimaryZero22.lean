import Std
namespace TwoPrimaryZero22

-- Exact difference between full-grid and q-multiple-grid hinge averages.
theorem hinge_identity (p q b a : Int) :
  (p-1)*(q*b+a)*(q*b+a-1)-(p*q-1)*(2*b*(q*b+a)-q*b*(b+1)) =
  (p-1)*a*(a-1)+(q-1)*b*(q*(p-b)-2*a) := by grind

theorem hinge_positive (p q b a : Int) (hp : 3 <= p) (hq : 3 <= q)
    (ha : 0 <= a ∧ a < q) (hb : 1 <= b) (hpb : b <= p-2) :
    0 < (p-1)*a*(a-1)+(q-1)*b*(q*(p-b)-2*a) := by
  have h1 : 0 <= a*(a-1) := by
    by_cases hz : a=0
    · simp [hz]
    · exact Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 <= (p-1)*(a*(a-1)) := Int.mul_nonneg (by omega) h1
  have h3 : q*2 <= q*(p-b) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have h4 : 0 < q*(p-b)-2*a := by omega
  have h5 : 0 < (q-1)*b := Int.mul_pos (by omega) (by omega)
  have h6 : 0 < ((q-1)*b)*(q*(p-b)-2*a) := Int.mul_pos h5 h4
  grind

theorem hinge_first_cell (p a : Int) (hp : 3 <= p) (ha : 2 <= a) : 0 < (p-1)*a*(a-1) :=
  Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)

-- Cubic Vandermonde gap, with R=N-N/p-1 and p>=5.
theorem cubic_gap (N R : Int) (hn : 25 <= N) (hr : 4*N-5 <= 5*R) :
    6*N*(N+1) < R*(R-1)*(R-2) := by
  have h0 : 2*N <= 3*(R-2) := by omega
  have h1 : 2*N <= 3*(R-1) := by omega
  have h2 : 2*N <= 3*R := by omega
  have h3 := Int.mul_le_mul_of_nonneg_right h0 (show 0 <= 2*N by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (show 0 <= 3*(R-2) by omega)
  have h5 : 4*N*N <= (3*(R-2))*(3*(R-1)) := by grind
  have h6 := Int.mul_le_mul_of_nonneg_right h5 (show 0 <= 2*N by omega)
  have h7 := Int.mul_le_mul_of_nonneg_left h2 (show 0 <= (3*(R-2))*(3*(R-1)) by exact Int.mul_nonneg (by omega) (by omega))
  have h8 : 8*N*N*N <= 27*R*(R-1)*(R-2) := by grind
  have h9 : 0 <= (N-25)*(4*N+19) := Int.mul_nonneg (by omega) (by omega)
  have h10 : 81*(N+1) < 4*N*N := by grind
  have h11 := Int.mul_lt_mul_of_pos_right h10 (show 0 < 2*N by omega)
  grind

theorem low_b (N : Int) : (N-2)*(N-3)+6*(N-1)=N*(N+1) := by grind

def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k)/(k+1)
theorem margin_q11 : 9*11^6 < 4*C 29 9 := by decide
theorem growth_q11 : 13^6 < 15*11^6 := by decide
theorem margin_q7 : 77^3*140 < 12*C 65 5 := by decide

def sign (n : Nat) : Int := if n%2=0 then 1 else -1
def scalar (n e k : Nat) (S : List Nat) : Int := S.foldl (fun ans s =>
  let m := n/e
  let q := (k-s)/e
  let r := (k-s)%e+1
  ans+sign q*((r : Int)*(C (m-2) q : Int)-(e : Int)*(if q=0 then 0 else (C (m-3) (q-1) : Int)))) 0
def corner (k : Nat) : Int := scalar 105 5 k [1,2,3,4]+6*scalar 105 35 k [7,14,21,28]
theorem all_six_corners : List.map corner [35,38,41,44,47,50] = [208932,69468,-409146,119964,523104,-417460] := by decide

#print axioms hinge_identity
#print axioms hinge_positive
#print axioms hinge_first_cell
#print axioms cubic_gap
#print axioms low_b
#print axioms margin_q11
#print axioms growth_q11
#print axioms margin_q7
#print axioms all_six_corners
end TwoPrimaryZero22
