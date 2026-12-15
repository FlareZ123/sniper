import PairSearch120
namespace Defense120
set_option linter.unusedSimpArgs false

def Ready (s : Board) (r : Nat) : Prop := ∃ mate, MatchFree s mate ∧ PairCover s mate r

def pullMate (g : AffinePerm) (mate : Point → Point) (p : Point) : Point :=
  g.invFun (mate (g.toFun p))

theorem free_pull_iff (g : AffinePerm) (s : Board) (p : Point) :
    Free (pull g s) p ↔ Free s (g.toFun p) := by rfl

theorem match_pull (g : AffinePerm) (s : Board) (mate : Point → Point) (hm : MatchFree s mate) :
    MatchFree (pull g s) (pullMate g mate) := by
  intro p hp
  obtain ⟨hf,hn,hi⟩ := hm (g.toFun p) ((free_pull_iff _ _ _).mp hp)
  refine ⟨?_,?_,?_⟩
  · simpa [Free,pull,pullMate,g.right_inv] using hf
  · intro he
    apply hn
    have hh := congrArg g.toFun he
    simpa [pullMate,g.right_inv] using hh
  · simp [pullMate,g.right_inv,hi,g.left_inv]

theorem missing_pull (g : AffinePerm) (s : Board) (f : List Point) :
    missing (pull g s) f = missing s (f.map g.toFun) := by
  simp [missing,List.countP_map,pull,Function.comp_def]

