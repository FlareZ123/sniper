import Std

namespace InactiveLeastNonzero83

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun z i => z * (n-i)) 1) /
      ((List.range k).foldl (fun z i => z * (i+1)) 1)

def row (p s : Nat) : Bool :=
  if p <= s then
    let a := s/p
    decide (2*p*((s+1)*(s+3)+2)+2*p*(s+1)^2*s^2*a < choose 81 (s-a))
  else true

theorem small_table : [3,5,7,11,13].all (fun p => (List.range 15).all (row p)) = true := by decide +kernel

theorem large_numeric : 3*4^10*3628800 < 3^10*(81:Nat)^5 := by decide +kernel

theorem low_margin (g : Int) (hg : 81 <= g) :
    11*g*g+g+9 < 9*(2*g-3)*(g-2) := by
  have h : 0 < g*(7*g-64) := Int.mul_pos (by omega) (by omega)
  grind

theorem p_le_g9 (p g : Int) (hp : 3 <= p) (hg : 81 <= g) (hsq : p*p <= g) : 9*p <= g := by
  by_cases h : p <= 9
  · omega
  · have hprod : 0 <= p*(p-9) := Int.mul_nonneg (by omega) (by omega)
    grind

end InactiveLeastNonzero83

#print axioms InactiveLeastNonzero83.small_table
#print axioms InactiveLeastNonzero83.large_numeric
#print axioms InactiveLeastNonzero83.low_margin
#print axioms InactiveLeastNonzero83.p_le_g9
