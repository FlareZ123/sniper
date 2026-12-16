import Lean

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace PLRS29

-- The coefficient list is in lag order, c_1 first.
def coeff : List Nat := [1,0,2,2,1,4,1,4,2,2,3,1,2]

def nextTerm (c h : List Nat) : Nat :=
  ((c.zip h.reverse).map (fun p => p.1 * p.2)).sum +
    if h.length < c.length then 1 else 0

def plrsPrefix (c : List Nat) : Nat → List Nat
  | 0 => []
  | n+1 => if n = 0 then [1] else
      let h := plrsPrefix c n
      h ++ [nextTerm c h]

def gapsFrom (s : Nat) : List Nat → List Int
  | [] => []
  | x :: xs => ((1 : Int) + (s : Int) - (x : Int)) :: gapsFrom (s+x) xs

def gaps (c : List Nat) (n : Nat) : List Int := gapsFrom 0 (plrsPrefix c n)

theorem valid_coefficients : coeff.length = 13 ∧ coeff.head? = some 1 ∧ coeff.getLast? = some 2 := by decide

theorem exact_prefix : plrsPrefix coeff 29 =
 [1,2,3,6,13,25,50,101,202,403,807,1614,3228,6455,12910,25820,51641,103281,206563,413126,826252,1652503,3305007,6610013,13220027,26440053,52880106,105760212,211520426] := by decide

theorem exact_gaps : gaps coeff 29 =
 [0,0,1,1,0,1,1,0,0,1,0,0,0,1,1,1,0,1,0,0,0,1,0,1,0,1,1,1,-1] := by decide

theorem prefix_passes : (gaps coeff 28).all (fun x => x >= 0) = true := by decide

theorem fails_at_29 : (gaps coeff 29).getLast? = some (-1) := by decide

theorem cutoff_is_25 : 2 * coeff.length - 1 = 25 := by decide

#print axioms valid_coefficients
#print axioms exact_prefix
#print axioms exact_gaps
#print axioms prefix_passes
#print axioms fails_at_29
#print axioms cutoff_is_25

end PLRS29
