import Pair120
namespace Defense120
set_option linter.unusedSimpArgs false

def mateFrom (ps : List (Point × Point)) (x : Point) : Point :=
  match ps with
  | [] => x
  | (p,q)::rest => if x = p then q else if x = q then p else mateFrom rest x

def matchMask (k : Key) (ps : List (Point × Point)) : Bool :=
  points.all fun p => !freeMask k p ||
    let q := mateFrom ps p
    freeMask k q && (q != p) && (mateFrom ps q == p)

def pairCoverMask (fs : List Mask) (k : Key) (ps : List (Point × Point)) (r : Nat) : Bool :=
  fs.all fun f => (f &&& k.2 != 0) || decide (r < pop (f &&& ~~~k.1)) ||
    points.any (fun p => has f p && freeMask k p && has f (mateFrom ps p))

theorem matchMask_sound (k : Key) (ps : List (Point × Point)) (h : matchMask k ps = true) :
    MatchFree (kboard k) (mateFrom ps) := by
  intro p hp
  have hh := List.all_eq_true.mp h p (points_mem p)
  unfold matchMask at h
  change (!freeMask k p || (freeMask k (mateFrom ps p) && (mateFrom ps p != p) && (mateFrom ps (mateFrom ps p) == p))) = true at hh
  rw [(free_iff _ _).mpr hp] at hh
  simp only [Bool.not_true,Bool.false_or,Bool.and_eq_true,bne_iff_ne,beq_iff_eq] at hh
  exact ⟨(free_iff _ _).mp hh.1.1,hh.1.2,hh.2⟩

theorem pairCoverMask_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs)
    (k : Key) (ps : List (Point × Point)) (r : Nat) (h : pairCoverMask fs k ps r = true) :
    PairCover (kboard k) (mateFrom ps) r := by
  intro f hf
  have hh := List.all_eq_true.mp h (bitsOf f) (hc f hf)
  change ((bitsOf f &&& k.2 != 0) || decide (r < pop (bitsOf f &&& ~~~k.1)) ||
    points.any (fun p => has (bitsOf f) p && freeMask k p && has (bitsOf f) (mateFrom ps p))) = true at hh
  rcases Bool.or_eq_true _ _ ▸ hh with hb | hp
  · rcases Bool.or_eq_true _ _ ▸ hb with hb | hm
    · have hn : bitsOf f &&& k.2 ≠ 0 := by simpa using hb
      obtain ⟨p,hp⟩ := mask_nonzero _ hn
      have hp' : has (bitsOf f) p = true ∧ has k.2 p = true := by
        simpa [has,BitVec.getLsbD_and] using hp
      exact Or.inl ⟨p,(has_bitsOf f p).mp hp'.1,hp'.2⟩
    · exact Or.inr (Or.inl (by change r < missing (ofMasks k.1 k.2) f; rw [missing_eq_pop k.1 k.2 f hf.2.1]; simpa using hm))
  · apply Or.inr; apply Or.inr
    obtain ⟨p,_,hp'⟩ := List.any_eq_true.mp hp
    simp only [Bool.and_eq_true] at hp'
    exact ⟨p,(has_bitsOf f p).mp hp'.1.1,(free_iff _ _).mp hp'.1.2,(has_bitsOf f _).mp hp'.2⟩

-- A compressed row uses original T/M/B nodes or an independent fixed-pairing
-- terminal P (Maker to move) / Q (Breaker to move, one initial blocker).
structure PairRow where
  node : Node
  ps : List (Point × Point)
  first : Point
  deriving Repr

def pkeys (rows : List PairRow) : Std.HashSet Key := keys (rows.map PairRow.node)

def pairKey (k : Key) (p : Point) : Key := (k.1,k.2 ||| oneBit p)

def pairTerminalOK (fs : List Mask) (r : PairRow) : Bool :=
  let k := r.node.key
  let n := remaining k
  if r.node.tag == 3 then
    legal k && turn k && (n % 2 == 0) && r.node.edges.isEmpty &&
      matchMask k r.ps && pairCoverMask fs k r.ps (n/2)
  else
    legal k && !turn k && (n % 2 == 1) && r.node.edges.isEmpty && freeMask k r.first &&
      matchMask (pairKey k r.first) r.ps && pairCoverMask fs (pairKey k r.first) r.ps (n/2)

def pairNodeOK (fs : List Mask) (ks : Std.HashSet Key) (r : PairRow) : Bool :=
  if r.node.tag == 3 || r.node.tag == 4 then pairTerminalOK fs r
  else r.ps.isEmpty && nodeOK fs ks r.node

def checkPair (fs : List Mask) (rows : List PairRow) : Bool :=
  let ks := pkeys rows
  ks.contains (0,0) && rows.all (pairNodeOK fs ks)

