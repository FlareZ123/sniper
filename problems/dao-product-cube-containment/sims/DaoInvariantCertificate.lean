import Std

/- Arithmetic replay for the independent invariant reduction of external
   dtcrb's MO 511761 counterexample. No Mathlib; geometric and ideal-theoretic
   bridges are in the accompanying manuscript, not claimed formalized here. -/
namespace DaoInvariantCertificate

abbrev P := List Int

def add : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def smul (c : Int) (p : P) : P := p.map (c * ·)

def mul : P → P → P
  | [], _ => []
  | a::p, q => add (smul a q) (0::mul p q)

def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (pow p n)

def coeff (p : P) (i : Nat) : Int := p[i]?.getD 0

def normalize (p : P) (n : Nat) : P := (List.range n).map (coeff p)

def f : P := [-1,11,1]
def h : P := [-1,-228,-494,228,-1]
def t : P := [1,-522,-10005,0,-10005,522,1]

-- t(r)^2 + h(r)^3 = 1728 r f(r)^5. Both sides have degree at most 12.
theorem klein_identity :
    normalize (add (pow t 2) (pow h 3)) 13 =
      normalize (smul 1728 (0::pow f 5)) 13 := by decide +kernel

theorem t_remainder :
    normalize t 7 = normalize (add (mul f [-1921876,172386,-15625,511,1])
      [-1921875,21312500]) 7 := by decide +kernel

theorem no_common_root_arithmetic :
    (1921875 : Int)^2 + 11*1921875*21312500 - 21312500^2 = 30517578125 := by decide +kernel

theorem h_square_remainder :
    normalize (pow h 2) 9 = normalize (add (mul f
      [1191406249,-107422342,9707515,-864485,58110,-467,1])
      [1191406250,-13212890625]) 9 := by decide +kernel

theorem t_even_remainder :
    normalize (mul t [1,0,1]) 9 = normalize (add (mul f
      [-238281251,21484886,-1937501,172897,-15624,511,1])
      [-238281250,2642578125]) 9 := by decide +kernel

theorem t_linear_remainder :
    normalize (mul t [0,1]) 8 = normalize (add (mul f
      [21312500,-1921876,172386,-15625,511,1])
      [21312500,-236359375]) 8 := by decide +kernel

theorem determinant_nonzero :
    (1014750 : Int)*1364-91500*15127 = -1500 := by decide +kernel

-- Write z=v/u^2 to express homogeneous coefficient lists. The coefficients
-- are polynomial identities, not divisions in the ring at u=0.
def alpha : P := [72,-180,135]
def beta : P := smul 1728 (pow [-1,1] 5)
def g1 : P := mul alpha (add (pow alpha 2) (smul 3 beta))
def g2 : P := mul beta (add (smul 3 (pow alpha 2)) beta)
def target : P := 0::0::pow (add (pow alpha 2) (smul (-1) beta)) 2

def L (p : P) : Int := 55*coeff p 0 + 10*coeff p 1 + coeff p 2 + 8*coeff p 12

theorem g1_vanishing_low :
    coeff g1 0 = 0 ∧ coeff g1 1 = 0 ∧ coeff g1 2 = 0 := by decide +kernel

theorem g2_four_coeffs :
    coeff g2 0 = -23887872 ∧ coeff g2 1 = 238878720 ∧
      coeff g2 2 = -1074954240 ∧ coeff g2 10 = 2985984 := by decide +kernel

theorem g2_shift0 : L g2 = 0 := by decide +kernel
theorem g2_shift1 : L (0::g2) = 0 := by decide +kernel
theorem g2_shift2 : L (0::0::g2) = 0 := by decide +kernel
theorem target_nonzero : L target = 71663616 := by decide +kernel

-- Degree-24 monomials killed by the generator u*v^3: u exponent > 0,
-- so 3 <= v exponent <= 11. The functional has none of these supports.
def weight (j : Nat) : Int := if j = 0 then 55 else if j = 1 then 10
  else if j = 2 then 1 else if j = 12 then 8 else 0

theorem g3_all_shifts (i j : Nat) (he : i + 2*j + 7 = 24) :
    weight (j+3) = 0 := by
  have h1 : j+3 ≥ 3 := by omega
  have h2 : j+3 ≤ 11 := by omega
  unfold weight
  repeat first | split | omega

-- G1 has v-exponents 3..7, and its weight-9 multiplier has
-- v-exponent at most 4. Every such monomial is killed.
theorem g1_all_shifts (a b : Nat) (ha : 3 ≤ a) (hb : a ≤ 7)
    (hc : b ≤ 4) : weight (a+b) = 0 := by
  unfold weight
  repeat first | split | omega

end DaoInvariantCertificate

#print axioms DaoInvariantCertificate.klein_identity
#print axioms DaoInvariantCertificate.t_remainder
#print axioms DaoInvariantCertificate.no_common_root_arithmetic
#print axioms DaoInvariantCertificate.h_square_remainder
#print axioms DaoInvariantCertificate.t_even_remainder
#print axioms DaoInvariantCertificate.t_linear_remainder
#print axioms DaoInvariantCertificate.determinant_nonzero
#print axioms DaoInvariantCertificate.g1_vanishing_low
#print axioms DaoInvariantCertificate.g2_four_coeffs
#print axioms DaoInvariantCertificate.g2_shift0
#print axioms DaoInvariantCertificate.g2_shift1
#print axioms DaoInvariantCertificate.g2_shift2
#print axioms DaoInvariantCertificate.target_nonzero
#print axioms DaoInvariantCertificate.g3_all_shifts

#print axioms DaoInvariantCertificate.g1_all_shifts
