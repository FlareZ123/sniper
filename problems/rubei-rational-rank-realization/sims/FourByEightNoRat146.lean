import FourByEightGeometry146
import RankTwoRational88Kernel53
import FourByEightWitness146

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

/-!
Universal nonexistence for the literal integer-endpoint unit-width 4-by-8 box.
Reuses only the exact Rat scalar obstruction from
RankTwoRational88Kernel53.lean, blob a217c1fe83fdcc1a643716ba7a55f93876c330d2.
All geometric and endpoint hypotheses are derived in the companion module.
-/

namespace FourByEight146

theorem no_rational_rank_two_literal (M : Mat) (hM : InBox M)
    (hR : RankLE2 M) : False := by
  obtain ⟨h00,h02,h06,h10,h12,h14,h22,h24,h26,h30,h34,h36⟩ :=
    rank_two_forces_cube_entries M hM hR
  have h1 := hR 0 1 2 0 2 4
  have h2 := hR 0 1 2 0 2 6
  have h3 := hR 0 1 3 0 2 4
  have h4 := hR 0 1 3 0 2 6
  clear hM hR
  simp only [det3,h00,h02,h06,h10,h12,h14,h22,h24,h26,h30,h34,h36]
    at h1 h2 h3 h4
  apply RankTwoRational88.four_star_scalar_obstruction
    (M 2 0*(1/1000)) (M 3 2*(1/1000))
    (M 0 4*(1/1000)) (M 1 6*(1/1000)) <;> grind

/-- Every rational matrix in all 32 displayed integer unit intervals has
an explicitly quantified nonzero 3-by-3 minor. -/
theorem literal_box_has_nonzero_three_minor (M : Mat) (hM : InBox M) :
    ∃ (i j k : Fin 4) (a b c : Fin 8), det3 M i j k a b c ≠ 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  have hR : RankLE2 M := by
    intro i j k a b c
    apply Classical.byContradiction
    intro hz
    exact hn ⟨i,j,k,a,b,c,hz⟩
  exact no_rational_rank_two_literal M hM hR

theorem factor_two_minors_zero (M : Mat)
    (u v : Fin 4 → Rat) (s t : Fin 8 → Rat)
    (h : ∀ i j, M i j=u i*s j+v i*t j) : RankLE2 M := by
  intro i j k a b c
  simp only [det3,h]
  grind

theorem no_rational_two_factorization (M : Mat) (hM : InBox M)
    (u v : Fin 4 → Rat) (s t : Fin 8 → Rat)
    (h : ∀ i j, M i j=u i*s j+v i*t j) : False :=
  no_rational_rank_two_literal M hM (factor_two_minors_zero M u v s t h)

theorem literal_witness_tables_agree : ∀ (i : Fin 4) (j : Fin 8),
    lower i j = Agent146FourByEightWitness.lower i j := by
  decide +kernel

theorem literal_rank_three_witness_exists :
    ∃ M : Mat, InBox M ∧
      ∃ (L : Fin 4 → Fin 3 → Rat) (R : Fin 3 → Fin 8 → Rat),
        ∀ i j, M i j=L i 0*R 0 j+L i 1*R 1 j+L i 2*R 2 j := by
  refine ⟨Agent146FourByEightWitness.witness,?_,
    Agent146FourByEightWitness.leftThree,
    Agent146FourByEightWitness.rightThree,
    Agent146FourByEightWitness.factorization_three⟩
  intro i j
  rw [literal_witness_tables_agree]
  exact Agent146FourByEightWitness.witness_mem i j

/-- Full literal rational minimum-three endpoint: every matrix in the box
has a nonzero 3-minor, and a matrix in the same box has a three-term
factorization. Neither clause uses an assumed geometric bridge. -/
theorem literal_rational_minimum_three :
    (∀ M : Mat, InBox M →
      ∃ (i j k : Fin 4) (a b c : Fin 8), det3 M i j k a b c ≠ 0) ∧
    (∃ M : Mat, InBox M ∧
      ∃ (L : Fin 4 → Fin 3 → Rat) (R : Fin 3 → Fin 8 → Rat),
        ∀ i j, M i j=L i 0*R 0 j+L i 1*R 1 j+L i 2*R 2 j) :=
  ⟨literal_box_has_nonzero_three_minor,literal_rank_three_witness_exists⟩

#print axioms no_rational_rank_two_literal
#print axioms literal_box_has_nonzero_three_minor
#print axioms factor_two_minors_zero
#print axioms no_rational_two_factorization
#print axioms literal_witness_tables_agree
#print axioms literal_rank_three_witness_exists
#print axioms literal_rational_minimum_three
#check literal_box_has_nonzero_three_minor

end FourByEight146
