import Std
import Std.Tactic

namespace GraphFibers12

-- Only ordered distinct pairs occur in the countable row system.
structure Pair where
  i : Nat
  j : Nat
  ordered : i < j

abbrev Graph := Nat → Nat → Prop
abbrev NonEdge (G : Graph) := {p : Pair // ¬ G p.i p.j}

@[ext] structure State (G : Graph) where
  a : Nat → Nat → Int
  p : Pair → Int
  q : NonEdge G → Int

def Binary {G : Graph} (s : State G) : Prop :=
  (∀ i k, 0 ≤ s.a i k ∧ s.a i k ≤ 1) ∧
  (∀ p, 0 ≤ s.p p ∧ s.p p ≤ 1) ∧
  (∀ p, 0 ≤ s.q p ∧ s.q p ≤ 1)

def Ternary {G : Graph} (s : State G) : Prop :=
  (∀ i k, -1 ≤ s.a i k ∧ s.a i k ≤ 1) ∧
  (∀ p, -1 ≤ s.p p ∧ s.p p ≤ 1) ∧
  (∀ p, -1 ≤ s.q p ∧ s.q p ≤ 1)

def Kernel {G : Graph} (s : State G) : Prop :=
  (∀ i k, s.a i (k+1) = s.a i k) ∧
  (∀ p : Pair, s.p p = s.a p.i p.j + s.a p.j p.i) ∧
  (∀ p : NonEdge G, s.q p = s.a p.val.i p.val.j - s.a p.val.j p.val.i)

def delta {G : Graph} (s t : State G) : State G :=
  ⟨fun i k => t.a i k - s.a i k, fun p => t.p p - s.p p,
   fun p => t.q p - s.q p⟩

def add {G : Graph} (s t : State G) : State G :=
  ⟨fun i k => s.a i k + t.a i k, fun p => s.p p + t.p p,
   fun p => s.q p + t.q p⟩

-- Equal scalar sums imply equal rows by the independent rational
-- no-cancellation theorem. This predicate is exactly row equality.
def SameRows {G : Graph} (s t : State G) : Prop := Kernel (delta s t)

theorem delta_ternary {G : Graph} {s t : State G} (hs : Binary s) (ht : Binary t) :
    Ternary (delta s t) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i k; have h := hs.1 i k; have h' := ht.1 i k; simp [delta]; omega
  · intro p; have h := hs.2.1 p; have h' := ht.2.1 p; simp [delta]; omega
  · intro p; have h := hs.2.2 p; have h' := ht.2.2 p; simp [delta]; omega

theorem residual_bound (a b c : Int) (ha : -1 ≤ a ∧ a ≤ 1)
    (hb : -1 ≤ b ∧ b ≤ 1) (hc : -1 ≤ c ∧ c ≤ 1) :
    (-3 ≤ a+b-c ∧ a+b-c ≤ 3) ∧ (-3 ≤ a-b-c ∧ a-b-c ≤ 3) ∧
    (-3 ≤ a-b ∧ a-b ≤ 3) := by omega

theorem same_trans {G : Graph} {s t u : State G} (hst : SameRows s t)
    (hsu : SameRows s u) : SameRows t u := by
  unfold SameRows Kernel delta at *
  refine ⟨?_, ?_, ?_⟩
  · intro i k; have h := hst.1 i k; have h' := hsu.1 i k; dsimp at h h' ⊢; omega
  · intro p; have h := hst.2.1 p; have h' := hsu.2.1 p; dsimp at h h' ⊢; omega
  · intro p; have h := hst.2.2 p; have h' := hsu.2.2 p; dsimp at h h' ⊢; omega

theorem copies {G : Graph} {d : State G} (h : Kernel d) (i : Nat) :
    ∀ k, d.a i k = d.a i 0 := by
  intro k; induction k with
  | zero => rfl
  | succ k ih => rw [h.1 i k, ih]

def root {G : Graph} (d : State G) (i : Nat) : Int := d.a i 0

theorem pair_sum {G : Graph} {d : State G} (h : Kernel d) (p : Pair) :
    d.p p = root d p.i + root d p.j := by
  rw [h.2.1 p, copies h p.i p.j, copies h p.j p.i]; rfl

theorem pair_diff {G : Graph} {d : State G} (h : Kernel d) (p : NonEdge G) :
    d.q p = root d p.val.i - root d p.val.j := by
  rw [h.2.2 p, copies h p.val.i p.val.j, copies h p.val.j p.val.i]; rfl

theorem root_bound {G : Graph} {d : State G} (h : Ternary d) (i : Nat) :
    -1 ≤ root d i ∧ root d i ≤ 1 := h.1 i 0

theorem ordered_not_same_sign {G : Graph} {d : State G} (h : Kernel d)
    (ht : Ternary d) {i j : Nat} (hij : i<j) :
    ¬ (root d i = 1 ∧ root d j = 1) ∧ ¬ (root d i = -1 ∧ root d j = -1) := by
  let p : Pair := ⟨i,j,hij⟩
  have he := pair_sum h p
  have hb := ht.2.1 p
  change d.p p = root d i + root d j at he
  omega

theorem unique_pos {G : Graph} {d : State G} (h : Kernel d) (ht : Ternary d)
    {i j : Nat} (hi : root d i = 1) (hj : root d j = 1) : i=j := by
  apply Classical.byContradiction
  intro hn
  have ho : i<j ∨ j<i := by omega
  rcases ho with ho | ho
  · exact (ordered_not_same_sign h ht ho).1 ⟨hi,hj⟩
  · exact (ordered_not_same_sign h ht ho).1 ⟨hj,hi⟩

theorem unique_neg {G : Graph} {d : State G} (h : Kernel d) (ht : Ternary d)
    {i j : Nat} (hi : root d i = -1) (hj : root d j = -1) : i=j := by
  apply Classical.byContradiction
  intro hn
  have ho : i<j ∨ j<i := by omega
  rcases ho with ho | ho
  · exact (ordered_not_same_sign h ht ho).2 ⟨hi,hj⟩
  · exact (ordered_not_same_sign h ht ho).2 ⟨hj,hi⟩

theorem opposite_requires_edge {G : Graph} {d : State G} (h : Kernel d)
    (ht : Ternary d) {i j : Nat} (hij : i<j)
    (hi : root d i ≠ 0) (hj : root d j ≠ 0) : G i j := by
  apply Classical.byContradiction
  intro hn
  let p : NonEdge G := ⟨⟨i,j,hij⟩,hn⟩
  have he := pair_diff h p
  change d.q p = root d i - root d j at he
  have hb := ht.2.2 p
  have hbi := root_bound ht i
  have hbj := root_bound ht j
  have hs := ordered_not_same_sign h ht hij
  omega

theorem kernel_root_determines {G : Graph} {d e : State G}
    (hd : Kernel d) (he : Kernel e) (hr : ∀ i, root d i = root e i) : d=e := by
  apply State.ext
  · funext i k; rw [copies hd i k, copies he i k]; exact hr i
  · funext p; rw [pair_sum hd p, pair_sum he p, hr p.i, hr p.j]
  · funext p; rw [pair_diff hd p, pair_diff he p, hr p.val.i, hr p.val.j]

theorem delta_injective {G : Graph} {s t u : State G} (h : delta s t = delta s u) : t=u := by
  apply State.ext
  · funext i k; have h' := congrArg (fun z : State G => z.a i k) h; simp [delta] at h'; omega
  · funext p; have h' := congrArg (fun z : State G => z.p p) h; simp [delta] at h'; omega
  · funext p; have h' := congrArg (fun z : State G => z.q p) h; simp [delta] at h'; omega

theorem fiber_root_injective {G : Graph} {s t u : State G}
    (ht : SameRows s t) (hu : SameRows s u)
    (h : ∀ i, root (delta s t) i = root (delta s u) i) : t=u :=
  delta_injective (kernel_root_determines ht hu h)

-- An optional index for each sign is a complete code of every ternary
-- kernel element, so every scalar fiber injects into a countable set.
noncomputable def signIndex {G : Graph} (d : State G) (v : Int) : Option Nat := by
  classical
  exact if h : ∃ i, root d i = v then some (Classical.choose h) else none

theorem signIndex_spec {G : Graph} {d : State G} {v : Int} {i : Nat}
    (huniq : ∀ j k, root d j = v → root d k = v → j=k) :
    signIndex d v = some i ↔ root d i = v := by
  classical
  unfold signIndex
  split
  · rename_i h
    have hc := Classical.choose_spec h
    constructor
    · intro he; simp at he; rw [← he]; exact hc
    · intro hi; have hci := huniq _ _ hc hi; simp [hci]
  · rename_i h
    constructor
    · intro he; contradiction
    · intro hi; exact False.elim (h ⟨i,hi⟩)

theorem sign_code_injective {G : Graph} {s t u : State G}
    (hs : Binary s) (ht : Binary t) (hu : Binary u)
    (htr : SameRows s t) (hur : SameRows s u)
    (hp : signIndex (delta s t) 1 = signIndex (delta s u) 1)
    (hn : signIndex (delta s t) (-1) = signIndex (delta s u) (-1)) : t=u := by
  have hdt := delta_ternary hs ht
  have hdu := delta_ternary hs hu
  apply fiber_root_injective htr hur
  intro i
  have hpos : root (delta s t) i = 1 ↔ root (delta s u) i = 1 := by
    rw [← signIndex_spec (fun _ _ => unique_pos htr hdt), ← signIndex_spec (fun _ _ => unique_pos hur hdu), hp]
  have hneg : root (delta s t) i = -1 ↔ root (delta s u) i = -1 := by
    rw [← signIndex_spec (fun _ _ => unique_neg htr hdt), ← signIndex_spec (fun _ _ => unique_neg hur hdu), hn]
  have hbt := root_bound hdt i
  have hbu := root_bound hdu i
  omega

-- A partition graph: every nonzero difference stays inside one block.
def BlockGraph (block : Nat → Nat) : Graph := fun i j => block i = block j

theorem block_support {block : Nat → Nat} {d : State (BlockGraph block)}
    (hd : Kernel d) (ht : Ternary d) {i j : Nat}
    (hi : root d i ≠ 0) (hj : root d j ≠ 0) : block i=block j := by
  by_cases h : i=j
  · simp [h]
  have ho : i<j ∨ j<i := by omega
  rcases ho with ho | ho
  · exact opposite_requires_edge hd ht ho hi hj
  · exact (opposite_requires_edge hd ht ho hj hi).symm

theorem one_block_for_fiber {block : Nat → Nat} {s t u : State (BlockGraph block)}
    (hs : Binary s) (ht : Binary t) (hu : Binary u)
    (htr : SameRows s t) (hur : SameRows s u)
    {i j : Nat} (hi : root (delta s t) i ≠ 0)
    (hj : root (delta s u) j ≠ 0) : block i=block j := by
  apply Classical.byContradiction
  intro hne
  have hti : root (delta s t) j = 0 := by
    apply Classical.byContradiction
    intro h; exact hne (block_support htr (delta_ternary hs ht) hi h)
  have huj : root (delta s u) i = 0 := by
    apply Classical.byContradiction
    intro h; exact hne (block_support hur (delta_ternary hs hu) h hj)
  have htu := same_trans htr hur
  have hbtu := delta_ternary ht hu
  have h1 : root (delta t u) i ≠ 0 := by simp [root,delta] at hi huj ⊢; omega
  have h2 : root (delta t u) j ≠ 0 := by simp [root,delta] at hj hti ⊢; omega
  exact hne (block_support htu hbtu h1 h2)

-- Construct an exact fiber of cardinality 1+|C| for every clique C.
def Clique (G : Graph) (C : Nat → Prop) : Prop :=
  ∀ i j, i<j → C i → C j → G i j

noncomputable def base {G : Graph} (C : Nat → Prop) : State G := by
  classical
  exact ⟨fun i k => if k=1 ∧ ¬ C i then 1 else 0,
    fun _ => 0, fun p => if C p.val.j then 1 else 0⟩

def hit (i j : Nat) : Int := if i=j then 1 else 0

def shift {G : Graph} (i : Nat) : State G :=
  ⟨fun n _ => hit n i, fun p => hit p.i i + hit p.j i,
   fun p => hit p.val.i i - hit p.val.j i⟩

theorem hit_bound (i j : Nat) : 0 ≤ hit i j ∧ hit i j ≤ 1 := by
  unfold hit; split <;> omega

theorem base_binary {G : Graph} (C : Nat → Prop) : Binary (base (G:=G) C) := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro i k; unfold base; dsimp; split <;> omega
  · intro p; simp [base]
  · intro p; unfold base; dsimp; split <;> omega

theorem base_root_zero {G : Graph} (C : Nat → Prop) (i : Nat) :
    root (base (G:=G) C) i = 0 := by
  classical
  simp [root,base]

theorem shift_kernel {G : Graph} (i : Nat) : Kernel (shift (G:=G) i) := by
  exact ⟨fun _ _ => rfl, fun _ => rfl, fun _ => rfl⟩

theorem shift_binary {G : Graph} {C : Nat → Prop} (hc : Clique G C)
    {i : Nat} (hi : C i) : Binary (add (base (G:=G) C) (shift i)) := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro n k
    simp only [add, base, shift, hit]
    split <;> split <;> simp_all <;> omega
  · intro p
    simp only [add, base, shift, hit, Int.zero_add]
    have hp := p.ordered
    split <;> split <;> omega
  · intro p
    have hp := p.val.ordered
    have hn := p.property
    have hcl := hc p.val.i p.val.j hp
    simp only [add, base, shift, hit]
    split <;> split <;> split <;> simp_all <;> omega

theorem delta_add {G : Graph} (s d : State G) : delta s (add s d) = d := by
  apply State.ext
  · funext i k; simp [delta,add] <;> omega
  · funext p; simp [delta,add] <;> omega
  · funext p; simp [delta,add] <;> omega

theorem same_base_shift {G : Graph} (C : Nat → Prop) (i : Nat) :
    SameRows (base (G:=G) C) (add (base C) (shift i)) := by
  unfold SameRows; rw [delta_add]; exact shift_kernel i

theorem same_self {G : Graph} (s : State G) : SameRows s s := by
  simp [SameRows, Kernel, delta]

theorem exact_clique_fiber {G : Graph} {C : Nat → Prop} {t : State G}
    (ht : Binary t) (hr : SameRows (base C) t) :
    t = base C ∨ ∃ i, C i ∧ t = add (base C) (shift i) := by
  classical
  have hbase := base_binary (G:=G) C
  have hdt := delta_ternary hbase ht
  have hnonneg : ∀ i, 0 ≤ root (delta (base C) t) i := by
    intro i; have h := ht.1 i 0; simp [root,delta,base]; omega
  by_cases hp : ∃ i, root (delta (base C) t) i = 1
  · obtain ⟨i,hi⟩ := hp
    right
    have hci : C i := by
      apply Classical.byContradiction
      intro hc
      have hb : (base (G:=G) C).a i 1 = 1 := by simp [base,hc]
      have hcp := copies hr i 1
      change t.a i 1 - (base (G:=G) C).a i 1 = root (delta (base C) t) i at hcp
      have htb := ht.1 i 1
      omega
    refine ⟨i,hci,?_⟩
    apply fiber_root_injective hr (same_base_shift C i)
    intro j
    rw [delta_add]
    by_cases hj : j=i
    · subst j; simpa [root,shift,hit] using hi
    · have hbn := root_bound hdt j
      have hnn := hnonneg j
      have hnot : root (delta (base C) t) j ≠ 1 := by
        intro h; exact hj (unique_pos hr hdt h hi)
      have hz : root (delta (base C) t) j = 0 := by omega
      simpa [root,shift,hit,hj] using hz
  · left
    apply fiber_root_injective hr (same_self (base C))
    intro j
    have hbn := root_bound hdt j
    have hnn := hnonneg j
    have hnot : root (delta (base C) t) j ≠ 1 := fun h => hp ⟨j,h⟩
    have hz : root (delta (base C) t) j = 0 := by omega
    simpa [root,delta] using hz

theorem shift_distinct_base {G : Graph} (C : Nat → Prop) (i : Nat) :
    add (base (G:=G) C) (shift i) ≠ base C := by
  intro h; have h' := congrArg (fun s : State G => s.a i 0) h
  simp [add,shift,hit] at h'
  omega

theorem shift_injective {G : Graph} (C : Nat → Prop) {i j : Nat}
    (h : add (base (G:=G) C) (shift i) = add (base C) (shift j)) : i=j := by
  apply Classical.byContradiction
  intro hn
  have h' := congrArg (fun s : State G => s.a i 0) h
  simp [add,shift,hit,hn] at h'
  omega

#print axioms delta_ternary
#print axioms residual_bound
#print axioms same_trans
#print axioms copies
#print axioms pair_sum
#print axioms pair_diff
#print axioms unique_pos
#print axioms unique_neg
#print axioms opposite_requires_edge
#print axioms kernel_root_determines
#print axioms fiber_root_injective
#print axioms sign_code_injective
#print axioms block_support
#print axioms one_block_for_fiber
#print axioms base_binary
#print axioms shift_kernel
#print axioms shift_binary
#print axioms same_base_shift
#print axioms exact_clique_fiber
#print axioms shift_distinct_base
#print axioms shift_injective
end GraphFibers12
