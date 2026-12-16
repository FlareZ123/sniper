import Std

-- Denominator-cleared width of the forbidden multiplicative window.
theorem window_width (X : Nat) (hx : 1≤X) :
  (4*X+1)^2 < 16*X*(X+1) := by
  have he : (4*X+1)^2=16*X*X+8*X+1 := by grind
  have hf : 16*X*(X+1)=16*X*X+16*X := by grind
  rw [he,hf]
  omega

-- (1+eta)(1-eta/16)>1+eta/8 for eta=1/(4X).
theorem relative_separation (X : Nat) (hx : 1≤X) :
  (4*X+1)*(64*X-1) > 4*X*(64*X+2) := by
  have he : 64*X-1+1=64*X := by omega
  have ht := Nat.mul_sub_left_distrib (4*X+1) (64*X) 1
  rw [ht]
  have h1 : (4*X+1)*(64*X)=256*X*X+64*X := by grind
  have h2 : 4*X*(64*X+2)=256*X*X+8*X := by grind
  rw [h1,h2]
  simp
  omega

theorem error_constant : (7:Nat)*64<1024 := by decide
#print axioms window_width
#print axioms relative_separation
#print axioms error_constant
