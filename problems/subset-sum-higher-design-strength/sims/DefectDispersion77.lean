import Std

namespace DefectDispersion77

set_option maxHeartbeats 1500000

-- The two possible congruence numerators are smaller than the square gap.
theorem squareGapNoResidue (D s c : Int)
    (hD : 3 <= D) (hs : 0 < s) (hgap : s <= D-2)
    (hc : c = D*D-s*s)
    (hres : c ∣ 3*D-4-s ∨ c ∣ 3*D-4+s) : False := by
  have hp : 0 <= (D-2-s)*(D-2+s) :=
    Int.mul_nonneg (by omega) (by omega)
  have hc' : 4*D-4 <= c := by grind
  rcases hres with h | h
  · have hle := Int.le_of_dvd (show 0 < 3*D-4-s by omega) h
    omega
  · have hle := Int.le_of_dvd (show 0 < 3*D-4+s by omega) h
    omega

-- Adjacent squares are incompatible with the centered denominator divisor.
theorem adjacentSquareNoDivisor (D c : Int)
    (hD : 3 <= D) (hc : c=2*D-1)
    (hd : c ∣ (D-1)*(D-2)) : False := by
  rcases hd with ⟨z,hz⟩
  have h3 : c ∣ (3:Int) := ⟨4*z-(2*D-5), by grind⟩
  have hle := Int.le_of_dvd (by decide : (0:Int)<3) h3
  omega

theorem halfRootNoResidue (D s c : Int)
    (hD : 3 <= D) (hs : 0 < s) (hsD : s < D)
    (hc : c=D*D-s*s) (hd : c ∣ (D-1)*(D-2))
    (hres : c ∣ 3*D-4-s ∨ c ∣ 3*D-4+s) : False := by
  by_cases hg : s<=D-2
  · exact squareGapNoResidue D s c hD hs hg hc hres
  · have he : s=D-1 := by omega
    have hc' : c=2*D-1 := by grind
    exact adjacentSquareNoDivisor D c hD hc' hd

-- The congruence D^2 = s^2 mod c propagates to all even powers.
theorem evenPowersCongruence (D s c : Int) (hc : c=D*D-s*s) (r : Nat) :
    c ∣ (D^2)^r-(s^2)^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rcases ih with ⟨z,hz⟩
    refine ⟨D^2*z+(s^2)^r, ?_⟩
    rw [Int.pow_succ, Int.pow_succ]
    grind

-- Exact integer endpoint comparisons used after monotonicity of J^j exp(-J/6).
theorem endpoint180Absorption :
    (4:Nat)*2*10^16*420^3*3 < 10^30 := by decide
theorem endpoint180RankGap :
    (10^18:Nat)*420^4+1 < 8*10^28 := by decide
theorem endpoint200SmallLog :
    (3:Nat)*10^18*500^5*3 < 10^33 := by decide
theorem endpoint200QuarterMismatch :
    (10^20:Nat)*500^5 < 10^50 := by decide

#print axioms squareGapNoResidue
#print axioms adjacentSquareNoDivisor
#print axioms halfRootNoResidue
#print axioms evenPowersCongruence
#print axioms endpoint180Absorption
#print axioms endpoint180RankGap
#print axioms endpoint200SmallLog
#print axioms endpoint200QuarterMismatch

end DefectDispersion77
