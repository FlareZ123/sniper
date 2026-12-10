import Std
import Std.Tactic

namespace GraphFiberReview54

-- Independently model exact rows of the source candidate. Only actual
-- ordered-pair columns are represented; nonedges carry a difference column.
structure Pair where
  lo : Nat
  hi : Nat
  lt : lo < hi

abbrev Graph := Nat → Nat → Prop
abbrev NonEdge (G : Graph) := {p : Pair // ¬ G p.lo p.hi}

@[ext] structure State (G : Graph) where
  a : Nat → Nat → Int
  p : Pair → Int
  q : NonEdge G → Int

def binary {G : Graph} (x : State G) : Prop :=
  (∀ i k, 0 ≤ x.a i k ∧ x.a i k ≤ 1) ∧
  (∀ z, 0 ≤ x.p z ∧ x.p z ≤ 1) ∧
  (∀ z, 0 ≤ x.q z ∧ x.q z ≤ 1)

-- Literal inhomogeneous row equality, independently of the author's Kernel.
def same {G : Graph} (x y : State G) : Prop :=
  (∀ i k, x.a i (k+1) - x.a i k = y.a i (k+1) - y.a i k) ∧
  (∀ z, x.a z.lo z.hi + x.a z.hi z.lo - x.p z =
        y.a z.lo z.hi + y.a z.hi z.lo - y.p z) ∧
  (∀ z, x.a z.val.lo z.val.hi - x.a z.val.hi z.val.lo - x.q z =
        y.a z.val.lo z.val.hi - y.a z.val.hi z.val.lo - y.q z)

def d {G : Graph} (x y : State G) (i : Nat) := y.a i 0 - x.a i 0

theorem same_of_same {G : Graph} {x y z : State G}
    (hxy : same x y) (hxz : same x z) : same y z := by
  exact ⟨fun i k => (hxy.1 i k).symm.trans (hxz.1 i k),
    fun p => (hxy.2.1 p).symm.trans (hxz.2.1 p),
    fun p => (hxy.2.2 p).symm.trans (hxz.2.2 p)⟩

theorem copy_diff {G : Graph} {x y : State G} (h : same x y) (i : Nat) :
    ∀ k, y.a i k - x.a i k = d x y i := by
  intro k; induction k with
  | zero => rfl
  | succ k ih => have h' := h.1 i k; omega

theorem sum_diff {G : Graph} {x y : State G} (h : same x y) (z : Pair) :
    y.p z - x.p z = d x y z.lo + d x y z.hi := by
  have h' := h.2.1 z
  have h1 := copy_diff h z.lo z.hi
  have h2 := copy_diff h z.hi z.lo
  omega

theorem nonedge_diff {G : Graph} {x y : State G} (h : same x y) (z : NonEdge G) :
    y.q z - x.q z = d x y z.val.lo - d x y z.val.hi := by
  have h' := h.2.2 z
  have h1 := copy_diff h z.val.lo z.val.hi
  have h2 := copy_diff h z.val.hi z.val.lo
  omega

theorem root_injective {G : Graph} {x y z : State G}
    (hxy : same x y) (hxz : same x z) (hr : ∀ i, y.a i 0 = z.a i 0) : y = z := by
  apply State.ext
  · funext i k; have h1 := copy_diff hxy i k; have h2 := copy_diff hxz i k
    unfold d at h1 h2; have h3 := hr i; omega
  · funext p; have h1 := sum_diff hxy p; have h2 := sum_diff hxz p
    unfold d at h1 h2; have h3 := hr p.lo; have h4 := hr p.hi; omega
  · funext p; have h1 := nonedge_diff hxy p; have h2 := nonedge_diff hxz p
    unfold d at h1 h2; have h3 := hr p.val.lo; have h4 := hr p.val.hi; omega

theorem root_ternary {G : Graph} {x y : State G} (hx : binary x) (hy : binary y) (i : Nat) :
    -1 ≤ d x y i ∧ d x y i ≤ 1 := by
  have h1 := hx.1 i 0; have h2 := hy.1 i 0; unfold d; omega

theorem ordered_pair {G : Graph} {x y : State G} (hx : binary x) (hy : binary y)
    (h : same x y) {i j : Nat} (hij : i < j) :
    -1 ≤ d x y i + d x y j ∧ d x y i + d x y j ≤ 1 := by
  let p : Pair := ⟨i,j,hij⟩
  have h1 := hx.2.1 p; have h2 := hy.2.1 p; have h3 := sum_diff h p
  change y.p p - x.p p = d x y i + d x y j at h3
  omega

theorem at_most_one_pos {G : Graph} {x y : State G} (hx : binary x) (hy : binary y)
    (h : same x y) {i j : Nat} (hi : d x y i = 1) (hj : d x y j = 1) : i = j := by
  apply Classical.byContradiction
  intro hn
  have ho : i < j ∨ j < i := by omega
  rcases ho with ho | ho
  · have hh := ordered_pair hx hy h ho; omega
  · have hh := ordered_pair hx hy h ho; omega

theorem at_most_one_neg {G : Graph} {x y : State G} (hx : binary x) (hy : binary y)
    (h : same x y) {i j : Nat} (hi : d x y i = -1) (hj : d x y j = -1) : i = j := by
  apply Classical.byContradiction
  intro hn
  have ho : i < j ∨ j < i := by omega
  rcases ho with ho | ho
  · have hh := ordered_pair hx hy h ho; omega
  · have hh := ordered_pair hx hy h ho; omega

theorem nonzero_pair_edge {G : Graph} {x y : State G} (hx : binary x) (hy : binary y)
    (h : same x y) {i j : Nat} (hij : i < j)
    (hi : d x y i ≠ 0) (hj : d x y j ≠ 0) : G i j := by
  apply Classical.byContradiction
  intro hn
  let p : NonEdge G := ⟨⟨i,j,hij⟩,hn⟩
  have h1 := hx.2.2 p; have h2 := hy.2.2 p
  have h3 := nonedge_diff h p
  change y.q p - x.q p = d x y i - d x y j at h3
  have h4 := root_ternary hx hy i; have h5 := root_ternary hx hy j
  have h6 := ordered_pair hx hy h hij; omega

-- A countable code for root differences, independently defined using options.
noncomputable def signCode {G : Graph} (x y : State G) (s : Int) : Option Nat := by
  classical
  exact if h : ∃ i, d x y i = s then some (Classical.choose h) else none

theorem code_spec {G : Graph} {x y : State G} {s : Int}
    (hu : ∀ i j, d x y i = s → d x y j = s → i = j) (i : Nat) :
    signCode x y s = some i ↔ d x y i = s := by
  classical
  unfold signCode
  split
  · rename_i h; have hc := Classical.choose_spec h
    constructor
    · intro he; simp at he; rwa [← he]
    · intro hi; have hci := hu _ _ hc hi; simp [hci]
  · rename_i h; constructor
    · intro he; contradiction
    · intro hi; exact False.elim (h ⟨i,hi⟩)

theorem all_fiber_code_injective {G : Graph} {x y z : State G}
    (hx : binary x) (hy : binary y) (hz : binary z)
    (hxy : same x y) (hxz : same x z)
    (hp : signCode x y 1 = signCode x z 1) (hn : signCode x y (-1) = signCode x z (-1)) : y = z := by
  apply root_injective hxy hxz
  intro i
  have hpos : d x y i = 1 ↔ d x z i = 1 := by
    rw [← code_spec (fun _ _ => at_most_one_pos hx hy hxy),
      ← code_spec (fun _ _ => at_most_one_pos hx hz hxz), hp]
  have hneg : d x y i = -1 ↔ d x z i = -1 := by
    rw [← code_spec (fun _ _ => at_most_one_neg hx hy hxy),
      ← code_spec (fun _ _ => at_most_one_neg hx hz hxz), hn]
  have h1 := root_ternary hx hy i; have h2 := root_ternary hx hz i
  unfold d at *; omega

-- Every pair of root supports in a block graph lies in a single block.
def Block (b : Nat → Nat) : Graph := fun i j => b i = b j

theorem support_block {b : Nat → Nat} {x y : State (Block b)}
    (hx : binary x) (hy : binary y) (h : same x y) {i j : Nat}
    (hi : d x y i ≠ 0) (hj : d x y j ≠ 0) : b i = b j := by
  have ho : i = j ∨ i < j ∨ j < i := by omega
  rcases ho with ho | ho | ho
  · simp [ho]
  · exact nonzero_pair_edge hx hy h ho hi hj
  · exact (nonzero_pair_edge hx hy h ho hj hi).symm

theorem fiber_block {b : Nat → Nat} {x y z : State (Block b)}
    (hx : binary x) (hy : binary y) (hz : binary z)
    (hxy : same x y) (hxz : same x z) {i j : Nat}
    (hi : d x y i ≠ 0) (hj : d x z j ≠ 0) : b i = b j := by
  apply Classical.byContradiction
  intro hn
  have h1 : d x y j = 0 := by
    apply Classical.byContradiction
    intro h; exact hn (support_block hx hy hxy hi h)
  have h2 : d x z i = 0 := by
    apply Classical.byContradiction
    intro h; exact hn (support_block hx hz hxz h hj)
  have h3 : d y z i ≠ 0 := by unfold d at *; omega
  have h4 : d y z j ≠ 0 := by unfold d at *; omega
  exact hn (support_block hy hz (same_of_same hxy hxz) h3 h4)

-- Independently construct a full clique-fiber witness.
def clique (G : Graph) (C : Nat → Prop) : Prop := ∀ i j, i < j → C i → C j → G i j

def hit (i j : Nat) : Int := if i = j then 1 else 0

noncomputable def base {G : Graph} (C : Nat → Prop) : State G := by
  classical
  exact ⟨fun i k => if ¬ C i ∧ k = 1 then 1 else 0, fun _ => 0,
    fun p => if C p.val.hi then 1 else 0⟩

noncomputable def moved {G : Graph} (C : Nat → Prop) (i : Nat) : State G :=
  let x := base (G:=G) C
  ⟨fun j k => x.a j k + hit j i, fun p => x.p p + hit p.lo i + hit p.hi i,
   fun p => x.q p + hit p.val.lo i - hit p.val.hi i⟩

theorem base_ok {G : Graph} (C : Nat → Prop) : binary (base (G:=G) C) := by
  classical
  refine ⟨?_,?_,?_⟩
  · intro i k; simp only [base]; split <;> omega
  · intro p; simp [base]
  · intro p; simp only [base]; split <;> omega

theorem root_base_zero {G : Graph} (C : Nat → Prop) (i : Nat) : (base (G:=G) C).a i 0 = 0 := by
  classical simp [base]

theorem moved_same {G : Graph} (C : Nat → Prop) (i : Nat) : same (base (G:=G) C) (moved C i) := by
  refine ⟨?_,?_,?_⟩
  · intro j k; simp only [moved]; omega
  · intro p; simp only [moved]; omega
  · intro p; simp only [moved]; omega

theorem moved_ok {G : Graph} {C : Nat → Prop} (hc : clique G C) {i : Nat} (hi : C i) :
    binary (moved (G:=G) C i) := by
  classical
  refine ⟨?_,?_,?_⟩
  · intro j k; simp only [moved,base,hit]; split <;> split <;> simp_all <;> omega
  · intro p; have h := p.lt; simp only [moved,base,hit]; split <;> split <;> omega
  · intro p; have h := p.val.lt; have hn := p.property; have hc' := hc _ _ h
    simp only [moved,base,hit]; split <;> split <;> split <;> simp_all <;> omega

theorem base_only_clique {G : Graph} {C : Nat → Prop} {y : State G}
    (hy : binary y) (h : same (base C) y) :
    y = base C ∨ ∃ i, C i ∧ y = moved C i := by
  classical
  have hx := base_ok (G:=G) C
  have hnon : ∀ j, 0 ≤ d (base C) y j := by
    intro j; have h1 := hy.1 j 0; simp only [d,root_base_zero]; omega
  by_cases hp : ∃ i, d (base C) y i = 1
  · obtain ⟨i,hi⟩ := hp
    have hci : C i := by
      apply Classical.byContradiction
      intro hn
      have h1 : (base (G:=G) C).a i 1 = 1 := by simp [base,hn]
      have h2 := copy_diff h i 1; have h3 := hy.1 i 1; omega
    right; refine ⟨i,hci,?_⟩
    apply root_injective h (moved_same C i)
    intro j; have hb := root_ternary hx hy j; have hn := hnon j
    by_cases hj : j = i
    · subst j; simp only [d,root_base_zero,Int.sub_zero] at hi
      simp [moved,root_base_zero,hit,hi]
    · have hnot : d (base C) y j ≠ 1 := fun h' => hj (at_most_one_pos hx hy h h' hi)
      have hz : d (base C) y j = 0 := by omega
      simp only [d,root_base_zero,Int.sub_zero] at hz
      simp [moved,root_base_zero,hit,hj,hz]
  · left
    have hself : same (base (G:=G) C) (base C) := by exact ⟨fun _ _ => rfl,fun _ => rfl,fun _ => rfl⟩
    apply root_injective h hself
    intro j; have hb := root_ternary hx hy j; have hn := hnon j
    have hnot : d (base C) y j ≠ 1 := fun hh => hp ⟨j,hh⟩
    have hz : d (base C) y j = 0 := by omega
    simp only [d,root_base_zero,Int.sub_zero] at hz
    simp [root_base_zero,hz]

theorem moved_distinct {G : Graph} (C : Nat → Prop) (i : Nat) : moved (G:=G) C i ≠ base C := by
  intro h; have h' := congrArg (fun z : State G => z.a i 0) h
  simp [moved,root_base_zero,hit] at h'

theorem moved_injective {G : Graph} (C : Nat → Prop) {i j : Nat} (h : moved (G:=G) C i = moved C j) : i = j := by
  apply Classical.byContradiction
  intro hn
  have h' := congrArg (fun z : State G => z.a i 0) h
  simp [moved,root_base_zero,hit,hn] at h'

#print axioms same_of_same
#print axioms copy_diff
#print axioms sum_diff
#print axioms nonedge_diff
#print axioms root_injective
#print axioms root_ternary
#print axioms ordered_pair
#print axioms at_most_one_pos
#print axioms at_most_one_neg
#print axioms nonzero_pair_edge
#print axioms all_fiber_code_injective
#print axioms fiber_block
#print axioms base_ok
#print axioms moved_same
#print axioms moved_ok
#print axioms base_only_clique
#print axioms moved_distinct
#print axioms moved_injective

end GraphFiberReview54
