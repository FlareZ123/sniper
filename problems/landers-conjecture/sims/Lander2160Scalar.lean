import Std

/- The algebraic-number-theory/Fourier reduction is in the manuscript.
   These theorems check its final integer inequalities and congruences. -/
namespace Lander2160

theorem marginal_bound (f g c0 c1 : Int)
    (hflo : -2 <= f) (hfhi : f <= 2)
    (hglo : -2 <= g) (hghi : g <= 3)
    (hc0 : 2*c0 = 2-f+g) (hc1 : 2*c1 = 2-f-g) :
    c0 <= 3 ∧ c1 <= 3 := by omega

theorem spike_cases (f g c0 c1 : Int)
    (hflo : -2 <= f) (hfhi : f <= 2)
    (hglo : -2 <= g) (hghi : g <= 3)
    (hc0 : 2*c0 = 2-f+g) (hc1 : 2*c1 = 2-f-g) :
    (c0 = 3 → (f = -2 ∧ g = 2) ∨ (f = -1 ∧ g = 3)) ∧
    (c1 = 3 → f = -2 ∧ g = -2) := by omega

theorem triple_high_impossible (a u : Nat)
    (htrace : 3*(6+4*a) = 4*u) : False := by omega

theorem trace_even_double (a d u : Nat)
    (htrace : 3*(4*a+6*d) = 4*u) : d % 2 = 0 := by omega

theorem final_counts_impossible (a0 a1 d0 d1 : Nat)
    (henergy : 4*(a0+a1) + 6*(d0+d1) = 36)
    (he0 : d0 % 2 = 0) (he1 : d1 % 2 = 0)
    (hcap0 : d0 <= 4) (hcap1 : d1 <= 3)
    (haug : ((a0+2*d0)%5 = 0 ∧ ((a1+2*d1)%5 = 2 ∨ (a1+2*d1)%5 = 3)) ∨
            ((a1+2*d1)%5 = 0 ∧ ((a0+2*d0)%5 = 2 ∨ (a0+2*d0)%5 = 3))) :
    False := by omega

end Lander2160
