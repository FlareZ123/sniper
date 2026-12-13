import Std

/- The exact degree-vector mixture obstruction. Coefficient order is ascending. -/
def a : List Int := [1,211,1445,1153,70]
def b : List Int := [0,0,5,10,1]

def laguerreAtZero (p : List Int) : Int :=
  p[1]! ^ 2 - 2 * p[0]! * p[2]!

theorem mixtureObstruction : laguerreAtZero (List.zipWith (fun x y => x + 5000*y) a b) = -8369 := by
  decide +kernel

/- The exact cut updates underlying the Stieltjes-ratio induction. The
   analytic sign argument and the complex sector lemma are proved in prose. -/
theorem cutSumDifference (A D u v t : Int) :
    (u + (A+D) + v) - (u + (t*A+D) + v) = (1-t)*A := by
  rw [Int.sub_mul, Int.one_mul]
  omega

theorem cutWeightedDifference (A D u v t : Int) :
    (t*u + t*(A+D) + v) - (t*u + (t*A+D) + v) = (t-1)*D := by
  rw [Int.sub_mul, Int.one_mul, Int.mul_add]
  omega

#print axioms mixtureObstruction
#print axioms cutSumDifference
#print axioms cutWeightedDifference
