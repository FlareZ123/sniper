import Std

namespace LineGraphBipartiteKernel49

/-- The eigenvalue-square count and codimension interlacing imply the
    exact integer form of the bipartite marked-subcubic signature bound. -/
theorem bipartite_marked_kernel_arithmetic
    (n k d t : Nat) (s : Int)
    (hk : k <= n)
    (ht : 2 * (n - k) <= d + 3 * k + 8 * t)
    (hs : s <= (n : Int) - (t : Int)) :
    8 * s <= 6 * (n : Int) + (d : Int) + 5 * (k : Int) := by
  omega

/-- In a cubic kernel, the signature bound gives the required defect
    inequality, with an additional 3k/8 margin from the marks. -/
theorem cubic_defect_margin
    (b k : Nat) (s : Int)
    (hs : 8 * s <= 6 * (b : Int) + 5 * (k : Int)) :
    2 * (b : Int) + 3 * (k : Int) <=
      8 * ((b : Int) + (k : Int)) - 8 * s := by
  omega

end LineGraphBipartiteKernel49
