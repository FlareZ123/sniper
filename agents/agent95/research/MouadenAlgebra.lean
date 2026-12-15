import Lean

/- Rational coefficient certificates for the first two exponential harmonics
   of the explicit Mouaden kernel. No real-analysis claim is encoded. -/
namespace MouadenAlgebra
abbrev Poly := List Rat

def coeff (p : Poly) (k : Nat) : Rat := p[k]?.getD 0

def add (p q : Poly) (n : Nat) : Poly :=
  (List.range n).map (fun k => coeff p k + coeff q k)

def neg (p : Poly) : Poly := p.map (- ·)

def deriv (p : Poly) : Poly :=
  (List.range p.length).map (fun k => (↑(k+1 : Nat) : Rat) * coeff p (k+1))

def shiftDeriv (p : Poly) (a : Rat) : Poly :=
  add (deriv p) (p.map (fun x => -a*x)) p.length

-- sigma(t) = e^-t P(t) + O(poly(t)e^-2t).
def P : Poly := [-43/3,9,-2,1/6]
def Q : Poly := [-13/3,4,-1,1/6]

-- If v'' = sigma, the first harmonic of v is e^-t Q(t).
theorem v_harmonic : shiftDeriv (shiftDeriv Q 1) 1 = P := by decide +kernel

-- v = M*t-M1 + exp(-t)*Q + ..., phi = v/(1-exp(-t)).
-- Thus the first harmonic of phi is Q + M*t-M1. The M and M1
-- coefficient polynomials are certified separately from the constant one.
def lin : Poly := [0,1,0,0]
def one : Poly := [1,0,0,0]

theorem A_harmonic_constant : shiftDeriv (shiftDeriv Q 1) 1 = [-43/3,9,-2,1/6] := by decide +kernel
theorem A_harmonic_M : shiftDeriv (shiftDeriv lin 1) 1 = [-2,1,0,0] := by decide +kernel
theorem A_harmonic_negM1 : shiftDeriv (shiftDeriv one 1) 1 = one := by decide +kernel

theorem f_harmonic_constant : shiftDeriv (shiftDeriv (shiftDeriv Q 1) 1) 1 = [70/3,-13,5/2,-1/6] := by decide +kernel
theorem f_harmonic_M : shiftDeriv (shiftDeriv (shiftDeriv lin 1) 1) 1 = [3,-1,0,0] := by decide +kernel
theorem f_harmonic_negM1 : shiftDeriv (shiftDeriv (shiftDeriv one 1) 1) 1 = neg one := by decide +kernel

-- Exact moments of the two elementary exponential-polynomial summands
-- of sigma (without the geometric-series zeta term).
-- For real integration these are normalized by n!; the analytic bridge
-- uses integral_0^infty t^j exp(-a*t) dt = j!/a^(j+1).
def normMoment (p : Poly) (n : Nat) (a : Rat) : Rat :=
  ((List.range p.length).map (fun k =>
    coeff p k * ((List.range k).foldl (fun (acc : Rat) j => acc * (↑(n+j+1 : Nat) : Rat)) 1) / (a^(n+k+1)))).foldl (· + ·) 0

def rationalPart (n : Nat) : Rat :=
  normMoment [-43/3,7,-2,1/6] n 1 + normMoment [37/3,13/3] n 2

theorem M_rational_part : rationalPart 0 = -37/12 := by decide +kernel
theorem M1_rational_part : rationalPart 1 = -25/6 := by decide +kernel

#print axioms v_harmonic
#print axioms A_harmonic_M
#print axioms f_harmonic_constant
#print axioms f_harmonic_M
#print axioms f_harmonic_negM1
#print axioms M_rational_part
#print axioms M1_rational_part

-- Second harmonic of sigma: 2t plus the source's e^(-2t) summand.
def Ptwo : Poly := [37/3,19/3,0,0]
def Qtwo : Poly := [14/3,19/12,0,0]
theorem v_second_harmonic : shiftDeriv (shiftDeriv Qtwo 2) 2 = Ptwo := by decide +kernel

-- For n >= 3, sigma_n=2t. Q_n=2t/n^2+4/n^3.
-- The formal D^2-2nD+n^2 equation holds whenever n*u=1.
theorem generic_harmonic (n u t : Rat) (h : n*u = 1) :
  -2*n*(2*u^2) + n^2*(2*t*u^2+4*u^3) = 2*t := by
  calc
    -2*n*(2*u^2) + n^2*(2*t*u^2+4*u^3) =
        2*t*(n*u)^2+4*u*((n*u)^2-n*u) := by grind
    _ = 2*t := by rw [h]; grind

-- The sums of Q_1,Q_2 coefficients and the rational parts of M,M1
-- establish the simplifications at all subsequent harmonics.
theorem phi_second_linear : -37/12 + 4 + 19/12 = (5/2 : Rat) := by decide +kernel
theorem phi_second_constant : 25/6 - 13/3 + 14/3 = (9/2 : Rat) := by decide +kernel

-- Normalized elementary moment formula, arbitrary rational index n after
-- the factorial ratios (n+1)...(n+k) have been expanded.
theorem moment_polynomial (n : Rat) :
  (n+1)*(n+2)*(n+3)/6-2*(n+1)*(n+2)+7*(n+1)-43/3 =
    n^3/6-n^2+(17/6)*n-31/3 := by grind

#print axioms v_second_harmonic
#print axioms generic_harmonic
#print axioms phi_second_linear
#print axioms phi_second_constant
#print axioms moment_polynomial
end MouadenAlgebra
