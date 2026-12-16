import Std

namespace WeightedCover22

-- Exact integer forms of the minimized central-copy quadratic.
theorem one_copy (a : Int) :
    6*a*a + 16*a*a + 8*a*a = 30*a*a := by grind

theorem two_copies (a b s : Int) (hs : s = a+b) :
    6*s*s + 16*a*s + 8*(a*a+b*b) = 14*s*s + 16*a*a := by
  subst s
  grind

theorem three_copies (a b c s : Int) (hs : s = a+b+c) :
    3*(6*s*s + 16*a*s + 8*(a*a+b*b+c*c)) - 26*s*s =
      4*(3*a+s)*(3*a+s) + 12*(b-c)*(b-c) := by
  subst s
  grind

theorem cover_completion (w y h beta : Int) :
    w*(w*beta*beta+2*y*h*beta)+y*y*h*h = (w*beta+y*h)*(w*beta+y*h) := by
  grind

def weights : List Nat := [453,397,453,302,368,453]
def counts : List Nat := [3,3,3,2,3,3]
def covers : List (List Nat) := [[1,2,3,4,5],[0,2,4,5],[0,1,3,4,5],[0,1,2,4,5],[0,1,3,5],[0,1,2,3,4]]
def margins : List Int := (List.range 6).map fun i =>
  (Int.ofNat counts[i]!)*(Int.ofNat ((covers[i]!).map fun j => weights[j]!).sum) - (16-(Int.ofNat counts[i]!))*(Int.ofNat weights[i]!)
theorem exact_margins : margins = [30,20,30,20,31,30] := by decide +kernel
theorem strict_margins : margins.all (fun a => a > 0) = true := by decide +kernel

#print axioms one_copy
#print axioms two_copies
#print axioms three_copies
#print axioms cover_completion
#print axioms exact_margins
#print axioms strict_margins
end WeightedCover22
