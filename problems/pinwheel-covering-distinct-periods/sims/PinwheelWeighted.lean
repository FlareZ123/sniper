import Std

/- Kernel-checked rational inequalities used in the period-two induction.
   No axioms or sorry, no Mathlib dependency. -/
namespace Pinwheel

theorem term1 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    (2+a)/(1+a) ≥ 5/3 + 4/9*(1/2-a) := by
  have hd : 0 < 1+a := by grind
  have he : (2+a)/(1+a)*(1+a) = 2+a := by grind
  have hz : 0 ≤ 1/2-a := by grind
  have hsq := Rat.mul_nonneg hz hz
  have hh : (5/3 + 4/9*(1/2-a))*(1+a) ≤ 2+a := by grind
  rw [← he] at hh
  exact Rat.le_of_mul_le_mul_right hh hd

theorem term2 (a : Rat) (h0 : 0 ≤ a) : (2+a)/(2+a) = 1 := by
  have hd : 0 < 2+a := by grind
  grind

theorem term4 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    (2+a)/(4+a) ≥ 5/9 - (1/8)*(1/2-a) := by
  have hd : 0 < 4+a := by grind
  have he : (2+a)/(4+a)*(4+a) = 2+a := by grind
  have hz : 0 ≤ 1/2-a := by grind
  have hp : 0 ≤ 9*a+4 := by grind
  have hn := Rat.mul_nonneg hz hp
  have hh : (5/9 - (1/8)*(1/2-a))*(4+a) ≤ 2+a := by grind
  rw [← he] at hh
  exact Rat.le_of_mul_le_mul_right hh hd

theorem term8 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    (2+a)/(8+a) ≥ 5/17 - (1/8)*(1/2-a) := by
  have hd : 0 < 8+a := by grind
  have he : (2+a)/(8+a)*(8+a) = 2+a := by grind
  have hz : 0 ≤ 1/2-a := by grind
  have hp : 0 ≤ 17*a+40 := by grind
  have hn := Rat.mul_nonneg hz hp
  have hh : (5/17 - (1/8)*(1/2-a))*(8+a) ≤ 2+a := by grind
  rw [← he] at hh
  exact Rat.le_of_mul_le_mul_right hh hd

theorem term16 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    (2+a)/(16+a) ≥ 5/33 - (1/16)*(1/2-a) := by
  have hd : 0 < 16+a := by grind
  have he : (2+a)/(16+a)*(16+a) = 2+a := by grind
  have hz : 0 ≤ 1/2-a := by grind
  have hp : 0 ≤ 33*a+80 := by grind
  have hn := Rat.mul_nonneg hz hp
  have hh : (5/33 - (1/16)*(1/2-a))*(16+a) ≤ 2+a := by grind
  rw [← he] at hh
  exact Rat.le_of_mul_le_mul_right hh hd

theorem term32 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    (2+a)/(32+a) ≥ 5/65 - (1/32)*(1/2-a) := by
  have hd : 0 < 32+a := by grind
  have he : (2+a)/(32+a)*(32+a) = 2+a := by grind
  have hz : 0 ≤ 1/2-a := by grind
  have hp : 0 ≤ 65*a+160 := by grind
  have hn := Rat.mul_nonneg hz hp
  have hh : (5/65 - (1/32)*(1/2-a))*(32+a) ≤ 2+a := by grind
  rw [← he] at hh
  exact Rat.le_of_mul_le_mul_right hh hd

theorem term64 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    (2+a)/(64+a) ≥ 5/129 - (1/64)*(1/2-a) := by
  have hd : 0 < 64+a := by grind
  have he : (2+a)/(64+a)*(64+a) = 2+a := by grind
  have hz : 0 ≤ 1/2-a := by grind
  have hp : 0 ≤ 129*a+320 := by grind
  have hn := Rat.mul_nonneg hz hp
  have hh : (5/129 - (1/64)*(1/2-a))*(64+a) ≤ 2+a := by grind
  rw [← he] at hh
  exact Rat.le_of_mul_le_mul_right hh hd

