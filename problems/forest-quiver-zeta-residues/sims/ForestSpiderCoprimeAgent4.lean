import Std

namespace ForestSpiderCoprimeAgent4

-- The arithmetic comparison separating higher selections from the pair block.
theorem pairShiftOdd (k f r ell : Nat) (hk : 2 <= k) (hf : 1 <= f)
    (hr : 1 <= r) (he : ell <= k - 1) :
    f + ell <= f * k * r := by
  have hsplit : k = (k - 1) + 1 := by omega
  have h1 : k - 1 <= f * (k - 1) := by
    simpa using Nat.mul_le_mul_right (k - 1) hf
  have h2 : f + (k - 1) <= f * k := by
    calc
      f + (k - 1) <= f + f * (k - 1) := Nat.add_le_add_left h1 f
      _ = f * k := by conv => rhs; rw [hsplit, Nat.mul_add, Nat.mul_one, Nat.add_comm]
  have h3 : f * k <= f * k * r := by
    simpa using Nat.mul_le_mul_left (f * k) hr
  omega

theorem pairShiftTwo (k f r ell : Nat) (hk : 1 <= k) (hf : 1 <= f)
    (hr : 1 <= r) (he : ell <= k) :
    f + ell <= 1 + f * k * r := by
  have hsplit : k = (k - 1) + 1 := by omega
  have h1 : k - 1 <= f * (k - 1) := by
    simpa using Nat.mul_le_mul_right (k - 1) hf
  have h2 : f + (k - 1) <= f * k := by
    calc
      f + (k - 1) <= f + f * (k - 1) := Nat.add_le_add_left h1 f
      _ = f * k := by conv => rhs; rw [hsplit, Nat.mul_add, Nat.mul_one, Nat.add_comm]
  have h3 : f * k <= f * k * r := by
    simpa using Nat.mul_le_mul_left (f * k) hr
  omega

-- n>=3 eliminates the exceptional p=3 triple comparison without Frobenius.
theorem rankThreeShift (k f r ell : Nat) (hk : 1 <= k) (hf : 1 <= f)
    (hr : 2 <= r) (he : ell <= k) :
    f + ell <= f * k * r := by
  have h1 : f <= f * k := by simpa using Nat.mul_le_mul_left f hk
  have h2 : k <= f * k := by simpa using Nat.mul_le_mul_right k hf
  have h3 : f * k * 2 <= f * k * r := Nat.mul_le_mul_left (f * k) hr
  rw [Nat.mul_two] at h3
  omega

-- Residues of all relevant linear terms lie strictly above all relevant pair
-- degrees. This is the numerical separation; no p-adic field is formalized.
theorem residueNoTie (d e T bound : Nat) (ht : 0 < T)
    (hT : T <= bound) (hd : e + bound < d) :
    e < d - T /\ d - T < d := by omega

theorem triangularProduct (f L a : Nat) (hf : 1 <= f) (h : f * L <= a) :
    f * (L * (L + 1)) <= a * (a + 1) := by
  have hL : L <= a := by
    have hl : L <= f * L := by simpa using Nat.mul_le_mul_right L hf
    omega
  rw [← Nat.mul_assoc]
  exact Nat.mul_le_mul h (by omega)

-- Three odd types at same parity: the possible equality in the mass estimate
-- is exactly the consecutive-odd, two-extra-arm boundary.
theorem sameParityBudget (a b c h extra eps : Nat)
    (ha : 1 <= a) (hb : a + 2 <= b) (hc : b + 2 <= c)
    (hh : 5 <= h) (he : h - 3 <= extra) (hp : eps <= 1) :
    2*a + b + 5 + eps <= a + b + c + extra := by omega

theorem sameParityEquality (a b c h extra eps : Nat)
    (ha : 1 <= a) (hb : a + 2 <= b) (hc : b + 2 <= c)
    (hh : 5 <= h) (he : h - 3 <= extra) (hp : eps <= 1)
    (eq : 2*a+b+5+eps = a+b+c+extra) :
    b = a+2 /\ c = a+4 /\ h = 5 /\ extra = 2 /\ eps = 1 := by omega

theorem mixedTieOddBudget (a b h extra : Nat) (ha : 1 <= a)
    (hb : a + 2 <= b) (hh : 5 <= h) (he : h-3 <= extra) :
    2*a+b+8 < a+b+(a+b+4)+extra := by omega

theorem mixedTieEvenBudget (a b h extra : Nat) (ha : 2 <= a)
    (hb : a + 2 <= b) (hh : 5 <= h) (he : h-3 <= extra) :
    2*a+b+9 <= a+b+(a+b+3)+extra := by omega

theorem mixedTieEvenEquality (a b h extra : Nat) (ha : 2 <= a)
    (hb : a + 2 <= b) (hh : 5 <= h) (he : h-3 <= extra)
    (eq : 2*a+b+9 = a+b+(a+b+3)+extra) :
    a = 2 /\ b = 4 /\ h = 5 /\ extra = 2 := by omega

#print axioms pairShiftOdd
#print axioms pairShiftTwo
#print axioms rankThreeShift
#print axioms residueNoTie
#print axioms triangularProduct
#print axioms sameParityBudget
#print axioms sameParityEquality
#print axioms mixedTieOddBudget
#print axioms mixedTieEvenBudget
#print axioms mixedTieEvenEquality
end ForestSpiderCoprimeAgent4
