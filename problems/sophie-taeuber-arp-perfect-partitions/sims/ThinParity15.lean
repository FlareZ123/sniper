import Std

namespace ThinParity15

-- All quantities are integer tile/segment counts; these declarations certify
-- the arithmetic consequences, not the geometric lifting lemma.
theorem triangle_count (F T0 T1 B T M : Nat)
    (h : T0 + 2*M = T1+B+T+2*F)
    (hB : B ≤ M+1) (hT : T ≤ M+1) (hFT : F+T1 ≤ 3) :
    T0+T1 ≤ 8 := by omega

theorem population_count (r F T0 T1 B T M g : Nat)
    (h : T0 + 2*M = T1+B+T+2*F)
    (hr : r+F = 2*M+T0)
    (hB : B ≤ M+1) (hT : T ≤ M+1) (hFT : F+T1 ≤ 3)
    (hM : M ≤ 3+2*g) : r ≤ 11+4*g := by omega

theorem finite_run_parameter (r g R : Nat)
    (hr : r ≤ 11+4*g) (hg : g ≤ R+2) : r ≤ 19+4*R := by omega

-- r ≤ 19 + 4R, and a complete run with R+1 cuts gives
-- 3R(R+1) ≤ 8r whenever every tile mass lies in [A,2A].
theorem comparable_bound (r R : Nat)
    (hr : r ≤ 19+4*R) (h : 3*R*(R+1) ≤ 8*r) : r ≤ 71 := by
  have hR : R ≤ 13 := by
    by_cases hn : R ≤ 13
    · exact hn
    · have hl : 14 ≤ R := by omega
      obtain ⟨s, hs⟩ := Nat.exists_eq_add_of_le hl
      subst R
      simp only [Nat.add_mul, Nat.mul_add] at h
      omega
  omega

-- The tighter comparison B ≤ 21 A / 20 gives
-- 15R(R+1) ≤ 21r, and hence at most 47 tiles.
theorem near_equal_bound (r R : Nat)
    (hr : r ≤ 19+4*R) (h : 15*R*(R+1) ≤ 21*r) : r ≤ 47 := by
  have hR : R ≤ 7 := by
    by_cases hn : R ≤ 7
    · exact hn
    · have hl : 8 ≤ R := by omega
      obtain ⟨s, hs⟩ := Nat.exists_eq_add_of_le hl
      subst R
      simp only [Nat.add_mul, Nat.mul_add] at h
      omega
  omega

-- Explicit origin test: the x and x+y support intervals of a convex
-- triangular-direction tile that contains points on the two opposite
-- parent sides must straddle zero. Positive-length contacts make both
-- intervals strictly straddle zero; its y-interval already does.
theorem centre_intervals (n xb xt l u a b : Int)
    (_hn : 0 < n) (hb : 0 < xb ∧ xb < n) (ht : -n < xt ∧ xt < 0)
    (hl : l ≤ xt) (hu : xb ≤ u) (ha : a ≤ xb-n) (hb' : xt+n ≤ b) :
    l < 0 ∧ 0 < u ∧ a < 0 ∧ 0 < b := by omega

-- A spanner at a non-end unit interval [k-1,k] has both extremal
-- vertices in the relative interiors of the two opposite outer sides.
theorem interior_spanner (X p c k : Int)
    (h0 : max 0 (p-1) < k-1) (h1 : k < min X (X+1-c)) :
    p < k ∧ k < X ∧ 0 < k-1 ∧ k-1 < X-c := by omega

theorem core_empty_exception (X Y p q : Int)
    (hX : 3 ≤ X) (hY : 3 ≤ Y) (hp : 0 ≤ p ∧ p ≤ min X Y)
    (hq : max X Y ≤ q ∧ q ≤ X+Y) (hw : p+3 ≤ q)
    (hempty : min (X+Y-2) (q-1) ≤ max 2 (p+1)) :
    X=3 ∧ Y=3 ∧ ((p=0 ∧ q=3) ∨ (p=3 ∧ q=6)) := by omega

#print axioms triangle_count
#print axioms population_count
#print axioms finite_run_parameter
#print axioms comparable_bound
#print axioms near_equal_bound
#print axioms centre_intervals
#print axioms interior_spanner
#print axioms core_empty_exception
end ThinParity15
