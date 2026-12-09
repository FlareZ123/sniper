import Std

namespace DualPolarPF4

def det3 (a b c d e f g h i : Int) : Int :=
  a*e*i + b*f*g + c*d*h - b*d*i - a*f*h - c*e*g

def solid3 (a b c d e : Int) : Int := det3 c d e b c d a b c

def solid4 (a b c d e f g : Int) : Int :=
  d*det3 d e f c d e b c d -
  e*det3 c e f b d e a c d +
  f*det3 c d f b c e a b d -
  g*det3 c d e b c d a b c

theorem condensation (a b c d e f g : Int) :
    solid4 a b c d e f g * (d*d-c*e) =
      solid3 b c d e f ^ 2 - solid3 a b c d e * solid3 c d e f g := by
  simp [solid4,solid3,det3]
  grind

theorem condensation3 (a b c d e : Int) :
    solid3 a b c d e * c = (c*c-b*d)^2 - (b*b-a*c)*(d*d-c*e) := by
  simp [solid3,det3]
  grind

def h4 (a b c d : Int) := a^4-3*a*a*b+b*b+2*a*c-d

theorem edge_minor (a b c d : Int) : solid4 0 0 1 a b c d = h4 a b c d := by
  simp [solid4,det3,h4]
  grind

def edgeH4 (q v : Int) : Int :=
  let g := 1+q*v
  let f2 := 3*q-2
  let f3 := q*q*f2+2*q*(q*q-1)
  let f4 := q^3*f3+2*q*q*(q^3-1)*f2
  let l := q+1
  let m := q*q+q+1
  let n := q*q+1
  let k := q^3*l*l*m*n
  let m2 := l+f2*v
  let m3 := q*l*m*v+f3*v*(v-1)
  k*g^3-3*g*g*m2*q^3*l*m*n+g*m2*m2*q^3*m*n+
    2*g*m3*q*q*l*n-v*(q+f2*(v-1))*q*q*l*m*n-f4*v*(v-1)*(v-1-q)

theorem edgeH4_2 (v : Int) : edgeH4 2 v = -4928*v^3-15568*v^2-12264*v-2520 := by
  simp [edgeH4]; grind

theorem edgeH4_3 (v : Int) : edgeH4 3 v = -387783*v^3-831645*v^2-409212*v-56160 := by
  simp [edgeH4]; grind

theorem edgeH4_4 (v : Int) : edgeH4 4 v = -6130880*v^3-13765920*v^2-5350240*v-571200 := by
  simp [edgeH4]; grind

theorem edgeH4_5 (v : Int) : edgeH4 5 v = -28994975*v^3-122014375*v^2-41221650*v-3627000 := by
  simp [edgeH4]; grind

theorem edge_negative (v : Int) (hv : 1 ≤ v) :
    edgeH4 2 v < 0 ∧ edgeH4 3 v < 0 ∧ edgeH4 4 v < 0 ∧ edgeH4 5 v < 0 := by
  rw [edgeH4_2,edgeH4_3,edgeH4_4,edgeH4_5]
  have h2 := Int.mul_nonneg (a := v) (b := v) (by omega) (by omega)
  have h3 := Int.mul_nonneg (a := v*v) (b := v) h2 (by omega)
  grind

theorem rank_two_negative : edgeH4 6 1 < 0 ∧ edgeH4 7 1 < 0 := by decide

def G (x y z : Rat) : Rat := 1-2*x+x*x*(y+z-y*z)

theorem G_monotone_y (x y₁ y₂ z : Rat) (hx : 0 ≤ x) (hy : y₁ ≤ y₂) (hz : z ≤ 1) :
    G x y₁ z ≤ G x y₂ z := by
  have xx := Rat.mul_nonneg hx hx
  have p := Rat.mul_nonneg (a := y₂-y₁) (b := 1-z) (by grind) (by grind)
  have t := Rat.mul_nonneg xx p
  simp [G]
  grind

theorem G_monotone_z (x y z₁ z₂ : Rat) (hx : 0 ≤ x) (hz : z₁ ≤ z₂) (hy : y ≤ 1) :
    G x y z₁ ≤ G x y z₂ := by
  have p := G_monotone_y x z₁ z₂ y hx hz hy
  simp [G] at *
  grind

theorem G_antitone_x (x₁ x₂ y z : Rat) (hx₁ : 0 ≤ x₁) (hx₂ : x₂ ≤ 1)
    (hx : x₁ ≤ x₂) (hy : 0 ≤ y) (hy₁ : y ≤ 1) (hz : 0 ≤ z) (hz₁ : z ≤ 1) :
    G x₂ y z ≤ G x₁ y z := by
  have p := Rat.mul_nonneg (a := 1-y) (b := 1-z) (by grind) (by grind)
  have q := Rat.mul_nonneg (a := y) (b := 1-z) hy (by grind)
  have c0 : 0 ≤ y+z-y*z := by grind
  have c1 : y+z-y*z ≤ 1 := by grind
  have s := Rat.mul_le_mul_of_nonneg_left c1 (show 0 ≤ x₁+x₂ by grind)
  have t : 0 ≤ 2-(x₁+x₂)*(y+z-y*z) := by grind
  have u := Rat.mul_nonneg (a := x₂-x₁) (b := 2-(x₁+x₂)*(y+z-y*z)) (by grind) t
  simp [G]
  grind

theorem contraction_constant : (1/32+2/3 : Rat)/(31/32) < 3/4 := by decide +kernel

theorem solid_positive_from_normalized (x g l r : Rat)
    (hx : 0 ≤ x) (hx1 : x < 1) (hg : 0 ≤ g)
    (h : x^3*l*r < g^2) : 0 < (g^2-x^3*l*r)/(1-x) := by
  change 0 < (g^2-x^3*l*r)*(1-x)⁻¹
  exact Rat.mul_pos (by grind) (Rat.inv_pos.mpr (by grind))

#print axioms condensation
#print axioms condensation3
#print axioms edge_minor
#print axioms edgeH4_2
#print axioms edgeH4_3
#print axioms edgeH4_4
#print axioms edgeH4_5
#print axioms edge_negative
#print axioms rank_two_negative
#print axioms G_monotone_y
#print axioms G_monotone_z
#print axioms G_antitone_x
#print axioms contraction_constant
#print axioms solid_positive_from_normalized
end DualPolarPF4
