import Std

namespace EarStar123

-- Use twice-scaled C-coordinate to avoid halves in the rank witness.
def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

-- C is isolated by subtracting the polar form in the constant-evaluation
-- direction from the signed first moment. Its polar cross coefficient
-- with D is E-N, and the balanced-transfer square is -T.
theorem star_rank_minor (E N T delta : Int) :
    det3 0 2 0 (-delta) 0 (-T) (E-N) (4+N+E) 0 =
      2*T*(N-E) := by
  unfold det3
  grind

theorem star_rank_nonzero (E N T delta : Int) (hEN : E < N) (hT : 0 < T) :
    det3 0 2 0 (-delta) 0 (-T) (E-N) (4+N+E) 0 > 0 := by
  rw [star_rank_minor]
  exact Int.mul_pos (Int.mul_pos (by decide) hT) (by omega)

-- If u_j=u_0+j*r, the doubled join restriction has a common affine
-- progression center plus the fixed-ray W contribution.
theorem doubled_join_progression (A B C W j s : Int) :
    2*(A+j*B)+(B+C)+2*s*W =
      (2*A+C)+(2*j+1)*B+2*s*W := by grind

-- The root-ear center is the continuation of the same progression.
theorem root_join_center (A B C : Int) :
    2*A-(B-C) = (2*A+C)-B := by grind

-- A nonzero unimodular pivot survives the star's join kernel.
theorem complementary_singleton (a b c d : Int) (h : a*d-b*c != 0) :
    det3 a b 0 c d 0 0 0 1 != 0 := by
  unfold det3
  grind

#print axioms star_rank_minor
#print axioms star_rank_nonzero
#print axioms doubled_join_progression
#print axioms root_join_center
#print axioms complementary_singleton
end EarStar123
