import Std

namespace GenusMatch8

/-- A rooted ordered tree with one retained-bit per edge. `attach` joins
    the two disjoint rooted trees by an edge, retaining the left root. -/
inductive Tree where
  | leaf
  | attach (retained : Bool) (left right : Tree)
  deriving Repr, DecidableEq

/-- Actual feasible edge matchings, counted by size and root incidence.
    No optimum or dynamic-program value occurs in this definition. -/
inductive Matching : Tree → Bool → Nat → Prop where
  | leaf : Matching .leaf false 0
  | skip {e l r b c a d} : Matching l b a → Matching r c d →
      Matching (.attach e l r) b (a+d)
  | take {l r a d} : Matching l false a → Matching r false d →
      Matching (.attach true l r) true (a+d+1)

/-- Pair of root-free and unrestricted dynamic-program optima. -/
def opt : Tree → Nat × Nat
  | .leaf => (0,0)
  | .attach e l r =>
      let (a,b) := opt l
      let (c,d) := opt r
      (a+d, if e then max (b+d) (a+c+1) else b+d)

def free (t : Tree) : Nat := (opt t).1
def best (t : Tree) : Nat := (opt t).2

@[simp] theorem free_leaf : free .leaf = 0 := rfl
@[simp] theorem best_leaf : best .leaf = 0 := rfl
@[simp] theorem free_attach (e l r) : free (.attach e l r) = free l + best r := by
  simp [free, best, opt]
@[simp] theorem best_attach (e l r) : best (.attach e l r) =
    if e then max (best l + best r) (free l + free r + 1) else best l + best r := by
  simp [free, best, opt]

/-- The gap between unrestricted and root-free optimum is exactly 0 or 1. -/
theorem opt_bounds (t : Tree) : free t ≤ best t ∧ best t ≤ free t + 1 := by
  induction t with
  | leaf => simp
  | attach e l r hl hr =>
    obtain ⟨hl1,hl2⟩ := hl
    obtain ⟨hr1,hr2⟩ := hr
    cases e <;> simp only [free_attach,best_attach, Bool.false_eq_true, ite_false, ite_true]
    · omega
    · omega

/-- Every feasible matching obeys both bounds (second when root unused). -/
theorem matching_upper {t b n} (h : Matching t b n) :
    n ≤ best t ∧ (b = false → n ≤ free t) := by
  induction h with
  | leaf => simp
  | @skip e l r b c a d h1 h2 ih1 ih2 =>
    obtain ⟨h11,h12⟩ := ih1
    obtain ⟨h21,h22⟩ := ih2
    constructor
    · cases e <;> simp <;> omega
    · intro hb
      simp
      have hh := h12 hb
      omega
  | @take l r a d h1 h2 ih1 ih2 =>
    obtain ⟨h11,h12⟩ := ih1
    obtain ⟨h21,h22⟩ := ih2
    have hl := h12 rfl
    have hr := h22 rfl
    simp
    omega

/-- Both optima are attained by actual feasible matchings. -/
theorem matching_attained (t : Tree) : Matching t false (free t) ∧
    ∃ b, Matching t b (best t) := by
  induction t with
  | leaf => exact ⟨Matching.leaf, false, Matching.leaf⟩
  | attach e l r hl hr =>
    obtain ⟨hfl,bl,hbl⟩ := hl
    obtain ⟨hfr,br,hbr⟩ := hr
    constructor
    · rw [free_attach]
      exact Matching.skip hfl hbr
    · cases e with
      | false =>
        simp only [best_attach, Bool.false_eq_true, ite_false]
        exact ⟨bl, Matching.skip hbl hbr⟩
      | true =>
        simp only [best_attach, ite_true]
        by_cases h : best l + best r ≤ free l + free r + 1
        · rw [Nat.max_eq_right h]
          exact ⟨true, Matching.take hfl hfr⟩
        · rw [Nat.max_eq_left (by omega)]
          exact ⟨bl, Matching.skip hbl hbr⟩

def inc (t : Tree) : Bool := decide (free t < best t)

