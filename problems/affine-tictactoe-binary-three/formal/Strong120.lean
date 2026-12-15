import Certificate120
namespace Defense120
set_option linter.unusedSimpArgs false

def swap (s : Board) : Board := ⟨s.b,s.a⟩
def Wins (s : Board) : Prop := ∃ f, Flat f ∧ ∀ p ∈ f, s.a p = true

def Full (s : Board) : Prop := ∀ p, ¬ Free s p

def freeCount (s : Board) : Nat := points.countP (fun p => !s.a p && !s.b p)

-- A strong winning strategy for the player owning a, with m=true on that player's turn.
-- An opponent win is terminal and forbids this player's forced win.
def StrongWin : Nat → Bool → Board → Prop
  | 0, _, s => Safe (swap s) ∧ Wins s
  | n+1, m, s => Safe (swap s) ∧
      (Wins s ∨ if m then ∃ p, Free s p ∧ StrongWin n false (maker s p)
      else (∃ p, Free s p) ∧ ∀ p, Free s p → StrongWin n true (breaker s p))

theorem safe_not_wins (s : Board) : Safe s ↔ ¬ Wins s := by
  constructor
  · intro hs ⟨f,hf,hw⟩
    obtain ⟨p,hp,hno⟩ := hs f hf
    rw [hw p hp] at hno; contradiction
  · intro hn f hf
    classical
    apply Classical.byContradiction
    intro h
    apply hn
    refine ⟨f,hf,?_⟩
    intro p hp
    cases ha : s.a p
    · exact False.elim (h ⟨p,hp,ha⟩)
    · rfl

theorem wins_mono {s t : Board} (h : ∀ p, s.a p = true → t.a p = true) (hw : Wins s) : Wins t := by
  obtain ⟨f,hf,hall⟩ := hw
  exact ⟨f,hf,fun p hp => h p (hall p hp)⟩

theorem strong_safe (n : Nat) (m : Bool) (s : Board) (h : StrongWin n m s) : Safe (swap s) := by
  cases n <;> exact h.1

theorem win_unblocked {s : Board} (hd : Disjoint s) (hw : Wins s) :
    ∃ f, Flat f ∧ ∀ p ∈ f, s.b p = false := by
  obtain ⟨f,hf,ha⟩ := hw
  refine ⟨f,hf,?_⟩
  intro p hp
  cases hb : s.b p
  · rfl
  · have hh := hd p hb
    rw [ha p hp] at hh
    contradiction

theorem strong_potential (n : Nat) (m : Bool) (s : Board) (hd : Disjoint s)
    (h : StrongWin n m s) : ∃ f, Flat f ∧ ∀ p ∈ f, s.b p = false := by
  induction n generalizing m s with
  | zero => exact win_unblocked hd h.2
  | succ n ih =>
    rcases h.2 with hw | he
    · exact win_unblocked hd hw
    · cases m
      · change (∃ p, Free s p) ∧ ∀ p, Free s p → StrongWin n true (breaker s p) at he
        obtain ⟨p,hp⟩ := he.1
        obtain ⟨f,hf,hb⟩ := ih true (breaker s p) (breaker_disjoint hd hp) (he.2 p hp)
        refine ⟨f,hf,?_⟩
        intro q hq
        have hh := hb q hq
        change (if q = p then true else s.b q) = false at hh
        split at hh
        · contradiction
        · exact hh
      · change ∃ p, Free s p ∧ StrongWin n false (maker s p) at he
        obtain ⟨p,hp,hnext⟩ := he
        exact ih false (maker s p) (maker_disjoint hd hp) hnext

theorem full_win {s : Board} (hfull : Full s)
    (hp : ∃ f, Flat f ∧ ∀ p ∈ f, s.b p = false) : Wins s := by
  obtain ⟨f,hf,hb⟩ := hp
  refine ⟨f,hf,?_⟩
  intro p hp
  cases ha : s.a p
  · exact False.elim (hfull p ⟨ha,hb p hp⟩)
  · rfl

