import Lean

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

namespace ManyDefectDirector

-- The exact extremal construction meets the unequal-step diameter bound.
theorem even_bound (k m d : Int) (hk : 4 ≤ k) (hm : 2 ≤ m)
    (hmd : m ≤ d) (hd : d ≤ k-1) :
    (2*k-1)+(2*k-2)*(2*k-d)-(m-1) ≥ (2*k-1)*(k+1) := by
  have h := Int.mul_nonneg (a := 2*k-2) (b := k-1-d) (by omega) (by omega)
  simp only [Int.mul_sub, Int.mul_add, Int.sub_mul, Int.add_mul, Int.mul_one, Int.one_mul] at h ⊢
  have h2 : (2*k)*(2*k) = 2*(2*k*k) := by ac_rfl
  rw [h2]
  omega

theorem odd_bound (k m d : Int) (hk : 3 ≤ k) (hm : 2 ≤ m)
    (hmd : m ≤ d) (hd : d ≤ k) :
    2*k+(2*k-1)*(2*k+1-d)-(m-1) ≥ 2*k*(k+1) := by
  have h := Int.mul_nonneg (a := 2*k-1) (b := k-d) (by omega) (by omega)
  simp only [Int.mul_sub, Int.mul_add, Int.sub_mul, Int.add_mul, Int.mul_one, Int.one_mul] at h ⊢
  have h2 : (2*k)*(2*k) = 2*(2*k*k) := by ac_rfl
  rw [h2]
  omega

-- Contiguous source transitions never wrap in the represented residue.
theorem contiguous_weight (n d m r s : Int) (hm : 2 ≤ m)
    (hd : m ≤ d) (hn : m ≤ n-d) (hr : 0 ≤ r ∧ r < m)
    (hs : 0 ≤ s ∧ s < m) :
    0 ≤ n-d+r-s ∧ n-d+r-s < n := by omega

-- A large step separation uses a cheap alternating pair.
theorem alternating_pair (n d h : Int) (hd : 0 < d)
    (hh : d ≤ h) (hn : h ≤ n-d) :
    0 ≤ n-d-h ∧ 0 ≤ h-d ∧ (n-d-h)+(h-d)=n-2*d := by omega

-- If the short signed interval lifts do not contain the source set in one
-- width-D arc, their extremes and zero yield a winding triple.
theorem winding_gaps (n D a b : Int) (hn : 2*D < n)
    (ha : 0 < a ∧ a ≤ D) (hb : -D ≤ b ∧ b < 0)
    (hspan : n-D ≤ a-b) :
    (0 < a ∧ a ≤ D) ∧ (0 < n-a+b ∧ n-a+b ≤ D) ∧
    (0 < -b ∧ -b ≤ D) ∧ a+(n-a+b)+(-b)=n := by omega

-- Strictly larger coprime steps cannot be extremizers.
theorem large_step (n m d e : Int) (hn : 7 ≤ n)
    (hm : 2 ≤ m) (hmn : 2*m ≤ n) (he : d+1 ≤ e) :
    n-1+(n-2)*(n-e) < n-1+(n-2)*(n-d)-(m-1) := by
  have h := Int.mul_nonneg (a := n-2) (b := e-d-1) (by omega) (by omega)
  simp only [Int.mul_sub, Int.mul_add, Int.sub_mul, Int.add_mul, Int.mul_one, Int.one_mul] at h ⊢
  omega

#print axioms even_bound
#print axioms odd_bound
#print axioms contiguous_weight
#print axioms alternating_pair
#print axioms winding_gaps
#print axioms large_step
end ManyDefectDirector
