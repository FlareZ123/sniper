import Std

namespace SchneiderEightFacet39

/-- Integer-scaled slice polynomial, after the two largest upper bounds
    are automatically respected. Its common positive geometric factor
    is omitted. -/
def sq (x : Int) : Int := x*x
def F (b q : Int) : Int := sq q - sq (max 0 (q-b))

-- Work with integer scaling. Homogeneity extends rational certificates;
-- the prose argument establishes the real-valued convexity.
theorem lower_formula (b q : Int) (h : q ≤ b) : F b q = q*q := by
  unfold F sq
  rw [Int.max_eq_left (by omega : q-b ≤ 0)]
  simp

theorem upper_formula (b q : Int) (h : b ≤ q) : F b q = 2*b*q - b*b := by
  unfold F sq
  rw [Int.max_eq_right (by omega : 0 ≤ q-b)]
  grind

/-- A symmetric shift cannot reduce the mean of F. -/
theorem midpoint_convex (b w s : Int) (hs : 0 ≤ s) :
    2*F b w ≤ F b (w-s) + F b (w+s) := by
  by_cases hL : w+s ≤ b
  · rw [lower_formula b w (by omega), lower_formula b (w-s) (by omega), lower_formula b (w+s) hL]
    have hp : 0 ≤ s*s := Int.mul_nonneg hs hs
    grind
  · by_cases hR : b ≤ w-s
    · rw [upper_formula b w (by omega), upper_formula b (w-s) hR, upper_formula b (w+s) (by omega)]
      grind
    · by_cases hm : w ≤ b
      · rw [lower_formula b w hm, lower_formula b (w-s) (by omega), upper_formula b (w+s) (by omega)]
        -- Let d=b-w, 0<=d<s. The midpoint difference equals
        -- s^2+2*d*s-d^2 = s^2+d*(2*s-d).
        have hp : 0 ≤ s*s := Int.mul_nonneg hs hs
        have hd : 0 ≤ b-w := by omega
        have hds : 0 ≤ 2*s-(b-w) := by omega
        have hprod := Int.mul_nonneg hd hds
        grind
      · rw [upper_formula b w (by omega), lower_formula b (w-s) (by omega), upper_formula b (w+s) (by omega)]
        have hd : 0 ≤ b-(w-s) := by omega
        have hp := Int.mul_nonneg hd hd
        grind

/-- Largest coefficient implies the remaining tail is at most twice
    the second-smallest coefficient. -/
theorem tail_bound (a1 a2 a3 a4 : Int) (h12 : a2 ≤ a1) (h34 : a4 ≤ a3) :
    a2+a3+a4-a1 ≤ 2*a3 := by omega

/-- A saturated half-difference forces the midpoint shift to vanish
    on that coordinate. Variables are in twice-width scaling. -/
theorem saturated_midpoint (x y v : Int) (hx : -1 ≤ x ∧ x ≤ 1)
    (hy : -1 ≤ y ∧ y ≤ 1) (hv : v = 1 ∨ v = -1)
    (hd : x-y = 2*v) : x+y = 0 := by omega

/-- Coordinate admissibility yields the tail displacement bound.
    Here q is the free coordinate after multiplying by its positive
    weight; the other coordinates have zero midpoint displacement. -/
theorem admissible_tail (a q s : Int)
    (hx : -a ≤ q-a-s ∧ q-a-s ≤ a)
    (hy : -a ≤ -(q-a)-s ∧ -(q-a)-s ≤ a) :
    0 ≤ q-s ∧ q-s ≤ 2*a ∧ 0 ≤ q+s ∧ q+s ≤ 2*a := by omega

#print axioms lower_formula
#print axioms upper_formula
#print axioms midpoint_convex
#print axioms tail_bound
#print axioms saturated_midpoint
#print axioms admissible_tail
end SchneiderEightFacet39
