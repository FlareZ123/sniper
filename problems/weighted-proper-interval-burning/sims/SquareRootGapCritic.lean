import Lean

namespace SquareRootGapCritic

-- The three numeric implications used in the gap reduction are universal,
-- not exhaustive checks of a finite range of graph instances.
theorem defect_budget (P A T V Q Z C : Nat)
    (hp : P <= V + C) (ha : A <= T + C)
    (balance : P + 2*A = 2*T + V + Q + Z) : Q+Z <= 3*C := by omega

theorem bad_clause_bound (badVars badClauses d Q Z C : Nat)
    (hv : badVars <= Q+Z) (hc : badClauses <= d*badVars)
    (h : Q+Z <= 3*C) : badClauses <= d*(3*C) := by
  exact Nat.le_trans hc (Nat.mul_le_mul_left d (Nat.le_trans hv h))

-- Pad to a multiple of the fixed D = 3*d*q+1, where 1/q is a
-- valid gap for the bounded-occurrence SAT promise problem.
theorem clean_unsat_clause (d q C m badClauses falseClauses : Nat)
    (hC : 0 < C) (hm : m = (3*d*q+1)*C)
    (hb : badClauses <= d*(3*C)) (hf : m <= q*falseClauses) :
    badClauses < falseClauses := by
  by_cases h : falseClauses <= badClauses
  · have h1 := Nat.mul_le_mul_left q h
    have h2 := Nat.mul_le_mul_left q hb
    have h3 : q*(d*(3*C)) + C = m := by
      rw [hm, Nat.add_mul, Nat.one_mul]
      ac_rfl
    omega
  · omega

theorem band_contradiction (S D C R demand slots : Nat)
    (hD : D <= 3*C) (hR : R = 4*C+1)
    (hd : S <= demand+D) (hs : slots+R = S+C)
    (cover : demand <= slots) : False := by omega

theorem square_root_size (D C m R N : Nat)
    (hC : 1 <= C) (hm : m = D*C) (hr : R = 4*C+1)
    (hn : N = 18*m*R) : N <= 90*D*C*C := by
  have hR : R <= 5*C := by omega
  calc
    N = 18*m*R := hn
    _ <= 18*m*(5*C) := Nat.mul_le_mul_left _ hR
    _ = 90*D*C*C := by rw [hm]; ac_rfl

-- Extra mandatory heavy vertices and a common shift of every delay.
-- This preserves the two budget bounds for the original gadgets.
theorem shifted_budget (P A T V Q Z C S : Nat)
    (hp : 2*T+P+S <= 2*T+V+S+C)
    (ha : A <= T+C) (balance : P+2*A = 2*T+V+Q+Z) : Q+Z <= 3*C := by omega

-- For integer J>=1, add S=J*N mandatory vertices, shifting all delays
-- by S. From old maximum W<=N, the new ratio is at most 1+1/J.
theorem near_uniform (J N S K W : Nat) (hs : S = J*N) (hw : W <= N) :
    J*(W+S) <= (J+1)*(K+S) := by
  have h1 : J*W <= S := by rw [hs]; exact Nat.mul_le_mul_left _ hw
  rw [Nat.mul_add, Nat.add_mul, Nat.mul_add, Nat.one_mul]
  omega

theorem shifted_size (J D C N : Nat) (h : N <= 90*D*C*C) :
    (J+1)*N <= (J+1)*90*D*C*C := by
  calc
    (J+1)*N <= (J+1)*(90*D*C*C) := Nat.mul_le_mul_left _ h
    _ = (J+1)*90*D*C*C := by ac_rfl

-- Singleton-marker version for the independently arrived A23 path theorem.
theorem shifted_path_defects (P A T V Q Z C S : Nat)
    (hp : 2*T+P+S <= 2*T+V+S+C)
    (ha : A <= T+C) (balance : P+2*A = 2*T+V+Z)
    (hq : Q <= P) : Q+Z <= V+4*C := by omega

theorem path_band_contradiction (S D P V C R demand slots : Nat)
    (hD : D <= P) (hP : P <= V+C) (hR : R = V+2*C+1)
    (hd : S <= demand+D) (hs : slots+R = S+C)
    (cover : demand <= slots) : False := by omega

end SquareRootGapCritic

#print axioms SquareRootGapCritic.defect_budget
#print axioms SquareRootGapCritic.bad_clause_bound
#print axioms SquareRootGapCritic.clean_unsat_clause
#print axioms SquareRootGapCritic.band_contradiction
#print axioms SquareRootGapCritic.square_root_size
#print axioms SquareRootGapCritic.shifted_budget
#print axioms SquareRootGapCritic.near_uniform
#print axioms SquareRootGapCritic.shifted_size
#print axioms SquareRootGapCritic.shifted_path_defects
#print axioms SquareRootGapCritic.path_band_contradiction
