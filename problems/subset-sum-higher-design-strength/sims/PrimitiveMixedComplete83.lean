import Std

namespace PrimitiveMixedComplete83

-- Exact binomial values in the bounded quotient tables.
def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun z i => z * (n-i)) 1) /
      ((List.range k).foldl (fun z i => z * (i+1)) 1)

def oddRow (p s : Nat) : Bool :=
  if 4 <= s && p <= s then
    let a := s/p
    let b := s-1-a
    let k := p*(s+1)
    decide (16*p*k+4*k*s*s*a < choose 81 b)
  else true

def signedRow (p j : Nat) : Bool :=
  if p <= j then
    let a := j/p
    let b := j-a
    let k := (2*j+1)*p-1
    decide (2*(2*j+1+2*p*k+k*j*j*a) < choose 52 b)
  else true

def ps := [3,5,7,11,13]

theorem odd_table : ps.all (fun p => (List.range 15).all (oddRow p)) = true := by decide +kernel
theorem signed_table : ps.all (fun p => (List.range 15).all (signedRow p)) = true := by decide +kernel

theorem odd_large_numeric : 5*2^9*362880 < (81:Nat)^5 := by decide
theorem signed_large_numeric : 128*3628800 < (81:Nat)^5 := by decide
theorem low_support_numeric : 84*54 < (289-4)*16 := by decide

theorem low_large_p (p : Int) (hp : 17 <= p) :
    3*(p+1)*(4*p+16) < (p*p-4)*(p-1) := by
  -- First use (p-1)/(p+1) >= 16/18, then compare the scaled quadratic.
  have h1 := Int.mul_le_mul_of_nonneg_right (show 17 <= p by omega) (show 0 <= p by omega)
  have h2 : 17*p <= p*p := h1
  have h3 : 54*(4*p+16) < 16*(p*p-4) := by omega
  have h4 := Int.mul_lt_mul_of_pos_right h3 (show 0 < p+1 by omega)
  have h5 := Int.mul_le_mul_of_nonneg_right (show 16*(p+1) <= 18*(p-1) by omega)
    (show 0 <= p*p-4 by omega)
  have hl : 54*(4*p+16)*(p+1) = 18*(3*(p+1)*(4*p+16)) := by
    calc
      54*(4*p+16)*(p+1) = (18*3)*(p+1)*(4*p+16) := by change 54*(4*p+16)*(p+1) = 54*(p+1)*(4*p+16); ac_rfl
      _ = _ := by ac_rfl
  have hr : 16*(p*p-4)*(p+1) = (16*(p+1))*(p*p-4) := by ac_rfl
  have hr' : 18*(p-1)*(p*p-4) = 18*((p*p-4)*(p-1)) := by ac_rfl
  rw [hl,hr] at h4
  rw [hr'] at h5
  omega

end PrimitiveMixedComplete83

#print axioms PrimitiveMixedComplete83.odd_table
#print axioms PrimitiveMixedComplete83.signed_table
#print axioms PrimitiveMixedComplete83.odd_large_numeric
#print axioms PrimitiveMixedComplete83.signed_large_numeric
#print axioms PrimitiveMixedComplete83.low_support_numeric
#print axioms PrimitiveMixedComplete83.low_large_p
