import Std

namespace TwoHeavySupport73

-- All calculations are denominator-cleared integer identities/inequalities.
def tri (d : Int) : Int := d * (d + 1)

-- Twice the count in the two-cap triangle; the four possible nonzero
-- unit-deletion types have alpha,beta <= gamma, each zero or one.
theorem single_increment (a b d al be ga : Int)
    (ha : al = 0 ∨ al = 1) (hb : be = 0 ∨ be = 1)
    (hg : ga = 0 ∨ ga = 1) (hal : al ≤ ga) (hbe : be ≤ ga) :
    2*(a+al)*(b+be) - tri (d+al+be-ga) =
      2*a*b - tri d + 2*(b*al+a*be-d*(al+be-ga)) := by
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hg with hg|hg <;>
    subst al <;> subst be <;> subst ga <;> simp [tri] at * <;> grind

-- The following version avoids polynomial normalizers outside core Lean.
-- Pair-type interaction uses the polar form of the quadratic count.
theorem triangle_second_difference (a b d al be h al' be' h' : Int) :
    2*(a+al+al')*(b+be+be') - tri (d+h+h') + (2*a*b-tri d) =
    (2*(a+al)*(b+be)-tri (d+h)) +
    (2*(a+al')*(b+be')-tri (d+h')) +
    2*(al*be'+al'*be-h*h') := by
  simp only [tri]
  grind

-- Lowering a cap or the total rank by one gives the exact collision costs.
theorem first_cap_collision (a b d : Int) :
    (2*a*b-tri d) - (2*(a-1)*b-tri (d-1)) = 2*(b-d) := by
  simp only [tri]
  grind

theorem second_cap_collision (a b d : Int) :
    (2*a*b-tri d) - (2*a*(b-1)-tri (d-1)) = 2*(a-d) := by
  simp only [tri]
  grind

theorem total_cap_collision (a b d : Int) :
    (2*a*b-tri d) - (2*a*b-tri (d+1)) = 2*(d+1) := by
  simp only [tri]
  grind

def sq (x : Int) : Int := x*x

theorem sq_nonneg (x : Int) : 0 ≤ sq x := by
  unfold sq
  rcases Int.le_total 0 x with h|h
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hp := Int.mul_nonneg hn hn
    grind

-- q = 2*p-f.  This is the exact Schur square decomposition,
-- multiplied by 2*p*q; u=b*X+a*Y and v=b*X-a*Y.
theorem schur_square (p f d u v h : Int) :
    (2*p-f)*(2*p*sq (u-d*h)-f*(sq u-sq v)+2*p*f*sq h) =
      sq ((2*p-f)*u-2*p*d*h) +
      2*p*f*(2*p-f-sq d)*sq h + f*(2*p-f)*sq v := by
  simp only [sq]
  grind

theorem c_type_budget (f q d : Int) (hd : 0 ≤ d) (hdq : d ≤ q) :
    sq (f*(q-d)) ≤ sq (f*q) := by
  have h : 0 ≤ sq f * (d*(2*q-d)) :=
    Int.mul_nonneg (sq_nonneg f) (Int.mul_nonneg hd (by omega))
  simp only [sq] at *
  grind

-- Residual for type (1,1,1): f*(2*q*d+d^2) <= (a+b+1)*q^2.
-- Thus (f+f*d/q)^2 <= f*(f+a+b+1), for f,q>0.
theorem double_type_budget (a b f q d : Int)
    (hf : 0 ≤ f) (hfq : f ≤ q) (hd : 0 ≤ d)
    (hdq : sq d ≤ q) (hda : d ≤ a) (hdb : d ≤ b) :
    f*(2*q*d+sq d) ≤ (a+b+1)*sq q := by
  have hq : 0 ≤ q := by omega
  have h1 : 0 ≤ (q-f)*(2*q*d) :=
    Int.mul_nonneg (by omega) (Int.mul_nonneg (Int.mul_nonneg (by decide) hq) hd)
  have h2 : 0 ≤ (q-f)*q := Int.mul_nonneg (by omega) hq
  have h3 : 0 ≤ f*(q-sq d) := Int.mul_nonneg hf (by omega)
  have h4 : 0 ≤ (a+b-2*d)*sq q :=
    Int.mul_nonneg (by omega) (sq_nonneg q)
  simp only [sq] at *
  grind

-- Weighted Cauchy--Schwarz (two summands, denominators cleared).
theorem weighted_cauchy_identity (a b x y : Int) :
    (a+b)*(b*sq x+a*sq y)-a*b*sq (x+y) = sq (b*x-a*y) := by
  simp only [sq]
  grind

#print axioms single_increment
#print axioms triangle_second_difference
#print axioms first_cap_collision
#print axioms second_cap_collision
#print axioms total_cap_collision
#print axioms schur_square
#print axioms c_type_budget
#print axioms double_type_budget
#print axioms weighted_cauchy_identity

end TwoHeavySupport73
