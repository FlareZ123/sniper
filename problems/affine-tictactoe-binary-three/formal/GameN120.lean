import Ramsey120
namespace Defense120
set_option linter.unusedSimpArgs false

structure BoardN (d : Nat) where
  a : BitVec d → Bool
  b : BitVec d → Bool

def FreeN (s : BoardN d) (p : BitVec d) : Prop := s.a p = false ∧ s.b p = false
def SafeN (s : BoardN d) : Prop := ∀ f, FlatN f → ∃ p ∈ f, s.a p = false
def DisjointN (s : BoardN d) : Prop := ∀ p, s.b p = true → s.a p = false
def makerN (s : BoardN d) (p : BitVec d) : BoardN d := ⟨fun x => if x = p then true else s.a x,s.b⟩
def breakerN (s : BoardN d) (p : BitVec d) : BoardN d := ⟨s.a,fun x => if x = p then true else s.b x⟩

theorem maker_disjointN {s : BoardN d} {p : BitVec d} (h : DisjointN s) (hf : FreeN s p) :
    DisjointN (makerN s p) := by
  intro x hb
  change s.b x = true at hb
  change (if x = p then true else s.a x) = false
  by_cases hx : x = p
  · subst x
    exact False.elim (by rw [hf.2] at hb; contradiction)
  · simp [hx,h x hb]

theorem breaker_disjointN {s : BoardN d} {p : BitVec d} (h : DisjointN s) (hf : FreeN s p) :
    DisjointN (breakerN s p) := by
  intro x hb
  change (if x = p then true else s.b x) = true at hb
  change s.a x = false
  by_cases hx : x = p
  · subst x; exact hf.1
  · exact h x (by simpa [hx] using hb)

def swapN (s : BoardN d) : BoardN d := ⟨s.b,s.a⟩
def WinsN (s : BoardN d) : Prop := ∃ f, FlatN f ∧ ∀ p ∈ f, s.a p = true

def FullN (s : BoardN d) : Prop := ∀ p, ¬ FreeN s p

def freeCountN (s : BoardN d) : Nat := (vectors d).countP (fun p => !s.a p && !s.b p)

-- A strong winning strategy for the player owning a, with m=true on that player's turn.
-- An opponent win is terminal and forbids this player's forced win.
def StrongWinN : Nat → Bool → BoardN d → Prop
  | 0, _, s => SafeN (swapN s) ∧ WinsN s
  | n+1, m, s => SafeN (swapN s) ∧
      (WinsN s ∨ if m then ∃ p, FreeN s p ∧ StrongWinN n false (makerN s p)
      else (∃ p, FreeN s p) ∧ ∀ p, FreeN s p → StrongWinN n true (breakerN s p))

theorem safe_not_winsN (s : BoardN d) : SafeN s ↔ ¬ WinsN s := by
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

theorem wins_monoN {s t : BoardN d} (h : ∀ p, s.a p = true → t.a p = true) (hw : WinsN s) : WinsN t := by
  obtain ⟨f,hf,hall⟩ := hw
  exact ⟨f,hf,fun p hp => h p (hall p hp)⟩

theorem strong_safeN (n : Nat) (m : Bool) (s : BoardN d) (h : StrongWinN n m s) : SafeN (swapN s) := by
  cases n <;> exact h.1

theorem win_unblockedN {s : BoardN d} (hd : DisjointN s) (hw : WinsN s) :
    ∃ f, FlatN f ∧ ∀ p ∈ f, s.b p = false := by
  obtain ⟨f,hf,ha⟩ := hw
  refine ⟨f,hf,?_⟩
  intro p hp
  cases hb : s.b p
  · rfl
  · have hh := hd p hb
    rw [ha p hp] at hh
    contradiction

theorem strong_potentialN (n : Nat) (m : Bool) (s : BoardN d) (hd : DisjointN s)
    (h : StrongWinN n m s) : ∃ f, FlatN f ∧ ∀ p ∈ f, s.b p = false := by
  induction n generalizing m s with
  | zero => exact win_unblockedN hd h.2
  | succ n ih =>
    rcases h.2 with hw | he
    · exact win_unblockedN hd hw
    · cases m
      · change (∃ p, FreeN s p) ∧ ∀ p, FreeN s p → StrongWinN n true (breakerN s p) at he
        obtain ⟨p,hp⟩ := he.1
        obtain ⟨f,hf,hb⟩ := ih true (breakerN s p) (breaker_disjointN hd hp) (he.2 p hp)
        refine ⟨f,hf,?_⟩
        intro q hq
        have hh := hb q hq
        change (if q = p then true else s.b q) = false at hh
        split at hh
        · contradiction
        · exact hh
      · change ∃ p, FreeN s p ∧ StrongWinN n false (makerN s p) at he
        obtain ⟨p,hp,hnext⟩ := he
        exact ih false (makerN s p) (maker_disjointN hd hp) hnext

