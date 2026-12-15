import Strong120
namespace Defense120
set_option linter.unusedSimpArgs false

-- A winning strategy in the weak game, where the opponent only blocks.
def WeakWin : Nat → Bool → Board → Prop
  | 0, _, s => Wins s
  | n+1, m, s => Wins s ∨ if m then ∃ p, Free s p ∧ WeakWin n false (maker s p)
    else (∃ p, Free s p) ∧ ∀ p, Free s p → WeakWin n true (breaker s p)

theorem weak_now (n : Nat) (m : Bool) (s : Board) (h : Wins s) : WeakWin n m s := by
  cases n
  · exact h
  · exact Or.inl h

theorem strong_implies_weak (n : Nat) (m : Bool) (s : Board) (h : StrongWin n m s) : WeakWin n m s := by
  induction n generalizing m s with
  | zero => exact h.2
  | succ n ih =>
    rcases h.2 with hw | hm
    · exact Or.inl hw
    · apply Or.inr
      cases m
      · change (∃ p, Free s p) ∧ ∀ p, Free s p → StrongWin n true (breaker s p) at hm
        exact ⟨hm.1,fun p hp => ih true _ (hm.2 p hp)⟩
      · change ∃ p, Free s p ∧ StrongWin n false (maker s p) at hm
        obtain ⟨p,hp,hn⟩ := hm
        exact ⟨p,hp,ih false _ hn⟩

theorem defense_not_weak (n : Nat) (m : Bool) (s : Board) (hd : Defense n m s) : ¬ WeakWin n m s := by
  intro hw
  induction n generalizing m s with
  | zero => exact (safe_not_wins _).mp hd hw
  | succ n ih =>
    rcases hw with hwin | hmove
    · exact (safe_not_wins _).mp hd.1 hwin
    cases m
    · change (∃ p, Free s p) ∧ ∀ p, Free s p → WeakWin n true (breaker s p) at hmove
      have hdef := hd.2
      change Full s ∨ ∃ p, Free s p ∧ Defense n true (breaker s p) at hdef
      rcases hdef with hfull | ⟨p,hp,hn⟩
      · obtain ⟨p,hp⟩ := hmove.1
        exact hfull p hp
      · exact ih true _ hn (hmove.2 p hp)
    · change ∃ p, Free s p ∧ WeakWin n false (maker s p) at hmove
      obtain ⟨p,hp,hnext⟩ := hmove
      exact ih false _ (hd.2 p hp) hnext

theorem weak_potential (n : Nat) (m : Bool) (s : Board) (hd : Disjoint s)
    (h : WeakWin n m s) : ∃ f, Flat f ∧ ∀ p ∈ f, s.b p = false := by
  induction n generalizing m s with
  | zero => exact win_unblocked hd h
  | succ n ih =>
    rcases h with hw | he
    · exact win_unblocked hd hw
    · cases m
      · change (∃ p, Free s p) ∧ ∀ p, Free s p → WeakWin n true (breaker s p) at he
        obtain ⟨p,hp⟩ := he.1
        obtain ⟨f,hf,hb⟩ := ih true (breaker s p) (breaker_disjoint hd hp) (he.2 p hp)
        refine ⟨f,hf,?_⟩
        intro q hq
        have hh := hb q hq
        change (if q = p then true else s.b q) = false at hh
        split at hh
        · contradiction
        · exact hh
      · change ∃ p, Free s p ∧ WeakWin n false (maker s p) at he
        obtain ⟨p,hp,hnext⟩ := he
        exact ih false (maker s p) (maker_disjoint hd hp) hnext

-- The actual game t has the same Maker set and fewer blocked points than the simulated game s.
def WSim (s t : Board) : Prop := s.a = t.a ∧ ∀ p, t.b p = true → s.b p = true

theorem wsim_free {s t : Board} (h : WSim s t) (p : Point) (hp : Free s p) : Free t p := by
  refine ⟨by rw [← h.1]; exact hp.1,?_⟩
  cases hb : t.b p
  · rfl
  · have hs := h.2 p hb
    rw [hp.2] at hs; contradiction

theorem wsim_maker {s t : Board} (h : WSim s t) (p : Point) : WSim (maker s p) (maker t p) := by
  refine ⟨?_,h.2⟩
  unfold maker
  rw [h.1]

theorem wsim_breaker {s t : Board} (h : WSim s t) (p q : Point) (hp : p = q ∨ s.b q = true) :
    WSim (breaker s p) (breaker t q) := by
  refine ⟨h.1,?_⟩
  intro x hx
  change (if x = q then true else t.b x) = true at hx
  change (if x = p then true else s.b x) = true
  by_cases hxq : x = q
  · subst x
    rcases hp with rfl | hb
    · simp
    · simp [hb]
  · simp [hxq] at hx
    simp [h.2 x hx]

