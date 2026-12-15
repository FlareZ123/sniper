import Std
open Std Lean.Grind
/-! Scalar algebra for the rotationally symmetric higher-dimensional
Schneider/Blaschke equation. Analytic integration and the pole limit are
proved in the accompanying manuscript, not claimed as Lean-checked here. -/
namespace SchneiderZonal99
theorem quotient_radial_eigenvalue (t p pp g gp p1 q1 : Int)
    (hp1 : t*p1 = t*p-(1-t^2)*pp)
    (hq1 : t*q1 = t*(p*g)-(1-t^2)*(pp*g+p*gp)) :
    t*q1 = t*g*p1-p*(1-t^2)*gp := by grind
theorem zonal_equation_to_ode (t p pp g gp p1 q1 m d : Int)
    (hp1 : t*p1 = t*p-(1-t^2)*pp)
    (hq1 : t*q1 = t*g*p1-p*(1-t^2)*gp)
    (heq : 2*m*g*q1+m*(m-1)*g^2*p1 = -2*d*p1) :
    2*m*g*gp*p*(1-t^2)*t =
      t^2*(2*d+m*(m+1)*g^2)*p-
        t*(1-t^2)*pp*(2*d+m*(m+1)*g^2) := by grind
theorem first_integral_derivative_numerator (t p pp g gp m d : Int)
    (ht : t = 0 -> False)
    (hode : 2*m*g*gp*p*(1-t^2)*t =
      t^2*(2*d+m*(m+1)*g^2)*p-
        t*(1-t^2)*pp*(2*d+m*(m+1)*g^2)) :
    2*m*(m+1)*g*gp*p*(1-t^2)+
      (m+1)*(2*d+m*(m+1)*g^2)*pp*(1-t^2)-
      (m+1)*t*(2*d+m*(m+1)*g^2)*p = 0 := by
  have hmul : t*(2*m*(m+1)*g*gp*p*(1-t^2)+
      (m+1)*(2*d+m*(m+1)*g^2)*pp*(1-t^2)-
      (m+1)*t*(2*d+m*(m+1)*g^2)*p) = 0 := by grind
  rcases Int.mul_eq_zero.mp hmul with h | h
  · exact (ht h).elim
  · exact h
theorem positive_first_integral_coefficient (m d g : Int)
    (hm : 0 < m) (hd : 0 < d) :
    0 < 2*d+m*(m+1)*g^2 := by
  have hm0 : 0 <= m := Int.le_of_lt hm
  have hm1 : 0 <= m+1 := by grind
  have hg : 0 <= g^2 := Int.sq_nonneg g
  have hprod : 0 <= m*(m+1)*g^2 := by
    exact Int.mul_nonneg (Int.mul_nonneg hm0 hm1) hg
  have h2 : 0 < 2*d := by exact Int.mul_pos (by decide) hd
  exact Int.add_pos_of_pos_of_nonneg h2 hprod
end SchneiderZonal99
