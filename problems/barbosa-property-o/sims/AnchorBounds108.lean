import Std
namespace AnchorBounds108
-- Integer maxima produced by the independent exact partition recurrence.
-- These declarations check their scalar comparison, not the recurrence itself.
def maxima : List (Nat × Nat × Nat) := [
  (4, 2, 4),
  (4, 3, 27),
  (4, 4, 256),
  (5, 2, 4),
  (5, 3, 27),
  (5, 4, 256),
  (5, 5, 3125),
  (6, 2, 4),
  (6, 3, 27),
  (6, 4, 256),
  (6, 5, 3125),
  (6, 6, 46656),
  (7, 2, 4),
  (7, 3, 27),
  (7, 4, 256),
  (7, 5, 3125),
  (7, 6, 46656),
  (7, 7, 823543),
  (8, 2, 4),
  (8, 3, 27),
  (8, 4, 256),
  (8, 5, 3125),
  (8, 6, 46656),
  (8, 7, 823543),
  (8, 8, 16777216),
  (9, 2, 4),
  (9, 3, 27),
  (9, 4, 256),
  (9, 5, 3125),
  (9, 6, 46656),
  (9, 7, 823543),
  (9, 8, 16777216),
  (9, 9, 387420489),
  (10, 2, 4),
  (10, 3, 27),
  (10, 4, 256),
  (10, 5, 3125),
  (10, 6, 46656),
  (10, 7, 823543),
  (10, 8, 16777216),
  (10, 9, 387420489),
  (10, 10, 10000000000),
  (11, 2, 4),
  (11, 3, 27),
  (11, 4, 256),
  (11, 5, 3125),
  (11, 6, 46656),
  (11, 7, 823543),
  (11, 8, 16777216),
  (11, 9, 387420489),
  (11, 10, 10000000000),
  (11, 11, 285311670611)
]
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def check : Bool := maxima.all fun (k,t,b) => decide (b <= 2*(k-1)^(t-2)*fact t)
theorem small_k_scalar : check = true := by decide +kernel
theorem start_bound : (125:Rat)/6 <= 22 := by decide +kernel
#print axioms small_k_scalar
#print axioms start_bound
end AnchorBounds108
