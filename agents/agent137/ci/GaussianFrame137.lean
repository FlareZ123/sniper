import Std

namespace GaussianFrame137

-- Dot products and the two squared norms of a finite paired coordinate list.
def dot : List (Int × Int) → Int
  | [] => 0
  | (x,y) :: t => x*y + dot t

def normX : List (Int × Int) → Int
  | [] => 0
  | (x,_) :: t => x*x + normX t

def normY : List (Int × Int) → Int
  | [] => 0
  | (_,y) :: t => y*y + normY t

-- The vector Cw - Bc, written without division or irrational square roots.
def projectedNorm (C B : Int) : List (Int × Int) → Int
  | [] => 0
  | (x,y) :: t => (C*y - B*x)*(C*y - B*x) + projectedNorm C B t

theorem projectedNorm_expand (C B : Int) (l : List (Int × Int)) :
    projectedNorm C B l = C*C*normY l - 2*C*B*dot l + B*B*normX l := by
  induction l with
  | nil => simp [projectedNorm, normX, normY, dot]
  | cons h t ih =>
    rcases h with ⟨x,y⟩
    simp only [projectedNorm,normX,normY,dot,ih]
    grind

theorem square_nonnegative (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem normX_nonnegative (l : List (Int × Int)) : 0 ≤ normX l := by
  induction l with
  | nil => simp [normX]
  | cons h t ih =>
    rcases h with ⟨x,y⟩
    simp only [normX]
    exact Int.add_nonneg (square_nonnegative x) ih

theorem projection_contraction (l : List (Int × Int)) :
    projectedNorm (normX l) (dot l) l ≤ normX l * normX l * normY l := by
  rw [projectedNorm_expand]
  have h : 0 ≤ normX l * (dot l * dot l) :=
    Int.mul_nonneg (normX_nonnegative l) (square_nonnegative (dot l))
  grind

#print axioms projectedNorm_expand
#print axioms normX_nonnegative
#print axioms projection_contraction
end GaussianFrame137
