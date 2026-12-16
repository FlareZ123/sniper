import PositiveWidthMatrix146

namespace PositiveWidth6

theorem no_rational_five_eighth (t : Rat) : 8*t*t ≠ 5 := by
  intro h
  have hp : t^2 = (5/8 : Rat) := by grind
  have hn := congrArg Rat.num hp
  have hv : (5/8 : Rat).num = 5 := by decide +kernel
  rw [hv] at hn
  simp at hn
  have hn2 : t.num * t.num = 5 := by simpa [Int.pow_succ] using hn
  have hm := congrArg (fun z : Int => z % 3) hn2
  rw [Int.mul_emod] at hm
  have hc : t.num % 3 = 0 ∨ t.num % 3 = 1 ∨ t.num % 3 = 2 := by omega
  rcases hc with h0 | h1 | h2 <;> simp_all

theorem rational_G_strictly_positive (x : Nat → Rat) (hx : InDomain x) :
    0 < eval x G := by
  have hlow := G_lower x hx
  have ht := hx 20
  simp [limits] at ht
  have htpos : 0 < x 20 := by grind
  have h47 : (0 : Rat) < 4/7 := by decide +kernel
  have hcoeff := Rat.mul_pos h47 htpos
  have hne := no_rational_five_eighth (x 20)
  have hs : 0 < (8*x 20*x 20-5)*(8*x 20*x 20-5) := by
    by_cases h : 0 < 8*x 20*x 20-5
    · exact Rat.mul_pos h h
    · have hneg : 0 < -(8*x 20*x 20-5) := by grind
      have hprod := Rat.mul_pos hneg hneg
      grind
  have hprod := Rat.mul_pos hcoeff hs
  grind

-- End-to-end theorem for all 36 literal closed intervals. No monotonicity,
-- source conclusion, numerical experiment, or matrix-factorization
-- hypothesis is assumed: only interval membership and all 3-minors zero.
theorem no_rational_rank_two_completion (M : Mat6)
    (hM : InBox6 M) (hR : RankLE2Six M) : False := by
  have hp := rational_G_strictly_positive (envOfMatrix M)
    (matrix_environment_in_domain M hM)
  have heq := G_matrix_correspondence M
  have hz := rank_two_cycle_zero M hR
  grind

-- Standard rank semantics in factorization form, with arbitrary rational
-- factors. Rank at most two over a field admits this representation.
theorem factor_two_minors_zero (M : Mat6) (u v s t : Fin 6 → Rat)
    (h : ∀ i j, M i j = u i*s j + v i*t j) : RankLE2Six M := by
  intro i j k a b c
  simp only [det3Six, h]
  grind

theorem no_rational_two_factorization (M : Mat6) (hM : InBox6 M)
    (u v s t : Fin 6 → Rat)
    (h : ∀ i j, M i j = u i*s j + v i*t j) : False :=
  no_rational_rank_two_completion M hM (factor_two_minors_zero M u v s t h)

-- Independent closed proposition as a statement-shape check: actual
-- Rat-valued matrices, all literal entries, and all six minor indices.
example : ∀ M : Fin 6 → Fin 6 → Rat,
    (∀ i j, (box6 i j).1 ≤ M i j ∧ M i j ≤ (box6 i j).2) →
    (∀ i j k a b c, det3Six M i j k a b c = 0) → False :=
  no_rational_rank_two_completion

#print axioms no_rational_five_eighth
#print axioms rational_G_strictly_positive
#print axioms no_rational_rank_two_completion
#print axioms factor_two_minors_zero
#print axioms no_rational_two_factorization
end PositiveWidth6
