import Std

/-! Rational core: controlled shared-vertex interference, cycle savings,
and orbit-rank compressed dimension-nine graph counts. -/
namespace CycleInterference97
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem variance2 (mu h : Rat) :
  ((mu+h)^2+(mu-h)^2)/2=mu^2+h^2 := by grind

theorem variance3 (mu h : Rat) :
  ((mu+h)^3+(mu-h)^3)/2=mu^3+3*mu*h^2 := by grind

theorem nonnegative_shared_energy (b c h : Rat) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hh : 0 ≤ h) (hbound : h^2 ≤ 4*b*c) : h ≤ b+c := by
  by_cases hn : h ≤ b+c
  · exact hn
  · exfalso
    have h1 : 0 < h-(b+c) := by grind
    have h2 : 0 < h+(b+c) := by grind
    have hp := Rat.mul_pos h1 h2
    have hs : 0 ≤ (b-c)^2 := by
      rcases (Rat.le_total (a:=c) (b:=b)) with h | h
      · exact Rat.pow_nonneg (by grind)
      · have h' : 0 ≤ c-b := by grind
        have hh := Rat.pow_nonneg (n:=2) h'
        grind
    grind

-- Transforming the product residual by a fractional variance.
theorem mixed_residual_general (w m t K s rho : Rat) :
    w*(4*(m*t+s)-(K-4*m)*t)-4*w*(1-rho)*s =
    w*((8*m-K)*t+4*rho*s) := by grind

theorem zero_residual (w m t s c : Rat) (hw : w≠0) (_hs : s≠0)
    (hm : m=1-c/w) (ht : t=w/s) :
    w*((8*m-8)*t+8*c/s)=0 := by grind

theorem pure_residual (w v t u c : Rat) :
  (8*w-16*c)*t+(8*v-16*c)*u+24*c*(t+u) =
    8*(w+c)*t+8*(v+c)*u := by grind

theorem pair_condition (x y : Rat) :
  (1-x)*(1-y)-4*x*y = 1-x-y-3*x*y := by grind

theorem pair_bound (x y : Rat) (hx : 0≤x) (hy : 0≤y) (h : x+y≤2/3) :
    0≤1-x-y-3*x*y := by
  have hs : 0≤(x-y)^2 := by
    rcases (Rat.le_total (a:=y) (b:=x)) with h | h
    · exact Rat.pow_nonneg (by grind)
    · have h' : 0≤y-x := by grind
      have h2 := Rat.pow_nonneg (n:=2) h'
      grind
  have hp := Rat.mul_nonneg (show 0≤2/3-(x+y) by grind) (show 0≤2/3+(x+y) by grind)
  grind

theorem cycle_cost_saving (l tau : Rat) :
    (l-tau)/8 = (2*l-2*tau)/16 := by grind

theorem pd_singleton_budget (E l : Nat) (hl : l≤E) (hE : E≤8) :
    ((2:Rat)*l-4/3)+2*(E-l)+1≤16 := by
  have h1 : (l:Rat)≤E := by exact_mod_cast hl
  have h2 : (E:Rat)≤8 := by exact_mod_cast hE
  have hNat : E-l+l=E := by omega
  have h3 : ((E-l:Nat):Rat)+(l:Rat)=(E:Rat) := by exact_mod_cast hNat
  grind

theorem residual_rank (v b : Nat) (hv : v≤9) (hb : 0<b) : 2*(v-b)≤16 := by omega

theorem orbit_budget (k r : Nat) (hk : k≤8) (hr : r≤2) : k*r≤16 :=
  Nat.mul_le_mul hk hr

#print axioms variance2
#print axioms variance3
#print axioms nonnegative_shared_energy
#print axioms mixed_residual_general
#print axioms zero_residual
#print axioms pure_residual
#print axioms pair_condition
#print axioms pair_bound
#print axioms cycle_cost_saving
#print axioms pd_singleton_budget
#print axioms residual_rank
#print axioms orbit_budget
end CycleInterference97
