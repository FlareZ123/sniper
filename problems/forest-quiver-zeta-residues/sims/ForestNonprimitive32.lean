import Std
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

-- The rational-function and laminar-mass arguments are in the note.
-- The following checks are the exact local multiplicity comparisons.
theorem three_zero (n0 : Nat) (h0 : n0 <= 1) : n0+1 < 3 := by omega

theorem three_one (n0 n1 : Nat) (h0 : n0 <= 3) (h1 : n1 <= 1) :
    n0+2*n1+3 < 9 := by omega

theorem three_one_num (a b : Int) (ha : a <= 2) (hb : b <= 0) : a+2*b < 3 := by omega

theorem three_two (n0 n1 n2 : Nat) (h0 : n0 <= 7) (h1 : n1 <= 2) (h2 : n2 <= 1) :
    n0+2*n1+6*n2+9 < 27 := by omega

theorem three_two_num (a b c : Int) (ha : a <= 6) (hb : b <= 1) (hc : c <= 0) :
    a+2*b+6*c < 9 := by omega

theorem exceptional_middle (d s A B : Int) (hA : A <= 4) (hB : 2 <= B)
    (hAB : 2 <= A-B) (hfloor : 2*d*A <= 3*(5*d-s))
    (hceil : 3*(6*d-2*s) <= 2*d*B) : 3*s = 7*d := by
  have ha : A=4 := by omega
  have hb : B=2 := by omega
  subst A
  subst B
  omega

theorem seven_one (n : Nat) (h : n <= 5) : n+1 < 7 := by omega

theorem seven_one_num (a b : Int) (ha : a <= 4) (hb : b <= 0) : a+6*b < 7 := by omega

theorem mass_product : (3:Nat)^2*7^2*13^3=968877 /\ 6*968877=5813262 := by decide

#print axioms three_zero
#print axioms three_one
#print axioms three_one_num
#print axioms three_two
#print axioms three_two_num
#print axioms exceptional_middle
#print axioms seven_one
#print axioms seven_one_num
#print axioms mass_product