theorem wsim_wins {s t : Board} (h : WSim s t) (hw : Wins s) : Wins t :=
  wins_mono (fun p hp => by rw [← h.1]; exact hp) hw

theorem wsim_potential {s t : Board} (h : WSim s t) (hd : Disjoint s) (hw : WeakWin k m s) :
    ∃ f, Flat f ∧ ∀ p ∈ f, t.b p = false := by
  obtain ⟨f,hf,hb⟩ := weak_potential k m s hd hw
  refine ⟨f,hf,?_⟩
  intro p hp
  cases ht : t.b p
  · rfl
  · have hs := h.2 p ht
    rw [hb p hp] at hs; contradiction

-- Free points outside the simulated subboard cannot help Breaker. If an actual
-- move is already blocked in the simulation, play a fresh dummy blocker there.
theorem weak_simulation (n k : Nat) (m : Bool) (s t : Board) (hsd : Disjoint s) (htd : Disjoint t)
    (hr : WSim s t) (hc : freeCount t ≤ n) (hw : WeakWin k m s) : WeakWin n m t := by
  induction n generalizing k m s t with
  | zero => exact full_win (freeCount_zero_full t (by omega)) (wsim_potential hr hsd hw)
  | succ n ih =>
    classical
    by_cases hwin : Wins t
    · exact weak_now _ _ _ hwin
    have hfree : ∃ p, Free t p := by
      apply Classical.byContradiction
      intro hn
      exact hwin (full_win (fun p hp => hn ⟨p,hp⟩) (wsim_potential hr hsd hw))
    cases k with
    | zero => exact False.elim (hwin (wsim_wins hr hw))
    | succ k =>
      rcases hw with hws | hm
      · exact False.elim (hwin (wsim_wins hr hws))
      · apply Or.inr
        cases m
        · change (∃ p, Free t p) ∧ ∀ p, Free t p → WeakWin n true (breaker t p)
          change (∃ p, Free s p) ∧ ∀ p, Free s p → WeakWin k true (breaker s p) at hm
          refine ⟨hfree,?_⟩
          intro p hp
          by_cases hps : Free s p
          · exact ih k true (breaker s p) (breaker t p) (breaker_disjoint hsd hps) (breaker_disjoint htd hp)
              (wsim_breaker hr p p (Or.inl rfl)) (by have := freeCount_breaker t p hp; omega) (hm.2 p hps)
          · have hblock : s.b p = true := by
              have ha : s.a p = false := by rw [hr.1]; exact hp.1
              cases hb : s.b p
              · exact False.elim (hps ⟨ha,hb⟩)
              · rfl
            obtain ⟨q,hq⟩ := hm.1
            exact ih k true (breaker s q) (breaker t p) (breaker_disjoint hsd hq) (breaker_disjoint htd hp)
              (wsim_breaker hr q p (Or.inr hblock)) (by have := freeCount_breaker t p hp; omega) (hm.2 q hq)
        · change ∃ p, Free t p ∧ WeakWin n false (maker t p)
          change ∃ p, Free s p ∧ WeakWin k false (maker s p) at hm
          obtain ⟨p,hp,hn⟩ := hm
          have hpt := wsim_free hr p hp
          exact ⟨p,hpt,ih k false (maker s p) (maker t p) (maker_disjoint hsd hp) (maker_disjoint htd hpt)
            (wsim_maker hr p) (by have := freeCount_maker t p hpt; omega) hn⟩

-- A subboard is represented by pre-blocking every point outside it; the
-- winning sets are precisely the ambient flats contained in the subboard.
def subBoard (inside : Point → Bool) : Board := ⟨fun _ => false, fun p => !inside p⟩

theorem defense_all_subboards (h : Defense 32 true empty) (inside : Point → Bool) (k : Nat) :
    ¬ WeakWin k true (subBoard inside) := by
  intro hw
  apply defense_not_weak 32 true empty h
  apply weak_simulation 32 k true (subBoard inside) empty
  · intro p _; rfl
  · exact empty_disjoint
  · refine ⟨funext (fun p => (empty_free p).1.symm),?_⟩
    intro p hp
    exact False.elim (by have := (empty_free p).2; rw [hp] at this; contradiction)
  · exact freeCount_le _
  · exact hw

theorem certificate_all_subboards (rows : List Node) (h : check flatMasks rows = true)
    (inside : Point → Bool) (k : Nat) : ¬ WeakWin k true (subBoard inside) :=
  defense_all_subboards (exact_certificate rows h) inside k

#print axioms strong_implies_weak
#print axioms defense_not_weak
#print axioms weak_simulation
#print axioms certificate_all_subboards
end Defense120
