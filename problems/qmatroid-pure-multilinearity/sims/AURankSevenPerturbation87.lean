import Lean

/-! Algebraic kernel lemmas for the binary Moore perturbation census.
The ambient field is represented here by a characteristic-two commutative ring;
field nonzero cancellation is kept as an explicit premise when required. -/
namespace AURankSevenPerturbation87
open Lean.Grind
variable {K : Type} [CommRing K] [IsCharP K 2]

def d2 (a b : K) : K := a * b * (a + b)
def subpoly (a b t : K) : K :=
  t^4 + (a^2 + b^2 + a*b)*t^2 + d2 a b * t

def det (a b c u v w : K) : K :=
  d2 b c * u + d2 a c * v + d2 a b * w

theorem subpoly_product (a b t : K) :
  subpoly a b t = t*(t+a)*(t+b)*(t+a+b) := by
  unfold subpoly d2
  grind

theorem subpoly_add (a b s t : K) :
  subpoly a b (s+t) = subpoly a b s + subpoly a b t := by
  unfold subpoly d2
  grind

theorem moore_factor (a b t : K) :
  det a b t (a^4) (b^4) (t^4) = d2 a b * subpoly a b t := by
  unfold det subpoly d2
  grind

theorem projection_one (a b t delta : K) :
  det a b t (a^4) (b^4) (t^4+delta) = d2 a b * (subpoly a b t + delta) := by
  unfold det subpoly d2
  grind

theorem projection_two (a b c delta epsilon : K) :
  det a b c (a^4) (b^4+delta) (c^4+epsilon) =
  det a b c (a^4) (b^4) (c^4) + d2 a c * delta + d2 a b * epsilon := by
  unfold det d2
  grind

theorem projection_three (a b c delta epsilon zeta : K) :
  det a b c (a^4+delta) (b^4+epsilon) (c^4+zeta) =
  det a b c (a^4) (b^4) (c^4) + d2 b c * delta + d2 a c * epsilon + d2 a b * zeta := by
  unfold det d2
  grind

theorem solve_linear (A B D delta epsilon invB : K) (h : B*invB=1) :
  D+A*delta+B*epsilon=0 ↔ epsilon = invB*(D+A*delta) := by
  constructor <;> intro H <;> grind

theorem rank_two_partition : 155 + 3*155*8 + 31*16*16 = 11811 := by decide

theorem rank_three_partition : 15 + 7*35*4 + 7*15*8*8 + 16^3 = 11811 := by decide

#print axioms subpoly_product
#print axioms subpoly_add
#print axioms moore_factor
#print axioms projection_one
#print axioms projection_two
#print axioms projection_three
#print axioms solve_linear
#print axioms rank_two_partition
#print axioms rank_three_partition
end AURankSevenPerturbation87
