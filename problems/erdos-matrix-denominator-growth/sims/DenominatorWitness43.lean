import Std

/-!
Literal matrix-entry noncancellation witnesses for a common denominator.
The integrality hypothesis says only that multiplying each actual entry of
E by L gives an integer.  No divisibility is assumed, and L need not be
minimal or positive.  The integer right-hand side permits either sign.
-/

namespace DenominatorWitness43

theorem entryDifferenceInt {n : Nat} (E : Fin n → Fin n → Rat)
    (L p : Nat) (k : Int) (i j a : Fin n)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : (p : Rat) * (E i a - E j a) = (k : Rat)) :
    (p : Int) ∣ k * (L : Int) := by
  obtain ⟨zi, hi⟩ := hL i a
  obtain ⟨zj, hj⟩ := hL j a
  have hscaled := congrArg (fun q : Rat => (L : Rat) * q) hentry
  have hcast : ((k * (L : Int) : Int) : Rat) =
      (((p : Int) * (zi - zj) : Int) : Rat) := by
    simp only [Rat.intCast_mul, Rat.intCast_sub, Rat.intCast_natCast]
    grind
  exact ⟨zi - zj, Rat.intCast_inj.mp hcast⟩

theorem threeEntryInt {n : Nat} (E : Fin n → Fin n → Rat)
    (L p : Nat) (k : Int) (i j h a : Fin n)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : (p : Rat) * (E i a + E j a - 2 * E h a) = (k : Rat)) :
    (p : Int) ∣ k * (L : Int) := by
  obtain ⟨zi, hi⟩ := hL i a
  obtain ⟨zj, hj⟩ := hL j a
  obtain ⟨zh, hh⟩ := hL h a
  have hscaled := congrArg (fun q : Rat => (L : Rat) * q) hentry
  have hcast : ((k * (L : Int) : Int) : Rat) =
      (((p : Int) * (zi + zj - 2 * zh) : Int) : Rat) := by
    simp only [Rat.intCast_mul, Rat.intCast_add, Rat.intCast_sub,
      Rat.intCast_natCast, Rat.intCast_ofNat]
    grind
  exact ⟨zi + zj - 2 * zh, Rat.intCast_inj.mp hcast⟩

theorem entryDifferenceNat {n : Nat} (E : Fin n → Fin n → Rat)
    (L p k : Nat) (i j a : Fin n)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : (p : Rat) * (E i a - E j a) = (k : Rat)) :
    p ∣ k * L := by
  have hi := entryDifferenceInt E L p (k : Int) i j a hL (by
    simpa only [Rat.intCast_natCast] using hentry)
  apply Int.natCast_dvd_natCast.mp
  simpa only [Int.natCast_mul] using hi

theorem threeEntryNat {n : Nat} (E : Fin n → Fin n → Rat)
    (L p k : Nat) (i j h a : Fin n)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : (p : Rat) * (E i a + E j a - 2 * E h a) = (k : Rat)) :
    p ∣ k * L := by
  have hi := threeEntryInt E L p (k : Int) i j h a hL (by
    simpa only [Rat.intCast_natCast] using hentry)
  apply Int.natCast_dvd_natCast.mp
  simpa only [Int.natCast_mul] using hi

/-- A signed numerator k gives p | kL when the sign is an integer unit. -/
theorem entryDifferenceSignedNat {n : Nat} (E : Fin n → Fin n → Rat)
    (L p k : Nat) (s : Int) (i j a : Fin n) (hs : s * s = 1)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : (p : Rat) * (E i a - E j a) = (s : Rat) * (k : Rat)) :
    p ∣ k * L := by
  have hp : (p : Rat) * (E i a - E j a) = ((s * (k : Int) : Int) : Rat) := by
    simpa only [Rat.intCast_mul, Rat.intCast_natCast] using hentry
  obtain ⟨z, hz⟩ := entryDifferenceInt E L p (s * (k : Int)) i j a hL hp
  have hz' := congrArg (fun q : Int => s * q) hz
  apply Int.natCast_dvd_natCast.mp
  refine ⟨s * z, ?_⟩
  simp only [Int.natCast_mul]
  grind

theorem threeEntrySignedNat {n : Nat} (E : Fin n → Fin n → Rat)
    (L p k : Nat) (s : Int) (i j h a : Fin n) (hs : s * s = 1)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : (p : Rat) * (E i a + E j a - 2 * E h a) = (s : Rat) * (k : Rat)) :
    p ∣ k * L := by
  have hp : (p : Rat) * (E i a + E j a - 2 * E h a) =
      ((s * (k : Int) : Int) : Rat) := by
    simpa only [Rat.intCast_mul, Rat.intCast_natCast] using hentry
  obtain ⟨z, hz⟩ := threeEntryInt E L p (s * (k : Int)) i j h a hL hp
  have hz' := congrArg (fun q : Int => s * q) hz
  apply Int.natCast_dvd_natCast.mp
  refine ⟨s * z, ?_⟩
  simp only [Int.natCast_mul]
  grind

theorem unitDifferenceDivisor {n : Nat} (E : Fin n → Fin n → Rat)
    (L p : Nat) (s : Int) (i j a : Fin n) (hs : s * s = 1)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : (p : Rat) * (E i a - E j a) = (s : Rat)) :
    p ∣ L := by
  have hp : (p : Rat) * (E i a - E j a) = (s : Rat) * ((1 : Nat) : Rat) := by
    grind
  have h := entryDifferenceSignedNat E L p 1 s i j a hs hL hp
  simpa only [Nat.one_mul] using h

theorem signUnit (m : Nat) : (-1 : Int) ^ m * (-1 : Int) ^ m = 1 := by
  rw [← Int.mul_pow]
  rw [show (-1 : Int) * (-1) = 1 by decide]
  exact Int.one_pow

/-- The literal matrix endpoint witness forced by the continuant recurrence. -/
theorem tripleContinuantDivisor {n : Nat} (E : Fin n → Fin n → Rat)
    (L K m : Nat) (i j a : Fin n)
    (hL : ∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat))
    (hentry : 3 * (K : Rat) * (E i a - E j a) = (-1 : Rat) ^ m) :
    3 * K ∣ L := by
  have hp : ((3 * K : Nat) : Rat) * (E i a - E j a) =
      (((-1 : Int) ^ m : Int) : Rat) := by
    simp only [Rat.natCast_mul, Rat.natCast_ofNat, Rat.intCast_pow,
      Rat.intCast_neg, Rat.intCast_one]
    exact hentry
  exact unitDifferenceDivisor E L (3 * K) ((-1 : Int) ^ m) i j a
    (signUnit m) hL hp

#print axioms entryDifferenceInt
#print axioms threeEntryInt
#print axioms entryDifferenceNat
#print axioms threeEntryNat
#print axioms entryDifferenceSignedNat
#print axioms threeEntrySignedNat
#print axioms unitDifferenceDivisor
#print axioms signUnit
#print axioms tripleContinuantDivisor

end DenominatorWitness43
