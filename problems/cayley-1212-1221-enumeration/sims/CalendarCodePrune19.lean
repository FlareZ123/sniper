import Std.Tactic

-- Rational scalar checks for the entropy-pruned calendar proof.
-- The measure, scaffold, potential and code arguments are analytic.

theorem calendarMoment19 :
    (128 : Nat) * (4*19+19^2) < 128*127*4 := by decide

theorem calendarTheta19 :
    (3 : Nat) * 17 * 256^2 < 128 * 65536 := by decide

theorem calendarInjectRatio19 :
    (2 : Nat)*(8+19) < 256*4 := by decide

theorem calendarDeltaSmall19 (j N : Nat) (h : 65536*j <= 17*N)
    (hN : 0 < N) : 100*12*j < N := by omega

theorem calendarLambda19 (N : Nat) (h : 25 <= N) :
    24*N <= 25*(N-1) := by omega

theorem calendarOmittedScore19 :
    (200 : Nat)*10 < 21*99 /\
    (9 : Nat)*21*32+13*10 < 20*10*32 := by decide

theorem calendarEntropyRemainder19 (j : Int) (h : 16 <= j) :
    9*j+26 <= j*j := by
  have hh : 16*j <= j*j := Int.mul_le_mul_of_nonneg_right h (by omega)
  omega

theorem calendarWeightedLoss19 :
    (72 : Nat)*2+21 < 42*4 := by decide

theorem calendarSize19 :
    (40 : Nat)^2*17*16 < 9*65536 /\
    (29 : Nat)*4 < 65536 /\
    (171 : Nat)*81 < 256*56 := by decide

theorem calendarBWeighted19 (N : Int) (h : 150 <= N) :
    37*(4*N)+36+N <= N*N := by
  have hh : 150*N <= N*N := Int.mul_le_mul_of_nonneg_right h (by omega)
  omega

theorem calendarPrecisionLinear19 (k : Nat) : k+16 <= 16*2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

theorem calendarPrecisionW19 (k : Nat) : 6*k+86 <= 2^(2*k+16) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2*(k+1)+16 = (2*k+16)+2 := by omega
    change 6*(k+1)+86 <= 2^(2*(k+1)+16)
    rw [he, Nat.pow_add]
    omega

theorem calendarPrecisionSize19 (a k : Nat) :
    512*a <= (a*32)*(k+16) := by
  have h : 16 <= k+16 := by omega
  calc
    512*a = a*512 := Nat.mul_comm _ _
    _ = a*(32*16) := rfl
    _ = (a*32)*16 := (Nat.mul_assoc _ _ _).symm
    _ <= (a*32)*(k+16) := Nat.mul_le_mul_left _ h

theorem calendarPrecisionConstants19 :
    (40 : Nat)^2*4*16^2 < 2^21 /\
    (72 : Nat)*256*16 < 2^21 /\
    (35 : Nat)*4 < 256 /\
    (27 : Nat)*(42*9*256+34) < 2^14*256 /\
    (5120 : Nat) < 8192 := by decide

#print axioms calendarMoment19
#print axioms calendarTheta19
#print axioms calendarInjectRatio19
#print axioms calendarDeltaSmall19
#print axioms calendarLambda19
#print axioms calendarOmittedScore19
#print axioms calendarEntropyRemainder19
#print axioms calendarWeightedLoss19
#print axioms calendarSize19
#print axioms calendarBWeighted19
#print axioms calendarPrecisionLinear19
#print axioms calendarPrecisionW19
#print axioms calendarPrecisionSize19
#print axioms calendarPrecisionConstants19
