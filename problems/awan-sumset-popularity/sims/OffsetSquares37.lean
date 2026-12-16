import Lean

namespace AwanOffsetSquares

def BNum (a : Rat) : Rat := (a + 1) * (a + 2) * (a + 3) * (a + 4)

def B4 (a : Rat) : Rat := BNum a / 24

def X (a : Rat) : Rat := (2 * a + 5)^2 - 5

theorem shifted_square_numerator (a : Rat) :
    X a ^ 2 = 16 * BNum a + 16 := by
  simp [X, BNum]
  ring

theorem shifted_square_binomial (a : Rat) :
    X a ^ 2 = 384 * B4 a + 16 := by
  rw [shifted_square_numerator]
  simp [B4]
  ring

theorem two_offset_binomial_identity (a b : Rat) :
    X a ^ 2 + X b ^ 2 = 384 * (B4 a + B4 b) + 32 := by
  rw [shifted_square_binomial, shifted_square_binomial]
  ring

theorem X_positive_on_nat (a : Nat) : 0 < X (a : Rat) := by
  simp [X]
  nlinarith

theorem X_injective_on_nat (a b : Nat)
    (h : X (a : Rat) = X (b : Rat)) : a = b := by
  have ha : 0 < (2 * (a : Rat) + 5) := by positivity
  have hb : 0 < (2 * (b : Rat) + 5) := by positivity
  have hlin : 2 * (a : Rat) + 5 = 2 * (b : Rat) + 5 := by
    simp [X] at h
    nlinarith
  omega

end AwanOffsetSquares
