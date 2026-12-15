import Std

/-! Concrete finite signed patch states, their graph-isomorphism quotient,
and complete finite witnesses for the alternating-path termination argument.
Enumeration is used in the proof of finiteness, not by the bijection algorithm.
All coordinates and batch lists have their actual sizes (no padded duplicates). -/
namespace FinitePatch151

def enumBool : List Bool := [false, true]

theorem enumBool_complete (b : Bool) : b ∈ enumBool := by cases b <;> simp [enumBool]

def enumFun {A : Type} (alphabet : List A) : (n : Nat) → List (Fin n → A)
  | 0 => [Fin.elim0]
  | n+1 => alphabet.flatMap (fun a => (enumFun alphabet n).map (fun f => Fin.cases a f))

theorem enumFun_complete {A : Type} (alphabet : List A)
    (complete : ∀ a : A, a ∈ alphabet) (n : Nat) (f : Fin n → A) :
    f ∈ enumFun alphabet n := by
  induction n with
  | zero =>
    have he : f = Fin.elim0 := by funext i; exact Fin.elim0 i
    simp [enumFun, he]
  | succ n ih =>
    simp only [enumFun, List.mem_flatMap, List.mem_map]
    refine ⟨f 0, complete _, (fun i => f i.succ), ih _, ?_⟩
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · simp
    · simp

structure Raw (n : Nat) where
  m : Fin (n+1)
  sLen : Fin (n+1)
  tLen : Fin (n+1)
  adj : Fin m.val → Fin m.val → Bool
  bare : Fin m.val → Fin (n+1)
  sBatch : Fin sLen.val → Fin m.val → Fin (n+1)
  tBatch : Fin tLen.val → Fin m.val → Fin (n+1)

def enumRaw (n : Nat) : List (Raw n) :=
  (List.finRange (n+1)).flatMap fun m =>
  (List.finRange (n+1)).flatMap fun s =>
  (List.finRange (n+1)).flatMap fun t =>
  (enumFun (enumFun enumBool m.val) m.val).flatMap fun adj =>
  (enumFun (List.finRange (n+1)) m.val).flatMap fun bare =>
  (enumFun (enumFun (List.finRange (n+1)) m.val) s.val).flatMap fun sb =>
  (enumFun (enumFun (List.finRange (n+1)) m.val) t.val).map fun tb =>
    ⟨m, s, t, adj, bare, sb, tb⟩

theorem enumRaw_complete (n : Nat) (x : Raw n) : x ∈ enumRaw n := by
  cases x with
  | mk m s t adj bare sb tb =>
    simp only [enumRaw, List.mem_flatMap, List.mem_map]
    refine ⟨m, List.mem_finRange _, s, List.mem_finRange _, t, List.mem_finRange _, adj, ?_, bare, ?_, sb, ?_, tb, ?_, rfl⟩
    · exact enumFun_complete _ (fun f => enumFun_complete _ enumBool_complete _ f) _ adj
    · exact enumFun_complete _ List.mem_finRange _ bare
    · exact enumFun_complete _ (fun f => enumFun_complete _ List.mem_finRange _ f) _ sb
    · exact enumFun_complete _ (fun f => enumFun_complete _ List.mem_finRange _ f) _ tb

abbrev Vertex {n : Nat} (x : Raw n) := Fin x.m.val

def sTotal {n : Nat} (x : Raw n) (v : Vertex x) : Nat :=
  ((List.finRange x.sLen.val).map (fun i => (x.sBatch i v).val)).sum

def tTotal {n : Nat} (x : Raw n) (v : Vertex x) : Nat :=
  ((List.finRange x.tLen.val).map (fun i => (x.tBatch i v).val)).sum

def patchWeight {n : Nat} (a b : Nat) (x : Raw n) (v : Vertex x) : Nat :=
  (x.bare v).val + (a+2)*sTotal x v + (b+2)*tTotal x v

def totalWeight {n : Nat} (a b : Nat) (x : Raw n) : Nat :=
  ((List.finRange x.m.val).map (patchWeight a b x)).sum

