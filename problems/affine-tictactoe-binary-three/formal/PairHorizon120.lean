import PairGame120
namespace Defense120
set_option linter.unusedSimpArgs false

def HInCert (rows : List Node) (floor : Nat) (n : Nat) (m : Bool) (s : Board) : Prop :=
  ∃ row ∈ rows, n = remaining row.key - floor ∧ m = turn row.key ∧ s = kboard row.key

theorem horizon_edge_sound (rows : List Node) (floor : Nat) (k : Key) (e : Edge)
    (hf : floor < remaining k) (h : edgeOK (keys rows) k e = true) :
    Free (kboard k) e.p ∧ ∃ g : AffinePerm,
      HInCert rows floor (remaining k - floor - 1) (!turn k)
        (pull g (if turn k then maker (kboard k) e.p else breaker (kboard k) e.p)) := by
  obtain ⟨hp,g,row,hr,hn,hm,hs⟩ := edgeOK_sound rows k e h
  exact ⟨hp,g,row,hr,by omega,hm,hs⟩

theorem rootHInCert (rows : List Node) (floor : Nat) (h : (keys rows).contains (0,0) = true) :
    HInCert rows floor (32-floor) true empty := by
  obtain ⟨row,hr,he⟩ := key_sound rows (0,0) h
  refine ⟨row,hr,?_,?_,?_⟩
  · rw [he]; rfl
  · rw [he]; decide
  · rw [he]; rfl

def upperNodeOK (fs : List Mask) (ks : Std.HashSet Key) (r : PairRow) : Bool :=
  decide (10 < remaining r.node.key) &&
  if r.node.tag == 4 then pairTerminalOK fs r
  else (r.node.tag == 1 || r.node.tag == 2) && r.ps.isEmpty && nodeOK fs ks r.node

def upperCheck (fs : List Mask) (rows : List PairRow) : Bool :=
  let ks := pkeys rows
  ks.contains (0,0) && rows.all (upperNodeOK fs ks)

