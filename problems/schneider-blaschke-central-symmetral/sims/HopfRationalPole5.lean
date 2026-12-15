import Std

namespace HopfRationalPole5
open Lean.Grind

/-- The only possible square residues modulo 8, proved without a range bound on n. -/
theorem squareModEight (n : Nat) :
    n*n % 8 = 0 ∨ n*n % 8 = 1 ∨ n*n % 8 = 4 := by
  rw [Nat.mul_mod]
  have h : n % 8 < 8 := Nat.mod_lt _ (by decide)
  have hcases : n % 8 = 0 ∨ n % 8 = 1 ∨ n % 8 = 2 ∨ n % 8 = 3 ∨ n % 8 = 4 ∨ n % 8 = 5 ∨ n % 8 = 6 ∨ n % 8 = 7 := by omega
  rcases hcases with h | h | h | h | h | h | h | h <;> simp [h]

/-- An odd square is 1 mod 8. -/
theorem oddSquareModEight (n : Nat) (h : n % 2 = 1) : n*n % 8 = 1 := by
  rw [Nat.mul_mod]
  have h8 : n % 8 < 8 := Nat.mod_lt _ (by decide)
  have h2 : (n % 8) % 2 = 1 := by omega
  have hcases : n % 8 = 1 ∨ n % 8 = 3 ∨ n % 8 = 5 ∨ n % 8 = 7 := by omega
  rcases hcases with h | h | h | h <;> simp [h]

/-- An even square is 0 mod 4 and an odd square is 1 mod 4. -/
theorem squareModFour (n : Nat) : n*n % 4 = n % 2 := by
  rw [Nat.mul_mod]
  have h4 : n % 4 < 4 := Nat.mod_lt _ (by decide)
  have h2 : (n % 4) % 2 = n % 2 := by omega
  have hcases : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by omega
  rcases hcases with h | h | h | h <;> simp [h] at h2 ⊢ <;> omega

/-- The exact valuation obstruction for opposite coordinate-ramification parity. -/
theorem mixedParityNotSquare (d r s k : Nat) (hd : d % 2 = 1)
    (hrs : r % 2 + s % 2 = 1) :
    k*k ≠ d*d + 2*(r*r+s*s) := by
  intro h
  have hd8 := oddSquareModEight d hd
  have hr4 := squareModFour r
  have hs4 := squareModFour s
  have hh : (d*d + 2*(r*r+s*s)) % 8 = 3 := by omega
  have hk := squareModEight k
  omega

/-- A rational square which is a natural integer has an integer numerator square. -/
theorem rationalSquareNat (v : Rat) (a : Nat) (h : v*v = (a : Rat)) :
    v.num.natAbs * v.num.natAbs = a := by
  have hc : (v.num.natAbs*v.num.natAbs).Coprime v.den := v.reduced.mul_left v.reduced
  have hc2 : (v.num.natAbs*v.num.natAbs).Coprime (v.den*v.den) := hc.mul_right hc
  have hg : (v.num*v.num).natAbs.gcd (v.den*v.den) = 1 := by
    rw [Int.natAbs_mul]
    exact hc2.gcd_eq_one
  have hn := congrArg Rat.num h
  rw [Rat.num_mul, hg, Rat.num_natCast] at hn
  simp only [Int.natCast_one, Int.ediv_one] at hn
  have hna := congrArg Int.natAbs hn
  rw [Int.natAbs_mul, Int.natAbs_natCast] at hna
  exact hna

/-- Unbounded rational-square exclusion in the shared-pole ramification theorem. -/
theorem mixedParityNotRationalSquare (v : Rat) (d r s : Nat)
    (hd : d % 2 = 1) (hrs : r % 2 + s % 2 = 1) :
    v*v ≠ ((d*d+2*(r*r+s*s) : Nat) : Rat) := by
  intro h
  exact mixedParityNotSquare d r s v.num.natAbs hd hrs (rationalSquareNat v _ h)

end HopfRationalPole5
#print axioms HopfRationalPole5.mixedParityNotSquare
#print axioms HopfRationalPole5.mixedParityNotRationalSquare
