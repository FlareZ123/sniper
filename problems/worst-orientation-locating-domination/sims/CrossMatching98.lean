import Std

namespace CrossMatching98

-- All 16 crossing adjacency matrices are represented by four bits.
def mixed (a b : Bool) : Nat := if a == b then 0 else 1

def cost (a b c d : Bool) : Nat :=
  min (mixed a b + mixed c d) (mixed a c + mixed b d)

def bits : List Bool := [false, true]

-- Numerator of (u/v)^cost at common denominator v^2.
def weight (u v : Nat) (a b c d : Bool) : Nat :=
  u ^ cost a b c d * v ^ (2 - cost a b c d)

def moment (u v : Nat) : Nat :=
  (bits.flatMap fun a => bits.flatMap fun b => bits.flatMap fun c =>
    bits.map fun d => weight u v a b c d).foldl (· + ·) 0

def rowMoment (a b : Bool) : Nat :=
  (bits.flatMap fun c => bits.map fun d => weight 9 25 a b c d).foldl (· + ·) 0

def oneMoment (a : Bool) : Nat :=
  (bits.flatMap fun b => bits.flatMap fun c => bits.map fun d =>
    weight 9 25 a b c d).foldl (· + ·) 0

theorem moment_exact : moment 9 25 = 16*357 := by decide

theorem second_moment_exact : moment 81 625 = 16*172617 := by decide

theorem one_bit_constant : ∀ a : Bool, oneMoment a = 8*357 := by decide

theorem row_equal : ∀ a : Bool, rowMoment a a = 1700 := by decide

theorem row_different : ∀ a : Bool, rowMoment a (!a) = 1156 := by decide

theorem row_second_moment : 1700^2+1156^2 = 32*132073 := by decide

theorem overlap_penalty : 57539*441^4 ≥ 42483*457^4 := by decide

-- For v>1, log(v)>=2(z+z^3/3+...), z=(v-1)/(v+1).
-- These integer checks certify the logarithmic inequalities in the proof.
theorem first_log_ratio :
    9*625^4*1804805289 = 25*357^4*6103515625 := by decide

theorem second_log_ratio :
    9*390625^2*3310736521 = 25*172617^2*6103515625 := by decide

theorem first_log_lower :
    let a : Nat := 2149355168
    let b : Nat := 3954160457
    2*(15*a*b^4+5*a^3*b^2+3*a^5) > 18*b^5 := by decide

theorem second_log_lower :
    let a : Nat := 1396389552
    let b : Nat := 4707126073
    10*(3*a*b^2+a^3) > 9*b^3 := by decide

theorem simple_read_two_constant : 5*12^5*3^5 < 2^5*25^5 := by decide

#print axioms moment_exact
#print axioms second_moment_exact
#print axioms one_bit_constant
#print axioms row_equal
#print axioms row_different
#print axioms row_second_moment
#print axioms overlap_penalty
#print axioms first_log_ratio
#print axioms second_log_ratio
#print axioms first_log_lower
#print axioms second_log_lower
#print axioms simple_read_two_constant
end CrossMatching98
