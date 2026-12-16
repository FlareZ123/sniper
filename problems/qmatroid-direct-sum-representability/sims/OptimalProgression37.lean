import Std
namespace OptimalProgression37
theorem mixed_requires_height (n s a b : Nat)
    (ha : s - 1 <= a) (hb : s - 1 <= b) (hs : 2 <= s)
    (hsum : a + b = n - 1) (hn : s <= n) : 2*s - 1 <= n := by omega
theorem small_height_split (n s a b : Nat)
    (hs : 2 <= s) (hn : s <= n) (hsmall : n < 2*s - 1)
    (hsum : a + b = n - 1)
    (hmax : n+s-2 <= max (n-1+a) (s-1+b))
    (hb : b = 0 ∨ s-1 <= b) : a = 0 ∨ b = 0 := by omega
theorem coprime_count (q : Nat) :
    (q*q+1)*(q*q+q+1) = q^4 + (q+1)*q*q + (q*q+q+1) := by
  simp [Nat.mul_add, Nat.add_mul, Nat.pow_succ, Nat.mul_assoc]
  omega
theorem two_defect_dimension (n : Nat) (hn : 4 <= n) :
    2*(n-2) < 2*n-3 := by omega
def groupCount (r : Nat) : Nat := 5+1-r
def coprimePerGroup (r : Nat) : Nat := 5^2-1+r
def duplicateCount (r : Nat) : Nat := groupCount r * (coprimePerGroup r - 1)
example : (List.range 3).map groupCount = [6,5,4] := by decide
example : (List.range 3).map coprimePerGroup = [24,25,26] := by decide
example : (List.range 3).map duplicateCount = [138,120,100] := by decide
#print axioms mixed_requires_height
#print axioms small_height_split
#print axioms coprime_count
#print axioms two_defect_dimension
end OptimalProgression37
