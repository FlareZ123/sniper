import Lean

set_option maxHeartbeats 2000000

namespace QuarticResidueRank7

theorem curve_from_norm (x y : Int) :
    (x*(y*y-5))^2 =
      (-x*x)*((x*x)^2-10*x*x-((x*x-5)^2+(y*y-5)^2-25)) := by
  grind

theorem isogenous_plus (x y : Int) :
    (4*(x+y)*(x*x+x*y+y*y-5))^2 =
      (2*(x+y)^2)*((2*(x+y)^2)^2-20*(2*(x+y)^2)+
        4*((x*x-5)^2+(y*y-5)^2)) := by
  grind

theorem isogenous_minus (x y : Int) :
    (4*(x-y)*(x*x-x*y+y*y-5))^2 =
      (2*(x-y)^2)*((2*(x-y)^2)^2-20*(2*(x-y)^2)+
        4*((x*x-5)^2+(y*y-5)^2)) := by
  grind

theorem prime5_no_root : ∀ u : Fin 5,
    (u.val*u.val+2*u.val+4)%5 != 0 := by decide

theorem norm_coupling (x y : Int) :
    (x*x+y*y-5)^2-2*(x*y)^2 = (x*x-5)^2+(y*y-5)^2-25 := by
  grind

#print axioms curve_from_norm
#print axioms isogenous_plus
#print axioms isogenous_minus
#print axioms prime5_no_root
#print axioms norm_coupling
end QuarticResidueRank7
