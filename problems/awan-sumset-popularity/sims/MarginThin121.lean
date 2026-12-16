import Std
namespace MarginThin121

theorem minus_slope (r H s delta : Rat) (hd : delta ≤ s)
    (he : (r-1)*s ≤ H+delta) : (r-2)*s ≤ H := by grind

theorem near_leave (a b c d e sp sm : Int)
    (hzero : a+c+e=b+d) (hS : sp=c-b+e) (he : e=sp+sm) :
    d-a=sp ∧ b-c=sm := by omega
theorem near_enter (a b c d e sp sm : Int)
    (hzero : a+c-e=b+d) (hS : sp=c-b) (he : e=sp+sm) :
    a-d=sm ∧ c-b=sp := by omega
theorem near_zero (a b c d e : Int) (hzero : a+c+e=b+d) :
    (c-b+e=0 → d=a ∧ b-c=e) ∧
    (c-b=0 → b=c ∧ d-a=e) := by omega

theorem magnitude_band (r s A B h H U V : Rat)
    (h1 : h-H ≤ V) (h2 : V ≤ h)
    (h3 : V-U ≤ r*A+s*B) (h4 : r*A+s*B ≤ V+U)
    (h5 : -H ≤ s*(B-A)) (h6 : s*(B-A) ≤ H) :
    h-2*H-U ≤ (r+s)*A ∧ (r+s)*A ≤ h+H+U := by grind

theorem balance_small (L T : Rat) (hL : 0 ≤ L) (hT : 0 ≤ T)
    (h : T*T ≤ L) : L*(T*T)*(T*T)*(T*T) ≤ L*L*L*L := by
  have h2 := Rat.mul_le_mul_of_nonneg_right h (Rat.mul_nonneg hT hT)
  have h3 := Rat.mul_le_mul_of_nonneg_left h hL
  have hh : (T*T)*(T*T) ≤ L*L := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right hh (Rat.mul_nonneg hT hT)
  have h5 := Rat.mul_le_mul_of_nonneg_left h (Rat.mul_nonneg hL hL)
  have hhh : (T*T)*(T*T)*(T*T) ≤ L*L*L := by grind
  have h6 := Rat.mul_le_mul_of_nonneg_left hhh hL
  grind

theorem balance_large (L T X : Rat) (_hL : 0 ≤ L)
    (h : L ≤ T*T) (hX : 0 ≤ X) (hB : X*(T*T) ≤ L*L*L*L*L) :
    X*L ≤ L*L*L*L*L := by
  have hh := Rat.mul_le_mul_of_nonneg_left h hX
  grind

#print axioms minus_slope
#print axioms near_leave
#print axioms near_enter
#print axioms near_zero
#print axioms magnitude_band
#print axioms balance_small
#print axioms balance_large
end MarginThin121
