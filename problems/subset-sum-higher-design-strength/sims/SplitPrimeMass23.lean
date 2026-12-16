import Std

namespace SplitPrimeMass23

-- All certificates concern only explicit numerical margins and the hinge
-- numerator. The group-theoretic proof is separate ordinary mathematics.
theorem phaseSmall (m p : Nat) (hp : 0 < p) (hm : 0 < m)
    (h : 100000000 * p^2 <= m^4) :
    184320 * p^2 < m^4 ∧ 153600 * p^2 * m < m^5 := by
  have hp2 : 0 < p^2 := Nat.pow_pos hp
  have h1 : 184320 * p^2 < m^4 := by omega
  have h2 : 153600 * p^2 < m^4 := by omega
  exact ⟨h1, by simpa [Nat.pow_succ] using Nat.mul_lt_mul_of_pos_right h2 hm⟩

theorem scalarSmall (m p : Nat) (hp : 0 < p) (hm : 0 < m)
    (h : 1000000 * p^2 <= m^3) :
    829440 * p^2 < m^3 ∧ 691200 * p^2 * m < m^4 := by
  have hp2 : 0 < p^2 := Nat.pow_pos hp
  have h1 : 829440 * p^2 < m^3 := by omega
  have h2 : 691200 * p^2 < m^3 := by omega
  exact ⟨h1, by simpa [Nat.pow_succ] using Nat.mul_lt_mul_of_pos_right h2 hm⟩

theorem scalarLarge (m p : Nat) (hp : 0 < p)
    (h : 100000000 * p^2 <= m^4) :
    7741440 * p^2 < m^4 ∧ 10321920 * p^2 < 4*m^4 := by
  have hp2 : 0 < p^2 := Nat.pow_pos hp
  omega

theorem cubeToFourth (m p : Nat) (hm : 100 <= m)
    (h : 1000000 * p^2 <= m^3) : 100000000*p^2 <= m^4 := by
  calc
    100000000*p^2 = (1000000*p^2)*100 := by omega
    _ <= m^3*100 := Nat.mul_le_mul_right _ h
    _ <= m^3*m := Nat.mul_le_mul_left _ hm
    _ = m^4 := (Nat.pow_succ m 3).symm

-- Complementary-index bounds used by Vandermonde, at d=3 and d=5.
theorem vandermonde3 (m s : Nat) (hm : 200 <= m) (hs : 7 <= s)
    (hred : 2*s+1 <= m) :
    4 <= s-1-s/3 ∧ 8 <= m-3-m/3-(s-1-s/3) ∧
    m <= 2*(m-3-m/3-7) := by omega

theorem vandermonde5 (m s : Nat) (hm : 200 <= m) (hs : 7 <= s)
    (hred : 2*s+1 <= m) :
    5 <= s-1-s/5 ∧ 5 <= m-3-m/5-(s-1-s/5) ∧
    m <= 2*(m-3-m/5-4) := by omega

theorem indexHigh (s : Nat) (hs : 10 <= s) : 6 <= s-1-s/3 := by omega

theorem indexVeryHigh (s : Nat) (hs : 13 <= s) : 8 <= s-1-s/3 := by omega

theorem scalarEndpoint (p s : Nat) (hp : 5 <= p) (hs : s <= 9) :
    2*s < p*(p-1) := by
  have h1 : 20 <= p*(p-1) := by
    have h2 : 4 <= p-1 := by omega
    exact Nat.mul_le_mul hp h2
  omega

end SplitPrimeMass23

#print axioms SplitPrimeMass23.phaseSmall
#print axioms SplitPrimeMass23.scalarSmall
#print axioms SplitPrimeMass23.scalarLarge
#print axioms SplitPrimeMass23.cubeToFourth
#print axioms SplitPrimeMass23.vandermonde3
#print axioms SplitPrimeMass23.vandermonde5
#print axioms SplitPrimeMass23.indexHigh
#print axioms SplitPrimeMass23.indexVeryHigh
#print axioms SplitPrimeMass23.scalarEndpoint
