import Mask120
namespace Defense120
set_option linter.unusedSimpArgs false
abbrev Key := Mask × Mask

structure Edge where
  p : Point
  trans : Nat
  deriving Repr

structure Node where
  key : Key
  tag : Nat -- T=0, M=1, B=2
  edges : List Edge
  deriving Repr

def kboard (k : Key) : Board := ofMasks k.1 k.2
def remaining (k : Key) : Nat := 32 - pop (k.1 ||| k.2)
def turn (k : Key) : Bool := pop k.1 == pop k.2
def freeMask (k : Key) (p : Point) : Bool := !has k.1 p && !has k.2 p

def legal (k : Key) : Bool :=
  (k.1 &&& k.2 == 0) && (pop k.1 == pop k.2 || pop k.1 == pop k.2 + 1) &&
  decide (pop k.1 ≤ 16) && decide (pop k.2 ≤ 16)

def rawChild (k : Key) (p : Point) : Key :=
  if turn k then (k.1 ||| oneBit p,k.2) else (k.1,k.2 ||| oneBit p)

def child (k : Key) (e : Edge) : Key :=
  let r := rawChild k e.p
  (pullMask (packedMap e.trans) r.1, pullMask (packedMap e.trans) r.2)

def keys (rows : List Node) : Std.HashSet Key := Std.HashSet.ofList (rows.map Node.key)

def edgeOK (ks : Std.HashSet Key) (k : Key) (e : Edge) : Bool :=
  let c := child k e
  freeMask k e.p && decide (e.trans < 2^30) &&
  decide ((points.map (packedMap e.trans)).Nodup) &&
  ks.contains c && (remaining c + 1 == remaining k) && (turn c == !turn k)

def covered (k : Key) (es : List Edge) : Bool :=
  points.all fun p => !freeMask k p || es.any (fun e => e.p == p)

def branchOK (row : Node) : Bool :=
  if turn row.key then row.tag == 1 && covered row.key row.edges
  else row.tag == 2 && row.edges.length == 1

def kindOK (fs : List Mask) (ks : Std.HashSet Key) (row : Node) : Bool :=
  if row.tag == 0 then row.edges.isEmpty && terminalMask fs row.key.1 row.key.2 (makerTurns (remaining row.key) (turn row.key))
  else decide (0 < remaining row.key) && row.edges.all (edgeOK ks row.key) &&
    decide ((row.edges.map Edge.p).Nodup) && branchOK row

def nodeOK (fs : List Mask) (ks : Std.HashSet Key) (row : Node) : Bool :=
  legal row.key && safeMask fs row.key.1 && kindOK fs ks row

def check (fs : List Mask) (rows : List Node) : Bool :=
  let ks := keys rows
  ks.contains (0,0) && rows.all (nodeOK fs ks)

def InCert (rows : List Node) (n : Nat) (m : Bool) (s : Board) : Prop :=
  ∃ row ∈ rows, n = remaining row.key ∧ m = turn row.key ∧ s = kboard row.key

theorem key_sound (rows : List Node) (k : Key) (h : (keys rows).contains k = true) :
    ∃ row ∈ rows, row.key = k := by
  unfold keys at h
  rw [Std.HashSet.contains_ofList,List.contains_iff_mem] at h
  exact List.mem_map.mp h

theorem free_iff (k : Key) (p : Point) : freeMask k p = true ↔ Free (kboard k) p := by
  simp [freeMask,Free,kboard,ofMasks]

theorem legal_disjoint (k : Key) (h : legal k = true) : Disjoint (kboard k) := by
  unfold legal at h
  simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  exact disjointMask_sound _ _ h.1.1.1

theorem rawChild_board (k : Key) (p : Point) :
    kboard (rawChild k p) = if turn k then maker (kboard k) p else breaker (kboard k) p := by
  unfold rawChild kboard
  split
  · exact board_maker _ _ _
  · exact board_breaker _ _ _

theorem child_board (k : Key) (e : Edge) (h : (points.map (packedMap e.trans)).Nodup) :
    kboard (child k e) = pull (packedPerm e.trans h) (kboard (rawChild k e.p)) := by
  unfold kboard child
  exact board_pull (packedPerm e.trans h) _ _

