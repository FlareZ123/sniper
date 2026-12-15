import Lean

/-! Scalar identities underlying the exact falling-factorial bases and the
    theta-filtration quotient indexing.  The integral matrix equivalences,
    Hensel arguments, and modular representation proof are in the manuscript. -/
namespace ShiftedOddSmith27

theorem even_difference (t j : Int) : (t+j)-(t-j)=2*j := by omega

theorem even_average (t j : Int) : (t+j)+(t-j)=2*t := by omega

theorem odd_difference_double (t j : Int) :
    (2*t+1)*(t+j)-(2*t-1)*(t-j)=2*(2*j+1)*t := by grind

theorem odd_average_double (t j : Int) :
    (2*t+1)*(t+j)+(2*t-1)*(t-j)=4*t*t+2*j := by grind

theorem odd_bidiagonal (t j : Int) :
    2*t*t+j=2*(t*t-j*j)+j*(2*j+1) := by grind

theorem central_difference (t n : Int) :
    (t+1)*(t+n-1)-(t-1)*(t-n+1)=2*n*t := by grind

theorem quotient_reversal (p a j : Int) :
    (p+a)-(a+1+j)=a+1+(p-a-2-j) := by omega

theorem quotient_degree (p a : Int) :
    (p+a+1)-2*(a+1)=p-a-1 := by omega

theorem window_positive (m p : Nat) (hp : 3 ≤ p) (_hlo : p < m) (hhi : m < 3*p) :
    p*p > m := by
  have h : p*p ≥ 3*p := Nat.mul_le_mul_right p hp
  omega

theorem window_negative (m p : Nat) (hlo : 2*p+3 ≤ m) (hhi : m < 3*p) :
    p ≤ (m-1)/2 ∧ (m-1)/2 < 2*p := by omega

theorem sieve_degree_bound (m d : Nat) (h : m+1=2*d) (N : Nat)
    (hd : d < N) : m+1 < 2*N := by omega

end ShiftedOddSmith27
#print axioms ShiftedOddSmith27.even_difference
#print axioms ShiftedOddSmith27.even_average
#print axioms ShiftedOddSmith27.odd_difference_double
#print axioms ShiftedOddSmith27.odd_average_double
#print axioms ShiftedOddSmith27.odd_bidiagonal
#print axioms ShiftedOddSmith27.central_difference
#print axioms ShiftedOddSmith27.quotient_reversal
#print axioms ShiftedOddSmith27.quotient_degree
#print axioms ShiftedOddSmith27.window_positive
#print axioms ShiftedOddSmith27.window_negative
#print axioms ShiftedOddSmith27.sieve_degree_bound
