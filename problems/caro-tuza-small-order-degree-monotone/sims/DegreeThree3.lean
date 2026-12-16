import Std
set_option warningAsError true
namespace DegreeThree3

def base (p q d z : Int) : Int := d*(q-p+d+1)+z

theorem baseAfterFour (p q d z : Int) (hq : q >= p-5) (hd : d >= 4) (hz : z >= 0) :
    base p q d z >= 0 := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d+1) (by omega) (by omega)
  unfold base
  omega

theorem baseFrontFive (p q d z : Int) (hq : q >= p-6) (hd : d >= 5) (hz : z >= 0) :
    base p q d z >= 0 := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d+1) (by omega) (by omega)
  unfold base
  omega

theorem baseSmallTwo (p q d z : Int) (hq : q >= p-3) (hd : d >= 2) (hz : z >= 0) :
    base p q d z >= 0 := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d+1) (by omega) (by omega)
  unfold base
  omega

theorem wrapBelowP (p d w z : Int) (hd : d < p) (hw : w >= 0) (hz : z <= 3*w) :
    2*w*(p+1-d)-z >= 0 := by
  have h : 0 <= 2*w*(p-d-1) := Int.mul_nonneg (by omega) (by omega)
  have he : 2*w*(p+1-d) = 2*w*(p-d-1)+4*w := by grind
  omega

theorem wrapFullLarge (p q w z loss : Int) (hp : p >= 6) (hq : q >= p-6)
    (hw : w >= 0) (hz : z >= 0) (hl : loss <= p) :
    base p q p z + 2*w-loss >= 0 := by
  have hq1 : q >= 0 := by omega
  have h : 0 <= p*q := Int.mul_nonneg (by omega) hq1
  -- q may be zero at p=6; base=p*(q+1)+z.
  have he : p*(q-p+p+1) = p*q+p := by grind
  unfold base
  omega

theorem wrapFullSmall (p q w z loss : Int) (hp : p >= 3) (_hq : q >= p-3)
    (hw : w >= 0) (hz : z >= 0) (hl : loss <= p) (hq1 : q >= 0) :
    base p q p z + 2*w-loss >= 0 := by
  have h : 0 <= p*q := Int.mul_nonneg (by omega) hq1
  have he : p*(q-p+p+1) = p*q+p := by grind
  unfold base
  omega

theorem wrapFullTwo (w loss : Int) (hw : w = 1) (hl : loss <= 2) : 2*w-loss >= 0 := by omega

theorem criticalFront (p : Int) (hp : p >= 6) :
    -6 + 2*(p-1)-2 >= 0 ∧
    -6 + 4*(p-2)-3 >= 0 ∧
    -4 + 6*(p-3)-4 >= 0 := by omega

theorem relaxedAfter (p q d z : Int) (hq : q >= p-5) (hd1 : d >= 1) (hd3 : d <= 3) (hz : z >= 0) :
    base p q d z >= -4 := by
  have hd : d=1 ∨ d=2 ∨ d=3 := by omega
  rcases hd with h|h|h <;> subst d <;> simp [base] <;> omega

theorem relaxedFrontOne (p q z : Int) (hq : q >= p-6) (hz : z >= 0) : base p q 1 z >= -4 := by
  simp [base]
  omega

theorem relaxedSmallOne (p q z : Int) (hq : q >= p-3) (hz : z >= 0) : base p q 1 z >= -1 := by
  simp [base]
  omega

theorem singlePositive (d : Int) (hd1 : 1 <= d) (hd3 : d <= 3) : d*d <= 3*d := by
  have h := Int.mul_nonneg (a := d) (b := 3-d) (by omega) (by omega)
  have he : d*(3-d) = 3*d-d*d := by grind
  omega

