import Std

/-!
Exact finite algebra for the Agent 19 degree-four two-support obstruction.

These are coefficient identities and arithmetic statements, not a formalization
of the covariance averaging lemma or the sharp analytic pi/8 theorem.  The
manuscript supplies those bridges. No native_decide, sorry, or extra axioms.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace TwoSupportSOS19

def coeffAt (xs : List Int) (i : Nat) : Int := (xs[i]?).getD 0

def corr (xs : List Int) (k : Nat) : Int :=
  (List.range xs.length).foldl (fun s i => s + coeffAt xs i * coeffAt xs (i+k)) 0

def pn : List Int := [3,-10,45,30,-5]
def aa : List Int := [16,-27,27,-16]
def bb : List Int := [1,-1]
def cc : List Int := [-1,2,-2,2,-1]

-- Nonnegative Laurent lags 0..4; negative lags are equal by real symmetry.
-- These lists exhaust the support because every input degree is coeffAt most four.
theorem torus_sos_coefficients :
    (List.range 5).map (fun k =>
      16 * (if k = 0 then 3969 else 0) - 16 * corr pn k) =
    (List.range 5).map (fun k =>
      5 * corr aa k + 675 * corr bb k + 240 * corr cc k) := by
  decide

def hh : List Int := [1,2,3,4,5,6,7,8,8,7,6,5,4,3,2,1]

def tailCoeff (i j : Nat) : Int :=
  (List.range 15).foldl
    (fun s l => s + coeffAt hh (l+1+i) * coeffAt hh (l+1+j)) 0

def telescopedCoeff (i j : Nat) : Int :=
  coeffAt hh i * coeffAt hh j + tailCoeff i j -
    (if 0 < i ∧ 0 < j then tailCoeff (i-1) (j-1) else 0)

def harmonicCoeff (i j : Nat) : Int :=
  if i = 0 then corr hh j else if j = 0 then corr hh i else 0

-- Complete coefficient array for
-- S(x)S(y)+(1-xy) sum_l T_l(x)T_l(y) = D0+sum_k Dk(x^k+y^k).
-- Both sides have individual degree coeffAt most 15.
theorem harmonic_tail_coefficients :
    (List.range 16).map (fun i =>
      (List.range 16).map (fun j => telescopedCoeff i j)) =
    (List.range 16).map (fun i =>
      (List.range 16).map (fun j => harmonicCoeff i j)) := by
  decide

theorem h_lag_coefficients :
    (List.range 16).map (fun k => corr hh k) =
    [408,400,378,345,304,258,210,163,120,84,56,35,20,10,4,1] := by
  decide

-- Literal two supported monomials 24=2^3*3 and 36=2^2*3^2.
theorem literal_support :
    2^3 * 3^1 = (24 : Nat) ∧ 2^2 * 3^2 = (36 : Nat) := by
  decide

-- (45+30)/63 * (3/7) = 25/49, expressed by exact cross multiplication.
theorem prescribed_mean :
    ((45+30)*3*49 : Int) = 25*63*7 := by
  decide

theorem negative_harmonic_moment :
    (408*49 - 2*25*400 : Int) = -8 := by
  decide

-- Exact coefficient-norm prefactor:
-- (5*86^2+675*2^2+240*8^2)/(16*3969)=3440/3969.
theorem norm_prefactor :
    (5*86^2 + 675*2^2 + 240*8^2 : Nat) = 16*3440 ∧
    (3440 : Nat) < 3969 := by
  decide

def hnat : List Nat := [1,2,3,4,5,6,7,8,8,7,6,5,4,3,2,1]
def natAt (i : Nat) : Nat := (hnat[i]?).getD 0

-- b_l=sum_{j=l}^{15} h_j*(31/21)^(j-l).
-- The following is its numerator on the common denominator 21^15.
def tailNumerator (l : Nat) : Nat :=
  (List.range (16-l)).foldl
    (fun s j => s + natAt (l+j) * 31^j * 21^(15-j)) 0

def massNumerator : Nat :=
  3969 * (tailNumerator 0)^2 +
    3440 * (List.range 15).foldl
      (fun s j => s + (tailNumerator (j+1))^2) 0

theorem coefficient_mass_bound :
    massNumerator < 2^24 * 3969 * 21^30 := by
  decide

-- Error from degree 60 and mass <2^24 coeffAt box side 2^34 is 15/128.
theorem boundary_error :
    (2*60*2^24*128 : Nat) = 15*2^34 := by
  decide

theorem final_strict_gap :
    (-8*128 + 15*49 : Int) = -289 ∧
    (49*128 : Nat) = 6272 ∧
    (-289 : Int) < 0 := by
  decide

#print axioms torus_sos_coefficients
#print axioms harmonic_tail_coefficients
#print axioms h_lag_coefficients
#print axioms literal_support
#print axioms prescribed_mean
#print axioms negative_harmonic_moment
#print axioms norm_prefactor
#print axioms coefficient_mass_bound
#print axioms boundary_error
#print axioms final_strict_gap

end TwoSupportSOS19
