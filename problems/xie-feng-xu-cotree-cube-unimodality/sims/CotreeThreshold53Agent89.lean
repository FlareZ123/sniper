import Std

namespace CotreeThreshold53Agent89

-- Multiplicative binomial recurrence: choose(n,k+1)=choose(n,k)*(n-k)/(k+1).
def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k) / (k+1)

def coeff (k j : Nat) : Nat := choose k j * 2^(k-j)

-- The high core consists of two 19-dimensional subcubes sharing 18 coordinates.
-- Its face polynomial is (1+t)^18(1+2t), and its cube polynomial
-- is 2(x+2)^19-(x+2)^18.
def coreFaces (s : Nat) : Nat := 2*choose 19 s - choose 18 s
def coreCoeff (j : Nat) : Nat := 2*coeff 19 j - coeff 18 j

theorem baseCoeffs : coreCoeff 4 = 203882496 ∧ coreCoeff 5 = 310837248 ∧
    coreCoeff 6 = 368492544 := by decide

theorem pathCounts : choose 50 4 - coreFaces 4 = 225608 ∧
    choose 49 5 - coreFaces 5 = 1892196 ∧
    choose 48 6 - coreFaces 6 = 12235812 := by decide

-- For a new top face of size s, the relevant cube counts are C(s,4), C(s,5), C(s,6).
def gain (s : Nat) : Int := (choose s 4 : Int) - choose s 5
def cost (s : Nat) : Int := (choose s 5 : Int) - choose s 6

theorem faceWeights : gain 4 = 1 ∧ gain 5 = 4 ∧ gain 6 = 9 ∧
    cost 4 = 0 ∧ cost 5 = 1 ∧ cost 6 = 5 := by decide

-- A prefix of the ranks, with all earlier ranks present and a partial last rank.
def Prefix (m4 m5 m6 x4 x5 x6 : Int) : Prop :=
  (0 ≤ x4 ∧ x4 ≤ m4 ∧ x5 = 0 ∧ x6 = 0) ∨
  (x4 = m4 ∧ 0 ≤ x5 ∧ x5 ≤ m5 ∧ x6 = 0) ∨
  (x4 = m4 ∧ x5 = m5 ∧ 0 ≤ x6 ∧ x6 ≤ m6)

-- Exact coefficients at degrees 4,5,6 of the augmented downset.
def a4 (x4 x5 x6 : Int) : Int := 203882496 + x4 + 5*x5 + 15*x6
def a5 (x5 x6 : Int) : Int := 310837248 + x5 + 6*x6
def a6 (x6 : Int) : Int := 368492544 + x6

theorem prefixDip (m4 m5 m6 : Int)
    (h4 : 225608 ≤ m4) (h5 : 1892196 ≤ m5) (h6 : 12235812 ≤ m6) :
    ∃ x4 x5 x6 : Int, Prefix m4 m5 m6 x4 x5 x6 ∧
      a4 x4 x5 x6 > a5 x5 x6 ∧ a6 x6 > a5 x5 x6 := by
  by_cases b4 : m4 > 106954752
  · refine ⟨106954753, 0, 0, Or.inl ⟨by omega, by omega, rfl, rfl⟩, ?_, ?_⟩ <;>
      simp [a4, a5, a6] <;> decide
  by_cases b5 : m4 + 4*m5 > 106954752
  · let x := (106954752-m4)/4+1
    have hx : 0 ≤ x ∧ x ≤ m5 ∧ 106954752 < m4 + 4*x ∧ m4+4*x ≤ 106954756 := by
      dsimp [x]; omega
    refine ⟨m4, x, 0, Or.inr (Or.inl ⟨rfl, hx.1, hx.2.1, rfl⟩), ?_, ?_⟩
    all_goals simp [a4, a5, a6] <;> omega
  · let x := (106954752-m4-4*m5)/9+1
    have hx : 0 ≤ x ∧ x ≤ m6 ∧ 106954752 < m4+4*m5+9*x ∧
        m4+4*m5+9*x ≤ 106954761 := by
      dsimp [x]; omega
    refine ⟨m4, m5, x, Or.inr (Or.inr ⟨rfl, rfl, hx.1, hx.2.1⟩), ?_, ?_⟩
    all_goals simp [a4, a5, a6] <;> omega

-- Concrete path on 53 vertices, with all independent faces of ranks <=5
-- and a selected prefix of 11017818 rank-6 faces outside the high core.
theorem path53Dip :
    a4 225608 1892196 11017818 = 378836354 ∧
    a5 1892196 11017818 = 378836352 ∧
    a6 11017818 = 379510362 ∧
    a4 225608 1892196 11017818 > a5 1892196 11017818 ∧
    a6 11017818 > a5 1892196 11017818 := by decide

#print axioms baseCoeffs
#print axioms pathCounts
#print axioms faceWeights
#print axioms prefixDip
#print axioms path53Dip

end CotreeThreshold53Agent89
