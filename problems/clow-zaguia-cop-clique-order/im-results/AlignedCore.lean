import Std
namespace Agent72
variable {I V : Type} [DecidableEq I]
structure Arena (I V : Type) where
  part : V → I
  adj : V → V → Prop
  symm : ∀ x y, adj x y → adj y x
  clique : ∀ x y, part x = part y → x = y ∨ adj x y
  cross : ∀ i j, i ≠ j → ∃ x y, part x = i ∧ part y = j ∧ adj x y
def Move (G : Arena I V) (x y : V) : Prop := x = y ∨ G.adj x y
def Aligned (G : Arena I V) (j : I) (p : I → V) : Prop :=
  ∀ h, h ≠ j → G.part (p h) = h ∧ ∃ x, G.part x = j ∧ G.adj (p h) x
/-- bad is the robber-winning predicate in the distinct-clique subgame.
The fields follow from ordinary game semantics, justified in the manuscript. -/
structure WinningStates (G : Arena I V) where
  bad : I → (I → V) → V → Prop
  initial : ∀ j p, Aligned G j p → ∃ r, bad j p r
  safe : ∀ j p r, bad j p r → G.part r = j ∧ ∀ h, h ≠ j → ¬ G.adj (p h) r
  swap : ∀ j i p q r, bad j p r → i ≠ j →
    G.adj (p i) (q j) →
    (∀ h, h ≠ i → h ≠ j → Move G (p h) (q h)) →
    Aligned G i q → ∃ u, bad i q u ∧ Move G r u
def W {G : Arena I V} (R : WinningStates G) (j : I) (r : V) : Prop :=
  ∃ p, Aligned G j p ∧ R.bad j p r
theorem W_part {G : Arena I V} (R : WinningStates G) {j : I} {r : V}
    (hr : W R j r) : G.part r = j := by
  obtain ⟨p, _, hp⟩ := hr
  exact (R.safe j p r hp).1
theorem W_nonempty {G : Arena I V} (R : WinningStates G) (j : I)
    (v : V) : ∃ r, W R j r := by
  classical
  have each : ∀ h, h ≠ j → ∃ x, G.part x = h ∧ ∃ y, G.part y = j ∧ G.adj x y := by
    intro h hh
    obtain ⟨x, y, hx, hy, he⟩ := G.cross h j hh
    exact ⟨x, hx, y, hy, he⟩
  let p : I → V := fun h => if hh : h ≠ j then Classical.choose (each h hh) else v
  have ha : Aligned G j p := by
    intro h hh
    simpa [p, hh] using Classical.choose_spec (each h hh)
  obtain ⟨r, hr⟩ := R.initial j p ha
  exact ⟨r, p, ha, hr⟩
theorem W_neighbor {G : Arena I V} (R : WinningStates G) {i j : I} {r : V}
    (hr : W R j r) (hij : i ≠ j) : ∃ u, W R i u ∧ G.adj r u := by
  classical
  obtain ⟨p, hp, hb⟩ := hr
  obtain ⟨hpi, w, hwj, hpw⟩ := hp i hij
  have each : ∀ h, h ≠ i → ∃ x, G.part x = h ∧ ∃ y, G.part y = i ∧ G.adj x y := by
    intro h hh
    obtain ⟨x, y, hx, hy, he⟩ := G.cross h i hh
    exact ⟨x, hx, y, hy, he⟩
  let q : I → V := fun h => if h = j then w else if hh : h ≠ i then Classical.choose (each h hh) else r
  have hqj : q j = w := by simp [q]
  have hq : Aligned G i q := by
    intro h hh
    by_cases hj : h = j
    · subst h
      rw [hqj]
      exact ⟨hwj, p i, hpi, G.symm _ _ hpw⟩
    · simpa [q, hj, hh] using Classical.choose_spec (each h hh)
  have hmove : ∀ h, h ≠ i → h ≠ j → Move G (p h) (q h) := by
    intro h hi hj
    exact G.clique _ _ ((hp h hj).1.trans (hq h hi).1.symm)
  obtain ⟨u, hu, hru⟩ := R.swap j i p q r hb hij (by rwa [hqj]) hmove hq
  refine ⟨u, ⟨q, hq, hu⟩, ?_⟩
  rcases hru with he | he
  · have hj : G.part r = j := (R.safe _ _ _ hb).1
    have hi : G.part u = i := (R.safe _ _ _ hu).1
    exact False.elim (hij (hi.symm.trans ((congrArg G.part he).symm.trans hj)))
  · exact he
theorem W_uncovered {G : Arena I V} (R : WinningStates G) {i j : I} {r : V}
    (hr : W R j r) (hij : i ≠ j) (g : I → V)
    (hg : ∀ h, h ≠ i → h ≠ j → W R h (g h)) :
    ∃ u, W R i u ∧ G.adj r u ∧ ∀ h, h ≠ i → h ≠ j → ¬ G.adj (g h) u := by
  classical
  obtain ⟨p, hp, hb⟩ := hr
  obtain ⟨hpi, w, hwj, hpw⟩ := hp i hij
  let q : I → V := fun h => if h = j then w else g h
  have hqj : q j = w := by simp [q]
  have hqg : ∀ h, h ≠ j → q h = g h := by intro h hh; simp [q, hh]
  have hq : Aligned G i q := by
    intro h hi
    by_cases hj : h = j
    · subst h
      rw [hqj]
      exact ⟨hwj, p i, hpi, G.symm _ _ hpw⟩
    · rw [hqg h hj]
      obtain ⟨u, hu, he⟩ := W_neighbor R (hg h hi hj) (Ne.symm hi)
      exact ⟨W_part R (hg h hi hj), u, W_part R hu, he⟩
  have hmove : ∀ h, h ≠ i → h ≠ j → Move G (p h) (q h) := by
    intro h hi hj
    exact G.clique _ _ ((hp h hj).1.trans (hq h hi).1.symm)
  obtain ⟨u, hu, hru⟩ := R.swap j i p q r hb hij (by rwa [hqj]) hmove hq
  refine ⟨u, ⟨q, hq, hu⟩, ?_, ?_⟩
  · rcases hru with he | he
    · have hj : G.part r = j := (R.safe _ _ _ hb).1
      have hi : G.part u = i := (R.safe _ _ _ hu).1
      exact False.elim (hij (hi.symm.trans ((congrArg G.part he).symm.trans hj)))
    · exact he
  · intro h hi hj
    have hn := (R.safe _ _ _ hu).2 h hi
    simpa only [hqg h hj] using hn
#print axioms W_part
#print axioms W_nonempty
#print axioms W_neighbor
#print axioms W_uncovered
end Agent72
