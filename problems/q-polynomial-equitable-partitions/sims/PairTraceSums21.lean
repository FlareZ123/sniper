import Lean

namespace PairTraceSums21

/-- Boundary pair-sums for four increasingly ordered integer eigenvalues.
There are 2d-1 = 7 pair-sums in the list. -/
def chain4 (a b c d : Int) : List Int :=
  [a+a, a+b, a+c, a+d, b+d, c+d, d+d]

theorem chain4_strict (a b c d : Int)
    (hab : a < b) (hbc : b < c) (hcd : c < d) :
    chain4 a b c d |>.Pairwise (· < ·) := by
  simp [chain4, List.pairwise_cons]
  omega

/-- Boundary pair-sums for five increasingly ordered integer eigenvalues:
2d-1 = 9 distinct values. -/
def chain5 (a b c d e : Int) : List Int :=
  [a+a, a+b, a+c, a+d, a+e, b+e, c+e, d+e, e+e]

theorem chain5_strict (a b c d e : Int)
    (hab : a < b) (hbc : b < c) (hcd : c < d) (hde : d < e) :
    chain5 a b c d e |>.Pairwise (· < ·) := by
  simp [chain5, List.pairwise_cons]
  omega

/-- Boundary pair-sums for six increasingly ordered integer eigenvalues:
2d-1 = 11 distinct values. -/
def chain6 (a b c d e f : Int) : List Int :=
  [a+a, a+b, a+c, a+d, a+e, a+f, b+f, c+f, d+f, e+f, f+f]

theorem chain6_strict (a b c d e f : Int)
    (hab : a < b) (hbc : b < c) (hcd : c < d)
    (hde : d < e) (hef : e < f) :
    chain6 a b c d e f |>.Pairwise (· < ·) := by
  simp [chain6, List.pairwise_cons]
  omega

end PairTraceSums21
