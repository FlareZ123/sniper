import Std
namespace RankSix88
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Row := Fin 20
abbrev Col := Fin 12

def rowMasks : Array (BitVec 12) := #[3591#12,3339#12,3213#12,3150#12,2835#12,2709#12,2646#12,2457#12,2394#12,2268#12,1827#12,1701#12,1638#12,1449#12,1386#12,1260#12,945#12,882#12,756#12,504#12]
def rowMask (r : Row) : BitVec 12 := rowMasks[r.val]!
def lit (r : Row) (c : Col) : Bool := (rowMask r).getLsbD c.val

def allowedMask (c : BitVec 12) : BitVec 20 :=
  BitVec.ofBoolListLE [(c &&& 3591#12) == c,
    (c &&& 3339#12) == c,
    (c &&& 3213#12) == c,
    (c &&& 3150#12) == c,
    (c &&& 2835#12) == c,
    (c &&& 2709#12) == c,
    (c &&& 2646#12) == c,
    (c &&& 2457#12) == c,
    (c &&& 2394#12) == c,
    (c &&& 2268#12) == c,
    (c &&& 1827#12) == c,
    (c &&& 1701#12) == c,
    (c &&& 1638#12) == c,
    (c &&& 1449#12) == c,
    (c &&& 1386#12) == c,
    (c &&& 1260#12) == c,
    (c &&& 945#12) == c,
    (c &&& 882#12) == c,
    (c &&& 756#12) == c,
    (c &&& 504#12) == c]

def cols (c : BitVec 12) : List Col := (List.finRange 12).filter (fun i => c.getLsbD i.val)
def rows (r : BitVec 20) : List Row := (List.finRange 20).filter (fun i => r.getLsbD i.val)

theorem allowedSpec (c : BitVec 12) (r : Row) :
    (allowedMask c).getLsbD r.val = ((c &&& rowMask r) == c) := by
  have h : allowedMask c = (BitVec.ofBoolListLE (List.ofFn (fun i : Row => (c &&& rowMask i) == c))).cast List.length_ofFn := by rfl
  rw [h]
  simp only [BitVec.getLsbD_cast, BitVec.getLsbD_ofBoolListLE, List.getD_eq_getElem?_getD]
  rw [List.getElem?_eq_getElem (by simp)]
  rw [List.getElem_ofFn]
  rfl

theorem countBits {w : Nat} (x : BitVec w) (n : Nat) :
    ((List.finRange n).filter (fun i => x.getLsbD i.val)).length = x.cpopNatRec n 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.finRange_succ_last, List.filter_append, List.filter_map, List.length_append, List.length_map,
      BitVec.cpopNatRec_succ, BitVec.cpopNatRec_eq]
    change ((List.finRange n).filter (fun i => x.getLsbD i.val)).length + _ = _
    rw [ih]
    cases h : x.getLsbD n <;> simp [h]

theorem countBitsFull {w : Nat} (x : BitVec w) :
    ((List.finRange w).filter (fun i => x.getLsbD i.val)).length = x.cpop.toNat := by
  rw [countBits, BitVec.toNat_cpop]

-- Finite certificate, reduced by the kernel (not native_decide or bv_decide).
def maxMasks : List (BitVec 12) := [129#12,257#12,513#12,1025#12,2049#12,66#12,258#12,514#12,1026#12,2050#12,68#12,132#12,516#12,1028#12,2052#12,72#12,136#12,264#12,1032#12,2056#12,80#12,144#12,272#12,528#12,2064#12,96#12,160#12,288#12,544#12,1056#12]
def LocalBounds (c : BitVec 12) : Prop :=
    (c.cpop = 1#12 → (allowedMask c).cpop ≤ 10#20) ∧
    (c.cpop = 2#12 → (allowedMask c).cpop ≤ 6#20) ∧
    (c.cpop = 3#12 → (allowedMask c).cpop ≤ 3#20) ∧
    (c.cpop = 4#12 → (allowedMask c).cpop ≤ 2#20) ∧
    (c.cpop = 5#12 → (allowedMask c).cpop ≤ 1#20) ∧
    (c.cpop = 6#12 → (allowedMask c).cpop ≤ 1#20) ∧
    (7#12 ≤ c.cpop → (allowedMask c).cpop = 0#20)

def Local (c : BitVec 12) : Prop := LocalBounds c ∧
  (c.cpop = 2#12 → (allowedMask c).cpop = 6#20 → c ∈ maxMasks)
instance (c : BitVec 12) : Decidable (Local c) := by unfold Local LocalBounds; infer_instance

def chunk (start len : Nat) : Bool :=
  (List.range' start len).all (fun n => decide (Local (BitVec.ofNat 12 n)))
private theorem check0 : chunk 0 512 = true := by decide
private theorem check1 : chunk 512 512 = true := by decide
private theorem check2 : chunk 1024 512 = true := by decide
private theorem check3 : chunk 1536 512 = true := by decide
private theorem check4 : chunk 2048 512 = true := by decide
private theorem check5 : chunk 2560 512 = true := by decide
private theorem check6 : chunk 3072 512 = true := by decide
private theorem check7 : chunk 3584 512 = true := by decide

theorem localCheck (c : BitVec 12) : Local c := by
  have hn := c.isLt
  change c.toNat < 4096 at hn
  have he : BitVec.ofNat 12 c.toNat = c := by simp
  have H (s : Nat) (hs : s ≤ c.toNat) (ht : c.toNat < s+512)
      (hc : chunk s 512 = true) : Local c := by
    have hm : c.toNat ∈ List.range' s 512 := List.mem_range'.mpr ⟨c.toNat-s,by omega,by omega⟩
    have hh := List.all_eq_true.mp hc c.toNat hm
    rw [he] at hh
    exact of_decide_eq_true hh
  have cases : c.toNat < 512 ∨ (512 ≤ c.toNat ∧ c.toNat < 1024) ∨
    (1024 ≤ c.toNat ∧ c.toNat < 1536) ∨ (1536 ≤ c.toNat ∧ c.toNat < 2048) ∨
    (2048 ≤ c.toNat ∧ c.toNat < 2560) ∨ (2560 ≤ c.toNat ∧ c.toNat < 3072) ∨
    (3072 ≤ c.toNat ∧ c.toNat < 3584) ∨ (3584 ≤ c.toNat ∧ c.toNat < 4096) := by omega
  rcases cases with h|h|h|h|h|h|h|h
  · exact H 0 (by omega) (by omega) check0
  · exact H 512 h.1 h.2 check1
  · exact H 1024 h.1 h.2 check2
  · exact H 1536 h.1 h.2 check3
  · exact H 2048 h.1 h.2 check4
  · exact H 2560 h.1 h.2 check5
  · exact H 3072 h.1 h.2 check6
  · exact H 3584 h.1 h.2 check7

theorem localBounds (c : BitVec 12) : LocalBounds c := (localCheck c).1

private theorem overlapCheck : maxMasks.all (fun c => maxMasks.all (fun d =>
    decide (c &&& d ≠ 0#12 → allowedMask c &&& allowedMask d ≠ 0#20))) = true := by decide

theorem maximumOverlap (c d : BitVec 12)
    (hc : c.cpop = 2#12) (hd : d.cpop = 2#12)
    (hc' : (allowedMask c).cpop = 6#20) (hd' : (allowedMask d).cpop = 6#20)
    (h : c &&& d ≠ 0#12) : allowedMask c &&& allowedMask d ≠ 0#20 := by
  have hm := (localCheck c).2 hc hc'
  have hn := (localCheck d).2 hd hd'
  have he := List.all_eq_true.mp (List.all_eq_true.mp overlapCheck c hm) d hn
  exact (of_decide_eq_true he) h

def rowsOf (c : Col) : List Row := (List.finRange 20).filter (fun r => lit r c)
theorem colCheck : (List.finRange 12).all (fun c => (rowsOf c).length == 10) = true := by decide

def allCells : List (Row × Col) := (List.finRange 20).flatMap (fun r => ((List.finRange 12).filter (lit r)).map (fun c => (r,c)))
theorem cellsCheck : allCells.length = 120 ∧ allCells.Nodup := by decide

-- A mask is a genuine subset of its finite coordinate set.
def bits {w : Nat} (x : BitVec w) : List (Fin w) :=
  (List.finRange w).filter (fun i => x.getLsbD i.val)

theorem memBits {w : Nat} (x : BitVec w) (i : Fin w) :
    i ∈ bits x ↔ x.getLsbD i.val = true := by
  simp [bits]

theorem bitsNodup {w : Nat} (x : BitVec w) : (bits x).Nodup :=
  List.Nodup.sublist (List.filter_sublist ..) (List.nodup_finRange w)

theorem bitsLength {w : Nat} (x : BitVec w) : (bits x).length = x.cpop.toNat :=
  countBitsFull x

theorem andSubset {w : Nat} {x y : BitVec w} (h : x &&& y = x) : bits x ⊆ bits y := by
  intro i hi
  have hb := (memBits x i).1 hi
  have he := congrArg (fun z : BitVec w => z.getLsbD i.val) h
  simp only [BitVec.getLsbD_and, hb, Bool.true_and] at he
  exact (memBits y i).2 he

theorem subsetAnd {w : Nat} {x y : BitVec w} (h : bits x ⊆ bits y) : x &&& y = x := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [BitVec.getLsbD_and]
  cases hb : x.getLsbD i
  · simp
  · have hy := (memBits y ⟨i,hi⟩).1 (h ((memBits x ⟨i,hi⟩).2 hb))
    simp [hy]

theorem subsetEq {w : Nat} {x y : BitVec w} (h : bits x ⊆ bits y)
    (hlen : (bits x).length = (bits y).length) : x = y := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  cases hx : x.getLsbD i <;> cases hy : y.getLsbD i <;> try rfl
  · have hn : (⟨i,hi⟩ : Fin w) ∉ bits x := by simp [memBits, hx]
    have hp : (⟨i,hi⟩ : Fin w) ∈ bits y := (memBits y _).2 hy
    have hnd : ((⟨i,hi⟩ : Fin w) :: bits x).Nodup := List.nodup_cons.mpr ⟨hn,bitsNodup x⟩
    have hs : ((⟨i,hi⟩ : Fin w) :: bits x) ⊆ bits y := by
      intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact hp
      · exact h ha
    have hh := hnd.length_le_of_subset hs
    simp only [List.length_cons] at hh
    omega
  · have hh := h ((memBits x ⟨i,hi⟩).2 hx)
    simp [memBits, hy] at hh

theorem disjointBits {w : Nat} {x y : BitVec w} : x &&& y = 0#w ↔
    ∀ i ∈ bits x, i ∉ bits y := by
  constructor
  · intro h i hx hy
    have he := congrArg (fun z : BitVec w => z.getLsbD i.val) h
    rw [BitVec.getLsbD_and, (memBits x i).1 hx, (memBits y i).1 hy] at he
    simp at he
  · intro h
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    rw [BitVec.getLsbD_and]
    cases hx : x.getLsbD i
    · simp
    · have hnot := h ⟨i,hi⟩ ((memBits x _).2 hx)
      have hy : y.getLsbD i = false := by
        cases hh : y.getLsbD i
        · rfl
        · exact False.elim (hnot ((memBits y _).2 hh))
      simp [hy]

-- Each rectangle is an arbitrary row subset and arbitrary column subset.
structure Rect where
  r : BitVec 20
  c : BitVec 12
  deriving DecidableEq

def height (a : Rect) := (bits a.r).length
def width (a : Rect) := (bits a.c).length
def area (a : Rect) := height a * width a
def Valid (a : Rect) : Prop := a.r &&& allowedMask a.c = a.r
def Disjoint (a b : Rect) : Prop := a.r &&& b.r = 0#20 ∨ a.c &&& b.c = 0#12

theorem valid_iff (a : Rect) : Valid a ↔ ∀ r ∈ bits a.r, ∀ c ∈ bits a.c, lit r c = true := by
  constructor
  · intro hv r hr c hc
    have ha := andSubset hv hr
    rw [memBits, allowedSpec] at ha
    have he : a.c &&& rowMask r = a.c := by exact beq_iff_eq.mp ha
    exact (memBits (rowMask r) c).1 (andSubset he hc)
  · intro h
    apply subsetAnd
    intro r hr
    rw [memBits, allowedSpec, beq_iff_eq]
    apply subsetAnd
    intro c hc
    exact (memBits _ _).2 (h r hr c hc)

theorem disjoint_iff (a b : Rect) : Disjoint a b ↔
    ∀ r ∈ bits a.r, ∀ c ∈ bits a.c, ¬ (r ∈ bits b.r ∧ c ∈ bits b.c) := by
  constructor
  · intro hd r hr c hc h
    rcases hd with hrow | hcol
    · exact (disjointBits.mp hrow r hr) h.1
    · exact (disjointBits.mp hcol c hc) h.2
  · intro h
    by_cases hr : a.r &&& b.r = 0#20
    · exact Or.inl hr
    · right
      apply disjointBits.mpr
      intro c hc hbc
      apply hr
      apply disjointBits.mpr
      intro r hrr hbr
      exact h r hrr c hc ⟨hbr,hbc⟩

theorem heightBound (a : Rect) (h : Valid a) : height a ≤ (allowedMask a.c).cpop.toNat := by
  rw [← bitsLength]
  exact (bitsNodup _).length_le_of_subset (andSubset h)

theorem widthBound (a : Rect) : width a ≤ 12 := by
  rw [width, bitsLength]
  exact BitVec.toNat_cpop_le _

theorem heightBoundAtWidth (a : Rect) (h : Valid a) :
    (width a = 1 → height a ≤ 10) ∧
    (width a = 2 → height a ≤ 6) ∧
    (width a = 3 → height a ≤ 3) ∧
    (width a = 4 → height a ≤ 2) ∧
    (width a = 5 → height a ≤ 1) ∧
    (width a = 6 → height a ≤ 1) ∧
    (7 ≤ width a → height a = 0) := by
  have hb := heightBound a h
  rcases localBounds a.c with ⟨h1,h2,h3,h4,h5,h6,h7⟩
  have w : width a = a.c.cpop.toNat := bitsLength _
  repeat' apply And.intro
  · intro hx
    have hx' : a.c.cpop = 1#12 := by apply BitVec.toNat_eq.mpr; change a.c.cpop.toNat = 1; omega
    have hh := h1 hx'
    change (allowedMask a.c).cpop.toNat ≤ 10 at hh
    omega
  · intro hx
    have hx' : a.c.cpop = 2#12 := by apply BitVec.toNat_eq.mpr; change a.c.cpop.toNat = 2; omega
    have hh := h2 hx'
    change (allowedMask a.c).cpop.toNat ≤ 6 at hh
    omega
  · intro hx
    have hx' : a.c.cpop = 3#12 := by apply BitVec.toNat_eq.mpr; change a.c.cpop.toNat = 3; omega
    have hh := h3 hx'
    change (allowedMask a.c).cpop.toNat ≤ 3 at hh
    omega
  · intro hx
    have hx' : a.c.cpop = 4#12 := by apply BitVec.toNat_eq.mpr; change a.c.cpop.toNat = 4; omega
    have hh := h4 hx'
    change (allowedMask a.c).cpop.toNat ≤ 2 at hh
    omega
  · intro hx
    have hx' : a.c.cpop = 5#12 := by apply BitVec.toNat_eq.mpr; change a.c.cpop.toNat = 5; omega
    have hh := h5 hx'
    change (allowedMask a.c).cpop.toNat ≤ 1 at hh
    omega
  · intro hx
    have hx' : a.c.cpop = 6#12 := by apply BitVec.toNat_eq.mpr; change a.c.cpop.toNat = 6; omega
    have hh := h6 hx'
    change (allowedMask a.c).cpop.toNat ≤ 1 at hh
    omega
  · intro hx
    have hx' : 7#12 ≤ a.c.cpop := by change 7 ≤ a.c.cpop.toNat; omega
    have hh := congrArg BitVec.toNat (h7 hx')
    simp at hh
    omega

theorem areaBounds (a : Rect) (h : Valid a) :
    area a ≤ 12 ∧ (area a > 10 → area a = 12 ∧ width a = 2 ∧ height a = 6) ∧
    (area a ≥ 10 → width a ≤ 2 ∧ height a ≥ 5) := by
  rcases heightBoundAtWidth a h with ⟨h1,h2,h3,h4,h5,h6,h7⟩
  have hw := widthBound a
  have cases : width a = 0 ∨ width a = 1 ∨ width a = 2 ∨ width a = 3 ∨ width a = 4 ∨
      width a = 5 ∨ width a = 6 ∨ 7 ≤ width a := by omega
  rcases cases with h0|h1'|h2'|h3'|h4'|h5'|h6'|h7'
  · simp [area,h0]
  · have hh := h1 h1'; simp [area,h1']; omega
  · have hh := h2 h2'; simp [area,h2']; omega
  · have hh := h3 h3'; simp [area,h3']; omega
  · have hh := h4 h4'; simp [area,h4']; omega
  · have hh := h5 h5'; simp [area,h5']; omega
  · have hh := h6 h6'; simp [area,h6']; omega
  · have hh := h7 h7'; simp [area,hh]

theorem maxSaturated (a : Rect) (hv : Valid a) (ha : area a = 12) :
    width a = 2 ∧ height a = 6 ∧ a.r = allowedMask a.c := by
  have hf := (areaBounds a hv).2.1 (by omega)
  have hsub := andSubset hv
  have hb := heightBound a hv
  have hc : a.c.cpop = 2#12 := by
    apply BitVec.toNat_eq.mpr
    change a.c.cpop.toNat = 2
    rw [← bitsLength]; exact hf.2.1
  have ha' := (localBounds a.c).2.1 hc
  change (allowedMask a.c).cpop.toNat ≤ 6 at ha'
  have hlen : (bits a.r).length = (bits (allowedMask a.c)).length := by
    rw [bitsLength (allowedMask a.c)]
    change height a = _
    omega
  exact ⟨hf.2.1,hf.2.2,subsetEq hsub hlen⟩

theorem maxColumnsDisjoint (a b : Rect) (ha : Valid a) (hb : Valid b)
    (hma : area a = 12) (hmb : area b = 12) (hd : Disjoint a b) : a.c &&& b.c = 0#12 := by
  rcases maxSaturated a ha hma with ⟨wa,ra,ea⟩
  rcases maxSaturated b hb hmb with ⟨wb,rb,eb⟩
  have hca : a.c.cpop = 2#12 := by apply BitVec.toNat_eq.mpr; change a.c.cpop.toNat = 2; rw [← bitsLength]; exact wa
  have hcb : b.c.cpop = 2#12 := by apply BitVec.toNat_eq.mpr; change b.c.cpop.toNat = 2; rw [← bitsLength]; exact wb
  have hra : (allowedMask a.c).cpop = 6#20 := by
    apply BitVec.toNat_eq.mpr; change (allowedMask a.c).cpop.toNat = 6; rw [← ea, ← bitsLength]; exact ra
  have hrb : (allowedMask b.c).cpop = 6#20 := by
    apply BitVec.toNat_eq.mpr; change (allowedMask b.c).cpop.toNat = 6; rw [← eb, ← bitsLength]; exact rb
  rcases hd with hd | hd
  · by_cases h : a.c &&& b.c = 0#12
    · exact h
    · exact False.elim (maximumOverlap a.c b.c hca hcb hra hrb h (by rw [← ea, ← eb]; exact hd))
  · exact hd

theorem colHeight (c : Col) : (rowsOf c).length = 10 := by
  have h := List.all_eq_true.mp colCheck c (List.mem_finRange c)
  exact beq_iff_eq.mp h

theorem columnSharedBound (a b : Rect) (ha : Valid a) (hb : Valid b)
    (hd : Disjoint a b) (c : Col) (hca : c ∈ bits a.c) (hcb : c ∈ bits b.c) :
    height a + height b ≤ 10 := by
  have hrows : a.r &&& b.r = 0#20 := by
    rcases hd with h | h
    · exact h
    · exact False.elim (disjointBits.mp h c hca hcb)
  have hnd : (bits a.r ++ bits b.r).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨bitsNodup _, bitsNodup _, ?_⟩
    intro x hx y hy he
    subst y
    exact disjointBits.mp hrows x hx hy
  have hsub : bits a.r ++ bits b.r ⊆ rowsOf c := by
    intro x hx
    have hx' : lit x c = true := by
      rcases List.mem_append.mp hx with hx | hx
      · exact (valid_iff a).mp ha x hx c hca
      · exact (valid_iff b).mp hb x hx c hcb
    simp [rowsOf, hx']
  have h := hnd.length_le_of_subset hsub
  rw [List.length_append, colHeight] at h
  exact h

-- Literal partition predicate: arbitrary-length rectangle list, every cell
-- covered, all cells are ones, and no two rectangles share a cell.
structure IsPartition (xs : List Rect) : Prop where
  valid : ∀ a ∈ xs, Valid a
  disjoint : xs.Pairwise Disjoint
  covers : ∀ r c, lit r c = true → ∃ a ∈ xs, r ∈ bits a.r ∧ c ∈ bits a.c

def cells (a : Rect) : List (Row × Col) :=
  (bits a.r).flatMap (fun r => (bits a.c).map (fun c => (r,c)))
def totalArea (xs : List Rect) := (xs.map area).sum

theorem sumConst {α : Type} (xs : List α) (n : Nat) :
    (xs.map (fun _ => n)).sum = xs.length * n := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem cellsLength (a : Rect) : (cells a).length = area a := by
  rw [cells, List.length_flatMap]
  simp only [List.length_map]
  exact sumConst _ _

theorem memCells (a : Rect) (r : Row) (c : Col) : (r,c) ∈ cells a ↔ r ∈ bits a.r ∧ c ∈ bits a.c := by
  simp [cells, List.mem_flatMap, List.mem_map]

theorem coveredArea (xs : List Rect) (h : IsPartition xs) : 120 ≤ totalArea xs := by
  have sub : allCells ⊆ xs.flatMap cells := by
    intro p hp
    rcases p with ⟨r,c⟩
    have hl : lit r c = true := by
      simpa [allCells,List.mem_flatMap,List.mem_map] using hp
    rcases h.covers r c hl with ⟨a,ha,hr,hc⟩
    exact List.mem_flatMap.mpr ⟨a,ha,(memCells a r c).mpr ⟨hr,hc⟩⟩
  have he := cellsCheck.2.length_le_of_subset sub
  rw [cellsCheck.1,List.length_flatMap] at he
  simpa [totalArea,cellsLength] using he

theorem disjointSymm {a b : Rect} : Disjoint a b → Disjoint b a := by
  intro h
  rcases h with h | h
  · exact Or.inl (by rw [BitVec.and_comm]; exact h)
  · exact Or.inr (by rw [BitVec.and_comm]; exact h)

theorem pairwiseDistinct {xs : List Rect} (h : xs.Pairwise Disjoint) {a b : Rect}
    (ha : a ∈ xs) (hb : b ∈ xs) (hne : a ≠ b) : Disjoint a b := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    rcases List.pairwise_cons.mp h with ⟨hh,ht⟩
    rcases List.mem_cons.mp ha with he | ha
    · subst a
      rcases List.mem_cons.mp hb with he | hb
      · exact False.elim (hne he.symm)
      · exact hh b hb
    · rcases List.mem_cons.mp hb with he | hb
      · subst b
        exact disjointSymm (hh a ha)
      · exact ih ht ha hb

def maxima (xs : List Rect) := xs.filter (fun a => area a == 12)
def maxCount (xs : List Rect) := (maxima xs).length
def usedCols (xs : List Rect) := (maxima xs).flatMap (fun a => bits a.c)

theorem memMaxima {xs : List Rect} {a : Rect} : a ∈ maxima xs ↔ a ∈ xs ∧ area a = 12 := by
  simp [maxima]

theorem nodupFlatMap {α β : Type} (xs : List α) (f : α → List β)
    (hn : ∀ a ∈ xs, (f a).Nodup)
    (hd : xs.Pairwise (fun a b => ∀ x ∈ f a, x ∉ f b)) : (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.flatMap_cons, List.nodup_append]
    rcases List.pairwise_cons.mp hd with ⟨hh,ht⟩
    refine ⟨hn a (by simp), ih (fun b hb => hn b (by simp [hb])) ht, ?_⟩
    intro x hx y hy he
    subst y
    rcases List.mem_flatMap.mp hy with ⟨b,hb,hx'⟩
    exact hh b hb x hx hx'

theorem usedColsNodup (xs : List Rect) (h : IsPartition xs) : (usedCols xs).Nodup := by
  have hp : (maxima xs).Pairwise Disjoint := List.Pairwise.filter (fun a : Rect => area a == 12) h.disjoint
  have hm : (maxima xs).Pairwise (fun a b => ∀ c ∈ bits a.c, c ∉ bits b.c) := by
    -- strengthen the pairwise relation only on members of the filtered list
    have hv : ∀ a ∈ maxima xs, Valid a ∧ area a = 12 := by
      intro a ha
      rcases memMaxima.mp ha with ⟨ha,hma⟩
      exact ⟨h.valid a ha,hma⟩
    generalize maxima xs = ys at hp hv ⊢
    induction ys with
    | nil => simp
    | cons a ys ih =>
      rcases List.pairwise_cons.mp hp with ⟨hh,ht⟩
      apply List.pairwise_cons.mpr
      refine ⟨?_,ih ht (fun b hb => hv b (by simp [hb]))⟩
      intro b hb
      have ha := hv a (by simp)
      have hb' := hv b (by simp [hb])
      exact disjointBits.mp (maxColumnsDisjoint a b ha.1 hb'.1 ha.2 hb'.2 (hh b hb))
  exact nodupFlatMap _ _ (fun a _ => bitsNodup a.c) hm

theorem usedColsLength (xs : List Rect) (h : IsPartition xs) : (usedCols xs).length = 2 * maxCount xs := by
  rw [usedCols,List.length_flatMap]
  have hf : ∀ a ∈ maxima xs, (bits a.c).length = 2 := by
    intro a ha
    rcases memMaxima.mp ha with ⟨ha,hm⟩
    exact (maxSaturated a (h.valid a ha) hm).1
  generalize he : maxima xs = ys at hf ⊢
  have hs : (ys.map (fun a : Rect => (bits a.c).length)).sum = 2 * ys.length := by
    clear he
    induction ys with
    | nil => simp
    | cons a ys ih =>
      simp only [List.map_cons,List.sum_cons,List.length_cons]
      rw [hf a (by simp),ih (fun b hb => hf b (by simp [hb]))]
      omega
  rw [hs]
  simp [maxCount,he]

theorem maxCountBound (xs : List Rect) (h : IsPartition xs) : maxCount xs ≤ 6 := by
  have hs : usedCols xs ⊆ List.finRange 12 := fun {_} _ => List.mem_finRange _
  have hl := (usedColsNodup xs h).length_le_of_subset hs
  rw [usedColsLength xs h] at hl
  simp at hl
  omega

theorem allUsed (xs : List Rect) (h : IsPartition xs) (hn : maxCount xs = 6) (c : Col) : c ∈ usedCols xs := by
  by_cases hc : c ∈ usedCols xs
  · exact hc
  · have hnd : (c :: usedCols xs).Nodup := List.nodup_cons.mpr ⟨hc,usedColsNodup xs h⟩
    have hs : c :: usedCols xs ⊆ List.finRange 12 := fun {_} _ => List.mem_finRange _
    have hl := hnd.length_le_of_subset hs
    simp only [List.length_cons,usedColsLength xs h,hn] at hl
    simp at hl

theorem totalBoundGeneral (xs : List Rect) (base : Nat)
    (h : ∀ a ∈ xs, if area a = 12 then True else area a ≤ base)
    (hb : base ≤ 12) : totalArea xs ≤ base * xs.length + (12-base) * maxCount xs := by
  induction xs with
  | nil => simp [totalArea,maxCount,maxima]
  | cons a xs ih =>
    have ht := ih (fun b hb' => h b (by simp [hb']))
    have ha := h a (by simp)
    by_cases he : area a = 12
    · simp [totalArea,maxCount,maxima,he,Nat.mul_add] at *
      omega
    · simp [totalArea,maxCount,maxima,he,Nat.mul_add] at *
      omega

theorem nonmaxBound (xs : List Rect) (h : IsPartition xs) : ∀ a ∈ xs, if area a = 12 then True else area a ≤ 10 := by
  intro a ha
  have hh := (areaBounds a (h.valid a ha)).2.1
  split
  · trivial
  · rename_i hn
    by_cases hlt : area a ≤ 10
    · exact hlt
    · exact False.elim (hn (hh (by omega)).1)

theorem totalBoundStrict (xs : List Rect)
    (h : ∀ a ∈ xs, if area a = 12 then True else area a ≤ 10)
    (a : Rect) (ha : a ∈ xs) (hsmall : area a ≤ 9) :
    totalArea xs + 1 ≤ 10 * xs.length + 2 * maxCount xs := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    have hb := h b (by simp)
    have ht : ∀ a ∈ xs, if area a = 12 then True else area a ≤ 10 := fun c hc => h c (by simp [hc])
    rcases List.mem_cons.mp ha with he | ha
    · subst b
      have hu := totalBoundGeneral xs 10 ht (by omega)
      have hn : area a ≠ 12 := by omega
      simp [totalArea,maxCount,maxima,hn,Nat.mul_add] at *
      omega
    · have hu := ih ht ha
      by_cases he : area b = 12
      · simp [totalArea,maxCount,maxima,he,Nat.mul_add] at *
        omega
      · simp [totalArea,maxCount,maxima,he,Nat.mul_add] at *
        omega

theorem existsColumn (a : Rect) (ha : 0 < width a) : ∃ c, c ∈ bits a.c := by
  cases h : bits a.c with
  | nil => simp [width,h] at ha
  | cons c cs => exact ⟨c,by simp⟩

theorem maxForcesSmall (xs : List Rect) (h : IsPartition xs) (a : Rect) (ha : a ∈ xs) (hm : area a = 12) :
    ∃ b ∈ xs, area b ≤ 9 := by
  rcases maxSaturated a (h.valid a ha) hm with ⟨hwa,hra,_⟩
  rcases existsColumn a (by omega) with ⟨c,hc⟩
  have hex : ∃ r ∈ rowsOf c, r ∉ bits a.r := by
    classical
    by_cases he : ∃ r ∈ rowsOf c, r ∉ bits a.r
    · exact he
    · have hs : rowsOf c ⊆ bits a.r := by
        intro r hr
        by_cases hr' : r ∈ bits a.r
        · exact hr'
        · exact False.elim (he ⟨r,hr,hr'⟩)
      have hnd : (rowsOf c).Nodup := List.Nodup.sublist (List.filter_sublist ..) (List.nodup_finRange 20)
      have hl := hnd.length_le_of_subset hs
      rw [colHeight] at hl
      change 10 ≤ height a at hl
      omega
  rcases hex with ⟨r,hr,hnot⟩
  have hl : lit r c = true := (List.mem_filter.mp hr).2
  rcases h.covers r c hl with ⟨b,hb,hrb,hcb⟩
  have hne : a ≠ b := by intro he; subst b; exact hnot hrb
  have hsum := columnSharedBound a b (h.valid a ha) (h.valid b hb) (pairwiseDistinct h.disjoint ha hb hne) c hc hcb
  have hab := (areaBounds b (h.valid b hb)).2.2
  refine ⟨b,hb,?_⟩
  by_cases hlt : area b ≤ 9
  · exact hlt
  · have hg := hab (by omega)
    omega

theorem sixMaxBound (xs : List Rect) (h : IsPartition xs) (hn : maxCount xs = 6) :
    ∀ b ∈ xs, if area b = 12 then True else area b ≤ 9 := by
  intro b hb
  split
  · trivial
  · rename_i hnot
    by_cases hlt : area b ≤ 9
    · exact hlt
    · have hwb : 0 < width b := by
        by_cases hz : width b = 0
        · simp [area,hz] at hlt
        · omega
      rcases existsColumn b hwb with ⟨c,hc⟩
      have hu := allUsed xs h hn c
      rcases List.mem_flatMap.mp hu with ⟨a,ha,hca⟩
      rcases memMaxima.mp ha with ⟨ha,hma⟩
      have hne : a ≠ b := by intro he; subst a; exact hnot hma
      have hra := (maxSaturated a (h.valid a ha) hma).2.1
      have hsum := columnSharedBound a b (h.valid a ha) (h.valid b hb) (pairwiseDistinct h.disjoint ha hb hne) c hca hc
      have hbig := (areaBounds b (h.valid b hb)).2.2 (by omega)
      omega

-- Main theorem: no exact disjoint all-one rectangle partition into <=11 parts.
theorem noElevenRectangles (xs : List Rect) (h : IsPartition xs) : 12 ≤ xs.length := by
  have hc := coveredArea xs h
  have hk := maxCountBound xs h
  have hb := totalBoundGeneral xs 10 (nonmaxBound xs h) (by omega)
  by_cases hn : 12 ≤ xs.length
  · exact hn
  · have hk' : maxCount xs = 5 ∨ maxCount xs = 6 := by omega
    rcases hk' with hk5|hk6
    · have hex : ∃ a ∈ xs, area a = 12 := by
        have hp : 0 < (maxima xs).length := by change 0 < maxCount xs; omega
        cases hm : maxima xs with
        | nil => simp [hm] at hp
        | cons a ys =>
          have hmem : a ∈ maxima xs := by rw [hm]; simp
          exact ⟨a,(memMaxima.mp hmem).1,(memMaxima.mp hmem).2⟩
      rcases hex with ⟨a,ha,hma⟩
      rcases maxForcesSmall xs h a ha hma with ⟨b,hb',hs⟩
      have ht := totalBoundStrict xs (nonmaxBound xs h) b hb' hs
      omega
    · have ht := totalBoundGeneral xs 9 (sixMaxBound xs h hk6) (by omega)
      omega

#print axioms noElevenRectangles

-- A concrete list of twelve column stars; this is also kernel-checked.
def starList : List Rect := [⟨76983#20,1#12⟩,⟨152923#20,2#12⟩,⟨301677#20,4#12⟩,
  ⟨582542#20,8#12⟩,⟨984048#20,16#12⟩,⟨1047552#20,32#12⟩,
  ⟨971592#20,64#12⟩,⟨895652#20,128#12⟩,⟨746898#20,256#12⟩,
  ⟨466033#20,512#12⟩,⟨64527#20,1024#12⟩,⟨1023#20,2048#12⟩]
instance (a : Rect) : Decidable (Valid a) := by unfold Valid; infer_instance
instance (a b : Rect) : Decidable (Disjoint a b) := by unfold Disjoint; infer_instance
private theorem starValid : starList.all (fun a => decide (Valid a)) = true := by decide
private theorem starDisjoint : starList.Pairwise Disjoint := by decide
private theorem starCover : (List.finRange 20).all (fun r => (List.finRange 12).all (fun c =>
    !lit r c || starList.any (fun a => a.r.getLsbD r.val && a.c.getLsbD c.val))) = true := by decide

theorem starPartition : IsPartition starList := by
  refine ⟨?_,starDisjoint,?_⟩
  · intro a ha
    exact of_decide_eq_true (List.all_eq_true.mp starValid a ha)
  · intro r c hl
    have hc := List.all_eq_true.mp (List.all_eq_true.mp starCover r (List.mem_finRange r)) c (List.mem_finRange c)
    simp [hl] at hc
    rcases hc with ⟨a,ha,hr,hcol⟩
    exact ⟨a,ha,(memBits _ _).mpr hr,(memBits _ _).mpr hcol⟩

theorem exactRectangleRank : (∃ xs : List Rect, IsPartition xs ∧ xs.length = 12) ∧
    ∀ xs : List Rect, IsPartition xs → 12 ≤ xs.length := by
  exact ⟨⟨starList,starPartition,rfl⟩,noElevenRectangles⟩

-- Integer rank certificates for the literal matrix M. The first six columns
-- span M over every characteristic-zero field via 3M = A * V. The selected
-- six rows of A have a scaled inverse J, so rank(A) = 6 over such fields.
def entry (r : Row) (c : Col) : Int := if lit r c then 1 else 0
def positive (r : Row) (j : Fin 6) : Int := entry r ⟨j.val,by omega⟩
def factor (j : Fin 6) (c : Col) : Int :=
  if c.val < 6 then (if j.val = c.val then 3 else 0)
  else (if j.val + 6 = c.val then -2 else 1)
def sum6 (f : Fin 6 → Int) : Int := ((List.finRange 6).map f).sum
private theorem factorCheck : (List.finRange 20).all (fun r => (List.finRange 12).all (fun c =>
    decide (3 * entry r c = sum6 (fun j => positive r j * factor j c)))) = true := by decide

theorem factorization (r : Row) (c : Col) : 3 * entry r c = sum6 (fun j => positive r j * factor j c) :=
  of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp factorCheck r (List.mem_finRange r)) c (List.mem_finRange c))

def selectedRow (i : Fin 6) : Row := if i.val = 5 then 10 else ⟨i.val,by omega⟩
def inverse3 (i j : Fin 6) : Int :=
  (#[#[1,1,1,-2,0,0],#[1,1,-2,1,0,0],#[1,-2,1,1,0,0],#[-2,1,1,1,0,0],
    #[-2,-2,1,1,3,0],#[-2,-2,1,1,0,3]] : Array (Array Int))[i.val]![j.val]!
private theorem inverseCheck : (List.finRange 6).all (fun i => (List.finRange 6).all (fun j =>
    decide (sum6 (fun k => inverse3 i k * positive (selectedRow k) j) = if i = j then 3 else 0))) = true := by decide

theorem leftInverse3 (i j : Fin 6) : sum6 (fun k => inverse3 i k * positive (selectedRow k) j) = if i = j then 3 else 0 :=
  of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp inverseCheck i (List.mem_finRange i)) j (List.mem_finRange j))

#print axioms exactRectangleRank
#print axioms factorization
#print axioms leftInverse3

end RankSix88