theorem bound3 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    13/4 ≤ (2+a)/(1+a)+(2+a)/(2+a)+(2+a)/4 := by
  have hA := term1 a h0 h1
  have hB := term2 a h0
  grind

theorem bound4 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    139/40 ≤ (2+a)/(1+a)+(2+a)/(2+a)+(2+a)/(4+a)+(2+a)/8 := by
  have hA := term1 a h0 h1
  have hB := term2 a h0
  have hC := term4 a h0 h1
  grind

theorem bound5 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    869/240 ≤ (2+a)/(1+a)+(2+a)/(2+a)+(2+a)/(4+a)+(2+a)/(8+a)+(2+a)/16 := by
  have hA := term1 a h0 h1
  have hB := term2 a h0
  have hC := term4 a h0 h1
  have hD := term8 a h0 h1
  grind

theorem bound6 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    30221/8160 ≤ (2+a)/(1+a)+(2+a)/(2+a)+(2+a)/(4+a)+(2+a)/(8+a)+(2+a)/(16+a)+(2+a)/32 := by
  have hA := term1 a h0 h1
  have hB := term2 a h0
  have hC := term4 a h0 h1
  have hD := term8 a h0 h1
  have hE := term16 a h0 h1
  grind

theorem bound7 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    672767/179520 ≤ (2+a)/(1+a)+(2+a)/(2+a)+(2+a)/(4+a)+(2+a)/(8+a)+(2+a)/(16+a)+(2+a)/(32+a)+(2+a)/64 := by
  have hA := term1 a h0 h1
  have hB := term2 a h0
  have hC := term4 a h0 h1
  have hD := term8 a h0 h1
  have hE := term16 a h0 h1
  have hF := term32 a h0 h1
  grind

