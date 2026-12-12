import Std
namespace RibbonCone37

-- Forward differences; sequences may be extended arbitrarily beyond the finite
-- interval, since the identity uses only the entries in the difference window.
def diff : Nat -> (Int -> Int) -> Int -> Int
  | 0, f, i => f i
  | m+1, f, i => diff m f i - diff m f (i+1)

theorem diffLinear (m : Nat) (K : Int) (f : Int -> Int) (i : Int) :
    diff (m+1) (fun j => (K-j)*f j) i =
      (K-i)*diff (m+1) f i + (Int.ofNat m+1)*diff m f (i+1) := by
  induction m generalizing i with
  | zero => simp [diff]; grind
  | succ m ih =>
    rw [diff, ih, ih]
    simp only [diff]
    grind

-- The boundary window is especially important: no complete-monotonicity
-- assumption on the old difference past its last entry is needed.
theorem diffBoundary (m : Nat) (f : Int -> Int) (i : Int) :
    diff (m+1) (fun j => (i+Int.ofNat m+1-j)*f j) i =
      (Int.ofNat m+1)*diff m f i := by
  rw [diffLinear]
  simp only [diff]
  grind

-- Interior domination by the tail-sum lower bound.
theorem interior (A K m x y Q : Int) (hx : 0 <= x) (hy : 0 <= y)
    (hK : K <= A) (hm : m <= A) (hQ : x+y <= Q) (hA : 0 <= A) :
    0 <= A*Q-K*x-m*y := by
  have h1 := Int.mul_nonneg (show 0 <= A-K by omega) hx
  have h2 := Int.mul_nonneg (show 0 <= A-m by omega) hy
  have h3 := Int.mul_nonneg hA (show 0 <= Q-x-y by omega)
  grind

theorem boundary (A m x Q : Int) (hx : 0 <= x) (hm : m <= A)
    (hQ : x <= Q) (hA : 0 <= A) : 0 <= A*Q-m*x := by
  have h1 := Int.mul_nonneg (show 0 <= A-m by omega) hx
  have h2 := Int.mul_nonneg hA (show 0 <= Q-x by omega)
  grind

-- The same-direction Hardy average comparison, after clearing denominators.
theorem hardy (A a m x H : Int) (hx : 0 <= x) (hH : (a+1)*x <= (a+m+1)*H)
    (hA : 0 <= A) (ha : 0 <= a+1) (hc : a+m+1 <= A) :
    0 <= (a+m+1)*(A*H-(a+1)*x) := by
  have h1 := Int.mul_nonneg hA (show 0 <= (a+m+1)*H-(a+1)*x by omega)
  have h2 := Int.mul_nonneg (show 0 <= A-(a+m+1) by omega) (Int.mul_nonneg ha hx)
  grind

-- Homogenization of a single rank transition.
theorem homogenize (A t p s : Int) :
    (t+A)*p+t*(A*s-p) = A*(p+t*s) := by grind

#print axioms diffLinear
#print axioms diffBoundary
#print axioms interior
#print axioms boundary
#print axioms hardy
#print axioms homogenize
end RibbonCone37