theorem edgeOK_sound (rows : List Node) (k : Key) (e : Edge)
    (h : edgeOK (keys rows) k e = true) :
    Free (kboard k) e.p ∧ ∃ g : AffinePerm,
      InCert rows (remaining k - 1) (!turn k)
        (pull g (if turn k then maker (kboard k) e.p else breaker (kboard k) e.p)) := by
  unfold edgeOK at h
  dsimp only at h
  simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨hf,_⟩,hp⟩,hk⟩,hn⟩,ht⟩ := h
  refine ⟨(free_iff _ _).mp hf,packedPerm e.trans hp,?_⟩
  obtain ⟨row,hr,he⟩ := key_sound rows (child k e) hk
  refine ⟨row,hr,?_,?_,?_⟩
  · rw [he]; omega
  · rw [he,ht]
  · rw [he,child_board k e hp,rawChild_board]

theorem covered_sound (k : Key) (es : List Edge) (h : covered k es = true) (p : Point)
    (hf : Free (kboard k) p) : ∃ e ∈ es, e.p = p := by
  have h' := List.all_eq_true.mp h p (points_mem p)
  change (!freeMask k p || es.any (fun e => e.p == p)) = true at h'
  rw [(free_iff _ _).mpr hf] at h'
  simp at h'
  exact h'

theorem one_edge (es : List Edge) (h : es.length = 1) : ∃ e, e ∈ es := by
  cases es with
  | nil => simp at h
  | cons e es => exact ⟨e,by simp⟩

theorem nodeOK_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs)
    (rows : List Node) (row : Node) (h : nodeOK fs (keys rows) row = true) :
    LocalOK (InCert rows) (remaining row.key) (turn row.key) (kboard row.key) := by
  unfold nodeOK at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨hl,hs⟩,hk⟩ := h
  refine ⟨legal_disjoint _ hl,safeMask_sound fs hc _ _ hs,?_⟩
  unfold kindOK at hk
  by_cases ht : row.tag == 0
  · simp only [ht,ite_true,Bool.and_eq_true] at hk
    exact Or.inl (terminalMask_sound fs hc _ _ _ hk.2)
  · simp only [ht,ite_false] at hk
    change (decide (0 < remaining row.key) && row.edges.all (edgeOK (keys rows) row.key) &&
      decide ((row.edges.map Edge.p).Nodup) && branchOK row) = true at hk
    simp only [Bool.and_eq_true,decide_eq_true_eq] at hk
    obtain ⟨⟨⟨hr,he⟩,_⟩,hkind⟩ := hk
    unfold branchOK at hkind
    cases hn : remaining row.key with
    | zero => omega
    | succ n =>
      apply Or.inr
      cases hm : turn row.key
      · simp only [hm,Bool.false_eq_true,ite_false,Bool.and_eq_true,beq_iff_eq] at hkind
        obtain ⟨e,hem⟩ := one_edge row.edges hkind.2
        obtain ⟨hf,g,hi⟩ := edgeOK_sound rows row.key e (List.all_eq_true.mp he e hem)
        simp only [hn,hm,Bool.not_false,Bool.false_eq_true,ite_false,Nat.add_sub_cancel] at hi
        exact Or.inr ⟨e.p,hf,g,hi⟩
      · simp only [hm,ite_true,Bool.and_eq_true,beq_iff_eq] at hkind
        intro p hp
        obtain ⟨e,hem,hep⟩ := covered_sound row.key row.edges hkind.2 p hp
        obtain ⟨_,g,hi⟩ := edgeOK_sound rows row.key e (List.all_eq_true.mp he e hem)
        simp only [hn,hm,Bool.not_true,ite_true,Nat.add_sub_cancel,hep] at hi
        exact ⟨g,hi⟩

theorem check_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs)
    (rows : List Node) (h : check fs rows = true) : Defense 32 true (ofMasks 0 0) := by
  unfold check at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hr,ha⟩ := h
  apply certificate_sound (InCert rows)
  · intro n m s hi
    obtain ⟨row,hr,h1,h2,h3⟩ := hi
    rw [h1,h2,h3]
    exact nodeOK_sound fs hc rows row (List.all_eq_true.mp ha row hr)
  · obtain ⟨row,hm,he⟩ := key_sound rows (0,0) hr
    refine ⟨row,hm,?_,?_,?_⟩
    · rw [he]; decide
    · rw [he]; decide
    · rw [he]; rfl

theorem exact_certificate (rows : List Node) (h : check flatMasks rows = true) :
    Defense 32 true (ofMasks 0 0) := check_sound flatMasks flatMasks_complete rows h

#print axioms key_sound
#print axioms edgeOK_sound
#print axioms nodeOK_sound
#print axioms check_sound
#print axioms exact_certificate
end Defense120