theorem bound8Tail (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    3*(17597971/14002560+1/128) ≤ (2+a)/(1+a)+(2+a)/(2+a)+(2+a)/(4+a)+(2+a)/(8+a)+(2+a)/(16+a)+(2+a)/(32+a)+(2+a)/(64+a)+(2+a)/128 := by
  have hA := term1 a h0 h1
  have hB := term2 a h0
  have hC := term4 a h0 h1
  have hD := term8 a h0 h1
  have hE := term16 a h0 h1
  have hF := term32 a h0 h1
  have hG := term64 a h0 h1
  grind

-- Four estimates for residual instances with exactly two distinct periods.
theorem pair4 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    4/(3+a) ≤ 1/(1+a)+1/2 := by
  have d1 : 0 < 1+a := by grind
  have d3 : 0 < 3+a := by grind
  have hd := Rat.mul_pos d1 d3
  have hz : 0 ≤ 1-a := by grind
  have hs := Rat.mul_nonneg hz hz
  have eL : (4/(3+a))*((1+a)*(3+a)) = 4*(1+a) := by grind
  have eR : (1/(1+a)+1/2)*((1+a)*(3+a)) = (3+a)+(1/2)*((1+a)*(3+a)) := by grind
  have h : (4/(3+a))*((1+a)*(3+a)) ≤ (1/(1+a)+1/2)*((1+a)*(3+a)) := by
    rw [eL,eR]
    grind
  exact Rat.le_of_mul_le_mul_right h hd

theorem pair31 (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    1/(2+a)+8/(3*(3+a)) ≤ 1/(1+a)+1/2 := by
  have d1 : 0 < 1+a := by grind
  have d2 : 0 < 2+a := by grind
  have d3 : 0 < 3+a := by grind
  have hd := Rat.mul_pos (Rat.mul_pos d1 d2) d3
  have hs := Rat.mul_le_mul_of_nonneg_right h1 h0
  have hz : 0 ≤ 1-a := by grind
  have hp : 0 ≤ 4-3*a*a-5*a := by grind
  have hn := Rat.mul_nonneg hz hp
  have eL : (1/(2+a)+8/(3*(3+a)))*((1+a)*(2+a)*(3+a)) = (1+a)*(3+a)+(8/3)*((1+a)*(2+a)) := by grind
  have inv : (1/(1+a))*(1+a) = 1 := by grind
  have eR : (1/(1+a)+1/2)*((1+a)*(2+a)*(3+a)) = (2+a)*(3+a)+(1/2)*((1+a)*(2+a)*(3+a)) := by
    calc
      _ = ((1/(1+a))*(1+a))*((2+a)*(3+a))+(1/2)*((1+a)*(2+a)*(3+a)) := by grind
      _ = _ := by rw [inv, Rat.one_mul]
  have h : (1/(2+a)+8/(3*(3+a)))*((1+a)*(2+a)*(3+a)) ≤ (1/(1+a)+1/2)*((1+a)*(2+a)*(3+a)) := by
    rw [eL,eR]
    grind
  exact Rat.le_of_mul_le_mul_right h hd

theorem pair32small (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    2/(2+a)+1/(3+a) ≤ 1/(1+a)+1/2 := by
  have d1 : 0 < 1+a := by grind
  have d2 : 0 < 2+a := by grind
  have d3 : 0 < 3+a := by grind
  have hd := Rat.mul_pos (Rat.mul_pos d1 d2) d3
  have hs := Rat.mul_nonneg h0 h0
  have hc := Rat.mul_nonneg hs h0
  have eL : (2/(2+a)+1/(3+a))*((1+a)*(2+a)*(3+a)) = 2*((1+a)*(3+a))+(1+a)*(2+a) := by grind
  have inv : (1/(1+a))*(1+a) = 1 := by grind
  have eR : (1/(1+a)+1/2)*((1+a)*(2+a)*(3+a)) = (2+a)*(3+a)+(1/2)*((1+a)*(2+a)*(3+a)) := by
    calc
      _ = ((1/(1+a))*(1+a))*((2+a)*(3+a))+(1/2)*((1+a)*(2+a)*(3+a)) := by grind
      _ = _ := by rw [inv, Rat.one_mul]
  have h : (2/(2+a)+1/(3+a))*((1+a)*(2+a)*(3+a)) ≤ (1/(1+a)+1/2)*((1+a)*(2+a)*(3+a)) := by
    rw [eL,eR]
    grind
  exact Rat.le_of_mul_le_mul_right h hd

theorem pair32large (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1/2) :
    2/(2+a)+2/(5+a) ≤ 1/(1+a)+1/2 := by
  have d1 : 0 < 1+a := by grind
  have d2 : 0 < 2+a := by grind
  have d5 : 0 < 5+a := by grind
  have hd := Rat.mul_pos (Rat.mul_pos d1 d2) d5
  have hs := Rat.mul_le_mul_of_nonneg_right h1 h0
  have hz : 0 ≤ 1-a := by grind
  have hp : 0 ≤ 2-a*a-3*a := by grind
  have hn := Rat.mul_nonneg hz hp
  have eL : (2/(2+a)+2/(5+a))*((1+a)*(2+a)*(5+a)) = 2*((1+a)*(5+a))+2*((1+a)*(2+a)) := by grind
  have inv : (1/(1+a))*(1+a) = 1 := by grind
  have eR : (1/(1+a)+1/2)*((1+a)*(2+a)*(5+a)) = (2+a)*(5+a)+(1/2)*((1+a)*(2+a)*(5+a)) := by
    calc
      _ = ((1/(1+a))*(1+a))*((2+a)*(5+a))+(1/2)*((1+a)*(2+a)*(5+a)) := by grind
      _ = _ := by rw [inv, Rat.one_mul]
  have h : (2/(2+a)+2/(5+a))*((1+a)*(2+a)*(5+a)) ≤ (1/(1+a)+1/2)*((1+a)*(2+a)*(5+a)) := by
    rw [eL,eR]
    grind
  exact Rat.le_of_mul_le_mul_right h hd

#print axioms pair4
#print axioms pair31
#print axioms pair32small
#print axioms pair32large
#print axioms bound3
#print axioms bound4
#print axioms bound5
#print axioms bound6
#print axioms bound7
#print axioms bound8Tail
end Pinwheel