theorem best_eq_free_inc (t : Tree) : best t = free t + (if inc t then 1 else 0) := by
  obtain ⟨h1,h2⟩ := opt_bounds t
  by_cases h : free t < best t <;> simp [inc, h] <;> omega

theorem inc_attach (e : Bool) (l r : Tree) :
    inc (.attach e l r) = (inc l || (e && !inc r)) := by
  obtain ⟨hl1,hl2⟩ := opt_bounds l
  obtain ⟨hr1,hr2⟩ := opt_bounds r
  unfold inc
  cases e <;> simp only [free_attach,best_attach,Bool.false_eq_true, ite_false, ite_true, Bool.false_and, Bool.or_false]
  · apply Bool.eq_iff_iff.mpr
    simp <;> omega
  · apply Bool.eq_iff_iff.mpr
    simp
    omega

/-- The extra contribution when joining two disjoint rooted trees. -/
theorem best_attach_add (e : Bool) (l r : Tree) :
    best (.attach e l r) = best l + best r +
      (if e && !inc l && !inc r then 1 else 0) := by
  have h := best_eq_free_inc (.attach e l r)
  have hl := best_eq_free_inc l
  rw [free_attach, inc_attach] at h
  cases e <;> cases a : inc l <;> cases b : inc r <;>
    simp [a,b] at h hl ⊢ <;> omega

/-- Root-state weight from the *attained* maximum matching size. -/
def weight (x : Nat) (b : Bool) (t : Tree) : Nat :=
  if inc t = b then x ^ best t else 0

/-- Exact root-zero contribution from both choices of one joining edge. -/
theorem pair_zero (x : Nat) (l r : Tree) :
    weight x false (.attach false l r) + weight x false (.attach true l r) =
      weight x false l * (weight x false r + 2 * weight x true r) := by
  cases a : inc l <;> cases b : inc r <;>
    simp [-best_attach, weight, inc_attach, best_attach_add, a,b, Nat.pow_add,
      Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] <;> simp [Nat.mul_two, Nat.mul_add]

/-- Exact root-one contribution from both choices of one joining edge. -/
theorem pair_one (x : Nat) (l r : Tree) :
    weight x true (.attach false l r) + weight x true (.attach true l r) =
      2 * weight x true l * (weight x false r + weight x true r) +
        x * weight x false l * weight x false r := by
  cases a : inc l <;> cases b : inc r <;>
    simp [-best_attach, weight, inc_attach, best_attach_add, a,b, Nat.pow_add,
      Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] <;> simp [Nat.mul_two, Nat.mul_add]

/-- All configurations of an underlying rooted ordered tree shape. -/
inductive Shape where
  | leaf
  | graft (left right : Shape)
  deriving Repr, DecidableEq

def erase : Tree → Shape
  | .leaf => .leaf
  | .attach _ l r => .graft (erase l) (erase r)

def configs : Shape → List Tree
  | .leaf => [.leaf]
  | .graft l r => (configs l).flatMap fun a =>
      (configs r).flatMap fun b => [.attach false a b, .attach true a b]

theorem mem_configs (t : Tree) (s : Shape) : t ∈ configs s ↔ erase t = s := by
  induction s generalizing t with
  | leaf => cases t <;> simp [configs, erase]
  | graft l r hl hr =>
    cases t with
    | leaf => simp [configs, erase, List.mem_flatMap]
    | attach e a b =>
      cases e <;> simp [configs, erase, List.mem_flatMap, hl, hr]

def sumWeight (x : Nat) (b : Bool) (ts : List Tree) : Nat :=
  (ts.map (weight x b)).sum

def A (x : Nat) (s : Shape) : Nat := sumWeight x false (configs s)
def B (x : Nat) (s : Shape) : Nat := sumWeight x true (configs s)

def pairs (l : Tree) (rs : List Tree) : List Tree :=
  rs.flatMap fun r => [.attach false l r, .attach true l r]

def allPairs (ls rs : List Tree) : List Tree := ls.flatMap fun l => pairs l rs

