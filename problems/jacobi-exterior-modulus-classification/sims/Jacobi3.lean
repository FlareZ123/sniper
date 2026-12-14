import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace Jacobi3

def num (k s : Rat) : Rat := k*(k+s)*(2*k+s+1)*(2*k+s+2)
def den (k s : Rat) : Rat := (k+1)*(k+s+1)*(2*k+s-1)*(2*k+s)
def D (k s : Rat) : Rat := 2*k*k+(-2*s*s+2*s+2)*k-s*s*s+s

theorem diff (k s : Rat) : num k s - den k s = D k s := by
  unfold num den D
  grind

theorem remainder (k s : Rat) : D k s =
    (2*(k-s*s-2))*(k+s+3) + (s*s*s+6*s*s+5*s+12) := by
  unfold D
  grind

theorem cubic_positive (s : Rat) (hs : -2 < s) : 0 < s*s*s+6*s*s+5*s+12 := by
  have ss : 0 ≤ s*s := by
    by_cases h : 0 ≤ s
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -s := by grind
      have p := Rat.mul_nonneg h' h'
      grind
  by_cases h : 0 ≤ s
  · have a : 0 ≤ s*s*s := Rat.mul_nonneg ss h
    grind
  · have a : 0 ≤ (s*s)*(s+6) := Rat.mul_nonneg ss (by grind)
    grind

theorem denominator_positive (k s : Rat) (hk : 2 ≤ k) (hs : -2 < s) : 0 < den k s := by
  unfold den
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (by grind) (by grind)) (by grind)) (by grind)

theorem explicit_degree (k s : Rat) (hk : s*s+2 ≤ k) (hs : -2 < s) : den k s < num k s := by
  have ss : 0 ≤ s*s := by
    by_cases h : 0 ≤ s
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -s := by grind
      have p := Rat.mul_nonneg h' h'
      grind
  have p := Rat.mul_nonneg (a:=2*(k-s*s-2)) (b:=k+s+3) (by grind) (by grind)
  have r := remainder k s
  have d := diff k s
  have c := cubic_positive s hs
  grind

#print axioms diff
#print axioms remainder
#print axioms cubic_positive
#print axioms denominator_positive
#print axioms explicit_degree
end Jacobi3