theorem full_winN {s : BoardN d} (hfull : FullN s)
    (hp : ∃ f, FlatN f ∧ ∀ p ∈ f, s.b p = false) : WinsN s := by
  obtain ⟨f,hf,hb⟩ := hp
  refine ⟨f,hf,?_⟩
  intro p hp
  cases ha : s.a p
  · exact False.elim (hfull p ⟨ha,hb p hp⟩)
  · rfl

theorem count_removeN (l : List (BitVec d)) (p : (BitVec d)) (f : (BitVec d) → Bool)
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

theorem freeCount_makerN (s : BoardN d) (p : (BitVec d)) (hp : FreeN s p) :
    freeCountN (makerN s p) + 1 = freeCountN s := by
  have h := count_removeN (vectors d) p (fun x => !s.a x && !s.b x) (vectors_nodup d) (vectors_mem p) (by simp [hp.1,hp.2])
  unfold freeCountN at *
  rw [← h]
  congr 1
  apply List.countP_congr
  intro q _
  by_cases hq : q = p <;> simp [makerN,hq]

theorem freeCount_breakerN (s : BoardN d) (p : (BitVec d)) (hp : FreeN s p) :
    freeCountN (breakerN s p) + 1 = freeCountN s := by
  have h := count_removeN (vectors d) p (fun x => !s.a x && !s.b x) (vectors_nodup d) (vectors_mem p) (by simp [hp.1,hp.2])
  unfold freeCountN at *
  rw [← h]
  congr 1
  apply List.countP_congr
  intro q _
  by_cases hq : q = p <;> simp [breakerN,hq]

theorem freeCount_zero_fullN (s : BoardN d) (h : freeCountN s = 0) : FullN s := by
  intro p hp
  have h' := List.countP_eq_zero.mp h p (vectors_mem p)
  simp [hp.1,hp.2] at h'

theorem freeCount_leN (s : BoardN d) : freeCountN s ≤ 2^d := by
  unfold freeCountN
  exact Nat.le_trans List.countP_le_length (by simp [vectors_length])

def SimN (s t : BoardN d) : Prop := (∀ p, s.a p = true → t.a p = true) ∧ s.b = t.b

theorem sim_freeN {s t : BoardN d} (h : SimN s t) (p : (BitVec d)) (hp : FreeN t p) : FreeN s p := by
  refine ⟨?_,?_⟩
  · cases ha : s.a p
    · rfl
    · have hh := h.1 p ha
      rw [hp.1] at hh; contradiction
  · rw [h.2]; exact hp.2

theorem sim_makerN {s t : BoardN d} (h : SimN s t) (p q : (BitVec d)) (hp : p = q ∨ t.a p = true) :
    SimN (makerN s p) (makerN t q) := by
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

theorem sim_breakerN {s t : BoardN d} (h : SimN s t) (p : (BitVec d)) : SimN (breakerN s p) (breakerN t p) := by
  refine ⟨h.1,?_⟩
  unfold breakerN
  rw [h.2]

theorem sim_safeN {s t : BoardN d} (h : SimN s t) (hs : SafeN (swapN s)) : SafeN (swapN t) := by
  intro f hf
  obtain ⟨p,hp,ha⟩ := hs f hf
  exact ⟨p,hp,by simpa [swapN,← h.2] using ha⟩

theorem sim_full_winN {s t : BoardN d} (h : SimN s t) (hd : DisjointN s)
    (hfull : FullN t) (hw : StrongWinN k m s) : WinsN t := by
  apply full_winN hfull
  obtain ⟨f,hf,hb⟩ := strong_potentialN k m s hd hw
  exact ⟨f,hf,fun p hp => by rw [← h.2]; exact hb p hp⟩

theorem strong_nowN (n : Nat) (m : Bool) (s : BoardN d) (hs : SafeN (swapN s)) (hw : WinsN s) :
    StrongWinN n m s := by
  cases n
  · exact ⟨hs,hw⟩
  · exact ⟨hs,Or.inl hw⟩

