import Init
set_option maxHeartbeats 0
namespace LoopyReview2
-- Universal loopy rooted factors, formalized over the integers. This
-- polynomial identity has universal ring validity by coefficient expansion.
def rootPath (S V z : Int) := S*S + V + S*z + z*z
def rootTriangle (S V z : Int) := S*S + V + 2*S*z + 2*z*z + z*z*z
def rootStar (S z : Int) := (S+z)*(S+z)*(S+z)
 theorem dep (S V z : Int) : rootTriangle S V z - rootStar S z - (2-3*S)*rootPath S V z = (3*S-1)*(S*S+V)-S*S*S := by
  unfold rootPath rootTriangle rootStar
  grind
#print axioms dep
end LoopyReview2