theorem count_remove (l : List Point) (p : Point) (f : Point → Bool)
    (hn : l.Nodup) (hp : p ∈ l) (hf : f p = true) :
    l.countP (fun x => f x && x != p) + 1 = l.countP f := by
  induction l with
  | nil => simp at hp
  | cons x xs ih =>
    obtain ⟨hnot,hn'⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hp with he | hm
    · subst x
      have he : xs.countP (fun x => f x && x != p) = xs.countP f := by
        apply List.countP_congr
        intro q hq
        have hne : q ≠ p := by intro h; subst q; contradiction
        simp [hne]
      simp [List.countP_cons,hf,he]
    · have hne : x ≠ p := by intro h; subst x; contradiction
      have hi := ih hn' hm
      simp [List.countP_cons,hne]
      cases hfx : f x <;> simp [hfx] <;> omega

theorem freeCount_maker (s : Board) (p : Point) (hp : Free s p) :
    freeCount (maker s p) + 1 = freeCount s := by
  have h := count_remove points p (fun x => !s.a x && !s.b x) points_nodup (points_mem p) (by simp [hp.1,hp.2])
  unfold freeCount at *
  rw [← h]
  congr 1
  apply List.countP_congr
  intro q _
  by_cases hq : q = p <;> simp [maker,hq]

theorem freeCount_breaker (s : Board) (p : Point) (hp : Free s p) :
    freeCount (breaker s p) + 1 = freeCount s := by
  have h := count_remove points p (fun x => !s.a x && !s.b x) points_nodup (points_mem p) (by simp [hp.1,hp.2])
  unfold freeCount at *
  rw [← h]
  congr 1
  apply List.countP_congr
  intro q _
  by_cases hq : q = p <;> simp [breaker,hq]

theorem freeCount_zero_full (s : Board) (h : freeCount s = 0) : Full s := by
  intro p hp
  have h' := List.countP_eq_zero.mp h p (points_mem p)
  simp [hp.1,hp.2] at h'

theorem freeCount_le (s : Board) : freeCount s ≤ 32 := by
  unfold freeCount
  exact Nat.le_trans List.countP_le_length (by simp [points_length])

def Sim (s t : Board) : Prop := (∀ p, s.a p = true → t.a p = true) ∧ s.b = t.b

theorem sim_free {s t : Board} (h : Sim s t) (p : Point) (hp : Free t p) : Free s p := by
  refine ⟨?_,?_⟩
  · cases ha : s.a p
    · rfl
    · have hh := h.1 p ha
      rw [hp.1] at hh; contradiction
  · rw [h.2]; exact hp.2

theorem sim_maker {s t : Board} (h : Sim s t) (p q : Point) (hp : p = q ∨ t.a p = true) :
    Sim (maker s p) (maker t q) := by
  refine ⟨?_,h.2⟩
  intro x hx
  change (if x = p then true else s.a x) = true at hx
  change (if x = q then true else t.a x) = true
  by_cases hxp : x = p
  · subst x
    rcases hp with rfl | ha
    · simp
    · simp [ha]
  · simp [hxp] at hx
    simp [h.1 x hx]

theorem sim_breaker {s t : Board} (h : Sim s t) (p : Point) : Sim (breaker s p) (breaker t p) := by
  refine ⟨h.1,?_⟩
  unfold breaker
  rw [h.2]

theorem sim_safe {s t : Board} (h : Sim s t) (hs : Safe (swap s)) : Safe (swap t) := by
  intro f hf
  obtain ⟨p,hp,ha⟩ := hs f hf
  exact ⟨p,hp,by simpa [swap,← h.2] using ha⟩

theorem sim_full_win {s t : Board} (h : Sim s t) (hd : Disjoint s)
    (hfull : Full t) (hw : StrongWin k m s) : Wins t := by
  apply full_win hfull
  obtain ⟨f,hf,hb⟩ := strong_potential k m s hd hw
  exact ⟨f,hf,fun p hp => by rw [← h.2]; exact hb p hp⟩

theorem strong_now (n : Nat) (m : Bool) (s : Board) (hs : Safe (swap s)) (hw : Wins s) :
    StrongWin n m s := by
  cases n
  · exact ⟨hs,hw⟩
  · exact ⟨hs,Or.inl hw⟩

