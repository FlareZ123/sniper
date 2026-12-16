import Std

/-! Core overlap rigidity for identification-minor reconstruction.
    A mark on each unordered pair indicates the doubled variable in its
    canonical minor. Coherent overlaps with matching multiplicity type
    force every mark to be in its pair. No cardinality bound beyond four. -/
namespace MarkCoherence45

def Pair {V : Type} (x a b : V) : Prop := x = a ∨ x = b

def Triple {V : Type} (x a b c : V) : Prop := x = a ∨ x = b ∨ x = c

theorem coherent_marks_good {V : Type} (q : V → V → V)
    (sym : ∀ a b, q a b = q b a)
    (spare : ∀ a b c : V, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c)
    (disjoint : ∀ a b c d : V, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      (Pair (q a b) c d ↔ Pair (q c d) a b))
    (overlap : ∀ a b c : V, a ≠ b → a ≠ c → b ≠ c →
      (Triple (q a b) a b c ↔ Triple (q a c) a b c)) :
    ∀ a b, a ≠ b → Pair (q a b) a b := by
  intro a b hab
  apply Classical.byContradiction
  intro hbad
  let c := q a b
  have hca : c ≠ a := by intro h; exact hbad (Or.inl h)
  have hcb : c ≠ b := by intro h; exact hbad (Or.inr h)
  obtain ⟨d,hda,hdb,hdc⟩ := spare a b c
  have habcd := (disjoint a b c d hab (Ne.symm hca) (Ne.symm hda) (Ne.symm hcb) (Ne.symm hdb) (Ne.symm hdc)).mp (Or.inl rfl)
  -- General reduction: if ab points to c and cd points to a, contradict coherence.
  have impossible : ∀ (a b c d : V), a ≠ b → c ≠ a → c ≠ b → d ≠ a → d ≠ b → d ≠ c →
      q a b = c → q c d = a → False := by
    intro a b c d hab hca hcb hda hdb hdc hq hqd
    have hac1 := (overlap a b c hab (Ne.symm hca) (Ne.symm hcb)).mp
      (show Triple (q a b) a b c from Or.inr (Or.inr hq))
    have hac2 := (overlap c d a (Ne.symm hdc) hca hda).mp
      (show Triple (q c d) c d a from Or.inr (Or.inr hqd))
    rw [sym c a] at hac2
    have hac : Pair (q a c) a c := by
      unfold Triple at hac1 hac2
      unfold Pair
      grind
    have hax : ∀ x : V, x ≠ a → x ≠ c → q a x = c := by
      intro x hxa hxc
      by_cases hxb : x = b
      · subst x; exact hq
      · have ht := (overlap a c x (Ne.symm hca) (Ne.symm hxa) (Ne.symm hxc)).mp
          (show Triple (q a c) a c x from by unfold Triple Pair at *; grind)
        have hf : ¬ Triple (q a x) a b x := by
          intro hx
          have hp := (overlap a b x hab (Ne.symm hxa) (Ne.symm hxb)).mpr hx
          unfold Triple at hp
          grind
        unfold Triple at ht hf
        grind
    have had := hax d hda hdc
    have hbc1 := (disjoint a d b c (Ne.symm hda) hab (Ne.symm hca) hdb hdc (Ne.symm hcb)).mp
      (show Pair (q a d) b c from Or.inr had)
    have hbc2 := (overlap b a c (Ne.symm hab) (Ne.symm hcb) (Ne.symm hca)).mp
      (show Triple (q b a) b a c from by rw [sym b a]; exact Or.inr (Or.inr hq))
    have hbc : q b c = a := by unfold Pair at hbc1; unfold Triple at hbc2; grind
    have hcx : ∀ x : V, x ≠ a → x ≠ c → q c x = a := by
      intro x hxa hxc
      by_cases hxb : x = b
      · subst x; rw [sym c b]; exact hbc
      · have ht := (overlap c a x hca (Ne.symm hxc) (Ne.symm hxa)).mp
          (show Triple (q c a) c a x from by rw [sym c a]; unfold Triple Pair at *; grind)
        have hf : ¬ Triple (q c x) c b x := by
          intro hx
          have hp := (overlap c b x hcb (Ne.symm hxc) (Ne.symm hxb)).mpr hx
          rw [sym c b] at hp
          unfold Triple at hp
          grind
        unfold Triple at ht hf
        grind
    let y := q b d
    have hnot1 : ¬ Triple y b a d := by
      intro hy
      have hp := (overlap b a d (Ne.symm hab) (Ne.symm hdb) (Ne.symm hda)).mpr hy
      rw [sym b a] at hp
      unfold Triple at hp
      grind
    have hnot2 : ¬ Triple y b c d := by
      intro hy
      have hp := (overlap b c d (Ne.symm hcb) (Ne.symm hdb) (Ne.symm hdc)).mpr hy
      unfold Triple at hp
      grind
    have hya : y ≠ a := by intro he; exact hnot1 (Or.inr (Or.inl he))
    have hyb : y ≠ b := by intro he; exact hnot1 (Or.inl he)
    have hyd : y ≠ d := by intro he; exact hnot1 (Or.inr (Or.inr he))
    have hyc : y ≠ c := by intro he; exact hnot2 (Or.inr (Or.inl he))
    have hh := (disjoint b d a y (Ne.symm hdb) (Ne.symm hab) (Ne.symm hyb) hda (Ne.symm hyd) (Ne.symm hya)).mp
      (show Pair (q b d) a y from Or.inr rfl)
    rw [hax y hya hyc] at hh
    unfold Pair at hh
    grind
  rcases habcd with ha | hb
  · exact impossible a b c d hab hca hcb hda hdb hdc rfl ha
  · exact impossible b a c d (Ne.symm hab) hcb hca hdb hda hdc (sym b a) hb

