import Lean
open Lean.Grind

/-! Arbitrary-field scalar cores for one-double rank-three rigidity.
The tensor-geometric steps are proved analytically in the companion note. -/
namespace OneDoubleRankThree78

-- The rank-two other row has differences proportional to opposite centers.
theorem plane_difference_zero {K : Type} [Field K]
    (t s q0 q1 : K) (ht : t*q1 = 0) (hs : s*q0 = 0)
    (hpair : q1 - s*s*q0 = 1) : t = 0 := by
  grind

-- The full-rank other row gives both mixed-pair differences.
theorem opposite_annihilation {K : Type} [Field K]
    (x y : K) (h2 : (2 : K) ≠ 0)
    (hp : x+y = 0) (hm : x-y = 0) : x = 0 ∧ y = 0 := by
  constructor <;> grind

-- F ≠ 0 branch: b1,c1 lie in the A-plane. Their kernel and cross
-- constraints, together with the two G4 difference equations, force
-- R,S,D,E all to vanish. The two cross values are written literally.
theorem nonzero_F_core {K : Type} [Field K]
    (R S D E r P Q p q k l : K)
    (hb : p ≠ 0 ∨ q ≠ 0) (hc : k ≠ 0 ∨ l ≠ 0)
    (hd : D = R + r*(P-1)) (he : E = S + r*(1-Q))
    (hrp : R*p = 0) (hsq : S*q = 0)
    (hdk : D*k = 0) (hel : E*l = 0)
    (hsl : S*l = 0) (heq : E*q = 0)
    (hg1 : R*k*k + S*l*l = R)
    (hg2 : D*p*p + E*q*q = D)
    (hcross0 : P*p*k + p*l + q*k + q*l = 1)
    (hcross1 : p*k + p*l + q*k + Q*q*l = 0) :
    R = 0 ∧ S = 0 ∧ D = 0 ∧ E = 0 := by
  have hR : R = 0 := by
    by_cases hz : R = 0
    · exact hz
    · have hn := hz
      exfalso
      have hp : p = 0 := by grind
      have hq : q ≠ 0 := by grind
      have hS : S = 0 := by grind
      have hE : E = 0 := by grind
      have hk : k ≠ 0 := by grind
      have hD : D = 0 := by grind
      have hr : r ≠ 0 := by grind
      have hQ : Q = 1 := by grind
      grind
  have hD : D = 0 := by
    by_cases hz : D = 0
    · exact hz
    · have hn := hz
      exfalso
      have hk : k = 0 := by grind
      have hl : l ≠ 0 := by grind
      have hS : S = 0 := by grind
      have hE : E = 0 := by grind
      have hp : p ≠ 0 := by grind
      have hr : r ≠ 0 := by grind
      have hQ : Q = 1 := by grind
      grind
  have hS : S = 0 := by
    by_cases hz : S = 0
    · exact hz
    · have hn := hz
      exfalso
      have hq : q = 0 := by grind
      have hl : l = 0 := by grind
      have hp : p ≠ 0 := by grind
      have hk : k ≠ 0 := by grind
      grind
  have hE : E = 0 := by
    by_cases hz : E = 0
    · exact hz
    · have hn := hz
      exfalso
      have hq : q = 0 := by grind
      have hl : l = 0 := by grind
      have hp : p ≠ 0 := by grind
      have hk : k ≠ 0 := by grind
      grind
  exact ⟨hR,hS,hD,hE⟩

-- F=0, common nonzero diagonal index. The displayed relation forces
-- the corresponding A-contraction's 2x2 block to be all ones.
theorem same_type_zero {K : Type} [Field K]
    (r S E Q : K) (hr : r ≠ 0) (hs : S = 0) (he : E = 0)
    (h : E = S + r*(1-Q)) : Q = 1 := by
  grind

theorem same_type_one {K : Type} [Field K]
    (r R D P : K) (hr : r ≠ 0) (hR : R = 0) (hD : D = 0)
    (h : D = R + r*(P-1)) : P = 1 := by
  grind

-- In the nonzero F split, the unequal-pair product has zero unary
-- contribution after averaging the G4 difference identities.
theorem unary_pair_cancel {K : Type} [Field K]
    (F x z : K) (hF : F ≠ 0) (h : F*x*x - z*z*F = 0) : x*x = z*z := by
  grind

-- The mixed rank-one case makes both contractions vanish on one center;
-- their difference must therefore vanish as well, contradicting I/J.
theorem mixed_type_contradiction {K : Type} [Field K]
    (r x y : K) (h : y-x = r*((1:K)-0))
    (hx : x = 0) (hy : y = 0) (hr : r ≠ 0) : False := by
  grind

#print axioms plane_difference_zero
#print axioms opposite_annihilation
#print axioms nonzero_F_core
#print axioms same_type_zero
#print axioms same_type_one
#print axioms unary_pair_cancel
#print axioms mixed_type_contradiction

end OneDoubleRankThree78
