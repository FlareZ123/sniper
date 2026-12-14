import Std

/-! Exact finite algebra for c(8)=c(12)=3/7. This checks the rational cubic
SOS and harmonic certificate, not the complete covariance interpretation. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace CubicTwoSupport19

def coeffAt (xs : List Int) (i : Nat) : Int := (xs[i]?).getD 0
def corr (xs : List Int) (k : Nat) : Int :=
  (List.range xs.length).foldl (fun s i => s + coeffAt xs i * coeffAt xs (i+k)) 0

def pn : List Int := [3,-11,31,17]
def aa : List Int := [51,-47,47,-51]
def bb : List Int := [1,-1]

theorem torus_sos_coefficients :
    (List.range 4).map (fun k =>
      51 * (if k = 0 then 1600 else 0) - 51 * corr pn k) =
    (List.range 4).map (fun k => corr aa k + 800 * corr bb k) := by decide

def hh : List Int := [1,2,3,4,5,6,7,7,6,5,4,3,2,1]
def tailCoeff (i j : Nat) : Int :=
  (List.range 13).foldl
    (fun s l => s + coeffAt hh (l+1+i) * coeffAt hh (l+1+j)) 0

def telescopedCoeff (i j : Nat) : Int :=
  coeffAt hh i * coeffAt hh j + tailCoeff i j -
    (if 0 < i ∧ 0 < j then tailCoeff (i-1) (j-1) else 0)
def harmonicCoeff (i j : Nat) : Int :=
  if i = 0 then corr hh j else if j = 0 then corr hh i else 0

theorem harmonic_tail_coefficients :
    (List.range 14).map (fun i => (List.range 14).map (fun j => telescopedCoeff i j)) =
    (List.range 14).map (fun i => (List.range 14).map (fun j => harmonicCoeff i j)) := by decide

theorem h_lag_coefficients :
    (List.range 14).map (fun k => corr hh k) =
    [280,273,254,226,192,155,118,84,56,35,20,10,4,1] := by decide

theorem literal_support :
    2^3 * 3^0 = (8 : Nat) ∧ 2^2 * 3^1 = (12 : Nat) := by decide

theorem prescribed_mean :
    ((31+17)*3*35 : Int) = 18*40*7 := by decide

theorem negative_harmonic_moment :
    (5*(280*35 - 2*18*273) : Int) = -4*35 := by decide

theorem norm_prefactor :
    ((196^2 + 800*2^2)*100 : Nat) = 51*81600 := by decide

def hnat : List Nat := [1,2,3,4,5,6,7,7,6,5,4,3,2,1]
def natAt (i : Nat) : Nat := (hnat[i]?).getD 0
-- b_l=sum_{j=l}^{13} h_j*(31/20)^(j-l), on denominator20^13.
def tailNumerator (l : Nat) : Nat :=
  (List.range (14-l)).foldl
    (fun s j => s + natAt (l+j) * 31^j * 20^(13-j)) 0

def massNumerator : Nat :=
  100 * (tailNumerator 0)^2 +
    51 * (List.range 13).foldl (fun s j => s + (tailNumerator (j+1))^2) 0

theorem coefficient_mass_bound :
    massNumerator < 2^23 * 100 * 20^26 := by decide

theorem boundary_error :
    (2*39*2^23*64 : Nat) = 39*2^30 := by decide

theorem final_strict_gap :
    (-4*64 + 39*5 : Int) = -61 ∧ (5*64 : Nat) = 320 ∧ (-61 : Int) < 0 := by decide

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
end CubicTwoSupport19