-- The actual finite position set [n] has a fourth point when n>=4.
theorem fin_spare (n : Nat) (hn : 4 ≤ n) :
    ∀ a b c : Fin n, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c := by
  intro a b c
  let d0 : Fin n := ⟨0, by omega⟩
  let d1 : Fin n := ⟨1, by omega⟩
  let d2 : Fin n := ⟨2, by omega⟩
  let d3 : Fin n := ⟨3, by omega⟩
  by_cases h0 : d0 ≠ a ∧ d0 ≠ b ∧ d0 ≠ c
  · exact ⟨d0,h0⟩
  by_cases h1 : d1 ≠ a ∧ d1 ≠ b ∧ d1 ≠ c
  · exact ⟨d1,h1⟩
  by_cases h2 : d2 ≠ a ∧ d2 ≠ b ∧ d2 ≠ c
  · exact ⟨d2,h2⟩
  refine ⟨d3, ?_⟩
  have h01 : d0 ≠ d1 := by intro h; have := congrArg Fin.val h; simp [d0,d1] at this
  have h02 : d0 ≠ d2 := by intro h; have := congrArg Fin.val h; simp [d0,d2] at this
  have h03 : d0 ≠ d3 := by intro h; have := congrArg Fin.val h; simp [d0,d3] at this
  have h12 : d1 ≠ d2 := by intro h; have := congrArg Fin.val h; simp [d1,d2] at this
  have h13 : d1 ≠ d3 := by intro h; have := congrArg Fin.val h; simp [d1,d3] at this
  have h23 : d2 ≠ d3 := by intro h; have := congrArg Fin.val h; simp [d2,d3] at this
  grind

theorem fin_coherent_marks_good (n : Nat) (hn : 4 ≤ n) (q : Fin n → Fin n → Fin n)
    (sym : ∀ a b, q a b = q b a)
    (disjoint : ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      (Pair (q a b) c d ↔ Pair (q c d) a b))
    (overlap : ∀ a b c, a ≠ b → a ≠ c → b ≠ c →
      (Triple (q a b) a b c ↔ Triple (q a c) a b c)) :
    ∀ a b, a ≠ b → Pair (q a b) a b :=
  coherent_marks_good q sym (fin_spare n hn) disjoint overlap

#print axioms coherent_marks_good
#print axioms fin_spare
#print axioms fin_coherent_marks_good
end MarkCoherence45
