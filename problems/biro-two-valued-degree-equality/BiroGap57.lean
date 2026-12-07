import Std
open Lean.Grind
namespace Agent57.BiroGap
section
variable {R : Type} [CommRing R]
theorem factorReduction (a r xb xk : R) (h : xk*a*a+r*a+xb*r=1) :
  (2*xk*a+r)*(2*xk*a+r) = r*r+4*xk-4*(xb*xk)*r := by
  have h' := congrArg (fun z : R => 4*xk*z) h
  grind

theorem derivativeElimination (x r l s m n dr dl ds dm : R)
    (hl : l=s*s+4*m*r)
    (hdl : dl=2*s*ds+4*(dm*r+m*dr))
    (hdm : x*dm=n*m) :
    x*r*dl-(n*r+x*dr)*l = s*(2*x*r*ds-(n*r+x*dr)*s) := by
  rw [hl, hdl]
  have he : x*r*(2*s*ds+4*(dm*r+m*dr))-(n*r+x*dr)*(s*s+4*m*r) =
      s*(2*x*r*ds-(n*r+x*dr)*s)+4*r*r*(x*dm-n*m) := by grind
  rw [he, hdm]
  grind

theorem leadingMultiplier (r h n c : R) (hn : n=2*h+r) :
  (2*r-n-r)*c*c*c = -(2*h)*c*c*c := by grind
end

theorem degreeBridge (h r e k : Int) (hdeg : h+r ≤ 3*r) (hr : 2*r=e+k) : h≤e+k := by omega

theorem weakGap (h e k : Int) (hh : 1≤h) (he : 1≤e) (hk : 0≤k)
    (hb : h≤e+k) (hk2 : k*k≤(4*h+e)*e+4*h) : h≤10*e := by
  by_cases hle : h≤e
  · omega
  · have hpos : 0≤h-e := by omega
    have hs : (h-e)*(h-e)≤k*k := Int.mul_self_le_mul_self hpos (by omega)
    have hp : h*(h-6*e-4) = (h-e)*(h-e)-(4*h+e)*e-4*h := by grind
    have hprod : h*(h-6*e-4)≤0 := by omega
    by_cases hn : h≤10*e
    · exact hn
    have hq : 0<h-6*e-4 := by omega
    have hpp := Int.mul_pos (show 0<h by omega) hq
    omega

theorem strongGap (h e k : Int) (hh : 1≤h) (he : 1≤e) (hk : 0≤k)
    (hb : h≤e+k) (hk2 : k*k≤(4*h+e)*e-4) : h<6*e := by
  by_cases hle : h≤e
  · omega
  · have hpos : 0≤h-e := by omega
    have hs : (h-e)*(h-e)≤k*k := Int.mul_self_le_mul_self hpos (by omega)
    have hp : h*(h-6*e) = (h-e)*(h-e)-(4*h+e)*e := by grind
    have hprod : h*(h-6*e)≤ -4 := by omega
    by_cases hn : h<6*e
    · exact hn
    have hq : 0≤h-6*e := by omega
    have hpp := Int.mul_nonneg (show 0≤h by omega) hq
    omega

theorem weakRatio (h e : Int) (hb : h≤10*e) : 31*(4*h+e)≤41*(3*h+e) := by omega
theorem strongRatio (h e : Int) (hb : h<6*e) : 19*(4*h+e)<25*(3*h+e) := by omega
#print axioms factorReduction
#print axioms derivativeElimination
#print axioms leadingMultiplier
#print axioms degreeBridge
#print axioms weakGap
#print axioms strongGap
#print axioms weakRatio
#print axioms strongRatio
end Agent57.BiroGap
