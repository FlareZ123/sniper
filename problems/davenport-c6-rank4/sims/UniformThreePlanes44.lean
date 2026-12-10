import Lean
open Lean.Grind

set_option maxHeartbeats 3000000

namespace UniformThreePlanes44
variable {K : Type} [Field K]

/-- The diagonal-axis Walsh residual is impossible if neither C-parity
    consists of opposite labels. z0 and z1 are the nonzero x-coordinate
    products and c0, c1 the respective signed y amplitudes. -/
theorem axis_no_solution
    (a0 a1 b0 b1 c0 c1 z0 z1 : K)
    (ha0 : Not (a0 = a1)) (ha1 : Not (a0 = -a1))
    (_hb : Not (b0 = 0) \/ Not (b1 = 0))
    (hz0 : Not (z0 = 0)) (hz1 : Not (z1 = 0))
    (hmean : z0+z1=1)
    (h00 : z0+a0*b0*c0=1) (h11 : z0+a1*b1*c0=1)
    (h01 : z1+a0*b1*c1=1) (h10 : z1+a1*b0*c1=1) : False := by
  have hc0 : Not (c0 = 0) := by
    intro h
    grind
  have hc1 : Not (c1 = 0) := by
    intro h
    grind
  have e0 : a0*b0=a1*b1 := by
    have h : (a0*b0-a1*b1)*c0=0 := by grind
    grind
  have e1 : a0*b1=a1*b0 := by
    have h : (a0*b1-a1*b0)*c1=0 := by grind
    grind
  have hn0 : Not (a0-a1 = 0) := by grind
  have hn1 : Not (a0+a1 = 0) := by grind
  have hp0 : Not ((a0-a1)*(a0+a1) = 0) := by grind
  have p0 : (a0-a1)*(a0+a1)*b0=0 := by grind
  have p1 : (a0-a1)*(a0+a1)*b1=0 := by grind
  grind

/-- A nonzero diagonal entry and the two corresponding mixed zero
    entries force the two selected row vectors to be independent: the
    scalar multiple relation would contradict the diagonal entry. -/
theorem active_independence (s t u : K) (hz : t=0) (hn : Not (u = 0))
    (hm : u=s*t) : False := by grind

/-- The diagonal two-mode equations force one extra row to vanish.
    This is the two-by-two product block after substituting the Walsh
    relations between the extra x and y amplitudes. -/
theorem two_mode_forces_second (a b c d : K)
    (h2 : Not ((2:K)=0))
    (h00 : 2*a*c=0) (h01 : 2*a*d=0)
    (h10 : 2*b*c=0) (h11 : 2*b*d=0) :
    (a=0 /\ b=0) \/ (c=0 /\ d=0) := by
  by_cases ha : a=0
  · by_cases hb : b=0
    · exact Or.inl ⟨ha,hb⟩
    · have hbc : b*c=0 := by grind
      have hbd : b*d=0 := by grind
      have hc : c=0 := by grind
      have hd : d=0 := by grind
      exact Or.inr ⟨hc,hd⟩
  · have hac : a*c=0 := by grind
    have had : a*d=0 := by grind
    have hc : c=0 := by grind
    have hd : d=0 := by grind
    exact Or.inr ⟨hc,hd⟩

/-- The cross-block symmetry matrices of two double rows and a third
    plane with exactly one unequal pair admit no common nonzero vector. -/
theorem intersection_impossible (p q r x y u v : K)
    (h3 : Not ((3:K)=0)) (hn : Not (x=0) \/ Not (y=0))
    (hxc : p*x+y=u) (hyc : x+q*y=v)
    (hyb : (1-q)*u+v=x) (hvb : u+(1-p)*v=y)
    (he1 : r*x=v) (he2 : (1-r)*y=u)
    (he3 : (1-r)*u=y) (he4 : r*v=x) : False := by
  by_cases hx : x=0
  · have hy : Not (y=0) := by grind
    have hv : v=0 := by grind
    have hu : u=y := by grind
    have hqy : q*y=0 := by grind
    have hq : q=0 := by grind
    grind
  · by_cases hy : y=0
    · have hu : u=0 := by grind
      have hv : v=x := by grind
      have hpx : p*x=0 := by grind
      have hp : p=0 := by grind
      grind
    · have hrx : (r*r-1)*x=0 := by grind
      have hry : ((1-r)*(1-r)-1)*y=0 := by grind
      have hr : r*r=1 := by grind
      have hs : (1-r)*(1-r)=1 := by grind
      have h2r : 2*r=1 := by grind
      have h4 : 4*r*r=1 := by grind
      have h30 : (3:K)=0 := by grind
      exact h3 h30

#print axioms axis_no_solution
#print axioms active_independence
#print axioms two_mode_forces_second
#print axioms intersection_impossible
end UniformThreePlanes44