theorem cover_pull (g : AffinePerm) (s : Board) (mate : Point → Point) (r : Nat)
    (hc : PairCover s mate r) : PairCover (pull g s) (pullMate g mate) r := by
  intro f hf
  have hflat := flat_map g.toFun (fun _ _ h => g.inj h) g.affine hf
  rcases hc (f.map g.toFun) hflat with hb | hm | ⟨p,hp,hfree,hq⟩
  · obtain ⟨p,hp,hbp⟩ := hb
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
    exact Or.inl ⟨x,hx,hbp⟩
  · exact Or.inr (Or.inl (by rw [missing_pull]; exact hm))
  · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hq
    have hy' : pullMate g mate x = y := by unfold pullMate; rw [← he,g.left_inv]
    exact Or.inr (Or.inr ⟨x,hx,hfree,by rwa [hy']⟩)

theorem ready_pull (g : AffinePerm) (s : Board) (r : Nat) (h : Ready s r) : Ready (pull g s) r := by
  obtain ⟨mate,hm,hc⟩ := h
  exact ⟨pullMate g mate,match_pull g s mate hm,cover_pull g s mate r hc⟩

def inverseAffine (g : AffinePerm) : AffinePerm := ⟨g.invFun,g.toFun,g.right_inv,g.left_inv,g.inv_affine⟩

theorem pull_inverse (g : AffinePerm) (s : Board) : pull (inverseAffine g) (pull g s) = s := by
  unfold pull inverseAffine
  congr 1 <;> funext p <;> simp [g.right_inv]

theorem ready_unpull (g : AffinePerm) (s : Board) (r : Nat) (h : Ready (pull g s) r) : Ready s r := by
  have hh := ready_pull (inverseAffine g) (pull g s) r h
  rw [pull_inverse] at hh
  exact hh

theorem noPair_unpull (g : AffinePerm) (s : Board) (r : Nat) (h : NoPair (pull g s) r) : NoPair s r := by
  intro mate hm hc
  obtain ⟨m,hm',hc'⟩ := ready_pull g s r ⟨mate,hm,hc⟩
  exact h m hm' hc'

theorem wins_unpull (g : AffinePerm) (s : Board) (h : Wins (pull g s)) : Wins s := by
  obtain ⟨f,hf,ha⟩ := h
  refine ⟨f.map g.toFun,flat_map g.toFun (fun _ _ he => g.inj he) g.affine hf,?_⟩
  intro x hx
  obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
  exact ha y hy

theorem wins_noPair (s : Board) (r : Nat) (hd : Disjoint s) (hw : Wins s) : NoPair s r := by
  intro mate _ hc
  obtain ⟨f,hf,ha⟩ := hw
  rcases hc f hf with hb | hm | ⟨p,hp,hfree,_⟩
  · obtain ⟨p,hp,hb⟩ := hb
    have he := hd p hb
    rw [ha p hp] at he; contradiction
  · have he : missing s f = 0 := by
      apply List.countP_eq_zero.mpr
      intro p hp
      simp [ha p hp]
    omega
  · have he := hfree.1
    rw [ha p hp] at he; contradiction

-- Breaker's target game: safety until the fixed horizon, then a certified
-- matching whose cover may ignore edges beyond the remaining Maker budget r.
def ForcePair (r : Nat) : Nat → Bool → Board → Prop
  | 0, _, s => Safe s ∧ Ready s r
  | n+1, m, s => Safe s ∧ if m then
      ∀ p, Free s p → ForcePair r n false (maker s p)
    else ∃ p, Free s p ∧ ForcePair r n true (breaker s p)

-- Maker's opposing target game: win early, or prevent any such pairing at
-- the prescribed horizon. This does not claim that Maker wins the full game.
def AvoidPair (r : Nat) : Nat → Bool → Board → Prop
  | 0, _, s => NoPair s r
  | n+1, m, s => Wins s ∨ if m then
      ∃ p, Free s p ∧ AvoidPair r n false (maker s p)
    else ∀ p, Free s p → AvoidPair r n true (breaker s p)

theorem force_not_avoid (r n : Nat) (m : Bool) (s : Board) (hf : ForcePair r n m s) :
    ¬ AvoidPair r n m s := by
  induction n generalizing m s with
  | zero =>
    intro ha
    obtain ⟨mate,hm,hc⟩ := hf.2
    exact ha mate hm hc
  | succ n ih =>
    intro ha
    rcases ha with hw | ha
    · exact (safe_not_wins s).mp hf.1 hw
    · cases m
      · obtain ⟨p,hp,hnext⟩ := hf.2
        exact ih true _ hnext (ha p hp)
      · obtain ⟨p,hp,hnext⟩ := ha
        exact ih false _ (hf.2 p hp) hnext

theorem force_unpull (r n : Nat) (m : Bool) (s : Board) (g : AffinePerm)
    (hf : ForcePair r n m (pull g s)) : ForcePair r n m s := by
  induction n generalizing m s with
  | zero => exact ⟨safe_unpull g hf.1,ready_unpull g s r hf.2⟩
  | succ n ih =>
    refine ⟨safe_unpull g hf.1,?_⟩
    cases m
    · obtain ⟨p,hp,hn⟩ := hf.2
      refine ⟨g.toFun p,hp,?_⟩
      apply ih true (breaker s (g.toFun p))
      simpa [pull_breaker,g.left_inv] using hn
    · intro p hp
      apply ih false (maker s p)
      rw [pull_maker]
      exact hf.2 (g.invFun p) (by simpa [Free,pull,g.right_inv] using hp)

theorem avoid_unpull (r n : Nat) (m : Bool) (s : Board) (g : AffinePerm)
    (ha : AvoidPair r n m (pull g s)) : AvoidPair r n m s := by
  induction n generalizing m s with
  | zero => exact noPair_unpull g s r ha
  | succ n ih =>
    rcases ha with hw | ha
    · exact Or.inl (wins_unpull g s hw)
    · apply Or.inr
      cases m
      · intro p hp
        apply ih true (breaker s p)
        rw [pull_breaker]
        exact ha (g.invFun p) (by simpa [Free,pull,g.right_inv] using hp)
      · obtain ⟨p,hp,hn⟩ := ha
        refine ⟨g.toFun p,hp,?_⟩
        apply ih false (maker s (g.toFun p))
        simpa [pull_maker,g.left_inv] using hn

theorem pairing_force (r t : Nat) (s : Board) (mate : Point → Point)
    (hd : Disjoint s) (hm : MatchFree s mate) (hc : PairCover s mate (r+t)) :
    ForcePair r (2*t) true s := by
  induction t generalizing s with
  | zero => exact ⟨pair_cover_safe hd hc,⟨mate,hm,hc⟩⟩
  | succ t ih =>
    have he : 2*(t+1) = (2*t+1)+1 := by omega
    rw [he]
    refine ⟨pair_cover_safe hd hc,?_⟩
    intro p hp
    obtain ⟨hq,hne,_⟩ := hm p hp
    have hq' := pair_mate_free_after hq hne
    refine ⟨pair_safe_after_maker hd hm hp hc,⟨mate p,hq',?_⟩⟩
    exact ih _ (breaker_disjoint (maker_disjoint hd hp) hq') (pair_match_after hm hp) (pair_cover_after hm hp hc)

theorem wins_avoid (r n : Nat) (m : Bool) (s : Board) (hd : Disjoint s) (hw : Wins s) : AvoidPair r n m s := by
  cases n
  · exact wins_noPair s r hd hw
  · exact Or.inl hw

#print axioms force_not_avoid
#print axioms avoid_unpull
#print axioms pairing_force
end Defense120