theorem pairs_nodup (l : Tree) (rs : List Tree) (h : rs.Nodup) :
    (pairs l rs).Nodup := by
  induction rs with
  | nil => simp [pairs]
  | cons r rs ih =>
    obtain ⟨hn,hs⟩ := List.nodup_cons.mp h
    have ht := ih hs
    simp only [pairs, List.flatMap_cons, List.nodup_append] at ht ⊢
    refine ⟨by simp, ht, ?_⟩
    intro a ha b hb heq
    subst b
    obtain ⟨r',hr',hb⟩ := List.mem_flatMap.mp hb
    simp at ha hb
    rcases ha with ha | ha <;> rcases hb with hb | hb <;>
      simp_all

theorem all_pairs_nodup (ls rs : List Tree) (hl : ls.Nodup) (hr : rs.Nodup) :
    (allPairs ls rs).Nodup := by
  induction ls with
  | nil => simp [allPairs]
  | cons l ls ih =>
    obtain ⟨hn,hs⟩ := List.nodup_cons.mp hl
    have ht := ih hs
    simp only [allPairs, List.flatMap_cons, List.nodup_append] at ht ⊢
    refine ⟨pairs_nodup l rs hr, ht, ?_⟩
    intro a ha b hb heq
    subst b
    obtain ⟨l',hl',hb⟩ := List.mem_flatMap.mp hb
    have ha' := List.mem_flatMap.mp (show a ∈ pairs l rs from ha)
    have hb' := List.mem_flatMap.mp (show a ∈ pairs l' rs from hb)
    obtain ⟨r,_,ha'⟩ := ha'
    obtain ⟨r',_,hb'⟩ := hb'
    simp at ha' hb'
    rcases ha' with ha' | ha' <;> rcases hb' with hb' | hb' <;>
      simp_all

theorem configs_nodup (s : Shape) : (configs s).Nodup := by
  induction s with
  | leaf => simp [configs]
  | graft l r hl hr => exact all_pairs_nodup (configs l) (configs r) hl hr

@[simp] theorem sumWeight_nil (x : Nat) (b : Bool) : sumWeight x b [] = 0 := rfl
@[simp] theorem sumWeight_cons (x : Nat) (b : Bool) (t : Tree) (ts : List Tree) :
    sumWeight x b (t::ts) = weight x b t + sumWeight x b ts := rfl
@[simp] theorem sumWeight_append (x : Nat) (b : Bool) (ls rs : List Tree) :
    sumWeight x b (ls ++ rs) = sumWeight x b ls + sumWeight x b rs := by
  simp [sumWeight, List.sum_append_nat]

