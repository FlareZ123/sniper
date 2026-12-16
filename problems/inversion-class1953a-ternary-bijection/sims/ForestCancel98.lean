import Std

namespace ForestCancel98

-- A rank-decreasing partial bijection, with a second invariant bounding
-- rank so the inverse also terminates. No finiteness of the ambient type.
variable {X : Type}

inductive Chain (R : X -> X -> Prop) : X -> X -> Prop
  | nil (x) : Chain R x x
  | cons {x y z} : R x y -> Chain R y z -> Chain R x z

theorem Chain.trans {R : X -> X -> Prop} {a b c : X}
    (h : Chain R a b) (k : Chain R b c) : Chain R a c := by
  induction h with
  | nil => exact k
  | cons h _ ih => exact .cons h (ih k)

theorem Chain.reverse {R : X -> X -> Prop} {a b : X}
    (h : Chain R a b) : Chain (fun x y => R y x) b a := by
  induction h with
  | nil => exact .nil _
  | cons h _ ih => exact ih.trans (.cons h (.nil _))

def Terminal (R : X -> X -> Prop) (x : X) := forall y, Not (R x y)

def Source (R : X -> X -> Prop) (x : X) := forall y, Not (R y x)

theorem terminal_exists (R : X -> X -> Prop) (rank : X -> Nat)
    (dec : forall x y, R x y -> rank y < rank x) (x : X) :
    Exists fun y => Chain R x y /\ Terminal R y := by
  classical
  have aux : forall n (x : X), rank x = n -> Exists fun y => Chain R x y /\ Terminal R y := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x hx
      by_cases h : Exists fun y => R x y
      · obtain ⟨y, hy⟩ := h
        have lt : rank y < n := hx ▸ dec x y hy
        obtain ⟨z, hyz, hz⟩ := ih (rank y) lt y rfl
        exact ⟨z, .cons hy hyz, hz⟩
      · exact ⟨x, .nil _, fun y hy => h ⟨y,hy⟩⟩
  exact aux (rank x) x rfl

theorem terminal_unique (R : X -> X -> Prop)
    (func : forall x y z, R x y -> R x z -> y = z)
    {x a b : X} (ha : Chain R x a) (hb : Chain R x b)
    (ta : Terminal R a) (tb : Terminal R b) : a = b := by
  induction ha with
  | nil x =>
    cases hb with
    | nil => rfl
    | cons h _ => exact False.elim (ta _ h)
  | cons h _ ih =>
    cases hb with
    | nil => exact False.elim (tb _ h)
    | cons h' hb =>
      have eq := func _ _ _ h h'
      subst eq
      exact ih hb ta

theorem source_terminal_bijective (R : X -> X -> Prop) (rank mass : X -> Nat)
    (bounded : forall x, rank x <= mass x)
    (dec : forall x y, R x y -> rank y < rank x)
    (invar : forall x y, R x y -> mass y = mass x)
    (func : forall x y z, R x y -> R x z -> y = z)
    (cofunc : forall x y z, R y x -> R z x -> y = z) :
    (forall x, Source R x -> Exists fun y => Terminal R y /\ Chain R x y /\
      forall z, Terminal R z -> Chain R x z -> z = y) /\
    (forall y, Terminal R y -> Exists fun x => Source R x /\ Chain R x y /\
      forall z, Source R z -> Chain R z y -> z = x) := by
  constructor
  · intro x _
    obtain ⟨y, hxy, ty⟩ := terminal_exists R rank dec x
    exact ⟨y, ty, hxy, fun z tz hxz => terminal_unique R func hxz hxy tz ty⟩
  · intro y _
    let S : X -> X -> Prop := fun a b => R b a
    let r : X -> Nat := fun a => mass a - rank a
    have ds : forall a b, S a b -> r b < r a := by
      intro a b hab
      have hd := dec b a hab
      have hm := invar b a hab
      have hb := bounded b
      have ha := bounded a
      dsimp [r]
      omega
    obtain ⟨x, hyx, sx⟩ := terminal_exists S r ds y
    have hxy : Chain R x y := hyx.reverse
    exact ⟨x, sx, hxy, fun z sz hzy => terminal_unique S cofunc hzy.reverse hyx sz sx⟩

-- The two concrete forest sizes and splice locations. Their equalities
-- show that every forward move merges exactly three final trees and
-- restores the exact parent length. The resulting internal node lies
-- in the tail (II) or the auxiliary block (I).
theorem typeII_slots (h d s j : Nat) (hs : s <= h) (hj : 1 <= j) (hjd : j <= d) :
    let parent := 2*h+d-s
    let child := 2*(h+1)+j-s
    let pos := 2*h-s+j
    child = pos+2 /\ pos+(d-j)=parent /\
    2*h-s < pos /\ pos <= parent := by
  dsimp
  omega

theorem typeI_slots (h d s j : Nat) (hs : s <= h) (hj : 1 <= j) (hjh : j <= h) :
    let parent := 2*h+d-s
    let child := 2*(j+1)+(h-j)-s
    let pos := h-s+j
    child = pos+2 /\ pos+(h-j+d)=parent /\
    h-s < pos /\ pos <= 2*h-s := by
  dsimp
  omega

theorem minI_slots (h s : Nat) (hs : s <= h) :
    2*1+h-s=(h-s)+2 := by omega

-- A literal 3-way tail splice: pack the last three trees, then append
-- arbitrary prescribed leaves. Unpack by dropping those leaves and
-- expanding exactly the packed node, irrespective of forest shapes.
inductive Tree where
  | leaf
  | node (a b c : Tree)
  deriving DecidableEq

def size : Tree -> Nat
  | .leaf => 0
  | .node a b c => 1 + size a + size b + size c

def massF (f : List Tree) := (f.map size).sum

theorem massF_append (a b : List Tree) : massF (a++b)=massF a+massF b := by
  simp [massF, List.sum_append]

theorem leaf_padding_mass (n : Nat) : massF (List.replicate n Tree.leaf) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [massF, List.replicate_succ, size, massF] at *

theorem splice_mass (p : List Tree) (a b c : Tree) (n : Nat) :
    massF (p ++ [Tree.node a b c] ++ List.replicate n Tree.leaf) =
      1 + massF (p ++ [a,b,c]) := by
  rw [massF_append, leaf_padding_mass, Nat.add_zero, massF_append, massF_append]
  simp [massF, size]
  omega

end ForestCancel98

#print axioms ForestCancel98.source_terminal_bijective
#print axioms ForestCancel98.typeII_slots
#print axioms ForestCancel98.typeI_slots
#print axioms ForestCancel98.minI_slots
#print axioms ForestCancel98.splice_mass
