import Std

/-! Finite algebraic and scalar ledger for the effective two-shape theorem.
The graph, probability, and real-analysis lemmas are analytic in the manuscript. -/
namespace GlobalCutoff12

def H : Nat := 10^50
def N0 : Nat := H*H/2
def C1 : Nat := 10^12
def C0 : Nat := 1000*C1
def K : Nat := 40
def C2 : Nat := 10^25*K^8
def M : Nat := 10^7
def Kh : Nat := 10^23
def C : Nat := 1000*(Kh+99+100+2)^2

theorem hub_product_gap : 3*Kh^2*80*10^16 < N0 := by decide
theorem hub_error : (9*(C+2)+4)*10^22 < N0 := by decide
theorem overlap_error : 216*40000*10^16 < Kh := by decide
theorem small_macro_error : 4*C1*100 < 10^16 := by decide
theorem sieve_precision : 2*C2*1000 < H := by decide
theorem centered_precision : (1000*M^3+28*M^2+2*C2)*100 < H := by decide
theorem leading_precision : (C0+1)*8000 < H := by decide
theorem conversion_precision : (10^8 * 10^9 + 10^9 : Nat)*9 < 2*10^18 := by decide

-- All quantities integral; clearing any common rational denominators gives
-- the corresponding degree-moment inequality in the analytic argument.
theorem strong_moment_algebra (g q S a b r : Int)
    (hq : q=g+1) (hr : 2*r=q*g+2*a+2*b) :
    2*(q*g*g+(g+S+q)*a+(S+2*q)*b) + 2*a =
      S*(2*r-q*g)+4*q*r-2*q*g := by grind

theorem centered_moment_algebra (g q k a b r : Int)
    (hr : 2*r=q*g+2*a+2*b) :
    q*g*(g-1)+2*(g+k-1)*a+2*(k-1)*b =
      2*r*(g-1)+2*k*a+2*(k-g)*b := by grind

-- Cubic gap identity with x=X/Y, sigma=U/V, clearing 2*V*Y^3.
theorem cubic_identity (X Y U V : Int) :
    2*(V+U)*X^3+2*U*(Y-2*X)*Y^2 =
      2*(V-U)*X^3+U*((X+Y)*(2*X-Y)^2+(Y-X)*Y^2) := by grind

private theorem square_nonneg (z : Int) : 0 <= z*z := by
  by_cases h : 0<=z
  · exact Int.mul_nonneg h h
  · have hn : 0 <= -z := by omega
    have p := Int.mul_nonneg hn hn
    grind

-- Finite lower bound on the positive square bracket: at x<=3/4 use the
-- term (1-x)/2; otherwise use (2x+2)(x-1/2)^2.
theorem cubic_gap_scaled (X Y : Int) (hy : Y>=0) (hx : X>=0) (hxy : X<=Y) :
    4*((X+Y)*(2*X-Y)^2+(Y-X)*Y^2) >= Y^3 := by
  by_cases h : 4*X <= 3*Y
  · have a := Int.mul_nonneg (show 0<=X+Y by omega) (square_nonneg (2*X-Y))
    have b := Int.mul_nonneg (show 0<=3*Y-4*X by omega) (square_nonneg Y)
    grind
  · have a := Int.mul_nonneg (show 0<=4*X-3*Y by omega) (show 0<=4*X-Y by omega)
    have b := Int.mul_nonneg (show 0<=4*(2*X-Y)^2-Y^2 by grind) hy
    have c := Int.mul_nonneg hx (square_nonneg (2*X-Y))
    have d := Int.mul_nonneg (show 0<=Y-X by omega) (square_nonneg Y)
    grind

-- The exact centered correction for a clique plus external edges.
theorem degree_sum_identity (N r g k a b q E c : Int)
    (hr : 2*r=q*g+2*a+2*b)
    (hc : 2*c=q*g*(g-1)+2*g*a+E) :
    N*(g+k)-2*c = N-(2*r-N)*(g-1)+N*k+2*(g-1)*b-2*a-E := by grind

#print axioms hub_product_gap
#print axioms hub_error
#print axioms overlap_error
#print axioms small_macro_error
#print axioms sieve_precision
#print axioms centered_precision
#print axioms leading_precision
#print axioms conversion_precision
#print axioms strong_moment_algebra
#print axioms centered_moment_algebra
#print axioms cubic_identity
#print axioms cubic_gap_scaled
#print axioms degree_sum_identity
end GlobalCutoff12
