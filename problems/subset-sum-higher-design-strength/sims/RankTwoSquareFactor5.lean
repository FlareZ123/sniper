import Std
namespace RankTwoSquareFactor5

-- D=4d, S=4(d-j); a16,b16,c16 are sixteen times F's coefficients.
def a16 (D p : Int) := (2*D^2-8*D+16)*p-16*D+48
def b16 (D S p : Int) := (-2*D^2+2*D*S+4*D-8*S)*p^2+(-2*D*S+20*D-8*S-32)*p+16*S-32
def c16 (D S p : Int) := -(p-1)*((D-S)*p-4)*(S*p+4)
def G (h q : Int) := h^3*q+h^2*q^2+h^2*q+6*h^2+6*h*q+10
def J (h q : Int) := (h+1)*(h^2-5)+q*h*(h-3)

theorem constant_factor (h H u : Int) :
  a16 (h*H+3) 0*u^2+b16 (h*H+3) (h+H+2) 0*u+c16 (h*H+3) (h+H+2) 0 =
  -16*(h*u-1)*(H*u-1) := by grind [a16,b16,c16]

theorem small_grid_factor (h q p : Int) :
  let D := h*(h+q)+3
  let S := h+(h+q)+2
  let v := (h-1)*p+1
  a16 D p*v^2+b16 D S p*v*h+c16 D S p*h^2 =
  -p*(p-1)*(h-1)*(G h q*p+2*J h q) := by
  dsimp
  simp only [a16,b16,c16,G,J]
  grind only

theorem threshold_three_quarters (s x p : Int) :
  let d := 3*s-3+x
  let D := 4*d
  let S := 4*s
  a16 D p*(3*p)^2+b16 D S p*(3*p)*4+c16 D S p*16 =
  16*((-14*s^2-28*s*x+42*s-6*x^2+30*x-27)*p^3+(-40*s^2-8*s*x+56*s+8*x-21)*p^2+(64*s+16*x-56)*p-16) := by
  dsimp
  simp only [a16,b16,c16]
  grind only

theorem small_grid_sign (h q p : Int) (hh : h ≥ 3) (hq : q ≥ 0) (hp : p ≥ 2) :
  -p*(p-1)*(h-1)*(G h q*p+2*J h q) < 0 := by
  have hh0 : 0 ≤ h := by omega
  have hh2 : 0 ≤ h^2 := Int.pow_nonneg hh0
  have hh3 : 0 ≤ h^3 := Int.pow_nonneg hh0
  have hq2 : 0 ≤ q^2 := Int.pow_nonneg hq
  have hg : G h q > 0 := by
    have h1 := Int.mul_nonneg hh3 hq
    have h2 := Int.mul_nonneg hh2 hq2
    have h3 := Int.mul_nonneg hh2 hq
    have h4 := Int.mul_nonneg (show 0 ≤ (6:Int) by omega) hh2
    have h5 := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ (6:Int) by omega) hh0) hq
    unfold G; omega
  have hj : J h q > 0 := by
    have h2 : h^2 ≥ 9 := by
      have hm := Int.mul_nonneg (show 0 ≤ h-3 by omega) (show 0 ≤ h+3 by omega)
      have he : (h-3)*(h+3)=h^2-9 := by grind only
      omega
    have h3 : 0 < (h+1)*(h^2-5) := Int.mul_pos (by omega) (by omega)
    have h4 : 0 ≤ q*h*(h-3) := Int.mul_nonneg (Int.mul_nonneg hq hh0) (by omega)
    unfold J; omega
  have hpos : 0 < G h q*p+2*J h q := by
    have h1 := Int.mul_pos hg (show 0<p by omega)
    omega
  have h1 := Int.mul_pos (show 0<p by omega) (show 0<p-1 by omega)
  have h2 := Int.mul_pos h1 (show 0<h-1 by omega)
  have h3 := Int.mul_pos h2 hpos
  have he : -p*(p-1)*(h-1)*(G h q*p+2*J h q) = -(p*(p-1)*(h-1)*(G h q*p+2*J h q)) := by grind only
  omega

#print axioms constant_factor
#print axioms small_grid_factor
#print axioms threshold_three_quarters
#print axioms small_grid_sign
end RankTwoSquareFactor5
