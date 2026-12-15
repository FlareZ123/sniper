import GameN120
namespace Defense120
set_option linter.unusedSimpArgs false

def emptyN (d : Nat) : BoardN d := ⟨fun _ => false, fun _ => false⟩

theorem empty_freeN (p : BitVec d) : FreeN (emptyN d) p := ⟨rfl,rfl⟩
theorem empty_disjointN (d : Nat) : DisjointN (emptyN d) := by intro p h; rfl

theorem swap_emptyN (d : Nat) : swapN (emptyN d) = emptyN d := rfl

theorem empty_safeN (d : Nat) : SafeN (emptyN d) := by
  intro f hf
  obtain ⟨p,hp⟩ := List.exists_mem_of_ne_nil f (by intro h; rw [h] at hf; simp [FlatN] at hf)
  exact ⟨p,hp,rfl⟩

theorem no_second_winN (d : Nat) : ¬ StrongWinN (2^d) false (emptyN d) := by
  intro hw
  let p : BitVec d := 0
  have hp := empty_freeN p
  have hs : SimN (emptyN d) (makerN (emptyN d) p) := by
    refine ⟨?_,rfl⟩
    intro x h
    contradiction
  have hcount : freeCountN (makerN (emptyN d) p) ≤ 2^d - 1 := by
    have h1 := freeCount_makerN (emptyN d) p hp
    have h2 := freeCount_leN (emptyN d)
    omega
  have hnext := strong_simulationN (2^d-1) (2^d) false (emptyN d) (makerN (emptyN d) p)
    (empty_disjointN d) (maker_disjointN (empty_disjointN d) hp) hs hcount hw
  have hn : 2^d-1+1 = 2^d := by have := Nat.two_pow_pos d; omega
  have hfirst : StrongWinN (2^d-1+1) true (emptyN d) := ⟨empty_safeN d,Or.inr ⟨p,hp,hnext⟩⟩
  rw [hn] at hfirst
  exact strong_exclusiveN _ true _ hfirst (by simpa [swap_emptyN] using hw)

