import Std.Tactic

-- Scalar arithmetic obligations in the mass-normalized calendar proof.
-- No claim of formalization of the measure, tagging or scaffold arguments.

theorem fourthStep34 (j : Nat) (hj : 17 <= j) : (j+1)^4 <= 2*j^4 := by
  have h : 17*(j+1) <= 18*j := by omega
  have hp := Nat.pow_le_pow_left h 4
  rw [Nat.mul_pow, Nat.mul_pow] at hp
  apply Nat.le_of_mul_le_mul_left (c := 17^4) _ (by decide)
  calc
    17^4 * (j+1)^4 <= 18^4*j^4 := hp
    _ <= (17^4*2)*j^4 := Nat.mul_le_mul_right _ (by decide)
    _ = 17^4*(2*j^4) := Nat.mul_assoc ..

theorem dyadicFourth34 (t : Nat) : 65536*(17+t)^4 <= 289^2*2^(16+t) := by
  induction t with
  | zero => decide
  | succ t ih =>
    have hp := fourthStep34 (17+t) (by omega)
    have h1 : 17+(t+1) = (17+t)+1 := by omega
    have h2 : 16+(t+1) = (16+t)+1 := by omega
    rw [h1,h2,Nat.pow_succ]
    calc
      65536*((17+t)+1)^4 <= 65536*(2*(17+t)^4) := Nat.mul_le_mul_left _ hp
      _ = (65536*(17+t)^4)*2 := by ac_rfl
      _ <= (289^2*2^(16+t))*2 := Nat.mul_le_mul_right _ ih
      _ = 289^2*(2^(16+t)*2) := Nat.mul_assoc ..

theorem dyadicRatio34 (j N : Nat) (hj : 17 <= j) (hN : 2^(j-1) <= N) :
    65536*j^4 <= 289^2*N := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hj
  have h : 17+t-1 = 16+t := by omega
  rw [h] at hN
  exact Nat.le_trans (dyadicFourth34 t) (Nat.mul_le_mul_left _ hN)

theorem dyadicFirst34 (N : Nat) (h : 65536 <= N) :
    65536*16^4 <= 289^2*N := by
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_left _ h)

theorem massPotentialConstants34 :
    (1923 : Nat)*3 < 4*1600 ∧
    (74 : Nat)*3 >= 2*100 ∧
    (5 : Nat)^7 > 400*2^7 ∧
    (7 : Nat)*256 < 8*(256-7) := by decide

theorem massMomentConstants34 :
    (8 : Nat)*65536+25+128*256 < 19*32768 ∧
    (4 : Nat)*19+19^2 < 4*127 ∧
    (8 : Nat)+19 < 28 := by decide

theorem massActionSize34 :
    (144 : Nat)*2+9 < 149*2 ∧
    (149 : Nat)*289*40+256 < 170*256*40 ∧
    (9 : Nat)*40 < 400 ∧
    (8 : Nat)*65536+25+135*256 < 9*65536 ∧
    (135 : Nat)*256+29 < 136*256 := by decide

theorem massPrecisionW34 (k : Nat) : 4*k+46 <= 2^(2*k+16) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2*(k+1)+16 = (2*k+16)+2 := by omega
    change 4*(k+1)+46 <= 2^(2*(k+1)+16)
    rw [he, Nat.pow_add]
    omega

theorem massPrecisionLinear34 (k : Nat) : k+16 <= 16*2^k := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

theorem massPrecisionFloor34 (b : Rat) (h : 14 <= b) : b/2 <= 5*b/7-1 := by
  grind

theorem massPrecisionConstants34 :
    (40 : Nat)*10 <= 512 ∧
    (40 : Nat)^2*5 <= 512*16 ∧
    (136 : Nat) < 1024 ∧
    (35 : Nat)*4 + 256 + 64 + 85 < 1024 ∧
    (35 : Nat)*4 + 42*9 < 1024 ∧
    (360 : Nat) <= 512 := by decide

#print axioms fourthStep34
#print axioms dyadicFourth34
#print axioms dyadicRatio34
#print axioms dyadicFirst34
#print axioms massPotentialConstants34
#print axioms massMomentConstants34
#print axioms massActionSize34
#print axioms massPrecisionW34
#print axioms massPrecisionLinear34
#print axioms massPrecisionFloor34
#print axioms massPrecisionConstants34
