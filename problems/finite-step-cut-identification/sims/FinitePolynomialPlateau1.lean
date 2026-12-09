import Std
namespace FinitePolynomialPlateau1

-- All numerical constants in the proof are rational. The operator and
-- measure-theoretic estimates reducing the problem to these inequalities
-- are proved in the accompanying manuscript, not assumed formalized here.

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  rcases (Rat.le_total : (0:Rat) <= x ∨ x <= 0) with h | h
  · have h' := Rat.mul_nonneg h h
    grind
  · have h' := Rat.mul_nonneg (show 0 <= -x by grind) (show 0 <= -x by grind)
    grind

theorem cross_budget (x y z : Rat) :
    32*x*(y+z) <= (y^2+z^2)/2 + 1024*x^2 := by
  have hy := sq_nonneg (y-32*x)
  have hz := sq_nonneg (z-32*x)
  grind

theorem single_observable_budget (x y z : Rat) :
    76*x^2 + 16*x*(y+z) + 2*(y^2+z^2)
      <= 92*x^2 + 10*(y^2+z^2) := by
  have hy := sq_nonneg (x-y)
  have hz := sq_nonneg (x-z)
  grind

theorem baseline_budget (x y z h : Rat)
    (hh : y^2+z^2-152*x^2-32*x*(y+z) <= h) :
    x^2/2 + (y^2+z^2)/8192 <= x^2+h/4096 := by
  have hb := cross_budget x y z
  have hx := sq_nonneg x
  grind

theorem observable_from_baseline (d k b : Rat)
    (hd : 0 <= d) (hk : 0 <= k)
    (hb : d/2+k/8192 <= b) : 92*d+10*k <= 100000*b := by
  grind

theorem degree_penalty_polynomial (z : Rat) :
    (z-1/4)^2*(z-1/2)^2 = z^4-3/2*z^3+13/16*z^2-3/16*z+1/64 := by
  grind

theorem variance_identity (x b : Rat) :
    x^2-b^2=2*b*(x-b)+(x-b)^2 := by grind

theorem score_difference (b b' p p' q q' eta : Rat) :
    (b+eta*p*q)-(b'+eta*p'*q') =
      (b-b') + eta*p*(q-q') + eta*(p-p')*q' := by grind

theorem score_lower_bound (b b' p p' q q' : Rat)
    (hb : b' <= b) (hp : -(1300024:Rat)*(b-b') <= p-p')
    (hq0 : 0 <= q') (hq1 : q' <= 1) :
    (b-b')/2 + p*(q-q')/4194304 <=
      (b+p*q/4194304)-(b'+p'*q'/4194304) := by
  have h1 := Rat.mul_nonneg (show 0 <= p-p'+1300024*(b-b') by grind) hq0
  have h2 := Rat.mul_nonneg (show 0 <= b-b' by grind) (show 0 <= 1-q' by grind)
  grind

theorem score_strict (b b' p p' q q' : Rat)
    (hb : b' <= b) (hp : -(1300024:Rat)*(b-b') <= p-p')
    (hq0 : 0 <= q') (hq1 : q' <= 1) (hq : q' < q)
    (hpp : 0 <= p) (hpos : b'<b ∨ 0<p) :
    b'+p'*q'/4194304 < b+p*q/4194304 := by
  have hl := score_lower_bound b b' p p' q q' hb hp hq0 hq1
  have hh := Rat.mul_nonneg hpp (show 0 <= q-q' by grind)
  rcases hpos with h | h
  · grind
  · have hh' := Rat.mul_pos h (show 0 < q-q' by grind)
    grind

theorem checkerboard_expansion (a b c d : Rat) :
    a*d*(1-b)*(1-c) = a*d-a*b*d-a*c*d+a*b*c*d := by grind

theorem nested_identity (e s z : Rat) (h : e-s=2*z-e) :
    e-s = 1/6-(s-2*z+1/3)/2 := by grind

theorem interval_variance (a b d : Rat) :
    (b-a)*d^2-d*(b^2-a^2)+(b^3-a^3)/3 =
      (b-a)*(d-(a+b)/2)^2+(b-a)^3/12 := by grind

theorem witness_degree (x : Rat) :
    x/4+(3/4)*((2-x)/3) = 1/2 := by grind

theorem witness_constants :
    (1:Rat)/4*(1/2)+(3/4)*(1/6)=1/4 ∧
    (1:Rat)/4*(1/2)+(3/4)*(1/4)=5/16 ∧
    (1:Rat)/4*(1/2-1/4)^2=1/64 ∧
    ((3:Rat)/4*(1/12))^2=1/256 ∧
    ((3:Rat)/4*(1/12))^4=1/65536 ∧
    (1300024:Rat)/4194304 < 1/2 ∧
    (1176:Rat)/4096 < 1/2 := by decide +kernel

theorem halfgraph_moments :
    (1:Rat)/2-1/3=1/6 ∧
    ((1:Rat)/2)^2-2*(5/24)+1/6=0 := by decide +kernel

#print axioms cross_budget
#print axioms single_observable_budget
#print axioms baseline_budget
#print axioms observable_from_baseline
#print axioms degree_penalty_polynomial
#print axioms variance_identity
#print axioms score_difference
#print axioms score_lower_bound
#print axioms score_strict
#print axioms checkerboard_expansion
#print axioms nested_identity
#print axioms interval_variance
#print axioms witness_degree
#print axioms witness_constants
#print axioms halfgraph_moments
end FinitePolynomialPlateau1