theorem sum_pairs_zero (x : Nat) (l : Tree) (rs : List Tree) :
    sumWeight x false (pairs l rs) =
      weight x false l * (sumWeight x false rs + 2 * sumWeight x true rs) := by
  induction rs with
  | nil => simp [pairs]
  | cons r rs ih =>
    simp only [pairs, List.flatMap_cons, sumWeight_append, sumWeight_cons,
      sumWeight_nil, Nat.add_zero] at ih ⊢
    rw [pair_zero, ih]
    simp [Nat.mul_add, Nat.add_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem sum_pairs_one (x : Nat) (l : Tree) (rs : List Tree) :
    sumWeight x true (pairs l rs) =
      2 * weight x true l * (sumWeight x false rs + sumWeight x true rs) +
        x * weight x false l * sumWeight x false rs := by
  induction rs with
  | nil => simp [pairs]
  | cons r rs ih =>
    simp only [pairs, List.flatMap_cons, sumWeight_append, sumWeight_cons,
      sumWeight_nil, Nat.add_zero] at ih ⊢
    rw [pair_one, ih]
    simp [Nat.mul_add, Nat.add_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem all_pairs_zero (x : Nat) (ls rs : List Tree) :
    sumWeight x false (allPairs ls rs) =
      sumWeight x false ls * (sumWeight x false rs + 2 * sumWeight x true rs) := by
  induction ls with
  | nil => simp [allPairs]
  | cons l ls ih =>
    simp only [allPairs, List.flatMap_cons, sumWeight_append, sumWeight_cons] at ih ⊢
    rw [sum_pairs_zero, ih]
    simp [Nat.add_mul]

theorem all_pairs_one (x : Nat) (ls rs : List Tree) :
    sumWeight x true (allPairs ls rs) =
      2 * sumWeight x true ls * (sumWeight x false rs + sumWeight x true rs) +
        x * sumWeight x false ls * sumWeight x false rs := by
  induction ls with
  | nil => simp [allPairs]
  | cons l ls ih =>
    simp only [allPairs, List.flatMap_cons, sumWeight_append, sumWeight_cons] at ih ⊢
    rw [sum_pairs_one, ih]
    simp [Nat.mul_add, Nat.add_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

@[simp] theorem A_leaf (x : Nat) : A x .leaf = 1 := rfl
@[simp] theorem B_leaf (x : Nat) : B x .leaf = 0 := rfl

theorem A_graft (x : Nat) (l r : Shape) :
    A x (.graft l r) = A x l * (A x r + 2 * B x r) :=
  all_pairs_zero x (configs l) (configs r)

theorem B_graft (x : Nat) (l r : Shape) :
    B x (.graft l r) = 2 * B x l * (A x r + B x r) + x * A x l * A x r :=
  all_pairs_one x (configs l) (configs r)

/-- Attach an ordered list of children to an initial rooted tree. -/
def withKids (s : Shape) : List Shape → Shape
  | [] => s
  | r :: rs => withKids (.graft s r) rs

def prodA (x : Nat) (rs : List Shape) : Nat :=
  (rs.map fun r => A x r + 2 * B x r).prod

def prodD (x : Nat) (rs : List Shape) : Nat :=
  (rs.map fun r => 2 * (A x r + B x r)).prod

theorem A_children (x : Nat) (s : Shape) (rs : List Shape) :
    A x (withKids s rs) = A x s * prodA x rs := by
  induction rs generalizing s with
  | nil => simp [withKids,prodA]
  | cons r rs ih =>
    simp [withKids, ih, A_graft, prodA, Nat.mul_assoc]

theorem shift_graft (x : Nat) (s r : Shape) :
    B x (.graft s r) + x * A x (.graft s r) =
      (B x s + x * A x s) * (2 * (A x r + B x r)) := by
  rw [A_graft, B_graft]
  simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm,
    Nat.add_assoc, Nat.add_comm, Nat.add_left_comm, Nat.mul_two, Nat.two_mul]

theorem B_children_shift (x : Nat) (s : Shape) (rs : List Shape) :
    B x (withKids s rs) + x * A x (withKids s rs) =
      (B x s + x * A x s) * prodD x rs := by
  induction rs generalizing s with
  | nil => simp [withKids,prodD]
  | cons r rs ih =>
    rw [withKids, ih, shift_graft]
    simp [prodD, Nat.mul_assoc]

/-- The author's root-state partition recurrence for an arbitrary child list.
    Shifted B equation avoids truncated subtraction over natural weights. -/
theorem root_partition (x : Nat) (rs : List Shape) :
    A x (withKids .leaf rs) = prodA x rs ∧
    B x (withKids .leaf rs) + x * A x (withKids .leaf rs) = x * prodD x rs := by
  constructor
  · simpa using A_children x .leaf rs
  · simpa using B_children_shift x .leaf rs

def path : Nat → Shape
  | 0 => .leaf
  | n+1 => .graft .leaf (path n)

theorem p4_weights (x : Nat) : A x (path 3) = 1 + 4*x ∧
    B x (path 3) = x + 2*x*x := by
  simp [path, A_graft, B_graft, Nat.mul_add, Nat.add_mul, Nat.mul_assoc,
    Nat.mul_comm, Nat.mul_left_comm] <;> omega

#print axioms opt_bounds
#print axioms matching_upper
#print axioms matching_attained
#print axioms best_eq_free_inc
#print axioms inc_attach
#print axioms best_attach_add
#print axioms pair_zero
#print axioms pair_one
#print axioms mem_configs
#print axioms configs_nodup
#print axioms A_graft
#print axioms B_graft
#print axioms root_partition
#print axioms p4_weights
end GenusMatch8