theorem strong_simulation (n k : Nat) (m : Bool) (s t : Board) (hsd : Disjoint s) (htd : Disjoint t)
    (hrel : Sim s t) (hcount : freeCount t ≤ n) (hwin : StrongWin k m s) : StrongWin n m t := by
  induction n generalizing k m s t with
  | zero =>
    have ht := freeCount_zero_full t (by omega)
    exact ⟨sim_safe hrel (strong_safe k m s hwin),sim_full_win hrel hsd ht hwin⟩
  | succ n ih =>
    have hsafe := sim_safe hrel (strong_safe k m s hwin)
    classical
    by_cases hw : Wins t
    · exact strong_now _ _ _ hsafe hw
    have hfree : ∃ p, Free t p := by
      apply Classical.byContradiction
      intro hn
      exact hw (sim_full_win hrel hsd (fun p hp => hn ⟨p,hp⟩) hwin)
    cases k with
    | zero => exact False.elim (hw (wins_mono hrel.1 hwin.2))
    | succ k =>
      rcases hwin.2 with hws | hmove
      · exact False.elim (hw (wins_mono hrel.1 hws))
      · refine ⟨hsafe,Or.inr ?_⟩
        cases m
        · change (∃ p, Free t p) ∧ ∀ p, Free t p → StrongWin n true (breaker t p)
          change (∃ p, Free s p) ∧ ∀ p, Free s p → StrongWin k true (breaker s p) at hmove
          refine ⟨hfree,?_⟩
          intro p hp
          have hs := sim_free hrel p hp
          exact ih k true (breaker s p) (breaker t p) (breaker_disjoint hsd hs) (breaker_disjoint htd hp)
            (sim_breaker hrel p) (by have := freeCount_breaker t p hp; omega) (hmove.2 p hs)
        · change ∃ p, Free t p ∧ StrongWin n false (maker t p)
          change ∃ p, Free s p ∧ StrongWin k false (maker s p) at hmove
          obtain ⟨p,hp,hnext⟩ := hmove
          by_cases hpt : Free t p
          · refine ⟨p,hpt,ih k false (maker s p) (maker t p) (maker_disjoint hsd hp) (maker_disjoint htd hpt)
              (sim_maker hrel p p (Or.inl rfl)) (by have := freeCount_maker t p hpt; omega) hnext⟩
          · have hown : t.a p = true := by
              have hb : t.b p = false := by rw [← hrel.2]; exact hp.2
              cases ha : t.a p
              · exact False.elim (hpt ⟨ha,hb⟩)
              · rfl
            obtain ⟨q,hq⟩ := hfree
            refine ⟨q,hq,ih k false (maker s p) (maker t q) (maker_disjoint hsd hp) (maker_disjoint htd hq)
              (sim_maker hrel p q (Or.inr hown)) (by have := freeCount_maker t q hq; omega) hnext⟩

theorem swap_swap (s : Board) : swap (swap s) = s := by cases s; rfl

theorem swap_free (s : Board) (p : Point) : Free (swap s) p ↔ Free s p := by
  simp [Free,swap,And.comm]

theorem swap_maker (s : Board) (p : Point) : swap (maker s p) = breaker (swap s) p := rfl

theorem swap_breaker (s : Board) (p : Point) : swap (breaker s p) = maker (swap s) p := rfl