def Closed {n : Nat} (x : Raw n) (u v : Vertex x) : Prop := u = v ∨ x.adj u v = true

inductive ReachRel {m : Nat} (adj : Fin m → Fin m → Bool) : Fin m → Fin m → Prop
  | refl (v : Fin m) : ReachRel adj v v
  | step {u v w : Fin m} : ReachRel adj u v → adj v w = true → ReachRel adj u w

abbrev Reach {n : Nat} (x : Raw n) := ReachRel x.adj

-- Exactly the conditions on the manuscript's signed patch state.
-- Fin n+1 entries and lengths encode the bounds forced by positive weights.
def Valid {n : Nat} (a b : Nat) (x : Raw n) : Prop :=
  0 < x.m.val ∧
  (∀ v, x.adj v v = false) ∧
  (∀ u v, x.adj u v = x.adj v u) ∧
  (∀ u v, Reach x u v) ∧
  (∀ u v, (∀ w, Closed x u w ↔ Closed x v w) → u = v) ∧
  (∀ i, ∃ v, 0 < (x.sBatch i v).val) ∧
  (∀ i, ∃ v, 0 < (x.tBatch i v).val) ∧
  (∀ v, 0 < (x.bare v).val + sTotal x v + tTotal x v) ∧
  totalWeight a b x = n

