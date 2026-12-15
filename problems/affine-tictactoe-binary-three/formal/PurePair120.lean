import PairHorizon120
namespace Defense120
set_option linter.unusedSimpArgs false

def pureUpperNodeOK (fs : List Mask) (ks : Std.HashSet Key) (r : PairRow) : Bool :=
  decide (10 < remaining r.node.key) &&
  if r.node.tag == 4 then pairTerminalOK fs r &&
    pairCoverMask fs (pairKey r.node.key r.first) r.ps (8+(remaining r.node.key-11)/2)
  else (r.node.tag == 1 || r.node.tag == 2) && r.ps.isEmpty && nodeOK fs ks r.node

def pureUpperCheck (fs : List Mask) (rows : List PairRow) : Bool :=
  let ks := pkeys rows
  ks.contains (0,0) && rows.all (pureUpperNodeOK fs ks)

theorem pureQ_force (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs) (row : PairRow)
    (hf : 10 < remaining row.node.key) (ht : row.node.tag = 4) (h : pairTerminalOK fs row = true)
    (hcPure : pairCoverMask fs (pairKey row.node.key row.first) row.ps (8+(remaining row.node.key-11)/2) = true) :
    ForcePair 8 (remaining row.node.key-10) (turn row.node.key) (kboard row.node.key) := by
  unfold pairTerminalOK at h
  simp only [ht,beq_iff_eq,show (4:Nat) ≠ 3 by decide,false_and,ite_false,Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨hl,hm⟩,hn⟩,_⟩,hfree⟩,hmatch⟩,_⟩ := h
  have hn' : remaining row.node.key % 2 = 1 := by simpa using hn
  have hm' : turn row.node.key = false := by simpa using hm
  have hp := (free_iff _ _).mp hfree
  have hd := breaker_disjoint (legal_disjoint _ hl) hp
  have hboard : kboard (pairKey row.node.key row.first) = breaker (kboard row.node.key) row.first := board_breaker _ _ _
  have hmate := matchMask_sound _ _ hmatch
  have hc' := pairCoverMask_sound fs hc _ _ _ hcPure
  rw [hboard] at hmate hc'
  let t := (remaining row.node.key-11)/2
  have he : remaining row.node.key-10 = 2*t+1 := by dsimp [t]; omega
  rw [hm',he]
  refine ⟨pair_cover_safe (s := breaker (kboard row.node.key) row.first) hd hc',⟨row.first,hp,?_⟩⟩
  exact pairing_force 8 t _ _ hd hmate hc'

theorem pureUpperCheck_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs)
    (rows : List PairRow) (h : pureUpperCheck fs rows = true) : ForcePair 8 22 true empty := by
  unfold pureUpperCheck at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hroot,hall⟩ := h
  have main : ∀ n m s, HInCert (rows.map PairRow.node) 10 n m s → ForcePair 8 n m s := by
    intro n
    induction n with
    | zero =>
      intro m s hi
      obtain ⟨row,hr,hn,_,_⟩ := hi
      obtain ⟨r,hr',rfl⟩ := List.mem_map.mp hr
      have hok := List.all_eq_true.mp hall r hr'
      unfold pureUpperNodeOK at hok
      simp only [Bool.and_eq_true] at hok
      have hf : 10 < remaining r.node.key := by simpa using hok.1
      omega
    | succ n ih =>
      intro m s hi
      obtain ⟨row,hr,hn,hm,hs⟩ := hi
      obtain ⟨r,hr',rfl⟩ := List.mem_map.mp hr
      rw [hm,hs]
      have hok := List.all_eq_true.mp hall r hr'
      unfold pureUpperNodeOK at hok
      simp only [Bool.and_eq_true] at hok
      obtain ⟨hf,hkind⟩ := hok
      have hf' : 10 < remaining r.node.key := by simpa using hf
      by_cases htag : r.node.tag = 4
      · have ht : (r.node.tag == 4) = true := by simpa using htag
        simp only [ht,ite_true,Bool.and_eq_true] at hkind
        rw [hn]
        exact pureQ_force fs hc r hf' htag hkind.1 hkind.2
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
          exact ⟨e.p,hp,force_unpull 8 n true _ g (ih _ _ hi)⟩
        · simp only [ht',ite_true,Bool.and_eq_true,beq_iff_eq] at hbranch
          intro p hp
          obtain ⟨e,he,hep⟩ := covered_sound r.node.key r.node.edges hbranch.2 p hp
          obtain ⟨_,g,hi⟩ := horizon_edge_sound (rows.map PairRow.node) 10 r.node.key e hf' (List.all_eq_true.mp hedges e he)
          have heq : remaining r.node.key - 10 - 1 = n := by omega
          simp only [ht',Bool.not_true,ite_true,heq,hep] at hi
          exact force_unpull 8 n false _ g (ih _ _ hi)
  exact main 22 true empty (rootHInCert (rows.map PairRow.node) 10 hroot)

theorem pureCover_any {s : Board} {mate : Point → Point} (h : PairCover s mate 8) (r : Nat) : PairCover s mate r := by
  intro f hf
  rcases h f hf with hb | hm | hp
  · exact Or.inl hb
  · have hb : missing s f ≤ 8 := by
      rw [← hf.1]
      exact List.countP_le_length
    omega
  · exact Or.inr (Or.inr hp)

theorem pureForce_any (r n : Nat) (m : Bool) (s : Board) (h : ForcePair 8 n m s) : ForcePair r n m s := by
  induction n generalizing m s with
  | zero =>
    obtain ⟨hs,mate,hm,hc⟩ := h
    exact ⟨hs,mate,hm,pureCover_any hc r⟩
  | succ n ih =>
    refine ⟨h.1,?_⟩
    cases m
    · obtain ⟨p,hp,hf⟩ := h.2
      exact ⟨p,hp,ih true _ hf⟩
    · intro p hp
      exact ih false _ (h.2 p hp)

theorem pure_pairing_switch_exact_minimum (upper : List PairRow) (lower : List Node)
    (hu : pureUpperCheck flatMasks upper = true) (hl : lowerCheck flatMasks lower = true) :
    ForcePair 8 22 true empty ∧ ∀ k ≤ 10, ¬ ForcePair 8 (2*k) true empty := by
  have h8 := pureUpperCheck_sound flatMasks flatMasks_complete upper hu
  refine ⟨h8,?_⟩
  intro k hk hf
  have he := pureForce_any (16-k) (2*k) true empty hf
  have e : 6+(10-k) = 16-k := by omega
  rw [← e] at he
  have h10 := force_extend 6 (10-k) (2*k) true empty empty_disjoint he (by simp)
  have en : 2*k+2*(10-k) = 20 := by omega
  rw [en] at h10
  exact force_not_avoid 6 20 true empty h10 (lowerCheck_sound flatMasks flatMasks_sound lower hl)

#print axioms pureUpperCheck_sound
#print axioms pureCover_any
#print axioms pure_pairing_switch_exact_minimum
end Defense120
