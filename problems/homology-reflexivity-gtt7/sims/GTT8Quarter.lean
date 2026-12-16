import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace GTT8Quarter

/-- Four times the candidate GTT(8) matrix, so feasibility is integral arithmetic. -/
def mat : Array (Array Nat) := #[
  #[0,1,1,4,2,4,4,4],
  #[3,0,1,4,4,3,4,3],
  #[3,3,0,4,4,4,3,3],
  #[0,0,0,0,2,2,3,1],
  #[2,0,0,2,0,2,3,3],
  #[0,1,0,2,2,0,1,3],
  #[0,0,1,1,1,3,0,2],
  #[0,1,1,3,1,1,2,0]]

def a (i j : Fin 8) : Nat := (mat.getD i.val #[]).getD j.val 0

theorem feasible :
    (∀ i : Fin 8, a i i = 0) ∧
    (∀ i j : Fin 8, a i j ≤ 4) ∧
    (∀ i j : Fin 8, i ≠ j → a i j + a j i = 4) ∧
    (∀ i j k : Fin 8, i ≠ j → j ≠ k → i ≠ k →
       4 ≤ a i j + a j k + a k i ∧ a i j + a j k + a k i ≤ 8) := by
  decide

theorem quarter_entry : a 0 1 = 1 := by decide

/-- The selected 18 tight triangle equations have trivial integer kernel after
    fixing the ten tight box coordinates. An integer coefficient matrix has
    trivial real kernel iff its integer kernel is trivial (rational row reduction). -/
theorem nullspace (a b c d e f g h i j k l m n o p q r : Int)
    (h126 : a + e = 0) (h128 : a + f = 0)
    (h137 : b + g = 0) (h138 : b + h = 0)
    (h145 : i - c = 0) (h156 : c + m = 0)
    (h237 : d + g = 0) (h258 : o - f = 0)
    (h267 : e + p = 0) (h347 : k - g = 0)
    (h357 : n - g = 0) (h358 : o - h = 0)
    (h368 : q - h = 0) (h458 : i + o - l = 0)
    (h467 : j + p - k = 0) (h468 : j + q - l = 0)
    (h478 : k + r - l = 0) (h567 : m + p - n = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 ∧ f = 0 ∧
    g = 0 ∧ h = 0 ∧ i = 0 ∧ j = 0 ∧ k = 0 ∧ l = 0 ∧
    m = 0 ∧ n = 0 ∧ o = 0 ∧ p = 0 ∧ q = 0 ∧ r = 0 := by
  omega

/-- Check the exact list of tight box coordinates and tight triangle rows.
    Fin indices here are one smaller than the manuscript's vertex labels. -/
def box : List (Fin 8 × Fin 8) :=
  [(0,3),(0,5),(0,6),(0,7),(1,3),(1,4),(1,6),(2,3),(2,4),(2,5)]
def tri : List (Fin 8 × Fin 8 × Fin 8) :=
  [(0,1,5),(0,1,7),(0,2,6),(0,2,7),(0,3,4),(0,4,5),
   (1,2,6),(1,4,7),(1,5,6),(2,3,6),(2,4,6),(2,4,7),
   (2,5,7),(3,4,7),(3,5,6),(3,5,7),(3,6,7),(4,5,6)]

theorem boxes_tight : ∀ ij ∈ box, a ij.1 ij.2 = 4 := by decide

theorem triangles_tight : ∀ ijk ∈ tri,
    a ijk.1 ijk.2.1 + a ijk.2.1 ijk.2.2 + a ijk.2.2 ijk.1 = 4 ∨
    a ijk.1 ijk.2.1 + a ijk.2.1 ijk.2.2 + a ijk.2.2 ijk.1 = 8 := by decide

#print axioms feasible
#print axioms nullspace
#print axioms boxes_tight
#print axioms triangles_tight

end GTT8Quarter