theorem strong_simulationN (n k : Nat) (m : Bool) (s t : BoardN d) (hsd : DisjointN s) (htd : DisjointN t)
    (hrel : SimN s t) (hcount : freeCountN t ≤ n) (hwin : StrongWinN k m s) : StrongWinN n m t := by
  induction n generalizing k m s t with
  | zero =>
    have ht := freeCount_zero_fullN t (by omega)
    exact ⟨sim_safeN hrel (strong_safeN k m s hwin),sim_full_winN hrel hsd ht hwin⟩
  | succ n ih =>
    have hsafe := sim_safeN hrel (strong_safeN k m s hwin)
    classical
    by_cases hw : WinsN t
    · exact strong_nowN _ _ _ hsafe hw
    have hfree : ∃ p, FreeN t p := by
      apply Classical.byContradiction
      intro hn
      exact hw (sim_full_winN hrel hsd (fun p hp => hn ⟨p,hp⟩) hwin)
    cases k with
    | zero => exact False.elim (hw (wins_monoN hrel.1 hwin.2))
    | succ k =>
      rcases hwin.2 with hws | hmove
      · exact False.elim (hw (wins_monoN hrel.1 hws))
      · refine ⟨hsafe,Or.inr ?_⟩
        cases m
        · change (∃ p, FreeN t p) ∧ ∀ p, FreeN t p → StrongWinN n true (breakerN t p)
          change (∃ p, FreeN s p) ∧ ∀ p, FreeN s p → StrongWinN k true (breakerN s p) at hmove
          refine ⟨hfree,?_⟩
          intro p hp
          have hs := sim_freeN hrel p hp
          exact ih k true (breakerN s p) (breakerN t p) (breaker_disjointN hsd hs) (breaker_disjointN htd hp)
            (sim_breakerN hrel p) (by have := freeCount_breakerN t p hp; omega) (hmove.2 p hs)
        · change ∃ p, FreeN t p ∧ StrongWinN n false (makerN t p)
          change ∃ p, FreeN s p ∧ StrongWinN k false (makerN s p) at hmove
          obtain ⟨p,hp,hnext⟩ := hmove
          by_cases hpt : FreeN t p
          · refine ⟨p,hpt,ih k false (makerN s p) (makerN t p) (maker_disjointN hsd hp) (maker_disjointN htd hpt)
              (sim_makerN hrel p p (Or.inl rfl)) (by have := freeCount_makerN t p hpt; omega) hnext⟩
          · have hown : t.a p = true := by
              have hb : t.b p = false := by rw [← hrel.2]; exact hp.2
              cases ha : t.a p
              · exact False.elim (hpt ⟨ha,hb⟩)
              · rfl
            obtain ⟨q,hq⟩ := hfree
            refine ⟨q,hq,ih k false (makerN s p) (makerN t q) (maker_disjointN hsd hp) (maker_disjointN htd hq)
              (sim_makerN hrel p q (Or.inr hown)) (by have := freeCount_makerN t q hq; omega) hnext⟩

theorem swap_swapN (s : BoardN d) : swapN (swapN s) = s := by cases s; rfl

theorem swap_freeN (s : BoardN d) (p : (BitVec d)) : FreeN (swapN s) p ↔ FreeN s p := by
  simp [FreeN,swapN,And.comm]

theorem swap_makerN (s : BoardN d) (p : (BitVec d)) : swapN (makerN s p) = breakerN (swapN s) p := rfl

theorem swap_breakerN (s : BoardN d) (p : (BitVec d)) : swapN (breakerN s p) = makerN (swapN s) p := rfl

theorem strong_exclusiveN (n : Nat) (m : Bool) (s : BoardN d) (h : StrongWinN n m s) :
    ¬ StrongWinN n (!m) (swapN s) := by
  intro h'
  induction n generalizing m s with
  | zero => exact (safe_not_winsN _).mp h.1 h'.2
  | succ n ih =>
    rcases h.2 with hw | hm
    · exact (safe_not_winsN _).mp (by simpa [swap_swapN] using h'.1) hw
    rcases h'.2 with hw | hm'
    · exact (safe_not_winsN _).mp h.1 hw
    cases m
    · change (∃ p, FreeN s p) ∧ ∀ p, FreeN s p → StrongWinN n true (breakerN s p) at hm
      change ∃ p, FreeN (swapN s) p ∧ StrongWinN n false (makerN (swapN s) p) at hm'
      obtain ⟨p,hp,hnext⟩ := hm'
      exact ih true (breakerN s p) (hm.2 p ((swap_freeN _ _).mp hp)) (by simpa [swap_breakerN] using hnext)
    · change ∃ p, FreeN s p ∧ StrongWinN n false (makerN s p) at hm
      change (∃ p, FreeN (swapN s) p) ∧ ∀ p, FreeN (swapN s) p → StrongWinN n true (breakerN (swapN s) p) at hm'
      obtain ⟨p,hp,hnext⟩ := hm
      exact ih false (makerN s p) hnext (by simpa [swap_makerN] using hm'.2 p ((swap_freeN _ _).mpr hp))

def WeakWinN : Nat → Bool → BoardN d → Prop
  | 0, _, s => WinsN s
  | n+1, m, s => WinsN s ∨ if m then ∃ p, FreeN s p ∧ WeakWinN n false (makerN s p)
    else (∃ p, FreeN s p) ∧ ∀ p, FreeN s p → WeakWinN n true (breakerN s p)

theorem weak_nowN (n : Nat) (m : Bool) (s : BoardN d) (h : WinsN s) : WeakWinN n m s := by
  cases n
  · exact h
  · exact Or.inl h

theorem strong_implies_weakN (n : Nat) (m : Bool) (s : BoardN d) (h : StrongWinN n m s) : WeakWinN n m s := by
  induction n generalizing m s with
  | zero => exact h.2
  | succ n ih =>
    rcases h.2 with hw | hm
    · exact Or.inl hw
    · apply Or.inr
      cases m
      · change (∃ p, FreeN s p) ∧ ∀ p, FreeN s p → StrongWinN n true (breakerN s p) at hm
        exact ⟨hm.1,fun p hp => ih true _ (hm.2 p hp)⟩
      · change ∃ p, FreeN s p ∧ StrongWinN n false (makerN s p) at hm
        obtain ⟨p,hp,hn⟩ := hm
        exact ⟨p,hp,ih false _ hn⟩


end Defense120
