import Std

namespace MedialPaletteFeedback36

-- x0=2499/1000; c=131/1000; epsilon=1/100000.
-- The arrays are coefficients of the denominator-cleared scalar endpoint
-- polynomials N0 and N1, in ascending degree order (see manuscript).
def p0 : List Int := [457446468279229, -6242502999600000,
  19881907063441542, 12485005999200000, -15548966927721171,
  -6242502999600000]
def p1 : List Int := [980956750663258, -12485005999200000,
  36110251572678597, 43697520997200000, -84059377946347068,
  -49940023996800000, 70664189168005713, 18727508998800000,
  -35100033741000900]

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

-- For p(l) of degree d, substitute l=(i+t)/40. The coefficient
-- of t^j multiplied by 40^d is shiftCoeff. Then bernCoeff is the
-- Bernstein coefficient of index s multiplied by 40^d*d!.
def shiftCoeff (p : List Int) (d i j : Nat) : Int :=
  ((List.range (d+1)).map fun k =>
    if j <= k then p[k]! * Int.ofNat (choose k j * i^(k-j) * 40^(d-k))
    else 0).sum

def bernCoeff (p : List Int) (d i s : Nat) : Int :=
  ((List.range (s+1)).map fun j =>
    shiftCoeff p d i j * Int.ofNat (choose s j * fact j * fact (d-j))).sum

def check (p : List Int) (d : Nat) : Bool :=
  (List.range 20).all fun i =>
    (List.range (d+1)).all fun s => decide (0 < bernCoeff p d i s)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem p0_bernstein : check p0 5 = true := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem p1_bernstein : check p1 8 = true := by decide +kernel

theorem endpoint_squared : (2499 : Nat)^2 = 6245001 := by decide +kernel
theorem base_positive : 2499*1000 + 4*1000^2 > (2499 : Nat)^2 := by decide +kernel
theorem upper_l_cap : 4*(2499-2000) < (2499 : Nat) := by decide +kernel

#print axioms p0_bernstein
#print axioms p1_bernstein
#print axioms endpoint_squared
#print axioms base_positive
#print axioms upper_l_cap

end MedialPaletteFeedback36
