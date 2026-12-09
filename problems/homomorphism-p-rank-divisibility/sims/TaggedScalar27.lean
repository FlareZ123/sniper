import Std

namespace TaggedScalar27

-- The rank budget limits the order-p scalar stabilizer.  If the number
-- of active tags exceeds the remainder of r modulo n, one further
-- p-factor survives either from an unsaved tag or from the floor loss.
theorem floorTagLoss (r u h j n : Nat) (_hn : 0 < n)
    (hu : u + h ≤ r) (hj : h ≤ j) :
    u / n + h + (if r % n < j then 1 else 0) ≤ r / n + j := by
  have hdiv : u / n ≤ r / n := Nat.div_le_div_right (by omega)
  split
  next hs =>
    by_cases hlt : h < j
    · omega
    · have hEq : h = j := by omega
      have hd := Nat.div_add_mod r n
      have hm : u < n * (r / n) := by omega
      have hd' : u / n < r / n := Nat.div_lt_of_lt_mul hm
      omega
  next _ => omega

-- Written without truncated subtraction, to match the orbit exponent.
theorem orbitExponent (e r u h j n cj a : Nat) (_hn : 0 < n)
    (ha : 1 ≤ a) (hu : u + h ≤ r) (hj : h ≤ j)
    (he : r + cj + a*j ≤ e + u/n + h) :
    r + cj + (a-1)*j + (if r%n < j then 1 else 0) ≤ e + r/n := by
  have hf := floorTagLoss r u h j n _hn hu hj
  have hs : a = (a-1)+1 := by omega
  have hm : a*j = (a-1)*j+j := by
    conv => lhs; rw [hs, Nat.add_mul, Nat.one_mul]
  omega

def choose2 (j : Nat) : Nat := j*(j-1)/2

theorem largeScalar (a j k : Nat) (hj : j ≤ k)
    (ha : k-1 ≤ 2*(a-1)) : choose2 j ≤ (a-1)*j := by
  have hh : j-1 ≤ 2*(a-1) := by omega
  have hm := Nat.mul_le_mul_left j hh
  have he : j*(2*(a-1)) = 2*((a-1)*j) := by
    ac_rfl
  rw [he] at hm
  unfold choose2
  omega

-- All active-tag strata recover the full GL_d correction in the
-- high-order scalar regime; the group-theoretic hypotheses are inputs.
theorem fullCorrection (e r u h j k n c cj a : Nat) (hn : 0<n)
    (ha : 1≤a) (hu : u+h≤r) (hh : h≤j) (hj : j≤k)
    (ha' : k-1 ≤ 2*(a-1)) (hc : c = cj + choose2 j)
    (he : r+cj+a*j ≤ e+u/n+h) : r+c ≤ e+r/n := by
  have hb := orbitExponent e r u h j n cj a hn ha hu hh he
  have hl := largeScalar a j k hj ha'
  omega

-- At the boundary, a divisibility guarantee reaches rank r exactly.
theorem rankBoundary (e r L c : Nat) (he : r+c ≤ e+L)
    (hL : L ≤ c) : r ≤ e := by omega

-- All integer consequences are checked independently of any group model.
#print axioms floorTagLoss
#print axioms orbitExponent
#print axioms largeScalar
#print axioms fullCorrection
#print axioms rankBoundary

end TaggedScalar27