theorem strong_exclusive (n : Nat) (m : Bool) (s : Board) (h : StrongWin n m s) :
    ¬ StrongWin n (!m) (swap s) := by
  intro h'
  induction n generalizing m s with
  | zero => exact (safe_not_wins _).mp h.1 h'.2
  | succ n ih =>
    rcases h.2 with hw | hm
    · exact (safe_not_wins _).mp (by simpa [swap_swap] using h'.1) hw
    rcases h'.2 with hw | hm'
    · exact (safe_not_wins _).mp h.1 hw
    cases m
    · change (∃ p, Free s p) ∧ ∀ p, Free s p → StrongWin n true (breaker s p) at hm
      change ∃ p, Free (swap s) p ∧ StrongWin n false (maker (swap s) p) at hm'
      obtain ⟨p,hp,hnext⟩ := hm'
      exact ih true (breaker s p) (hm.2 p ((swap_free _ _).mp hp)) (by simpa [swap_breaker] using hnext)
    · change ∃ p, Free s p ∧ StrongWin n false (maker s p) at hm
      change (∃ p, Free (swap s) p) ∧ ∀ p, Free (swap s) p → StrongWin n true (breaker (swap s) p) at hm'
      obtain ⟨p,hp,hnext⟩ := hm
      exact ih false (maker s p) hnext (by simpa [swap_maker] using hm'.2 p ((swap_free _ _).mpr hp))

theorem defense_not_strong (n : Nat) (m : Bool) (s : Board) (hd : Defense n m s) :
    ¬ StrongWin n m s := by
  intro hw
  induction n generalizing m s with
  | zero => exact (safe_not_wins _).mp hd hw.2
  | succ n ih =>
    rcases hw.2 with hwin | hmove
    · exact (safe_not_wins _).mp hd.1 hwin
    cases m
    · have hdef := hd.2
      change (∀ p, ¬ Free s p) ∨ ∃ p, Free s p ∧ Defense n true (breaker s p) at hdef
      change (∃ p, Free s p) ∧ ∀ p, Free s p → StrongWin n true (breaker s p) at hmove
      rcases hdef with hnone | ⟨p,hp,hn⟩
      · obtain ⟨p,hp⟩ := hmove.1
        exact hnone p hp
      · exact ih true (breaker s p) hn (hmove.2 p hp)
    · change ∃ p, Free s p ∧ StrongWin n false (maker s p) at hmove
      obtain ⟨p,hp,hnext⟩ := hmove
      exact ih false (maker s p) (hd.2 p hp) hnext

def empty : Board := ofMasks 0 0

theorem empty_free (p : Point) : Free empty p := by simp [empty,Free,ofMasks,has]

theorem empty_disjoint : Disjoint empty := by simp [empty,Disjoint,ofMasks,has]

theorem swap_empty : swap empty = empty := rfl

theorem empty_safe : Safe empty := by
  intro f hf
  obtain ⟨p,hp⟩ := List.exists_mem_of_ne_nil f (by intro h; rw [h] at hf; simp [Flat] at hf)
  exact ⟨p,hp,(empty_free p).1⟩

theorem no_second_strong_win : ¬ StrongWin 32 false empty := by
  intro hw
  let p : Point := 0
  have hp := empty_free p
  have hs : Sim empty (maker empty p) := by
    refine ⟨?_,rfl⟩
    intro x h
    have h' := (empty_free x).1
    rw [h] at h'; contradiction
  have hcount : freeCount (maker empty p) ≤ 31 := by
    have h1 := freeCount_maker empty p hp
    have h2 := freeCount_le empty
    omega
  have hnext := strong_simulation 31 32 false empty (maker empty p) empty_disjoint (maker_disjoint empty_disjoint hp) hs hcount hw
  have hfirst : StrongWin 32 true empty := ⟨by simpa [swap_empty] using empty_safe,Or.inr ⟨p,hp,hnext⟩⟩
  exact strong_exclusive 32 true empty hfirst (by simpa [swap_empty] using hw)

def StrongDraw5 : Prop := ¬ StrongWin 32 true empty ∧ ¬ StrongWin 32 false (swap empty)

theorem defense_strong_draw (h : Defense 32 true empty) : StrongDraw5 := by
  refine ⟨defense_not_strong _ _ _ h,?_⟩
  rw [swap_empty]
  exact no_second_strong_win

theorem certificate_strong_draw (rows : List Node) (h : check flatMasks rows = true) : StrongDraw5 :=
  defense_strong_draw (exact_certificate rows h)

#print axioms strong_potential
#print axioms strong_simulation
#print axioms strong_exclusive
#print axioms defense_not_strong
#print axioms no_second_strong_win
#print axioms certificate_strong_draw
end Defense120
