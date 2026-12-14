import PositiveWidthFiveMatrix146

namespace PositiveWidth5

theorem no_rational_square_two (t : Rat) : t*t ≠ 2 := by
  intro h
  have hp : t^2 = (2 : Rat) := by grind
  have hn := congrArg Rat.num hp
  have hv : (2 : Rat).num = 2 := by decide +kernel
  rw [hv] at hn
  simp at hn
  have hn2 : t.num * t.num = 2 := by simpa [Int.pow_succ] using hn
  have hm := congrArg (fun z : Int => z % 3) hn2
  rw [Int.mul_emod] at hm
  have hc : t.num % 3 = 0 ∨ t.num % 3 = 1 ∨ t.num % 3 = 2 := by omega
  rcases hc with h0 | h1 | h2 <;> simp_all

theorem no_rational_rank_two_completion (M : Mat5)
    (hM : InBox5 M) (hR : RankLE2Five M) : False := by
  have hdom := matrix_environment_in_domain M hM
  have htheta := rank_two_theta_zero M hR
  have hcorr := H_matrix_correspondence M
  have hH : eval (envOfMatrix M) H = 0 := by grind
  have hz := zero_H_forces_base (envOfMatrix M) hdom hH
  have hp := rank_two_pair_cycle_zero M hR
  have he := endpoint_pair_cycle M hz
  have ht := hM 0 0
  simp [box5] at ht
  have hn := no_rational_square_two (M 0 0)
  grind

theorem factor_two_minors_zero (M : Mat5) (u v s t : Fin 5 → Rat)
    (h : ∀ i j, M i j = u i*s j + v i*t j) : RankLE2Five M := by
  intro i j k a b c
  simp only [det3Five, h]
  grind

theorem no_rational_two_factorization (M : Mat5) (hM : InBox5 M)
    (u v s t : Fin 5 → Rat)
    (h : ∀ i j, M i j = u i*s j + v i*t j) : False :=
  no_rational_rank_two_completion M hM (factor_two_minors_zero M u v s t h)

example : ∀ M : Fin 5 → Fin 5 → Rat,
    (∀ i j, (box5 i j).1 ≤ M i j ∧ M i j ≤ (box5 i j).2) →
    (∀ i j k a b c, det3Five M i j k a b c = 0) → False :=
  no_rational_rank_two_completion

#print axioms no_rational_square_two
#print axioms no_rational_rank_two_completion
#print axioms factor_two_minors_zero
#print axioms no_rational_two_factorization
end PositiveWidth5
