import Std
namespace DualPolarPF5
set_option maxHeartbeats 3000000

def det3 (a b c d e f g h i : Int) : Int :=
  a*e*i + b*f*g + c*d*h - b*d*i - a*f*h - c*e*g

def det4 (a b c d e f g h i j k l m n o p : Int) : Int :=
  a*det3 f g h j k l n o p - b*det3 e g h i k l m o p +
  c*det3 e f h i j l m n p - d*det3 e f g i j k m n o

def solid3 (a b c d e : Int) : Int := det3 c d e b c d a b c

def solid4 (a b c d e f g : Int) : Int := det4 d e f g c d e f b c d e a b c d

def solid5 (a b c d e f g h i : Int) : Int :=
  e*det4 e f g h d e f g c d e f b c d e -
  f*det4 d f g h c e f g b d e f a c d e +
  g*det4 d e g h c d f g b c e f a b d e -
  h*det4 d e f h c d e g b c d f a b c e +
  i*det4 d e f g c d e f b c d e a b c d

theorem condensation5 (a b c d e f g h i : Int) :
    solid5 a b c d e f g h i * solid3 c d e f g =
      solid4 b c d e f g h ^ 2 - solid4 a b c d e f g * solid4 c d e f g h i := by
  simp [solid5,solid4,solid3,det4,det3]
  grind

def h5 (a b c d e : Int) := a^5-4*a^3*b+3*a*b^2+3*a^2*c-2*b*c-2*a*d+e

theorem edge5 (a b c d e : Int) : solid5 0 0 0 1 a b c d e = h5 a b c d e := by
  simp [solid5,det4,det3,h5]
  grind

theorem normalized5 (x g l r h : Rat) (hg : 0 < g) (ht : x^4*l*r < h^2) :
    0 < (h^2-x^4*l*r)/g := by
  change 0 < (h^2-x^4*l*r)*g⁻¹
  exact Rat.mul_pos (by grind) (Rat.inv_pos.mpr hg)

def neg62 (v : Int) := -v*(6*v+1)*(153851626822*v^3+569006369803*v^2+180810615277*v+14983872708)
def neg23 (v : Int) := -(2*v+1)*(285113*v^4+954362*v^3+880493*v^2+106452*v-117180)
theorem neg62_sign (v : Int) (hv : 1 ≤ v) : neg62 v < 0 := by
  have p2 : 0 ≤ v^2 := Int.pow_nonneg (by omega)
  have p3 : 0 ≤ v^3 := Int.pow_nonneg (by omega)
  have f : 0 < 153851626822*v^3+569006369803*v^2+180810615277*v+14983872708 := by omega
  have g : 0 < 6*v+1 := by omega
  have h := Int.mul_pos (Int.mul_pos (show 0 < v by omega) g) f
  simp [neg62]
  grind

theorem neg23_sign (v : Int) (hv : 1 ≤ v) : neg23 v < 0 := by
  have p2 : 0 < v^2 := Int.pow_pos (by omega)
  have p3 : 0 < v^3 := Int.pow_pos (by omega)
  have p4 : 0 < v^4 := Int.pow_pos (by omega)
  have f : 0 < 285113*v^4+954362*v^3+880493*v^2+106452*v-117180 := by omega
  have g : 0 < 2*v+1 := by omega
  have h := Int.mul_pos g f
  simp [neg23]
  grind

#print axioms condensation5
#print axioms edge5
#print axioms normalized5
#print axioms neg62_sign
#print axioms neg23_sign
end DualPolarPF5