-- Determinacy in the absence of a full-board draw. The hypothesis on the
-- initial board excludes the impossible reached state of two simultaneous wins.
theorem no_draw_decisiveN (d : Nat)
    (hfull : ∀ s : BoardN d, DisjointN s → FullN s → WinsN s ∨ WinsN (swapN s))
    (n : Nat) (m : Bool) (s : BoardN d) (hd : DisjointN s) (hcount : freeCountN s ≤ n)
    (hvalid : SafeN s ∨ SafeN (swapN s)) :
    StrongWinN n m s ∨ StrongWinN n (!m) (swapN s) := by
  classical
  induction n generalizing m s with
  | zero =>
    rcases hfull s hd (freeCount_zero_fullN s (by omega)) with hw | hw
    · have hsafe : SafeN (swapN s) := hvalid.resolve_left (fun hs => (safe_not_winsN _).mp hs hw)
      exact Or.inl ⟨hsafe,hw⟩
    · have hsafe : SafeN s := hvalid.resolve_right (fun hs => (safe_not_winsN _).mp hs hw)
      exact Or.inr ⟨by simpa [swap_swapN] using hsafe,hw⟩
  | succ n ih =>
    by_cases hw : WinsN s
    · have hsafe : SafeN (swapN s) := hvalid.resolve_left (fun hs => (safe_not_winsN _).mp hs hw)
      exact Or.inl (strong_nowN _ _ _ hsafe hw)
    by_cases hw' : WinsN (swapN s)
    · exact Or.inr (strong_nowN _ _ _ (by simpa [swap_swapN] using (safe_not_winsN s).mpr hw) hw')
    have hs := (safe_not_winsN s).mpr hw
    have hs' := (safe_not_winsN (swapN s)).mpr hw'
    have hfree : ∃ p, FreeN s p := by
      apply Classical.byContradiction
      intro hn
      exact (hfull s hd (fun p hp => hn ⟨p,hp⟩)).elim hw hw'
    cases m
    · by_cases h : ∃ p, FreeN s p ∧ StrongWinN n false (makerN (swapN s) p)
      · obtain ⟨p,hp,hwin⟩ := h
        exact Or.inr ⟨by simpa [swap_swapN] using hs,Or.inr ⟨p,(swap_freeN _ _).mpr hp,hwin⟩⟩
      · apply Or.inl
        refine ⟨hs',Or.inr ⟨hfree,?_⟩⟩
        intro p hp
        have hi := ih true (breakerN s p) (breaker_disjointN hd hp)
          (by have := freeCount_breakerN s p hp; omega) (Or.inl hs)
        exact hi.resolve_right (fun h' => h ⟨p,hp,by simpa [swap_breakerN] using h'⟩)
    · by_cases h : ∃ p, FreeN s p ∧ StrongWinN n false (makerN s p)
      · exact Or.inl ⟨hs',Or.inr h⟩
      · apply Or.inr
        refine ⟨by simpa [swap_swapN] using hs,Or.inr ⟨?_,?_⟩⟩
        · obtain ⟨p,hp⟩ := hfree
          exact ⟨p,(swap_freeN _ _).mpr hp⟩
        · intro p hp
          have hp' := (swap_freeN _ _).mp hp
          have hi := ih false (makerN s p) (maker_disjointN hd hp')
            (by have := freeCount_makerN s p hp'; omega) (Or.inr hs')
          exact (by simpa [swap_makerN] using hi.resolve_left (fun h' => h ⟨p,hp',h'⟩))

-- Zero-extension is an injective affine map between binary vector spaces.
def emb (k : Nat) (x : BitVec d) : BitVec k := x.setWidth k

theorem emb_inj (h : d ≤ k) (x y : BitVec d) (he : emb k x = emb k y) : x = y := by
  apply BitVec.toNat_inj.mp
  have hh := congrArg BitVec.toNat he
  simpa [emb,BitVec.toNat_setWidth_of_le h] using hh

theorem emb_xor (k : Nat) (x y : BitVec d) : emb k (x ^^^ y) = emb k x ^^^ emb k y := by
  simp [emb]

theorem flat_emb (h : d ≤ k) (f : List (BitVec d)) (hf : FlatN f) : FlatN (f.map (emb k)) := by
  refine ⟨by simpa using hf.1,?_,?_⟩
  · apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun hn he => hn (emb_inj h _ _ he)) hf.2.1
  · intro a ha b hb c hc
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hb
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hc
    exact List.mem_map.mpr ⟨x ^^^ y ^^^ z,hf.2.2 x hx y hy z hz,by rw [emb_xor,emb_xor]⟩

-- For larger boards, every full coloring restricted to a six-subspace has a
-- monochromatic class of at least 31 points, hence contains a three-flat.
theorem ramsey_fullN (d : Nat) (hdim : 6 ≤ d) (s : BoardN d) (hd : DisjointN s) (hf : FullN s) :
    WinsN s ∨ WinsN (swapN s) := by
  have hcolor : ∀ x : BitVec 6, s.a (emb d x) = false ↔ s.b (emb d x) = true := by
    intro x
    constructor
    · intro ha
      cases hb : s.b (emb d x)
      · exact False.elim (hf _ ⟨ha,hb⟩)
      · rfl
    · exact hd _
  let A := (vectors 6).filter (fun x => s.a (emb d x))
  let B := (vectors 6).filter (fun x => s.b (emb d x))
  have hsum : A.length + B.length = 64 := by
    have h := List.length_eq_countP_add_countP (fun x : BitVec 6 => s.a (emb d x)) (l := vectors 6)
    rw [vectors_length,List.countP_eq_length_filter,List.countP_eq_length_filter] at h
    have he : (vectors 6).filter (fun x => !(s.a (emb d x))) = B := by
      unfold B
      congr 1
      funext x
      cases ha : s.a (emb d x) <;> cases hb : s.b (emb d x) <;> simp_all [hcolor]
    change 64 = A.length + ((vectors 6).filter (fun x => !s.a (emb d x))).length at h
    rw [he] at h
    omega
  have findWin (f : BitVec d → Bool) (L : List (BitVec 6)) (hL : L.Nodup) (hlen : 31 ≤ L.length)
      (hc : ∀ x ∈ L, f (emb d x) = true) : ∃ F : List (BitVec d), FlatN F ∧ ∀ x ∈ F, f x = true := by
    let v : Fin 31 → BitVec 6 := fun i => L[i.val]'(by have := i.isLt; omega)
    have hv : ∀ a b, v a = v b → a = b := by
      intro a b he
      exact Fin.ext ((List.Nodup.getElem_inj hL).mp he)
    obtain ⟨F,hF,hsub⟩ := ramsey31 v hv
    refine ⟨F.map (emb d),flat_emb hdim F hF,?_⟩
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    obtain ⟨i,rfl⟩ := hsub y hy
    exact hc _ (List.getElem_mem _)
  by_cases hA : 31 ≤ A.length
  · exact Or.inl (findWin s.a A ((vectors_nodup 6).sublist List.filter_sublist) hA
      (fun x hx => (List.mem_filter.mp hx).2))
  · have hB : 31 ≤ B.length := by omega
    exact Or.inr (findWin s.b B ((vectors_nodup 6).sublist List.filter_sublist) hB
      (fun x hx => (List.mem_filter.mp hx).2))

-- The exact original first-player win predicate in binary dimension d.
def FirstWin (d : Nat) : Prop := StrongWinN (2^d) true (emptyN d)
def SecondWin (d : Nat) : Prop := StrongWinN (2^d) false (emptyN d)
def Draw (d : Nat) : Prop := ¬ FirstWin d ∧ ¬ SecondWin d

theorem first_win_ge6 (d : Nat) (h : 6 ≤ d) : FirstWin d := by
  have hd := no_draw_decisiveN d (ramsey_fullN d h) (2^d) true (emptyN d)
    (empty_disjointN d) (freeCount_leN _) (Or.inl (empty_safeN d))
  exact hd.resolve_right (by simpa [swap_emptyN] using no_second_winN d)

-- Embed a smaller game in the five-board, treating all exterior points as
-- permanently blocked. This is the precise weak-game monotonicity bridge.
def inside5 (d : Nat) (p : Point) : Prop := p.toNat < 2^d
instance (d : Nat) (p : Point) : Decidable (inside5 d p) := inferInstanceAs (Decidable (p.toNat < 2^d))

theorem emb_inside5 (hd : d ≤ 5) (p : BitVec d) : inside5 d (emb 5 p) := by
  change (emb 5 p).toNat < 2^d
  rw [emb,BitVec.toNat_setWidth_of_le hd]
  exact p.isLt

theorem proj_emb5 (hd : d ≤ 5) (p : BitVec d) : (emb 5 p).setWidth d = p := by
  simp [emb,BitVec.setWidth_setWidth_of_le _ hd]

theorem emb_proj5 (hd : d ≤ 5) (p : Point) (hp : inside5 d p) : emb 5 (p.setWidth d) = p := by
  apply BitVec.toNat_inj.mp
  rw [emb,BitVec.toNat_setWidth_of_le hd,BitVec.toNat_setWidth]
  exact Nat.mod_eq_of_lt hp

def lift5 (s : BoardN d) : Board :=
  ⟨fun p => if inside5 d p then s.a (p.setWidth d) else false,
   fun p => if inside5 d p then s.b (p.setWidth d) else true⟩

theorem lift5_free_emb (hd : d ≤ 5) (s : BoardN d) (p : BitVec d) :
    Free (lift5 s) (emb 5 p) ↔ FreeN s p := by
  simp [Free,FreeN,lift5,emb_inside5 hd p,proj_emb5 hd p]

theorem lift5_free (hd : d ≤ 5) (s : BoardN d) (p : Point) (hp : Free (lift5 s) p) :
    ∃ q : BitVec d, emb 5 q = p ∧ FreeN s q := by
  have hin : inside5 d p := by
    apply Classical.byContradiction
    intro hn
    have hb := hp.2
    simp [lift5,hn] at hb
  refine ⟨p.setWidth d,emb_proj5 hd p hin,?_⟩
  have he := (lift5_free_emb hd s (p.setWidth d)).mp
  apply he
  rwa [emb_proj5 hd p hin]

theorem emb_eq_iff5 (hd : d ≤ 5) (p : Point) (q : BitVec d) (hin : inside5 d p) :
    p = emb 5 q ↔ p.setWidth d = q := by
  constructor
  · intro h; rw [h,proj_emb5 hd q]
  · intro h; rw [← h,emb_proj5 hd p hin]

theorem lift5_maker (hd : d ≤ 5) (s : BoardN d) (q : BitVec d) :
    lift5 (makerN s q) = maker (lift5 s) (emb 5 q) := by
  unfold lift5 makerN maker
  congr 1
  funext p
  by_cases hin : inside5 d p
  · simp only [hin,ite_true,emb_eq_iff5 hd p q hin]
  · have hne : p ≠ emb 5 q := fun h => hin (h.symm ▸ emb_inside5 hd q)
    simp [hin,hne]

theorem lift5_breaker (hd : d ≤ 5) (s : BoardN d) (q : BitVec d) :
    lift5 (breakerN s q) = breaker (lift5 s) (emb 5 q) := by
  unfold lift5 breakerN breaker
  congr 1
  funext p
  by_cases hin : inside5 d p
  · simp only [hin,ite_true,emb_eq_iff5 hd p q hin]
  · have hne : p ≠ emb 5 q := fun h => hin (h.symm ▸ emb_inside5 hd q)
    simp [hin,hne]

theorem lift5_wins (hd : d ≤ 5) (s : BoardN d) (hw : WinsN s) : Wins (lift5 s) := by
  obtain ⟨f,hf,ha⟩ := hw
  refine ⟨f.map (emb 5),flat_emb hd f hf,?_⟩
  intro p hp
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  simp [lift5,emb_inside5 hd q,proj_emb5 hd q,ha q hq]

theorem lift5_weak (hd : d ≤ 5) (n : Nat) (m : Bool) (s : BoardN d) (hw : WeakWinN n m s) :
    WeakWin n m (lift5 s) := by
  induction n generalizing m s with
  | zero => exact lift5_wins hd s hw
  | succ n ih =>
    rcases hw with hw | hm
    · exact Or.inl (lift5_wins hd s hw)
    · apply Or.inr
      cases m
      · change (∃ p, FreeN s p) ∧ ∀ p, FreeN s p → WeakWinN n true (breakerN s p) at hm
        change (∃ p, Free (lift5 s) p) ∧ ∀ p, Free (lift5 s) p → WeakWin n true (breaker (lift5 s) p)
        refine ⟨?_,?_⟩
        · obtain ⟨q,hq⟩ := hm.1
          exact ⟨emb 5 q,(lift5_free_emb hd s q).mpr hq⟩
        · intro p hp
          obtain ⟨q,rfl,hq⟩ := lift5_free hd s p hp
          rw [← lift5_breaker hd s q]
          exact ih true _ (hm.2 q hq)
      · change ∃ p, FreeN s p ∧ WeakWinN n false (makerN s p) at hm
        obtain ⟨q,hq,hn⟩ := hm
        change ∃ p, Free (lift5 s) p ∧ WeakWin n false (maker (lift5 s) p)
        refine ⟨emb 5 q,(lift5_free_emb hd s q).mpr hq,?_⟩
        rw [← lift5_maker hd s q]
        exact ih false _ hn

theorem lift5_empty (d : Nat) : lift5 (emptyN d) = subBoard (fun p => decide (inside5 d p)) := by
  unfold lift5 emptyN subBoard
  congr 1 <;> funext p <;> by_cases hp : inside5 d p <;> simp [hp]

theorem no_first_win_le5 (rows : List Node) (h : check flatMasks rows = true) (d : Nat) (hd : d ≤ 5) :
    ¬ FirstWin d := by
  intro hw
  have hweak := lift5_weak hd (2^d) true (emptyN d) (strong_implies_weakN _ _ _ hw)
  rw [lift5_empty] at hweak
  exact certificate_all_subboards rows h _ _ hweak

theorem exact_threshold (rows : List Node) (h : check flatMasks rows = true) (d : Nat) :
    FirstWin d ↔ 6 ≤ d := by
  constructor
  · intro hw
    apply Classical.byContradiction
    intro hn
    exact no_first_win_le5 rows h d (by omega) hw
  · exact first_win_ge6 d

theorem exact_draw_range (rows : List Node) (h : check flatMasks rows = true) (d : Nat) :
    Draw d ↔ d ≤ 5 := by
  constructor
  · intro hd
    apply Classical.byContradiction
    intro hn
    exact hd.1 (first_win_ge6 d (by omega))
  · intro hd
    exact ⟨no_first_win_le5 rows h d hd,no_second_winN d⟩

-- Both thresholds (first winning dimension and eventual winning dimension) are 6.
theorem both_thresholds_six (rows : List Node) (h : check flatMasks rows = true) :
    FirstWin 6 ∧ (∀ d < 6, ¬ FirstWin d) ∧ (∀ d ≥ 6, FirstWin d) := by
  refine ⟨first_win_ge6 6 (by decide),?_,first_win_ge6⟩
  intro d hd
  exact no_first_win_le5 rows h d (by omega)

#print axioms lift5_weak
#print axioms no_first_win_le5
#print axioms exact_threshold
#print axioms exact_draw_range
#print axioms both_thresholds_six
#print axioms no_second_winN
#print axioms no_draw_decisiveN
#print axioms ramsey_fullN
#print axioms first_win_ge6
end Defense120
