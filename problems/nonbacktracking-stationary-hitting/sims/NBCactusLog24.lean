import Lean

/- Scalar algebra supporting the all-cactus logarithmic lower bound.
   Graph, packing, entropy, and real asymptotics are analytic. -/
namespace NBCactusLog24

private theorem sq_nonneg (a : Rat) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg (show 0 <= -a by grind) (show 0 <= -a by grind)
    grind

/-- The nonchosen cycle's universal charge has positive surplus after
    paying the degree-sum baseline and keeping two independent reserves. -/
theorem charge_split (C L : Rat) :
    L+(9/10)*(3/8)*(C-L)-(C-1)/3 = (2/3)*L+(C-L)/240+1/3 := by grind

/-- At least b/6-1 central branch coordinates; combine with the
    uniform 3/8 charge to obtain the linear branch-incidence bound. -/
theorem cycle_branch_charge (A b : Rat) (h1 : 3/8 <= A)
    (h2 : b/16-3/8 <= A) : b/32 <= A := by grind

/-- The degree penalty pays for bridge ports at nontrivial components. -/
theorem high_degree_penalty (d : Rat) (hd : 4 <= d) :
    d*(d-2) <= 4*(d-2)*(d-3) := by
  have h := Rat.mul_nonneg (show 0 <= d-2 by grind) (show 0 <= 3*d-12 by grind)
  grind

/-- f is the bridge impurity numerator, denominator m^2 omitted. -/
def f (m t : Rat) := 2*t*(m-t)

theorem f_mono (m x y : Rat) (hxy : x <= y) (hy : 2*y <= m) :
    f m x <= f m y := by
  have h := Rat.mul_nonneg (show 0 <= y-x by grind) (show 0 <= m-x-y by grind)
  grind [f]

/-- A singleton junction loses one unit of parent-side mass, gains
    one unit of child-side mass. This is at most the f cut increment. -/
theorem junction (m a c : Rat) (hac : c <= a) :
    (m-a)^2+c^2-((m-a-1)^2+(c+1)^2) <= f m (c+1)-f m c := by grind [f]

/-- Nontrivial junctions have no singleton cost; their omitted
    increment is nonnegative on the smaller side. -/
theorem junction_nontrivial (m c : Rat) (hc : 2*(c+1) <= m) :
    0 <= f m (c+1)-f m c := by grind [f]

/-- A bridge chain has a minimum quadratic deficit in the number
    of selected vertices; the two parities of the selected subset. -/
theorem even_subset (s : Rat) : (2*s)/2+s*(s-1)=(2*s)^2/4 := by grind

theorem odd_subset (s : Rat) : (2*s+1)/2+s^2 >= (2*s+1)^2/4 := by grind

/-- A good path with epsilon<=1/4 and unit-source gap <=epsilon
    must have T>=1/(4 epsilon), in denominator-cleared form. -/
theorem good_cycle (e T : Rat) (he : e <= 1/4) (h : 1 <= 2*e*(T+1)) :
    1 <= 4*e*T := by grind

/-- Choosing epsilon so the good paths contain at most half the
    selected mass leaves this much charge on bad paths. -/
theorem packing (M R e C m : Rat) (he : 0 <= e)
    (h : M*e <= 2*R+168*e^3*C*m)
    (hchoice : 336*e^2*C*m=M) : M*e <= 4*R := by
  have h1 : 336*e^3*C*m=M*e := by rw [<- hchoice]; grind
  grind

/-- If U<=m, the missing arm mass costs at most 2(m-U)m
    in the numerator of the arm term. -/
theorem missing_mass (m U : Rat) : m^2-2*m*(m-U) <= U^2 := by
  have h := sq_nonneg (m-U)
  grind

/-- Cubic packing reserve absorbs the linear loss in its square-root
    variable: a*x^3-b*x^2 >= -4*b^3/(27*a^2), cleared denominators. -/
theorem packing_absorb (a b x : Rat) (ha : 0 <= a) (hb : 0 <= b) (hx : 0 <= x) :
    27*a^2*(a*x^3-b*x^2)+4*b^3 >= 0 := by
  have h1 := sq_nonneg (3*a*x-2*b)
  have h2 := Rat.mul_nonneg ha hx
  have h3 := Rat.mul_nonneg h1 (show 0 <= 3*a*x+b by grind)
  grind

#print axioms charge_split
#print axioms cycle_branch_charge
#print axioms high_degree_penalty
#print axioms f_mono
#print axioms junction
#print axioms junction_nontrivial
#print axioms even_subset
#print axioms odd_subset
#print axioms good_cycle
#print axioms packing
#print axioms missing_mass
#print axioms packing_absorb
end NBCactusLog24
