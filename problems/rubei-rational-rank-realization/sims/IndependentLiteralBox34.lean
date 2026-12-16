import PositiveWidthWitness146

namespace PositiveWidthAudit34

open PositiveWidth6

-- Independent row-by-row transcription of the displayed interval matrix.
-- Endpoints are reduced to ordinary rational numbers, without eps or the
-- author's sign/direction functions.
def literalBounds : Array (Array (Rat × Rat)) := #[
  #[(79/100,4/5), (999/1000,1), (1,1001/1000),
    (999/1000,1), (1,1001/1000), (1,1001/1000)],
  #[(1,1001/1000), (999/1000,1), (-1,-999/1000),
    (-100,100), (-100,100), (-100,100)],
  #[(1,1001/1000), (-100,100), (999/1000,1),
    (-1,-999/1000), (-100,100), (-100,100)],
  #[(1,1001/1000), (-100,100), (-100,100),
    (-4001/1000,-4), (3999/1000,4), (-100,100)],
  #[(1,1001/1000), (-100,100), (-100,100),
    (-100,100), (-4001/1000,-4), (3999/1000,4)],
  #[(999/1000,1), (8/7,8007/7000), (-100,100),
    (-100,100), (-100,100), (-8007/7000,-8/7)]
]

def literalBox (i j : Fin 6) : Rat × Rat := (literalBounds[i.val]!)[j.val]!

theorem author_box_matches_literal : ∀ i j : Fin 6,
    box6 i j = literalBox i j := by
  decide +kernel

-- Universal nonexistence applied to the independent literal table, rather
-- than to an unspecified predicate with the same informal name.
theorem no_rational_rank_two_literal (M : Fin 6 → Fin 6 → Rat)
    (hM : ∀ i j, (literalBox i j).1 ≤ M i j ∧ M i j ≤ (literalBox i j).2)
    (hR : ∀ i j k a b c, det3Six M i j k a b c = 0) : False := by
  apply no_rational_rank_two_completion M ?_ hR
  intro i j
  rw [author_box_matches_literal]
  exact hM i j

theorem rational_witness_in_literal : ∀ i j : Fin 6,
    (literalBox i j).1 ≤ rationalWitness i j ∧
      rationalWitness i j ≤ (literalBox i j).2 := by
  intro i j
  rw [← author_box_matches_literal]
  exact rationalWitness_in_box i j

#print axioms author_box_matches_literal
#print axioms no_rational_rank_two_literal
#print axioms rational_witness_in_literal
#check no_rational_rank_two_literal

end PositiveWidthAudit34
