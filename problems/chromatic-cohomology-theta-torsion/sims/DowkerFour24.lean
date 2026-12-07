import Std.Tactic

namespace DowkerFour24

-- The arithmetic after the rationally independent minimal-support reduction.
theorem curvature_budget (n3 n4 e f s : Nat)
    (degrees : 2 * e = 3 * n3 + 4 * n4)
    (corners : 4 * f = 2 * e + s)
    (euler : n3 + n4 + f <= e + 1) :
    n3 + s <= 4 := by omega

theorem curvature_identity (n3 n4 e f s : Int)
    (degrees : 2 * e = 3 * n3 + 4 * n4)
    (corners : 4 * f = 2 * e + s) :
    4 * (n3 + n4 - e + f) = n3 + s := by omega

theorem local_surplus_even (d q s : Nat)
    (h : 2 * q = 2 * d + s) : s % 2 = 0 := by omega

def pos (a : Nat) : Nat := if a = 0 then 0 else 1

theorem degree_two_simple (a b c : Nat)
    (h : a + b + c = 2)
    (hs : 2 <= pos a + pos b + pos c) :
    a <= 1 /\ b <= 1 /\ c <= 1 := by
  unfold pos at hs
  split at hs <;> split at hs <;> split at hs <;> omega

-- Six multiplicities on the loopless link with vertices A,B,C,D:
-- a=AB, b=AC, c=AD, d=BC, e=BD, f=CD.
-- The projected link has min-degree two, so all degree-two directions
-- have distinct neighbors. One direction cannot carry surplus 2 or 4.
theorem single_branch_four (a b c d e f : Nat)
    (hB : a + d + e = 2) (sB : 2 <= pos a + pos d + pos e)
    (hC : b + d + f = 2) (sC : 2 <= pos b + pos d + pos f)
    (hD : c + e + f = 2) (sD : 2 <= pos c + pos e + pos f) :
    a + b + c <= 3 := by
  have h1 := degree_two_simple a d e hB sB
  have h2 := degree_two_simple b d f hC sC
  have h3 := degree_two_simple c e f hD sD
  omega

theorem single_branch_three (a b c : Nat)
    (hB : a + c = 2) (sB : 2 <= pos a + pos c)
    (hC : b + c = 2) (sC : 2 <= pos b + pos c) :
    a + b <= 2 := by
  have h1 := degree_two_simple a c 0 (by omega) (by simpa [pos] using sB)
  have h2 := degree_two_simple b c 0 (by omega) (by simpa [pos] using sC)
  omega

-- In the only possible singular support, two directions have degree 3,
-- two degree 2. Exactly the simple theta or one of two doubled-edge thetas.
theorem theta_classification (a b c d e f : Nat)
    (hA : a + b + c = 3) (hB : a + d + e = 3)
    (hC : b + d + f = 2) (sC : 2 <= pos b + pos d + pos f)
    (hD : c + e + f = 2) (sD : 2 <= pos c + pos e + pos f) :
    (a = 1 /\ b = 1 /\ c = 1 /\ d = 1 /\ e = 1 /\ f = 0) \/
    (a = 2 /\ b = 1 /\ c = 0 /\ d = 0 /\ e = 1 /\ f = 1) \/
    (a = 2 /\ b = 0 /\ c = 1 /\ d = 1 /\ e = 0 /\ f = 1) := by
  have h1 := degree_two_simple b d f hC sC
  have h2 := degree_two_simple c e f hD sD
  omega

-- Replacement of parallel square corners by their difference:
-- the integer relation is S1 - S0 - C = 0. If the combined
-- coefficient vanishes modulo m, the common corner is removed.
theorem combine_coefficients (x y p0 p1 p2 : Int) :
    x * (p1-p0) + y * (p2-p0) =
      (x+y) * (p1-p0) + y * (p2-p1) := by
  simp only [Int.mul_sub, Int.add_mul]
  omega

#print axioms curvature_budget
#print axioms curvature_identity
#print axioms local_surplus_even
#print axioms degree_two_simple
#print axioms single_branch_four
#print axioms single_branch_three
#print axioms theta_classification
#print axioms combine_coefficients
end DowkerFour24
