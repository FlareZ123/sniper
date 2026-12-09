import Std

namespace Agent34LogPalette

-- All 64 outcomes of six independent fair bits, with exact integer counts.
def weight6 (x : Nat) : Nat :=
  (List.range 6).countP (fun i => x.testBit i)

def residueCount (p a : Nat) : Nat :=
  (List.range 64).countP (fun x => weight6 x % p == a)

theorem sixFairSmall :
    ([3,4,5,6] : List Nat).all (fun p =>
      (List.range p).all (fun a => residueCount p a <= 22)) = true := by decide

theorem sixFairNoWrap :
    (List.range 7).all (fun a =>
      (List.range 64).countP (fun x => weight6 x == a) <= 20) = true := by decide

-- The exact rational anti-concentration constants: 22/64 + 1/160 = 7/20.
theorem fairSlack : 22*160*20 + 64*20 = 7*64*160 := by decide

-- (7/20)^2 < 2^(-3); raising to q preserves the comparison.
theorem oddPrimePower (q : Nat) : 49^q * 8^q <= 400^q := by
  rw [← Nat.mul_pow]
  exact Nat.pow_le_pow_left (by decide : 49*8 <= 400) q

theorem parityPalettePower (q : Nat) : 2^(2*q+8) = 256*4^q := by
  rw [Nat.pow_add, Nat.pow_mul]
  simp [Nat.mul_comm]

-- Common-denominator sum of the three upper bounds is < 1/128.
theorem probabilitySlack : 256 + 128 + 1 < 512 := by decide

-- Capacitated Hall condition and preservation of half of the random stubs.
theorem markerHall (jobs incidences capacity : Nat)
    (h : 2*jobs <= incidences) (hcap : incidences <= 2*capacity) :
    jobs <= capacity := by omega

theorem markerRemaining (degree marked s : Nat)
    (hd : 2*s+2 <= degree) (hm : 2*marked <= degree+1) :
    s+1 <= degree-marked := by omega

theorem lllSlack (d : Nat) (hd : 1 <= d) :
    3*(4*d*d+1) <= 128*d*d := by
  have h : 1 <= d*d := Nat.mul_pos hd hd
  rw [Nat.mul_assoc 4 d d, Nat.mul_assoc 128 d d]
  omega

#print axioms sixFairSmall
#print axioms sixFairNoWrap
#print axioms fairSlack
#print axioms oddPrimePower
#print axioms parityPalettePower
#print axioms probabilitySlack
#print axioms markerHall
#print axioms markerRemaining
#print axioms lllSlack
end Agent34LogPalette