theorem largeD (p d N : Int) (hp : p >= 6) (hd : d >= p+1)
    (hN : 2*N >= 3*p*p-9*p-2) : 8*d*N > 5*p^3+8*p^2 := by
  have hN0 : N >= 0 := by
    have h := Int.mul_le_mul_of_nonneg_left (show 1 <= 3*p-9 by omega) (show 0 <= p by omega)
    have he : p*(3*p-9)=3*p*p-9*p := by grind
    simp at h
    omega
  have h1 := Int.mul_le_mul_of_nonneg_right hd hN0
  have h2 := Int.mul_le_mul_of_nonneg_left hN (show 0 <= 4*(p+1) by omega)
  have e1 : 8*(p+1)*N <= 8*d*N := by grind
  have e2 : 4*(p+1)*(3*p*p-9*p-2) <= 8*(p+1)*N := by grind
  let x := p-6
  have hx : x >= 0 := by dsimp [x]; omega
  have hxx : x^2 >= 0 := Int.pow_nonneg hx
  have hxxx : x^3 >= 0 := Int.pow_nonneg hx
  have e3 : 4*(p+1)*(3*p*p-9*p-2)-(5*p^3+8*p^2) = 7*x^3+94*x^2+328*x+88 := by dsimp [x]; grind
  omega

theorem largeDSmall (p d N : Int) (hp : p >= 1) (hp5 : p <= 5) (hd : d >= p+1)
    (hN : N >= 5*p) : 8*d*N > 5*p^3+8*p^2 := by
  have hN0 : N >= 0 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hd hN0
  have h2 := Int.mul_le_mul_of_nonneg_left hN (show 0 <= 8*(p+1) by omega)
  have e1 : 8*(p+1)*N <= 8*d*N := by grind
  have e2 : 40*(p+1)*p <= 8*(p+1)*N := by grind
  have h3 := Int.mul_le_mul_of_nonneg_right hp5 (show 0 <= 5*p^2 by exact Int.mul_nonneg (by omega) (Int.pow_nonneg (by omega)))
  have e3 : 5*p^3 <= 25*p^2 := by grind
  have hp2 : p^2 >= 0 := Int.pow_nonneg (by omega)
  have e4 : 40*(p+1)*p = 40*p^2+40*p := by grind
  omega

theorem largeMean (r N : Int) (hr : r >= 13) (hN : 2*N >= 3*r*r-9*r-2) :
    7*N >= 8*r*r := by
  let x := r-13
  have hx : x >= 0 := by dsimp [x]; omega
  have hxx : x^2 >= 0 := Int.pow_nonneg hx
  have e : 7*(3*r*r-9*r-2)-16*r*r = 5*x^2+67*x+12 := by dsimp [x]; grind
  have hpoly : 16*r*r <= 7*(3*r*r-9*r-2) := by omega
  have hscaled : 16*r*r = 2*(8*r*r) := by grind
  have hN2 : 14*N >= 7*(3*r*r-9*r-2) := by omega
  omega

theorem largeTail (r N : Int) (hr : r >= 13) (hN : 7*N >= 8*r*r) :
    2*N*N-16*r*N-r^4-8*r*r > 0 := by
  have h1 : 0 <= 7*N-8*r*r := by omega
  have hrprod : 0 <= 8*r*(r-7) := Int.mul_nonneg (by omega) (by omega)
  have e1 : 8*r*(r-7)=8*r*r-56*r := by grind
  have h2 : 0 <= 7*N+8*r*r-56*r := by omega
  have hprod := Int.mul_nonneg (a := 7*N-8*r*r) (b := 7*N+8*r*r-56*r) h1 h2
  let x := r-13
  have hx : x >= 0 := by dsimp [x]; omega
  have hxx : x^2 >= 0 := Int.pow_nonneg hx
  have e2 : 79*r*r-896*r-392 = 79*x^2+1158*x+1311 := by dsimp [x]; grind
  have h3 : 0 < 79*r*r-896*r-392 := by omega
  have h4 : 0 < r*r := Int.mul_pos (by omega) (by omega)
  have h5 := Int.mul_pos h4 h3
  have e3 : 49*(2*N*N-16*r*N-r^4-8*r*r) =
      2*((7*N-8*r*r)*(7*N+8*r*r-56*r)) + r*r*(79*r*r-896*r-392) := by grind
  omega

#print axioms baseAfterFour
#print axioms baseFrontFive
#print axioms baseSmallTwo
#print axioms wrapBelowP
#print axioms wrapFullLarge
#print axioms wrapFullSmall
#print axioms wrapFullTwo
#print axioms criticalFront
#print axioms relaxedAfter
#print axioms relaxedFrontOne
#print axioms relaxedSmallOne
#print axioms singlePositive
#print axioms largeD
#print axioms largeDSmall
#print axioms largeMean
#print axioms largeTail
end DegreeThree3
