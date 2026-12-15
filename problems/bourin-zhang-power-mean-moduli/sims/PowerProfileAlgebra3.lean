import Std
namespace PowerProfileAlgebra3

def lowN1 (a u : Rat) := (1-2*a)*(1-8*a)+u*(1-4*a)
def lowN3 (a u : Rat) := (1-2*a)*(1-8*a)+(2-8*a+4*a^2)*u+(1+2*a-8*a^2)*u^2
def highN1 (a u : Rat) := 16*a^2+2*a+u*(4*a-1)
def highN3 (a u : Rat) := 20*a^2+6*a+u*(2*a+1-8*a^2)

theorem betaDifferenceNumerator (a u l1 l2 : Rat) :
  (2*a*u*l2)*(1+l1*u)-(2*a*u*l1)*(1+l2*u)=2*a*u*(l2-l1) := by grind

theorem dtDifferenceNumerator (a u l1 l2 : Rat) :
  (2*a*u*l2)*(1+(2*a-1)*l1*u)-(2*a*u*l1)*(1+(2*a-1)*l2*u)=2*a*u*(l2-l1) := by grind

theorem e3Difference (u b1 b2 : Rat) :
  (u-2*b1-b1*(1-2*b1)*(1-u))-(u-2*b2-b2*(1-2*b2)*(1-u))
  = (b2-b1)*((3-u)-2*(1-u)*(b1+b2)) := by grind

theorem lowN1Positive (a u : Rat) (ha1 : a<=1/8) (hu0 : 0<u) :
  0<lowN1 a u := by
  unfold lowN1
  have h1 : 0<=1-2*a := by grind
  have h2 : 0<=1-8*a := by grind
  have h3 : 0<1-4*a := by grind
  have h4 := Rat.mul_nonneg h1 h2
  have h5 := Rat.mul_pos hu0 h3
  grind

theorem lowN3Positive (a u : Rat) (ha0 : 0<a) (ha1 : a<=1/8) (hu0 : 0<u) :
  0<lowN3 a u := by
  unfold lowN3
  have h1 : 0<=1-2*a := by grind
  have h2 : 0<=1-8*a := by grind
  have h3 : 0<a*a := Rat.mul_pos ha0 ha0
  have h4 : 0<4*a*a := by
    have hfour : 0<4 := by grind
    grind
  have h5 : 0<2*a := by grind
  have h6 : 0<1-4*a := by grind
  have h7 : 0<2*a*(1-4*a) := Rat.mul_pos h5 h6
  have h8 : 0<2-8*a+4*a^2 := by
    have h : 2-8*a+4*a^2 = 1+(1-8*a)+4*a*a := by grind
    rw [h]
    grind
  have h9 : 0<1+2*a-8*a^2 := by
    have h : 1+2*a-8*a^2 = 1+2*a*(1-4*a) := by grind
    rw [h]
    grind
  have h10 := Rat.mul_nonneg h1 h2
  have h11 := Rat.mul_pos h8 hu0
  have h12 := Rat.mul_pos h9 (Rat.mul_pos hu0 hu0)
  grind

theorem highN1Positive (a u : Rat) (ha0 : 1/8<=a) (hu0 : 0<u) (hu1 : u<1) :
  0<highN1 a u := by
  unfold highN1
  by_cases h : a<=1/4
  · have h1 : 0<=1-4*a := by grind
    have h2 : 0<=8*a-1 := by grind
    have h3 : 0<2*a+1 := by grind
    have h4 : 16*a^2+2*a+u*(4*a-1)=(8*a-1)*(2*a+1)+(1-u)*(1-4*a) := by grind
    rw [h4]
    have h5 : 0<= (8*a-1)*(2*a+1) := Rat.mul_nonneg h2 (Rat.le_of_lt h3)
    have h6 : 0<= (1-u)*(1-4*a) := Rat.mul_nonneg (by grind) h1
    by_cases h7 : a=1/8
    · subst a
      have h8a : 0<1-u := by grind
      have h8b : 0<1-4*(1/8:Rat) := by grind
      have h8 : 0<(1-u)*(1-4*(1/8:Rat)) := Rat.mul_pos h8a h8b
      grind
    · have h8 : 0<8*a-1 := by grind
      have h9 : 0<(8*a-1)*(2*a+1) := Rat.mul_pos h8 h3
      grind
  · have h1 : 0<4*a-1 := by grind
    have ha : 0<a := by grind
    have ha2 : 0<a*a := Rat.mul_pos ha ha
    have h16a : 0<16*a := Rat.mul_pos (by grind) ha
    have h16 : 0<16*a*a := Rat.mul_pos h16a ha
    have h2a : 0<2*a := Rat.mul_pos (by grind) ha
    have h2 : 0<16*a^2+2*a := by grind
    have h3 : 0<u*(4*a-1) := Rat.mul_pos hu0 h1
    grind

theorem highN3Positive (a u : Rat) (ha0 : 1/8<=a) (hu0 : 0<u) (hu1 : u<1) :
  0<highN3 a u := by
  unfold highN3
  by_cases h : a<=1/2
  · have h1 : 0<=1-2*a := by grind
    have h2 : 0<4*a+1 := by grind
    have h3 : 0<=2*a+1-8*a^2 := by
      have h4 := Rat.mul_nonneg h1 (Rat.le_of_lt h2)
      grind
    have ha : 0<a := by grind
    have ha2 : 0<a*a := Rat.mul_pos ha ha
    have h20a : 0<20*a := Rat.mul_pos (by grind) ha
    have h20 : 0<20*a*a := Rat.mul_pos h20a ha
    have h6 : 0<6*a := Rat.mul_pos (by grind) ha
    have h4 : 0<20*a^2+6*a := by grind
    have h5 := Rat.mul_nonneg (Rat.le_of_lt hu0) h3
    grind
  · have ha : 0<a := by grind
    have h12a : 0<12*a := by grind
    have h12 : 0<12*a^2 := by
      have hm := Rat.mul_pos h12a ha
      grind
    have h8a : 0<8*a := by grind
    have hone : 0<1 := by grind
    have h1 : 0<12*a^2+8*a+1 := by grind
    have h2 : 0<1-u := by grind
    have h3 : 0<2*a-1 := by grind
    have h4 : 0<4*a+1 := by grind
    have h5 : 0<(2*a-1)*(4*a+1) := Rat.mul_pos h3 h4
    have h6 : 20*a^2+6*a+u*(2*a+1-8*a^2)=12*a^2+8*a+1+(1-u)*(2*a-1)*(4*a+1) := by grind
    rw [h6]
    have h7a : 0<(1-u)*(2*a-1) := Rat.mul_pos h2 h3
    have h7 : 0<(1-u)*(2*a-1)*(4*a+1) := Rat.mul_pos h7a h4
    grind

theorem highN1Factor (a u : Rat) :
  16*a^2+2*a+u*(4*a-1)=(8*a-1)*(2*a+1)+(1-u)*(1-4*a) := by grind

theorem highN3Factor (a u : Rat) :
  20*a^2+6*a+u*(2*a+1-8*a^2)=
  12*a^2+8*a+1+(1-u)*(2*a-1)*(4*a+1) := by grind

#print axioms betaDifferenceNumerator
#print axioms dtDifferenceNumerator
#print axioms e3Difference
#print axioms lowN1Positive
#print axioms lowN3Positive
#print axioms highN1Positive
#print axioms highN3Positive
end PowerProfileAlgebra3
