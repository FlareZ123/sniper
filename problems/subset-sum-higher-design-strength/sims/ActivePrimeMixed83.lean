import Std

namespace ActivePrimeMixed83

-- Only the bounded quotient arithmetic is claimed to be formal here.
def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun z i => z * (n-i)) 1) /
      ((List.range k).foldl (fun z i => z * (i+1)) 1)

def oddRow (p s : Nat) : Bool :=
  if 4 <= s && p <= s then
    let a := s/p
    let b := s-1-a
    decide (81*(s+1)*(16*p+4*s*s*a) < 16*choose 81 b)
  else true

def signedRow (p j : Nat) : Bool :=
  if 3 <= j && p <= j then
    let a := j/p
    let b := j-a
    decide (16*(2*j+1)+81*(2*j+1)*(2*p+j*j*a) < 8*choose 52 b)
  else true

def ps := [3,5,7,11,13]

theorem odd_table : ps.all (fun p => (List.range 15).all (oddRow p)) = true := by decide +kernel
theorem signed_table : ps.all (fun p => (List.range 15).all (signedRow p)) = true := by decide +kernel

theorem odd_large_numeric : 2^9*362880 < 10*(81:Nat)^4 := by decide +kernel
theorem signed_large_numeric : 2^9*3628800 < 100*(81:Nat)^4 := by decide +kernel

theorem ballot_two (g : Int) (hg : 81 <= g) :
    10*(6*g+1) < (g-2)*(g-5) := by
  have h : 0 < g*(g-67) := Int.mul_pos (by omega) (by omega)
  grind

theorem ballot_four (g : Int) (hg : 81 <= g) :
    12*(6*g+1) < (g-3)*(g-4) := by
  have h : 0 < g*(g-79) := Int.mul_pos (by omega) (by omega)
  grind

end ActivePrimeMixed83

#print axioms ActivePrimeMixed83.odd_table
#print axioms ActivePrimeMixed83.signed_table
#print axioms ActivePrimeMixed83.odd_large_numeric
#print axioms ActivePrimeMixed83.signed_large_numeric
#print axioms ActivePrimeMixed83.ballot_two
#print axioms ActivePrimeMixed83.ballot_four