theorem pairTerminal_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs)
    (row : PairRow) (h : pairTerminalOK fs row = true) :
    Defense (remaining row.node.key) (turn row.node.key) (kboard row.node.key) := by
  unfold pairTerminalOK at h
  dsimp only at h
  by_cases ht : row.node.tag == 3
  · simp only [ht,ite_true,Bool.and_eq_true,beq_iff_eq] at h
    obtain ⟨⟨⟨⟨⟨hl,hm⟩,hn⟩,_⟩,hmatch⟩,hcover⟩ := h
    rw [hm]
    have hp := pairing_defense (remaining row.node.key/2) (kboard row.node.key) (mateFrom row.ps)
      (legal_disjoint _ hl) (matchMask_sound _ _ hmatch) (pairCoverMask_sound fs hc _ _ _ hcover)
    have he : 2*(remaining row.node.key/2) = remaining row.node.key := by omega
    rw [he] at hp; exact hp
  · simp only [ht, Bool.false_eq_true, ite_false, Bool.and_eq_true, Bool.not_eq_true, beq_iff_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨hl,hm⟩,hn⟩,_⟩,hfree⟩,hmatch⟩,hcover⟩ := h
    have hf := (free_iff _ _).mp hfree
    have hd := breaker_disjoint (legal_disjoint _ hl) hf
    have hboard : kboard (pairKey row.node.key row.first) = breaker (kboard row.node.key) row.first := board_breaker _ _ _
    have hmate := matchMask_sound _ _ hmatch
    have hc' := pairCoverMask_sound fs hc _ _ _ hcover
    rw [hboard] at hmate hc'
    have hp := pairing_defense (remaining row.node.key/2) _ _ hd hmate hc'
    have hs : Safe (kboard row.node.key) := pair_cover_safe (s := breaker (kboard row.node.key) row.first) hd hc'
    have he : remaining row.node.key = 2*(remaining row.node.key/2)+1 := by omega
    -- Preserve the quotient expression in hp while exposing the outer successor.
    let j := remaining row.node.key/2
    change remaining row.node.key = 2*j+1 at he
    change Defense (2*j) true (breaker (kboard row.node.key) row.first) at hp
    have hm' : turn row.node.key = false := by simpa using hm
    rw [hm',he]
    exact ⟨hs,Or.inr ⟨row.first,hf,hp⟩⟩

theorem certificate_with_shortcuts (C : Nat → Bool → Board → Prop)
    (h : ∀ n m s, C n m s → Defense n m s ∨ LocalOK C n m s) :
    ∀ n m s, C n m s → Defense n m s := by
  intro n
  induction n with
  | zero => intro m s hc; rcases h 0 m s hc with hd | hl; exact hd; exact hl.2.1
  | succ n ih =>
    intro m s hc
    rcases h (n+1) m s hc with hd | hl
    · exact hd
    obtain ⟨hdis,hs,ht | he⟩ := hl
    · exact terminal_defense (n+1) m s hdis ht
    · refine ⟨hs,?_⟩
      cases m
      · change (∀ p, ¬ Free s p) ∨ ∃ p, Free s p ∧ ∃ g : AffinePerm, C n true (pull g (breaker s p)) at he
        change (∀ p, ¬ Free s p) ∨ ∃ p, Free s p ∧ Defense n true (breaker s p)
        rcases he with he | ⟨p,hp,g,hc⟩
        · exact Or.inl he
        · exact Or.inr ⟨p,hp,defense_unpull n true _ g (ih _ _ hc)⟩
      · change ∀ p, Free s p → ∃ g : AffinePerm, C n false (pull g (maker s p)) at he
        intro p hp
        obtain ⟨g,hc⟩ := he p hp
        exact defense_unpull n false _ g (ih _ _ hc)

theorem checkPair_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs)
    (rows : List PairRow) (h : checkPair fs rows = true) : Defense 32 true (ofMasks 0 0) := by
  unfold checkPair at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hr,ha⟩ := h
  apply certificate_with_shortcuts (InCert (rows.map PairRow.node))
  · intro n m s hi
    obtain ⟨row,hr,h1,h2,h3⟩ := hi
    obtain ⟨r,hr',he⟩ := List.mem_map.mp hr
    subst row
    rw [h1,h2,h3]
    have hok := List.all_eq_true.mp ha r hr'
    unfold pairNodeOK at hok
    by_cases ht : r.node.tag == 3 || r.node.tag == 4
    · simp only [ht,ite_true] at hok
      exact Or.inl (pairTerminal_sound fs hc r hok)
    · simp only [ht,Bool.false_eq_true,ite_false,Bool.and_eq_true] at hok
      exact Or.inr (nodeOK_sound fs hc (rows.map PairRow.node) r.node hok.2)
  · obtain ⟨row,hm,he⟩ := key_sound (rows.map PairRow.node) (0,0) hr
    refine ⟨row,hm,?_,?_,?_⟩
    · rw [he]; decide
    · rw [he]; decide
    · rw [he]; rfl

theorem exact_pair_defense (rows : List PairRow) (h : checkPair flatMasks rows = true) :
    Defense 32 true (ofMasks 0 0) := checkPair_sound flatMasks flatMasks_complete rows h

theorem threshold_of_defense (h : Defense 32 true empty) (d : Nat) : FirstWin d ↔ 6 ≤ d := by
  constructor
  · intro hw
    apply Classical.byContradiction
    intro hn
    have hd : d ≤ 5 := by omega
    have hweak := lift5_weak hd (2^d) true (emptyN d) (strong_implies_weakN _ _ _ hw)
    rw [lift5_empty] at hweak
    exact defense_all_subboards h _ _ hweak
  · exact first_win_ge6 d

theorem exact_pair_threshold (rows : List PairRow) (h : checkPair flatMasks rows = true) (d : Nat) :
    FirstWin d ↔ 6 ≤ d := threshold_of_defense (exact_pair_defense rows h) d

theorem exact_pair_draw (rows : List PairRow) (h : checkPair flatMasks rows = true) (d : Nat) :
    Draw d ↔ d ≤ 5 := by
  constructor
  · intro hd
    apply Classical.byContradiction
    intro hn
    exact hd.1 ((exact_pair_threshold rows h d).mpr (by omega))
  · intro hd
    refine ⟨?_,no_second_winN d⟩
    intro hw
    have := (exact_pair_threshold rows h d).mp hw
    omega

#print axioms matchMask_sound
#print axioms pairCoverMask_sound
#print axioms pairTerminal_sound
#print axioms certificate_with_shortcuts
#print axioms checkPair_sound
#print axioms exact_pair_defense
#print axioms exact_pair_threshold
#print axioms exact_pair_draw
end Defense120
