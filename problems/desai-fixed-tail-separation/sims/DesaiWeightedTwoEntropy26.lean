import Lean

/- Arithmetic kernel for the entropy-grid theorem. The beta moment identities,
   binomial/LCM valuation argument, likelihood order and analytic inequalities
   are proved in the manuscript. No end-to-end moment theorem is claimed. -/
namespace DesaiWeightedTwoEntropy26

-- If C*B=A*D and B divides L, then the small denominator D divides C*L.
theorem denomTransfer (C B A D L : Nat) (h : C*B=A*D)
    (hb : B ∣ L) : D ∣ C*L := by
  obtain ⟨q,hq⟩ := hb
  refine ⟨A*q,?_⟩
  calc
    C*L = C*(B*q) := by rw [hq]
    _ = (C*B)*q := by rw [Nat.mul_assoc]
    _ = (A*D)*q := by rw [h]
    _ = D*(A*q) := by ac_rfl

-- Cancellation with the adjacent binomial factor, given its exact identity.
theorem adjacentTransfer (n m C D L : Nat) (h : (n+1)*C=m*D) :
    D*L ∣ (n+1)*(2*C*L) := by
  refine ⟨2*m,?_⟩
  calc
    (n+1)*(2*C*L) = 2*((n+1)*C)*L := by ac_rfl
    _ = 2*(m*D)*L := by rw [h]
    _ = D*L*(2*m) := by ac_rfl

-- Integer grid: a nonzero signed numerator cannot lie below one unit.
theorem gridTransfer (a q en den bound : Nat) (ha : 0 < a)
    (h : a*q <= en*den) (hd : den <= bound) : q <= en*bound := by
  have hq : q <= a*q := by
    have := Nat.mul_le_mul_right q (show 1 <= a by omega)
    simpa using this
  exact Nat.le_trans (Nat.le_trans hq h) (Nat.mul_le_mul_left en hd)

-- The variance lower envelope uses (a+z)^2>=4*a*z.
theorem squareEnvelope (a z : Int) : 4*a*z <= (a+z)*(a+z) := by
  have h : 0 <= (a-z)*(a-z) := by
    by_cases hz : 0 <= a-z
    · exact Int.mul_nonneg hz hz
    · have hp : 0 <= -(a-z) := by omega
      have hh := Int.mul_nonneg hp hp
      simpa only [Int.neg_mul_neg] using hh
  have hex : (a+z)*(a+z) = (a-z)*(a-z)+4*a*z := by
    simp [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm z a]
    rw [show (4:Int)*a*z=4*(a*z) by ac_rfl]
    omega
  omega

theorem varianceMargin (d : Nat) : 63*d < 16*(4*d+3) := by omega

-- Cross-multiplied rational margins from the manuscript.
theorem expRemainderMargin : (536870912:Nat)*10000 < 1*22876792454961 := by decide

theorem offsetMargin : (43043:Nat)*1000 < 67*648000 := by decide

theorem offsetRatio : (473:Nat)*100 < 1*180000 := by decide

theorem productMargin : (399:Nat)*20 < 27*299 := by decide

theorem massRatioMargin : (22100000000:Nat)*20 < 21*21094725211 := by decide

theorem entropyArgumentMargin : (286007:Nat)*40 < 41*280000 := by decide

theorem entropyPair34 : (9548:Nat)*8 < 7*10935 := by decide

theorem entropyPair72 : (108:Nat)*8 < 7*125 := by decide

theorem logarithmicMargin : (12847:Nat)*8 < 1*180000 := by decide

#print axioms denomTransfer
#print axioms adjacentTransfer
#print axioms gridTransfer
#print axioms squareEnvelope
#print axioms varianceMargin
#print axioms expRemainderMargin
#print axioms offsetMargin
#print axioms offsetRatio
#print axioms productMargin
#print axioms massRatioMargin
#print axioms entropyArgumentMargin
#print axioms entropyPair34
#print axioms entropyPair72
#print axioms logarithmicMargin
end DesaiWeightedTwoEntropy26