abbrev State (n a b : Nat) := {x : Raw n // Valid a b x}

-- Exact quotient by graph isomorphisms preserving the bare counts and every
-- batch in its given order; no arbitrary permutation of the batch indices.
structure Iso {n : Nat} (x y : Raw n) where
  f : Vertex x → Vertex y
  g : Vertex y → Vertex x
  gf : ∀ v, g (f v) = v
  fg : ∀ v, f (g v) = v
  sEq : x.sLen.val = y.sLen.val
  tEq : x.tLen.val = y.tLen.val
  adjEq : ∀ u v, x.adj u v = y.adj (f u) (f v)
  bareEq : ∀ v, x.bare v = y.bare (f v)
  sBatchEq : ∀ i v, x.sBatch i v = y.sBatch (Fin.cast sEq i) (f v)
  tBatchEq : ∀ i v, x.tBatch i v = y.tBatch (Fin.cast tEq i) (f v)

def Iso.refl {n : Nat} (x : Raw n) : Iso x x where
  f := id
  g := id
  gf := fun _ => rfl
  fg := fun _ => rfl
  sEq := rfl
  tEq := rfl
  adjEq := fun _ _ => rfl
  bareEq := fun _ => rfl
  sBatchEq := fun _ _ => rfl
  tBatchEq := fun _ _ => rfl

def Iso.symm {n : Nat} {x y : Raw n} (h : Iso x y) : Iso y x where
  f := h.g
  g := h.f
  gf := h.fg
  fg := h.gf
  sEq := h.sEq.symm
  tEq := h.tEq.symm
  adjEq := fun u v => by simpa [h.fg] using (h.adjEq (h.g u) (h.g v)).symm
  bareEq := fun v => by simpa [h.fg] using (h.bareEq (h.g v)).symm
  sBatchEq := fun i v => by simpa [h.fg] using (h.sBatchEq (Fin.cast h.sEq.symm i) (h.g v)).symm
  tBatchEq := fun i v => by simpa [h.fg] using (h.tBatchEq (Fin.cast h.tEq.symm i) (h.g v)).symm

def Iso.trans {n : Nat} {x y z : Raw n} (h : Iso x y) (k : Iso y z) : Iso x z where
  f := fun v => k.f (h.f v)
  g := fun v => h.g (k.g v)
  gf := fun v => by simp [k.gf, h.gf]
  fg := fun v => by simp [h.fg, k.fg]
  sEq := h.sEq.trans k.sEq
  tEq := h.tEq.trans k.tEq
  adjEq := fun u v => (h.adjEq u v).trans (k.adjEq _ _)
  bareEq := fun v => (h.bareEq v).trans (k.bareEq _)
  sBatchEq := fun i v => by
    simpa using (h.sBatchEq i v).trans (k.sBatchEq (Fin.cast h.sEq i) (h.f v))
  tBatchEq := fun i v => by
    simpa using (h.tBatchEq i v).trans (k.tBatchEq (Fin.cast h.tEq i) (h.f v))

def stateSetoid (n a b : Nat) : Setoid (State n a b) where
  r x y := Nonempty (Iso x.val y.val)
  iseqv := ⟨fun x => ⟨Iso.refl x.val⟩,
    fun ⟨h⟩ => ⟨h.symm⟩, fun ⟨h⟩ ⟨k⟩ => ⟨h.trans k⟩⟩

abbrev Classes (n a b : Nat) := Quotient (stateSetoid n a b)

noncomputable def enumState (n a b : Nat) : List (State n a b) := by
  classical
  exact (enumRaw n).filterMap (fun x => if h : Valid a b x then some ⟨x,h⟩ else none)

theorem enumState_complete (n a b : Nat) (x : State n a b) : x ∈ enumState n a b := by
  classical
  simp only [enumState, List.mem_filterMap]
  refine ⟨x.val, enumRaw_complete n x.val, ?_⟩
  simp [x.property]

noncomputable def enumClasses (n a b : Nat) : List (Classes n a b) :=
  (enumState n a b).map (Quotient.mk (stateSetoid n a b))

theorem enumClasses_complete (n a b : Nat) (x : Classes n a b) :
    x ∈ enumClasses n a b := by
  refine Quotient.inductionOn x (fun y => ?_)
  exact List.mem_map.mpr ⟨y, enumState_complete n a b y, rfl⟩

-- A priori weight bounds for the original unbounded integer description.
-- These justify representing all sizes and counts by Fin (n+1).
def sumOn {A : Type} (xs : List A) (f : A → Nat) : Nat := (xs.map f).sum

theorem sumOn_member {A : Type} (xs : List A) (f : A → Nat)
    (x : A) (hx : x ∈ xs) : f x ≤ sumOn xs f := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [sumOn, List.map_cons, List.sum_cons]
    rcases hx with rfl | hx
    · omega
    · have h := ih hx
      simp only [sumOn] at h
      omega

theorem sumOn_mono {A : Type} (xs : List A) (f g : A → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [sumOn, List.map_cons, List.sum_cons] at hs ⊢
    omega

theorem sumOn_add {A : Type} (xs : List A) (f g : A → Nat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem sumOn_zero {A : Type} (xs : List A) : sumOn xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simpa [sumOn] using ih

theorem sumOn_swap {A B : Type} (xs : List A) (ys : List B) (f : A → B → Nat) :
    sumOn xs (fun x => sumOn ys (f x)) = sumOn ys (fun y => sumOn xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = sumOn ys (fun _ => 0)
    exact (sumOn_zero ys).symm
  | cons x xs ih =>
    change sumOn ys (f x) + sumOn xs (fun z => sumOn ys (f z)) =
      sumOn ys (fun y => f x y + sumOn xs (fun z => f z y))
    rw [sumOn_add, ih]

theorem sumOn_length_le {A : Type} (xs : List A) (f : A → Nat)
    (h : ∀ x ∈ xs, 0 < f x) : xs.length ≤ sumOn xs f := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [List.length_cons, sumOn, List.map_cons, List.sum_cons] at hs ⊢
    omega

structure Unbounded where
  m : Nat
  sLen : Nat
  tLen : Nat
  adj : Fin m → Fin m → Bool
  bare : Fin m → Nat
  sBatch : Fin sLen → Fin m → Nat
  tBatch : Fin tLen → Fin m → Nat

def usTotal (x : Unbounded) (v : Fin x.m) : Nat :=
  sumOn (List.finRange x.sLen) (fun i => x.sBatch i v)

def utTotal (x : Unbounded) (v : Fin x.m) : Nat :=
  sumOn (List.finRange x.tLen) (fun i => x.tBatch i v)

def uWeight (a b : Nat) (x : Unbounded) (v : Fin x.m) : Nat :=
  x.bare v + (a+2)*usTotal x v + (b+2)*utTotal x v

def uTotalWeight (a b : Nat) (x : Unbounded) : Nat :=
  sumOn (List.finRange x.m) (uWeight a b x)

structure Bounds (n : Nat) (x : Unbounded) : Prop where
  m : x.m ≤ n
  sLen : x.sLen ≤ n
  tLen : x.tLen ≤ n
  bare : ∀ v, x.bare v ≤ n
  sBatch : ∀ i v, x.sBatch i v ≤ n
  tBatch : ∀ i v, x.tBatch i v ≤ n

theorem unbounded_bounds (x : Unbounded) (n a b : Nat)
    (hs : ∀ i, ∃ v, 0 < x.sBatch i v)
    (ht : ∀ i, ∃ v, 0 < x.tBatch i v)
    (hp : ∀ v, 0 < x.bare v + usTotal x v + utTotal x v)
    (hn : uTotalWeight a b x = n) : Bounds n x := by
  have hw (v : Fin x.m) : uWeight a b x v ≤ n := by
    rw [← hn]
    exact sumOn_member _ _ _ (List.mem_finRange v)
  have hsle (v : Fin x.m) : usTotal x v ≤ (a+2)*usTotal x v := by
    simpa using Nat.mul_le_mul_right (usTotal x v) (show 1 ≤ a+2 by omega)
  have htle (v : Fin x.m) : utTotal x v ≤ (b+2)*utTotal x v := by
    simpa using Nat.mul_le_mul_right (utTotal x v) (show 1 ≤ b+2 by omega)
  have hsW (v : Fin x.m) : usTotal x v ≤ uWeight a b x v := by
    unfold uWeight
    have h := hsle v
    omega
  have htW (v : Fin x.m) : utTotal x v ≤ uWeight a b x v := by
    unfold uWeight
    have h := htle v
    omega
  have hpos (v : Fin x.m) : 0 < uWeight a b x v := by
    have h1 := hp v
    have h2 := hsle v
    have h3 := htle v
    unfold uWeight
    omega
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have h := sumOn_length_le (List.finRange x.m) (uWeight a b x) (fun v _ => hpos v)
    have h' : (List.finRange x.m).length ≤ uTotalWeight a b x := h
    rw [List.length_finRange, hn] at h'
    exact h'
  · have hrow (i : Fin x.sLen) : 0 < sumOn (List.finRange x.m) (x.sBatch i) := by
      obtain ⟨v,hv⟩ := hs i
      have h := sumOn_member (List.finRange x.m) (x.sBatch i) v (List.mem_finRange v)
      omega
    have h := sumOn_length_le (List.finRange x.sLen) (fun i => sumOn (List.finRange x.m) (x.sBatch i)) (fun i _ => hrow i)
    rw [List.length_finRange, sumOn_swap] at h
    have h2 := sumOn_mono (List.finRange x.m) (usTotal x) (uWeight a b x) (fun v _ => hsW v)
    have h3 : x.sLen ≤ uTotalWeight a b x := Nat.le_trans h h2
    simpa [hn] using h3
  · have hrow (i : Fin x.tLen) : 0 < sumOn (List.finRange x.m) (x.tBatch i) := by
      obtain ⟨v,hv⟩ := ht i
      have h := sumOn_member (List.finRange x.m) (x.tBatch i) v (List.mem_finRange v)
      omega
    have h := sumOn_length_le (List.finRange x.tLen) (fun i => sumOn (List.finRange x.m) (x.tBatch i)) (fun i _ => hrow i)
    rw [List.length_finRange, sumOn_swap] at h
    have h2 := sumOn_mono (List.finRange x.m) (utTotal x) (uWeight a b x) (fun v _ => htW v)
    have h3 : x.tLen ≤ uTotalWeight a b x := Nat.le_trans h h2
    simpa [hn] using h3
  · intro v
    have h := hw v
    unfold uWeight at h
    omega
  · intro i v
    have h := sumOn_member (List.finRange x.sLen) (fun i => x.sBatch i v) i (List.mem_finRange i)
    exact Nat.le_trans h (Nat.le_trans (hsW v) (hw v))
  · intro i v
    have h := sumOn_member (List.finRange x.tLen) (fun i => x.tBatch i v) i (List.mem_finRange i)
    exact Nat.le_trans h (Nat.le_trans (htW v) (hw v))

def pack (n : Nat) (x : Unbounded) (h : Bounds n x) : Raw n where
  m := ⟨x.m, Nat.lt_succ_of_le h.m⟩
  sLen := ⟨x.sLen, Nat.lt_succ_of_le h.sLen⟩
  tLen := ⟨x.tLen, Nat.lt_succ_of_le h.tLen⟩
  adj := x.adj
  bare := fun v => ⟨x.bare v, Nat.lt_succ_of_le (h.bare v)⟩
  sBatch := fun i v => ⟨x.sBatch i v, Nat.lt_succ_of_le (h.sBatch i v)⟩
  tBatch := fun i v => ⟨x.tBatch i v, Nat.lt_succ_of_le (h.tBatch i v)⟩

def unpack {n : Nat} (x : Raw n) : Unbounded where
  m := x.m.val
  sLen := x.sLen.val
  tLen := x.tLen.val
  adj := x.adj
  bare := fun v => (x.bare v).val
  sBatch := fun i v => (x.sBatch i v).val
  tBatch := fun i v => (x.tBatch i v).val

theorem unpack_pack (n : Nat) (x : Unbounded) (h : Bounds n x) :
    unpack (pack n x h) = x := by cases x; rfl

theorem pack_weight (n a b : Nat) (x : Unbounded) (h : Bounds n x) :
    totalWeight a b (pack n x h) = uTotalWeight a b x := rfl

-- The unbounded source description has exactly the same structural constraints.
def UClosed (x : Unbounded) (u v : Fin x.m) : Prop := u = v ∨ x.adj u v = true
abbrev UReach (x : Unbounded) := ReachRel x.adj

def UValid (n a b : Nat) (x : Unbounded) : Prop :=
  0 < x.m ∧
  (∀ v, x.adj v v = false) ∧
  (∀ u v, x.adj u v = x.adj v u) ∧
  (∀ u v, UReach x u v) ∧
  (∀ u v, (∀ w, UClosed x u w ↔ UClosed x v w) → u = v) ∧
  (∀ i, ∃ v, 0 < x.sBatch i v) ∧
  (∀ i, ∃ v, 0 < x.tBatch i v) ∧
  (∀ v, 0 < x.bare v + usTotal x v + utTotal x v) ∧
  uTotalWeight a b x = n

theorem pack_reach (n : Nat) (x : Unbounded) (h : Bounds n x) (u v : Fin x.m) :
    Reach (pack n x h) u v ↔ UReach x u v := Iff.rfl

theorem pack_valid (n a b : Nat) (x : Unbounded) (h : Bounds n x) :
    Valid a b (pack n x h) ↔ UValid n a b x := by
  constructor
  · intro h'
    exact ⟨h'.1, h'.2.1, h'.2.2.1,
      fun u v => (pack_reach n x h u v).mp (h'.2.2.2.1 u v),
      h'.2.2.2.2⟩
  · intro h'
    exact ⟨h'.1, h'.2.1, h'.2.2.1,
      fun u v => (pack_reach n x h u v).mpr (h'.2.2.2.1 u v),
      h'.2.2.2.2⟩

def encode (n a b : Nat) (x : Unbounded) (hx : UValid n a b x) : State n a b := by
  have h := unbounded_bounds x n a b hx.2.2.2.2.2.1 hx.2.2.2.2.2.2.1 hx.2.2.2.2.2.2.2.1 hx.2.2.2.2.2.2.2.2
  exact ⟨pack n x h, (pack_valid n a b x h).mpr hx⟩

theorem encode_exact (n a b : Nat) (x : Unbounded) (hx : UValid n a b x) :
    unpack (encode n a b x hx).val = x := by
  cases x
  rfl

-- Color exchange is an exact equivalence between the two weighted spaces.
def transpose {n : Nat} (x : Raw n) : Raw n :=
  ⟨x.m, x.tLen, x.sLen, x.adj, x.bare, x.tBatch, x.sBatch⟩

theorem transpose_twice {n : Nat} (x : Raw n) : transpose (transpose x) = x := by
  cases x; rfl

theorem transpose_reach {n : Nat} (x : Raw n) (u v : Vertex x) :
    Reach (transpose x) u v ↔ Reach x u v := Iff.rfl

theorem transpose_weight {n : Nat} (a b : Nat) (x : Raw n) :
    totalWeight b a (transpose x) = totalWeight a b x := by
  unfold totalWeight
  congr 1
  apply List.map_congr_left
  intro v hv
  change (x.bare v).val + (b+2)*tTotal x v + (a+2)*sTotal x v = _
  unfold patchWeight
  omega

theorem transpose_valid {n : Nat} {a b : Nat} {x : Raw n} (h : Valid a b x) :
    Valid b a (transpose x) := by
  refine ⟨h.1, h.2.1, h.2.2.1, fun u v => (transpose_reach x u v).mpr (h.2.2.2.1 u v),
    h.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.1, ?_, ?_⟩
  · intro v
    have hv := h.2.2.2.2.2.2.2.1 v
    change 0 < (x.bare v).val + tTotal x v + sTotal x v
    omega
  · rw [transpose_weight]
    exact h.2.2.2.2.2.2.2.2

def transposeIso {n : Nat} {x y : Raw n} (h : Iso x y) : Iso (transpose x) (transpose y) where
  f := h.f
  g := h.g
  gf := h.gf
  fg := h.fg
  sEq := h.tEq
  tEq := h.sEq
  adjEq := h.adjEq
  bareEq := h.bareEq
  sBatchEq := h.tBatchEq
  tBatchEq := h.sBatchEq

def transposeState {n a b : Nat} (x : State n a b) : State n b a :=
  ⟨transpose x.val, transpose_valid x.property⟩

def transposeClass {n a b : Nat} (x : Classes n a b) : Classes n b a :=
  Quotient.liftOn x (fun y => Quotient.mk _ (transposeState y)) (fun _ _ h => by
    obtain ⟨i⟩ := h
    exact Quotient.sound ⟨transposeIso i⟩)

theorem transposeClass_twice {n a b : Nat} (x : Classes n a b) :
    transposeClass (transposeClass x) = x := by
  refine Quotient.inductionOn x (fun y => ?_)
  change Quotient.mk _ (transposeState (transposeState y)) = Quotient.mk _ y
  congr 1

def positive {n a b : Nat} (x : Classes n a b) : Bool :=
  Quotient.liftOn x (fun y => (y.val.sLen.val + y.val.tLen.val) % 2 == 0) (fun _ _ h => by
    obtain ⟨i⟩ := h
    simp [i.sEq, i.tEq])

theorem transpose_positive {n a b : Nat} (x : Classes n a b) :
    positive (transposeClass x) = positive x := by
  refine Quotient.inductionOn x (fun y => ?_)
  change ((y.val.tLen.val + y.val.sLen.val) % 2 == 0) = ((y.val.sLen.val + y.val.tLen.val) % 2 == 0)
  rw [Nat.add_comm]

-- A numeric size bound for the termination witness, independent of caps.
theorem flatMap_length_le {A B : Type} (xs : List A) (f : A → List B) (k : Nat)
    (h : ∀ x ∈ xs, (f x).length ≤ k) :
    (xs.flatMap f).length ≤ xs.length*k := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem flatMap_length_eq {A B : Type} (xs : List A) (f : A → List B) (k : Nat)
    (h : ∀ x ∈ xs, (f x).length = k) :
    (xs.flatMap f).length = xs.length*k := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [Nat.add_mul, Nat.one_mul, hx, hs, Nat.add_comm]

theorem enumFun_length {A : Type} (alphabet : List A) (n : Nat) :
    (enumFun alphabet n).length = alphabet.length ^ n := by
  induction n with
  | zero => simp [enumFun]
  | succ n ih =>
    rw [enumFun, flatMap_length_eq _ _ (alphabet.length ^ n), Nat.pow_succ, Nat.mul_comm]
    intro a ha
    simp [ih]

theorem finFlatMap_le {B : Type} (m : Nat) (f : Fin m → List B) (k : Nat)
    (h : ∀ i, (f i).length ≤ k) : ((List.finRange m).flatMap f).length ≤ m*k := by
  simpa only [List.length_finRange] using flatMap_length_le (List.finRange m) f k (fun i _ => h i)

def rawBound (n : Nat) : Nat :=
  (n+1) * ((n+1) * ((n+1) * ((2^n)^n * ((n+1)^n * (((n+1)^n)^n * ((n+1)^n)^n)))))

theorem enumRaw_bound (n : Nat) : (enumRaw n).length ≤ rawBound n := by
  unfold enumRaw rawBound
  apply finFlatMap_le
  intro m
  -- All three shape indices belong to Fin (n+1).
  have hm' : m.val ≤ n := Nat.le_of_lt_succ m.isLt
  apply finFlatMap_le
  intro s
  have hs' : s.val ≤ n := Nat.le_of_lt_succ s.isLt
  apply finFlatMap_le
  intro t
  have ht' : t.val ≤ n := Nat.le_of_lt_succ t.isLt
  have hAdj : (enumFun (enumFun enumBool m.val) m.val).length ≤ (2^n)^n := by
    simp only [enumFun_length, enumBool, List.length_cons, List.length_nil]
    apply Nat.le_trans (Nat.pow_le_pow_left (Nat.pow_le_pow_right (by omega : 2 > 0) hm') _)
    apply Nat.pow_le_pow_right (Nat.pow_pos (by omega)) hm'
  have hBare : (enumFun (List.finRange (n+1)) m.val).length ≤ (n+1)^n := by
    simp only [enumFun_length, List.length_finRange]
    exact Nat.pow_le_pow_right (by omega) hm'
  have hS : (enumFun (enumFun (List.finRange (n+1)) m.val) s.val).length ≤ ((n+1)^n)^n := by
    simp only [enumFun_length, List.length_finRange]
    apply Nat.le_trans (Nat.pow_le_pow_left (Nat.pow_le_pow_right (by omega : n+1 > 0) hm') _)
    apply Nat.pow_le_pow_right (Nat.pow_pos (by omega)) hs'
  have hT : (enumFun (enumFun (List.finRange (n+1)) m.val) t.val).length ≤ ((n+1)^n)^n := by
    simp only [enumFun_length, List.length_finRange]
    apply Nat.le_trans (Nat.pow_le_pow_left (Nat.pow_le_pow_right (by omega : n+1 > 0) hm') _)
    apply Nat.pow_le_pow_right (Nat.pow_pos (by omega)) ht'
  apply Nat.le_trans (flatMap_length_le _ _ _ ?_) (Nat.mul_le_mul hAdj (Nat.le_refl _))
  intro adj ha
  apply Nat.le_trans (flatMap_length_le _ _ _ ?_) (Nat.mul_le_mul hBare (Nat.le_refl _))
  intro bare hb
  apply Nat.le_trans (flatMap_length_le _ _ _ ?_) (Nat.mul_le_mul hS (Nat.le_refl _))
  intro sb hs
  simpa only [List.length_map] using hT

theorem enumClasses_bound (n a b : Nat) : (enumClasses n a b).length ≤ rawBound n := by
  unfold enumClasses enumState
  rw [List.length_map]
  exact Nat.le_trans (List.length_filterMap_le _ _) (enumRaw_bound n)

#print axioms enumFun_length
#print axioms enumClasses_bound

#print axioms pack_valid
#print axioms encode_exact
#print axioms transpose_valid
#print axioms transposeClass_twice
#print axioms transpose_positive

#print axioms unbounded_bounds
#print axioms unpack_pack
#print axioms pack_weight
#print axioms enumFun_complete
#print axioms enumRaw_complete
#print axioms Iso.symm
#print axioms Iso.trans
#print axioms stateSetoid
#print axioms enumState_complete
#print axioms enumClasses_complete

end FinitePatch151
