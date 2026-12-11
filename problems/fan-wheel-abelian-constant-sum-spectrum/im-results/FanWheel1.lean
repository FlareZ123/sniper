import Std

namespace FanWheel1

/-- The rim test: all rim labels nonzero, adjacent sums avoid x,
    endpoints avoid x for paths, and the double-sum center equation holds. -/
def rim (k x n : Nat) (wheel : Bool) (a : List Nat) : Bool :=
  a.length == (if wheel then n else n-1) &&
  a.all (fun v => 0 < v && v < k) &&
  (a.zip a.tail).all (fun uv => (uv.1+uv.2)%k != x) &&
  (if wheel then (a.head! + a.getLast!)%k != x
   else a.head! != x && a.getLast! != x) &&
  (2*a.sum)%k == ((n-1)*x)%k

/-- The only small-group even-wheel bases not covered by the uniform
    six-exclusion argument. The indicated complementary pairs may be duplicated. -/
theorem even_wheel_small :
    rim 5 0 4 true [1,2,4,3] = true ∧
    rim 5 1 4 true [1,1,1,1] = true ∧
    rim 5 1 6 true [1,1,1,2,1,4] = true ∧
    rim 6 0 4 true [1,2,5,4] = true ∧
    rim 6 2 4 true [2,3,2,5] = true := by decide

theorem small_dup_pairs :
    (1+4)%5 = 0 ∧ (2+4)%5 = 1 ∧
    (1+5)%6 = 0 ∧ (3+5)%6 = 2 := by decide

/-- For nonzero index over Z3, a path of m rim edges must have t occurrences
    of the minority label, with both endpoints minority and no adjacent pair.
    The necessary congruence always fits the allowed count once m>=5. -/
theorem ternary_fan_count (m : Nat) (hm : 5 ≤ m) :
    ∃ t : Nat, 2 ≤ t ∧ t ≤ (m+1)/2 ∧ t%3 = m%3 := by
  by_cases h0 : m%3=0
  · exact ⟨3, by omega, by omega, by omega⟩
  by_cases h1 : m%3=1
  · exact ⟨4, by omega, by omega, by omega⟩
  · exact ⟨2, by omega, by omega, by omega⟩

theorem ternary_wheel_count (n : Nat) (hn : 3 ≤ n) :
    ∃ t : Nat, t ≤ n/2 ∧ t%3=(n+1)%3 := by
  exact ⟨(n+1)%3, by omega, by omega⟩

/-- Exact elementary center-sum arithmetic of the rim subdivision: if
    the two extra labels sum to x, the required equality is preserved. -/
theorem duplicate_sum (s x n : Int) (h : 2*s=(n-1)*x) :
    2*(s+x)=(n+2-1)*x := by
  calc
    2*(s+x) = 2*s+2*x := by omega
    _ = (n-1)*x+2*x := by rw [h]
    _ = (n+2-1)*x := by rw [show n+2-1=(n-1)+2 by omega, Int.add_mul]

end FanWheel1
#print axioms FanWheel1.even_wheel_small
#print axioms FanWheel1.small_dup_pairs
#print axioms FanWheel1.ternary_fan_count
#print axioms FanWheel1.ternary_wheel_count
#print axioms FanWheel1.duplicate_sum
