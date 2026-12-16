import Std

namespace ThetaFiller19

/-- A common admissible pair relation with a nonmarker perfect matching
    can fill four further paths without changing either terminal profile. -/
theorem four_pairs {α β : Type} [DecidableEq α] [DecidableEq β]
    (ok : α → β → Prop) (a b : α) (x y : β)
    (ab : a ≠ b) (xy : x ≠ y) (ax : ok a x) (byy : ok b y) :
    ∃ L : List (α × β), L.length = 4 ∧
      (∀ p ∈ L, ok p.1 p.2) ∧
      (L.map Prod.fst).count a = 2 ∧
      (L.map Prod.fst).count b = 2 ∧
      (L.map Prod.snd).count x = 2 ∧
      (L.map Prod.snd).count y = 2 := by
  refine ⟨[(a,x),(a,x),(b,y),(b,y)], rfl, ?_, ?_, ?_, ?_, ?_⟩
  · intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with h|h|h|h <;> subst p <;> assumption
  · simp [Ne.symm ab]
  · simp [ab]
  · simp [Ne.symm xy]
  · simp [xy]

/-- The selected four-pair filler also uses no marker at either end. -/
theorem no_marker {α β : Type} [DecidableEq α] [DecidableEq β]
    (a b m : α) (x y n : β)
    (am : a ≠ m) (bm : b ≠ m) (xn : x ≠ n) (yn : y ≠ n) :
    ([(a,x),(a,x),(b,y),(b,y)].map Prod.fst).count m = 0 ∧
    ([(a,x),(a,x),(b,y),(b,y)].map Prod.snd).count n = 0 := by
  simp [am, bm, xn, yn]

/-- For any number of filler blocks, the marker, signed imbalance,
    parity, and degree residue remain invariant. -/
theorem unchanged_profile (a b c k : Int) :
    (b+2*k)-(c+2*k) = b-c ∧
    (b+2*k)%2 = b%2 ∧
    (a+(b+2*k)+(c+2*k))%4 = (a+b+c)%4 := by
  omega

/-- Every path count at least four has a representative in [4,7]
    with the same residue and nonnegative number of four-path fillers. -/
theorem residue_base (n : Nat) (h : 4 ≤ n) :
    ∃ b k : Nat, 4 ≤ b ∧ b ≤ 7 ∧ n = b+4*k := by
  refine ⟨4+(n-4)%4, (n-4)/4, ?_, ?_, ?_⟩ <;> omega

end ThetaFiller19
#print axioms ThetaFiller19.four_pairs
#print axioms ThetaFiller19.no_marker
#print axioms ThetaFiller19.unchanged_profile
#print axioms ThetaFiller19.residue_base
