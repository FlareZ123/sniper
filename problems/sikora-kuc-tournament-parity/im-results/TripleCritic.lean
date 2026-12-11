import Std

namespace TripleCritic

-- a,b,c encode the arcs 0->1, 1->2, 2->0, respectively.
def cyclic (a b c : Bool) : Bool := (a && b && c) || (!a && !b && !c)
def sw (a x y : Bool) : Bool := if x == y then a else !a
def mid (x y z : Bool) : Bool := (x == z) && !(x == y)
def alt3 (a b c x y z : Bool) : Bool :=
  (a && b && !c && mid x y z) ||
  (!c && !b && a && mid x z y) ||
  (!a && !c && b && mid y x z) ||
  (b && c && !a && mid y z x) ||
  (c && a && !b && mid z x y) ||
  (!b && !a && c && mid z y x)

theorem switching_triple : forall a b c x y z : Bool,
    alt3 a b c x y z =
      (!(x == y && y == z) && cyclic (sw a x y) (sw b y z) (sw c z x)) := by
  decide

-- Degree-sum version of the cyclic triangle defect.
def sumSq (xs : List Int) : Int := (xs.map (fun x => x*x)).sum
def falling (xs : List Int) : Int := (xs.map (fun x => x*(x-1))).sum
def centered (c : Int) (xs : List Int) : Int := (xs.map (fun x => (2*x-c)*(2*x-c))).sum

theorem centered_identity (c : Int) (xs : List Int) :
    centered c xs = 4*sumSq xs - 4*c*xs.sum + (xs.length : Int)*c*c := by
  induction xs with
  | nil => simp [centered, sumSq]
  | cons x xs ih => simp [centered, sumSq] at ih |-; grind

theorem falling_identity (xs : List Int) : falling xs = sumSq xs - xs.sum := by
  induction xs with
  | nil => simp [falling, sumSq]
  | cons x xs ih => simp [falling, sumSq] at ih |-; grind

theorem cycle_defect (xs : List Int) (n C : Int)
    (hn : (xs.length : Int) = n) (hs : 2*xs.sum = n*(n-1))
    (hc : 6*C + 3*falling xs = n*(n-1)*(n-2)) :
    24*C + 3*centered (n-1) xs = n^3-n := by
  have h := centered_identity (n-1) xs
  have h' := falling_identity xs
  grind

-- The sorted-degree expression is a sum of quadratics. Integer parity
-- gives a sharp pointwise bound even when the colour classes are unequal.
theorem square_completion (x c : Int) :
    4 * (x * (c - x)) + (2*x-c)*(2*x-c) = c*c := by
  grind

theorem odd_square (x c : Int) (hc : c % 2 = 1) :
    1 <= (2*x-c)*(2*x-c) := by
  have hn : 2*x-c ≠ 0 := by omega
  by_cases hp : 0 < 2*x-c
  · have hh : 1 <= 2*x-c := by omega
    have := Int.mul_le_mul_of_nonneg_right hh (show 0 <= 2*x-c by omega)
    simp at this
    omega
  · have hh : 2*x-c <= -1 := by omega
    have := Int.mul_le_mul_of_nonneg_right (show 1 <= -(2*x-c) by omega) (show 0 <= -(2*x-c) by omega)
    grind

def sqSum (b r : Int) : Nat → Int
  | 0 => 0
  | k+1 => sqSum b r k + (r+2*(Int.ofNat k+1)-b-1)^2

theorem sum_squares_general (b r : Int) (k : Nat) :
    3*sqSum b r k =
    Int.ofNat k * (3*(r-b+Int.ofNat k)^2 + (Int.ofNat k)^2-1) := by
  induction k with
  | zero => simp [sqSum]
  | succ k ih =>
    simp [sqSum]
    grind

theorem combined_sum (b r : Nat) :
    3*(sqSum (Int.ofNat b) (Int.ofNat r) b + sqSum (Int.ofNat r) (Int.ofNat b) r) =
    (Int.ofNat b + Int.ofNat r)^3 - (Int.ofNat b+Int.ofNat r) := by
  have hb := sum_squares_general (Int.ofNat b) (Int.ofNat r) b
  have hr := sum_squares_general (Int.ofNat r) (Int.ofNat b) r
  grind

-- A certificate for the exact combined deficit identity, using the
-- finite counting reduction proved in the accompanying manuscript.
theorem sharp_from_defect (n A D E : Int)
    (h : 24*A + 3*D + 24*E = n^3 - n)
    (hE : 0 <= E) (hD : 0 <= D)
    (he : n % 2 = 0 → n <= D) :
    24*A <= n^3 - n - (if n % 2 = 0 then 3*n else 0) := by
  split <;> omega

-- Sharpness arithmetic after stars-and-bars on the alternating order.
theorem sharp_even (h : Int) :
    24*(h*(h*h-1)) = 3*((2*h)^3-4*(2*h)) := by grind

theorem sharp_odd (h : Int) :
    24*(h*(h+1)*(2*h+1)) = 6*((2*h+1)^3-(2*h+1)) := by grind

#print axioms switching_triple
#print axioms centered_identity
#print axioms falling_identity
#print axioms cycle_defect
#print axioms square_completion
#print axioms odd_square
#print axioms sum_squares_general
#print axioms combined_sum
#print axioms sharp_from_defect
#print axioms sharp_even
#print axioms sharp_odd
end TripleCritic
