import Std
set_option linter.unusedVariables false
theorem zero_start (qold qnew v u : Int) (hp : qold > 0) (hz : qnew = 0)
    (hv : v >= 0) (h : qnew - qold = v-u) : u > 0 := by omega
theorem zero_end (qold qnew v u : Int) (hp : qnew > 0) (hz : qold = 0)
    (hu : u >= 0) (h : qnew - qold = v-u) : v > 0 := by omega
theorem zero_run_obstruction (qold qa qak va ua : Int)
    (hp : qold > 0) (hz : qa = 0) (hz2 : qak = 0)
    (hv : va >= 0) (hu : ua >= 0) (hprod : qak >= va+ua)
    (h : qa-qold = va-ua) : False := by omega
theorem last_run_mass (E T tau Q : Int) (h : Q = E-T) (htau : Q >= tau)
    : T <= E-tau := by omega
theorem cubic_factor (E r : Int) :
    4*E^3 - 27*r*(E-r)^2 = (E-3*r)^2*(4*E-3*r) := by grind
theorem cubic_max (E r : Int) (hE : E >= 0) (hr : r >= 0) (hle : r <= E) :
    27*r*(E-r)^2 <= 4*E^3 := by
  have h : 0 <= (E-3*r)^2*(4*E-3*r) := by
    have h1 : 0 <= (E-3*r)^2 := by
      rw [Int.pow_succ, Int.pow_one]
      by_cases hp : 0 <= E-3*r
      · exact Int.mul_nonneg hp hp
      · have hn : 0 <= -(E-3*r) := by omega
        have h2 := Int.mul_nonneg hn hn
        have heq : (-(E-3*r)) * (-(E-3*r)) = (E-3*r)*(E-3*r) := by grind
        rw [heq] at h2
        exact h2
    exact Int.mul_nonneg h1 (by omega)
  rw [← cubic_factor] at h
  omega
#print axioms zero_start
#print axioms zero_end
#print axioms zero_run_obstruction
#print axioms last_run_mass
#print axioms cubic_factor
#print axioms cubic_max