theorem Q_force (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs) (row : PairRow)
    (hf : 10 < remaining row.node.key) (ht : row.node.tag = 4) (h : pairTerminalOK fs row = true) :
    ForcePair 5 (remaining row.node.key-10) (turn row.node.key) (kboard row.node.key) := by
  unfold pairTerminalOK at h
  simp only [ht,beq_iff_eq,show (4:Nat) ≠ 3 by decide,false_and,ite_false,Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨hl,hm⟩,hn⟩,_⟩,hfree⟩,hmatch⟩,hcover⟩ := h
  have hn' : remaining row.node.key % 2 = 1 := by simpa using hn
  have hm' : turn row.node.key = false := by simpa using hm
  have hp := (free_iff _ _).mp hfree
  have hd := breaker_disjoint (legal_disjoint _ hl) hp
  have hboard : kboard (pairKey row.node.key row.first) = breaker (kboard row.node.key) row.first := board_breaker _ _ _
  have hmate := matchMask_sound _ _ hmatch
  have hc' := pairCoverMask_sound fs hc _ _ _ hcover
  rw [hboard] at hmate hc'
  let t := (remaining row.node.key-11)/2
  have hr : remaining row.node.key/2 = 5+t := by dsimp [t]; omega
  have he : remaining row.node.key-10 = 2*t+1 := by dsimp [t]; omega
  rw [hm',he]
  refine ⟨pair_cover_safe (s := breaker (kboard row.node.key) row.first) hd hc',⟨row.first,hp,?_⟩⟩
  apply pairing_force 5 t _ _ hd hmate
  rw [← hr]; exact hc'

theorem upperCheck_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs)
    (rows : List PairRow) (h : upperCheck fs rows = true) : ForcePair 5 22 true empty := by
  unfold upperCheck at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hroot,hall⟩ := h
  have main : ∀ n m s, HInCert (rows.map PairRow.node) 10 n m s → ForcePair 5 n m s := by
    intro n
    induction n with
    | zero =>
      intro m s hi
      obtain ⟨row,hr,hn,_,_⟩ := hi
      obtain ⟨r,hr',rfl⟩ := List.mem_map.mp hr
      have hok := List.all_eq_true.mp hall r hr'
      unfold upperNodeOK at hok
      simp only [Bool.and_eq_true] at hok
      have hf : 10 < remaining r.node.key := by simpa using hok.1
      omega
    | succ n ih =>
      intro m s hi
      obtain ⟨row,hr,hn,hm,hs⟩ := hi
      obtain ⟨r,hr',rfl⟩ := List.mem_map.mp hr
      rw [hm,hs]
      have hok := List.all_eq_true.mp hall r hr'
      unfold upperNodeOK at hok
      simp only [Bool.and_eq_true] at hok
      obtain ⟨hf,hkind⟩ := hok
      have hf' : 10 < remaining r.node.key := by simpa using hf
      by_cases htag : r.node.tag = 4
      · have ht : (r.node.tag == 4) = true := by simpa using htag
        simp only [ht,ite_true] at hkind
        rw [hn]
        exact Q_force fs hc r hf' htag hkind
      · have ht : (r.node.tag == 4) = false := by simpa using htag
        simp only [ht,Bool.false_eq_true,ite_false,Bool.and_eq_true] at hkind
        obtain ⟨⟨htags,_⟩,hnode⟩ := hkind
        have hne : (r.node.tag == 0) = false := by
          rcases Bool.or_eq_true _ _ ▸ htags with h1 | h2 <;> simp_all
        unfold nodeOK at hnode
        simp only [Bool.and_eq_true] at hnode
        obtain ⟨⟨_,hsafe⟩,hk⟩ := hnode
        refine ⟨safeMask_sound fs hc _ _ hsafe,?_⟩
        unfold kindOK at hk
        simp only [hne,Bool.false_eq_true,ite_false,Bool.and_eq_true,decide_eq_true_eq] at hk
        obtain ⟨⟨⟨_,hedges⟩,_⟩,hbranch⟩ := hk
        unfold branchOK at hbranch
        cases ht' : turn r.node.key
        · simp only [ht',Bool.false_eq_true,ite_false,Bool.and_eq_true,beq_iff_eq] at hbranch
          obtain ⟨e,he⟩ := one_edge r.node.edges hbranch.2
          obtain ⟨hp,g,hi⟩ := horizon_edge_sound (rows.map PairRow.node) 10 r.node.key e hf' (List.all_eq_true.mp hedges e he)
          have heq : remaining r.node.key - 10 - 1 = n := by omega
          simp only [ht',Bool.not_false,Bool.false_eq_true,ite_false,heq] at hi
          exact ⟨e.p,hp,force_unpull 5 n true _ g (ih _ _ hi)⟩
        · simp only [ht',ite_true,Bool.and_eq_true,beq_iff_eq] at hbranch
          intro p hp
          obtain ⟨e,he,hep⟩ := covered_sound r.node.key r.node.edges hbranch.2 p hp
          obtain ⟨_,g,hi⟩ := horizon_edge_sound (rows.map PairRow.node) 10 r.node.key e hf' (List.all_eq_true.mp hedges e he)
          have heq : remaining r.node.key - 10 - 1 = n := by omega
          simp only [ht',Bool.not_true,ite_true,heq,hep] at hi
          exact force_unpull 5 n false _ g (ih _ _ hi)
  exact main 22 true empty (rootHInCert (rows.map PairRow.node) 10 hroot)

theorem winsMask_sound (fs : List Mask) (hc : ∀ f ∈ fs, ∃ l, Flat l ∧ bitsOf l = f)
    (k : Key) (h : safeMask fs k.1 = false) : Wins (kboard k) := by
  obtain ⟨f,hf,hm⟩ := List.all_eq_false.mp h
  obtain ⟨l,hl,rfl⟩ := hc f hf
  have he : bitsOf l &&& k.1 = bitsOf l := by simpa using hm
  refine ⟨l,hl,?_⟩
  intro p hp
  have hb := (has_bitsOf l p).mpr hp
  have hh := congrArg (fun m => has m p) he
  change has k.1 p = true
  change (bitsOf l &&& k.1).getLsbD p.toNat = _ at hh
  rw [BitVec.getLsbD_and] at hh
  change (has (bitsOf l) p && has k.1 p) = has (bitsOf l) p at hh
  simpa [hb] using hh

def lowerNodeOK (fs : List Mask) (ks : Std.HashSet Key) (row : Node) : Bool :=
  legal row.key && decide (12 ≤ remaining row.key) &&
  if row.tag == 5 then row.edges.isEmpty && !safeMask fs row.key.1
  else if row.tag == 6 then row.edges.isEmpty && (remaining row.key == 12) && turn row.key && !pairingPossible fs row.key 6
  else decide (12 < remaining row.key) && row.edges.all (edgeOK ks row.key) &&
    (if turn row.key then row.tag == 1 && row.edges.length == 1 else row.tag == 2 && covered row.key row.edges)

def lowerCheck (fs : List Mask) (rows : List Node) : Bool :=
  let ks := keys rows
  ks.contains (0,0) && rows.all (lowerNodeOK fs ks)

theorem lowerCheck_sound (fs : List Mask) (hc : ∀ f ∈ fs, ∃ l, Flat l ∧ bitsOf l = f)
    (rows : List Node) (h : lowerCheck fs rows = true) : AvoidPair 6 20 true empty := by
  unfold lowerCheck at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hroot,hall⟩ := h
  have main : ∀ n m s, HInCert rows 12 n m s → AvoidPair 6 n m s := by
    intro n
    induction n with
    | zero =>
      intro m s hi
      obtain ⟨row,hr,hn,hm,hs⟩ := hi
      rw [hs]
      have hok := List.all_eq_true.mp hall row hr
      unfold lowerNodeOK at hok
      simp only [Bool.and_eq_true] at hok
      obtain ⟨⟨hl,hf⟩,ht⟩ := hok
      have hf' : 12 ≤ remaining row.key := by simpa using hf
      by_cases h5 : row.tag == 5
      · simp only [h5,ite_true,Bool.and_eq_true] at ht
        exact wins_noPair _ 6 (legal_disjoint _ hl) (winsMask_sound fs hc _ (by simpa using ht.2))
      · simp only [h5,Bool.false_eq_true,ite_false] at ht
        by_cases h6 : row.tag == 6
        · simp only [h6,ite_true,Bool.and_eq_true] at ht
          intro mate hmatch hcover
          have hp := pairingPossible_complete fs hc row.key 6 mate hmatch hcover
          have hn' : pairingPossible fs row.key 6 = false := by simpa using ht.2
          rw [hn'] at hp; contradiction
        · simp only [h6,Bool.false_eq_true,ite_false,Bool.and_eq_true] at ht
          have hp : 12 < remaining row.key := by simpa using ht.1.1
          omega
    | succ n ih =>
      intro m s hi
      obtain ⟨row,hr,hn,hm,hs⟩ := hi
      rw [hm,hs]
      have hok := List.all_eq_true.mp hall row hr
      unfold lowerNodeOK at hok
      simp only [Bool.and_eq_true] at hok
      obtain ⟨⟨hl,hf⟩,ht⟩ := hok
      have hf' : 12 ≤ remaining row.key := by simpa using hf
      by_cases h5 : row.tag == 5
      · simp only [h5,ite_true,Bool.and_eq_true] at ht
        exact Or.inl (winsMask_sound fs hc _ (by simpa using ht.2))
      · simp only [h5,Bool.false_eq_true,ite_false] at ht
        by_cases h6 : row.tag == 6
        · simp only [h6,ite_true,Bool.and_eq_true,beq_iff_eq] at ht
          have he := ht.1.1.2
          omega
        · simp only [h6,Bool.false_eq_true,ite_false,Bool.and_eq_true] at ht
          obtain ⟨⟨hf'',hedges⟩,hbranch⟩ := ht
          have hf''' : 12 < remaining row.key := by simpa using hf''
          have heq : remaining row.key - 12 - 1 = n := by omega
          apply Or.inr
          cases ht' : turn row.key
          · simp only [ht',Bool.false_eq_true,ite_false,Bool.and_eq_true] at hbranch
            intro p hp
            obtain ⟨e,he,hep⟩ := covered_sound row.key row.edges hbranch.2 p hp
            obtain ⟨_,g,hi⟩ := horizon_edge_sound rows 12 row.key e hf''' (List.all_eq_true.mp hedges e he)
            simp only [ht',Bool.not_false,Bool.false_eq_true,ite_false,heq,hep] at hi
            exact avoid_unpull 6 n true _ g (ih _ _ hi)
          · simp only [ht',ite_true,Bool.and_eq_true,beq_iff_eq] at hbranch
            obtain ⟨e,he⟩ := one_edge row.edges hbranch.2
            obtain ⟨hp,g,hi⟩ := horizon_edge_sound rows 12 row.key e hf''' (List.all_eq_true.mp hedges e he)
            simp only [ht',Bool.not_true,ite_true,heq] at hi
            exact ⟨e.p,hp,avoid_unpull 6 n false _ g (ih _ _ hi)⟩
  exact main 20 true empty (rootHInCert rows 12 hroot)

theorem pairing_switch_sharp (upper : List PairRow) (lower : List Node)
    (hu : upperCheck flatMasks upper = true) (hl : lowerCheck flatMasks lower = true) :
    ForcePair 5 22 true empty ∧ ¬ ForcePair 6 20 true empty := by
  refine ⟨upperCheck_sound flatMasks flatMasks_complete upper hu,?_⟩
  intro hf
  exact force_not_avoid 6 20 true empty hf (lowerCheck_sound flatMasks flatMasks_sound lower hl)

-- A pairing achieved at an earlier complete round can be retained by
-- following its mates until the later horizon. The parity condition says
-- the first horizon ends on Maker's turn.
theorem force_extend (r t n : Nat) (m : Bool) (s : Board)
    (hd : Disjoint s) (h : ForcePair (r+t) n m s)
    (hp : m = decide (n % 2 = 0)) : ForcePair r (n+2*t) m s := by
  induction n generalizing m s with
  | zero =>
    have hm : m = true := by simpa using hp
    obtain ⟨_,mate,hmatch,hcover⟩ := h
    simpa [hm] using pairing_force r t s mate hd hmatch hcover
  | succ n ih =>
    have he : n+1+2*t = (n+2*t)+1 := by omega
    rw [he]
    refine ⟨h.1,?_⟩
    cases m
    · obtain ⟨p,hp',hf⟩ := h.2
      refine ⟨p,hp',ih true _ (breaker_disjoint hd hp') hf ?_⟩
      have hn : (n+1)%2 ≠ 0 := by simpa [eq_comm] using hp
      have he : n%2 = 0 := by omega
      simp [he]
    · intro p hp'
      refine ih false _ (maker_disjoint hd hp') (h.2 p hp') ?_
      have hn : (n+1)%2 = 0 := by simpa [eq_comm] using hp
      have he : n%2 ≠ 0 := by omega
      simp [he]

theorem pairing_switch_exact_minimum (upper : List PairRow) (lower : List Node)
    (hu : upperCheck flatMasks upper = true) (hl : lowerCheck flatMasks lower = true) :
    ForcePair 5 22 true empty ∧ ∀ k ≤ 10, ¬ ForcePair (16-k) (2*k) true empty := by
  obtain ⟨h11,h10⟩ := pairing_switch_sharp upper lower hu hl
  refine ⟨h11,?_⟩
  intro k hk hf
  have he : 6+(10-k) = 16-k := by omega
  have hf' : ForcePair (6+(10-k)) (2*k) true empty := by rw [he]; exact hf
  have hn := force_extend 6 (10-k) (2*k) true empty empty_disjoint hf' (by simp)
  have he' : 2*k+2*(10-k) = 20 := by omega
  rw [he'] at hn
  exact h10 hn

#print axioms force_extend
#print axioms pairing_switch_exact_minimum
#print axioms upperCheck_sound
#print axioms lowerCheck_sound
#print axioms pairing_switch_sharp
end Defense120
