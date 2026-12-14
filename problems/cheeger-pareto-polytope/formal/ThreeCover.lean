import Std

def cut (r a b e z : Int) : Int :=
  (r+1)*a*(3-a) + (2*r+1)*(2*a+2*b-2*e) + (2*r+2)*(if z=0 then a else 3-a) + (2*r+1)*(if z=0 then b else 3-b)
def size (r a b z : Int) : Int := a*(8*r+6)+b*(2*r+1)+z
def mass (r : Int) : Int := 12*r+9

def valid (a b e z : Nat) : Bool :=
  if e <= b && e <= 2*a then
    let ca := cut 0 a b e z
    let cb := cut 1 a b e z
    let sa := size 0 a b z
    let sb := size 1 a b z
    (sa <= ca) && (sb-sa <= cb-ca) &&
      (if z=1 then mass 0 <= ca && mass 1-mass 0 <= cb-ca else true)
  else true
theorem finite_coefficients : (List.range 2).all (fun a => (List.range 4).all (fun b => (List.range 3).all (fun e => (List.range 2).all (fun z => valid a b e z)))) = true := by decide
theorem affine_nonnegative (a b r : Int) (ha : 0 <= a) (hb : 0 <= b) (hr : 0 <= r) : 0 <= a*r+b := by
  have h := Int.mul_nonneg ha hr
  omega
theorem exact_lobe_coefficients : cut 0 1 0 0 0 = size 0 1 0 0 ∧ cut 1 1 0 0 0 = size 1 1 0 0 := by decide
theorem exact_tight_coefficients : cut 0 1 2 2 1 = mass 0 ∧ cut 1 1 2 2 1 = mass 1 := by decide
theorem equality_bound (r : Int) : 5*mass r = 2*(30*r+22)+1 := by simp [mass]; omega

#print axioms finite_coefficients
#print axioms affine_nonnegative
#print axioms exact_lobe_coefficients
#print axioms exact_tight_coefficients
#print axioms equality_bound
