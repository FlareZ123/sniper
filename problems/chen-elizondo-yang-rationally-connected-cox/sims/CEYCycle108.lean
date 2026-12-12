import Std
namespace CEYCycle108

def negSquare (a b c d e f g h i : Int) : Int :=
  2*(a*a+b*b+c*c+d*d+e*e+f*f+g*g+h*h+i*i) -
  2*(a*d+b*c+c*d+d*e+e*f+f*g+g*h+h*i)

def sq (a : Int) : Int := a*a

def edgeSquares (a b c d e f g h i : Int) : Int :=
  18*sq (20*a-10*d) + 8*sq (30*b-15*c) +
  24*sq (15*c-10*d) + 30*sq (10*d-12*e) +
  20*sq (12*e-15*f) + 12*sq (15*f-20*g) +
  6*sq (20*g-30*h) + 2*sq (30*h-60*i)

/-- The negative intersection square on the affine E8 component is the
weighted Dirichlet energy of the normalized multiplicities. -/
theorem scaled_identity (a b c d e f g h i : Int) :
    3600 * negSquare a b c d e f g h i = edgeSquares a b c d e f g h i := by
  unfold negSquare edgeSquares sq
  grind

private theorem sq_nonneg (a : Int) : 0 ≤ sq a := by
  unfold sq
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  · have hn : a ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos hn hn
private theorem sq_eq_zero (a : Int) (h : sq a = 0) : a = 0 := by
  unfold sq at h
  exact (Int.mul_eq_zero.mp h).elim id id

/-- Every proper nonzero integral subdivisor of the fundamental cycle
intersects its complementary subdivisor positively. No Hodge-index
assumption is needed for this particular intersection form. -/
theorem one_connected (a b c d e f g h i : Int)
    (hi0 : 0 ≤ i) (hi1 : i ≤ 1)
    (hne0 : ¬ (a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0))
    (hneF : ¬ (a=3 ∧ b=2 ∧ c=4 ∧ d=6 ∧ e=5 ∧ f=4 ∧ g=3 ∧ h=2 ∧ i=1)) :
    1 ≤ negSquare a b c d e f g h i := by
  have hID := scaled_identity a b c d e f g h i
  unfold edgeSquares at hID
  have h0 := sq_nonneg (20*a-10*d)
  have h1 := sq_nonneg (30*b-15*c)
  have h2 := sq_nonneg (15*c-10*d)
  have h3 := sq_nonneg (10*d-12*e)
  have h4 := sq_nonneg (12*e-15*f)
  have h5 := sq_nonneg (15*f-20*g)
  have h6 := sq_nonneg (20*g-30*h)
  have h7 := sq_nonneg (30*h-60*i)
  by_cases hn : 1 ≤ negSquare a b c d e f g h i
  · exact hn
  · have z0 : 20*a-10*d=0 := sq_eq_zero _ (by omega)
    have z1 : 30*b-15*c=0 := sq_eq_zero _ (by omega)
    have z2 : 15*c-10*d=0 := sq_eq_zero _ (by omega)
    have z3 : 10*d-12*e=0 := sq_eq_zero _ (by omega)
    have z4 : 12*e-15*f=0 := sq_eq_zero _ (by omega)
    have z5 : 15*f-20*g=0 := sq_eq_zero _ (by omega)
    have z6 : 20*g-30*h=0 := sq_eq_zero _ (by omega)
    have z7 : 30*h-60*i=0 := sq_eq_zero _ (by omega)
    have hcases : i=0 ∨ i=1 := by omega
    rcases hcases with hzero | hone
    · exact False.elim (hne0 (by omega))
    · exact False.elim (hneF (by omega))

#print axioms scaled_identity
#print axioms one_connected
end CEYCycle108
