import Std

/-! Oldest-exclusion labeling on a rooted binary tree of triangles.
The literal dual graph interpretation and polygon augmentation are in the
manuscript. This file proves the support bound on the actual local labels,
not on a relaxation that permits reusing a retired index. -/
namespace ShortCDCAge76

structure State where
  a : Nat -- common index
  b : Nat -- left-only index
  c : Nat -- right-only index
  deriving DecidableEq, Repr

def valid (s : State) : Prop := s.a ≠ s.b ∧ s.a ≠ s.c ∧ s.b ≠ s.c
def live (s : State) (q : Nat) : Prop := q = s.a ∨ q = s.b ∨ q = s.c
def onL (s : State) (q : Nat) : Prop := q = s.a ∨ q = s.b
def onR (s : State) (q : Nat) : Prop := q = s.a ∨ q = s.c
instance (s : State) (q : Nat) : Decidable (live s q) := inferInstanceAs (Decidable (_ ∨ _))
instance (s : State) (q : Nat) : Decidable (onL s q) := inferInstanceAs (Decidable (_ ∨ _))
instance (s : State) (q : Nat) : Decidable (onR s q) := inferInstanceAs (Decidable (_ ∨ _))

def commonOld (s : State) : Bool := decide (s.a < s.b ∧ s.a < s.c)
def newLabel (s : State) (d : Nat) : Nat × Nat :=
  if commonOld s then (s.b,s.c) else (s.a,d)
def childL (s : State) (d : Nat) : State :=
  if commonOld s then ⟨s.b,s.a,s.c⟩ else ⟨s.a,s.b,d⟩
def childR (s : State) (d : Nat) : State :=
  if commonOld s then ⟨s.c,s.a,s.b⟩ else ⟨s.a,s.c,d⟩
def newHas (s : State) (d q : Nat) : Prop := q = (newLabel s d).1 ∨ q = (newLabel s d).2
instance (s : State) (d q : Nat) : Decidable (newHas s d q) := inferInstanceAs (Decidable (_ ∨ _))
def fresh (s : State) (d : Nat) : Prop := s.a < d ∧ s.b < d ∧ s.c < d

theorem child_valid (s : State) (d : Nat) (hv : valid s) (hf : fresh s d) :
    valid (childL s d) ∧ valid (childR s d) := by
  simp [childL, childR, commonOld, valid, fresh] at *
  split <;> simp_all <;> omega

theorem no_new_oldest (s : State) (d q : Nat) (hv : valid s) (hd : q < d)
    (ha : q ≤ s.a) (hb : q ≤ s.b) (hc : q ≤ s.c) : ¬ newHas s d q := by
  simp [newHas, newLabel, commonOld, valid] at *
  split <;> simp_all <;> omega

theorem children_inherit (s : State) (d q : Nat) (hd : q ≠ d) :
    (live (childL s d) q → live s q) ∧ (live (childR s d) q → live s q) ∧
    (newHas s d q → live s q) := by
  simp [childL, childR, newHas, newLabel, commonOld, live]
  split <;> simp_all <;> omega

theorem child_ports (s : State) (d q : Nat) :
    (onL (childL s d) q ↔ onL s q) ∧
    (onL (childR s d) q ↔ onR s q) ∧
    (onR (childL s d) q ↔ newHas s d q) ∧
    (onR (childR s d) q ↔ newHas s d q) := by
  simp [childL, childR, onL, onR, newHas, newLabel, commonOld]
  split <;> simp_all <;> omega

def allGE (s : State) (q : Nat) : Prop := q ≤ s.a ∧ q ≤ s.b ∧ q ≤ s.c

theorem child_ge (s : State) (d q : Nat) (h : allGE s q) (hd : q ≤ d) :
    allGE (childL s d) q ∧ allGE (childR s d) q := by
  simp [allGE, childL, childR, commonOld] at *
  split <;> simp_all <;> omega

def onlyOlder (s : State) (q u : Nat) : Prop :=
  (s.a < q → s.a = u) ∧ (s.b < q → s.b = u) ∧ (s.c < q → s.c = u)

theorem child_onlyOlder (s : State) (d q u : Nat) (h : onlyOlder s q u) (hd : q < d) :
    onlyOlder (childL s d) q u ∧ onlyOlder (childR s d) q u := by
  simp [onlyOlder, childL, childR, commonOld] at *
  split <;> simp_all <;> omega

theorem onlyOlder_ge (s : State) (q u : Nat) (h : onlyOlder s q u) (hn : ¬ live s u) :
    allGE s q := by
  simp [onlyOlder, live, allGE] at *
  omega

theorem onlyOlder_ge_old (s : State) (q u : Nat) (h : onlyOlder s q u) (hu : u < q) :
    allGE s u := by
  simp [onlyOlder, allGE] at *
  omega

def oldCount (s : State) (q : Nat) : Nat :=
  (if s.a < q then 1 else 0) + (if s.b < q then 1 else 0) + (if s.c < q then 1 else 0)

theorem oldCount_small (s : State) (q : Nat) (h : oldCount s q ≤ 1) :
    ∃ u, u ≤ q ∧ onlyOlder s q u := by
  unfold oldCount at h
  by_cases ha : s.a < q
  · refine ⟨s.a, by omega, ?_⟩
    unfold onlyOlder
    by_cases hb : s.b < q <;> by_cases hc : s.c < q <;> simp_all <;> omega
  · by_cases hb : s.b < q
    · refine ⟨s.b, by omega, ?_⟩
      unfold onlyOlder
      by_cases hc : s.c < q <;> simp_all <;> omega
    · by_cases hc : s.c < q
      · exact ⟨s.c, by omega, by simp [onlyOlder,ha,hb]⟩
      · exact ⟨q, by omega, by simp [onlyOlder,ha,hb,hc]⟩

theorem star_drops (s : State) (d q : Nat) (hd : q < d) (hs : commonOld s = false) :
    (live (childL s d) q → oldCount (childL s d) q ≤ 1) ∧
    (live (childR s d) q → oldCount (childR s d) q ≤ 1) := by
  have hnd : ¬d < q := by omega
  have hne : q ≠ d := by omega
  simp [childL, childR, hs, live, oldCount,hnd,hne]
  constructor <;> intro h <;> rcases h with h | h <;> rw [h] <;> simp <;> split <;> omega

theorem triangle_then_star (s : State) (d : Nat) (hs : commonOld s = true) :
    commonOld (childL s d) = false ∧ commonOld (childR s d) = false := by
  simp [childL, childR, commonOld] at *
  split <;> simp_all <;> omega

inductive Tree where
  | nil
  | node (d : Nat) (l r : Tree)
  deriving Repr
open Tree

/-- Count newly introduced vertices with the index q. -/
def support (q : Nat) (s : State) : Tree → Nat
  | nil => 0
  | node d l r => (if newHas s d q then 1 else 0) +
      support q (childL s d) l + support q (childR s d) r

def liveCount (q : Nat) (s : State) : Tree → Nat
  | nil => 0
  | node d l r => (if live s q then 1 else 0) +
      liveCount q (childL s d) l + liveCount q (childR s d) r

/-- Each child retains precisely one old endpoint, in its left port. -/
def touchL : Tree → Nat
  | nil => 0
  | node _ l _ => 1 + touchL l

def touchR : Tree → Nat
  | nil => 0
  | node _ _ r => 1 + touchL r

def bounded (t : Nat) : Tree → Prop
  | nil => True
  | node d l r => touchL (node d l r) ≤ t ∧ touchR (node d l r) ≤ t ∧ bounded t l ∧ bounded t r

def good (q : Nat) (s : State) : Tree → Prop
  | nil => valid s
  | node d l r => valid s ∧ fresh s d ∧ q < d ∧
      good q (childL s d) l ∧ good q (childR s d) r

theorem good_valid {q : Nat} {s : State} {tr : Tree} (h : good q s tr) : valid s := by
  cases tr <;> simp_all [good]

theorem good_mono {q u : Nat} {s : State} {tr : Tree} (h : good q s tr) (hu : u ≤ q) : good u s tr := by
  induction tr generalizing s with
  | nil => exact h
  | node d l r il ir =>
    simp [good] at *
    exact ⟨h.1,h.2.1,by omega,il h.2.2.2.1,ir h.2.2.2.2⟩

theorem absent_zero {q : Nat} {s : State} {tr : Tree} (h : good q s tr) (ha : ¬live s q) :
    support q s tr = 0 ∧ liveCount q s tr = 0 := by
  induction tr generalizing s with
  | nil => simp [support, liveCount]
  | node d l r il ir =>
    obtain ⟨hv,hf,hd,hl,hr⟩ := h
    obtain ⟨hL,hR,hn⟩ := children_inherit s d q (by omega)
    have h1 := il hl (fun hc => ha (hL hc))
    have h2 := ir hr (fun hc => ha (hR hc))
    have hnn : ¬newHas s d q := fun hc => ha (hn hc)
    simp [support,liveCount,ha,hnn,h1.1,h1.2,h2.1,h2.2]

theorem oldest_zero {q : Nat} {s : State} {tr : Tree} (h : good q s tr) (hg : allGE s q) :
    support q s tr = 0 := by
  induction tr generalizing s with
  | nil => rfl
  | node d l r il ir =>
    obtain ⟨hv,hf,hd,hl,hr⟩ := h
    have hn := no_new_oldest s d q hv hd hg.1 hg.2.1 hg.2.2
    obtain ⟨hgl,hgr⟩ := child_ge s d q hg (by omega)
    simp [support,hn,il hl hgl,ir hr hgr]

/-- If q is the oldest surviving index, its entry-active triangles can only
lie on the two endpoint fans of the seed edge. -/
theorem oldest_live_bound {q : Nat} {s : State} {tr : Tree} (h : good q s tr) (hg : allGE s q) :
    liveCount q s tr ≤ (if onL s q then touchL tr else 0) + (if onR s q then touchR tr else 0) := by
  induction tr generalizing s with
  | nil => simp [liveCount,touchL,touchR]
  | node d l r il ir =>
    obtain ⟨hv,hf,hd,hl,hr⟩ := h
    have hn := no_new_oldest s d q hv hd hg.1 hg.2.1 hg.2.2
    obtain ⟨hgl,hgr⟩ := child_ge s d q hg (by omega)
    obtain ⟨hL,hR,hNL,hNR⟩ := child_ports s d q
    have bl := il hl hgl
    have br := ir hr hgr
    simp [hL,hR,hNL,hNR,hn] at bl br
    have hvv : live s q ↔ onL s q ∨ onR s q := by simp [live,onL,onR]; omega
    simp [liveCount,touchL,touchR,hvv]
    by_cases h1 : onL s q <;> by_cases h2 : onR s q <;> simp_all <;> omega

/-- With at most one older index u, a new occurrence of q can be made only
at a triangle where u is still on the entry edge. -/
theorem one_old_charge {q u : Nat} {s : State} {tr : Tree} (h : good q s tr)
    (ho : onlyOlder s q u) (_hu : u ≤ q) :
    support q s tr ≤ liveCount u s tr := by
  induction tr generalizing s with
  | nil => simp [support,liveCount]
  | node d l r il ir =>
    obtain ⟨hv,hf,hd,hl,hr⟩ := h
    obtain ⟨hol,hor⟩ := child_onlyOlder s d q u ho hd
    have bl := il hl hol
    have br := ir hr hor
    have hn : newHas s d q → live s u := by
      intro hn
      by_cases ha : live s u
      · exact ha
      · have hg := onlyOlder_ge s q u ho ha
        exact False.elim (no_new_oldest s d q hv hd hg.1 hg.2.1 hg.2.2 hn)
    have hbit : (if newHas s d q then 1 else 0) ≤ (if live s u then 1 else 0) := by
      by_cases h1 : newHas s d q
      · simp [h1,hn h1]
      · simp [h1]
    exact Nat.add_le_add (Nat.add_le_add hbit bl) br

theorem small_old_bound {q t : Nat} {s : State} {tr : Tree} (h : good q s tr)
    (hb : bounded t tr) (ho : oldCount s q ≤ 1) : support q s tr ≤ 2*t := by
  obtain ⟨u,hu,hou⟩ := oldCount_small s q ho
  by_cases he : u = q
  · subst u
    have hg : allGE s q := by simp [onlyOlder, allGE] at *; omega
    rw [oldest_zero h hg]; omega
  · have hg := onlyOlder_ge_old s q u hou (by omega)
    have huGood := good_mono h hu
    have hch := one_old_charge h hou hu
    have hli := oldest_live_bound huGood hg
    cases tr with
    | nil => simp [support]
    | node d l r =>
      obtain ⟨hb1,hb2,_,_⟩ := hb
      by_cases h1 : onL s u <;> by_cases h2 : onR s u <;> simp_all <;> omega

/-- The sharper one-older charge, distinguishing a single seed endpoint. -/
theorem one_old_endpoint {q u t : Nat} {s : State} {tr : Tree}
    (h : good q s tr) (hb : bounded t tr) (ho : onlyOlder s q u) (hu : u < q)
    (hR : ¬ onR s u) : support q s tr ≤ t := by
  have hg := onlyOlder_ge_old s q u ho hu
  have hch := one_old_charge h ho (by omega)
  have hli := oldest_live_bound (good_mono h (by omega)) hg
  cases tr with
  | nil => simp [support]
  | node d l r =>
    obtain ⟨hb1,_,_,_⟩ := hb
    by_cases hL : onL s u <;> simp [hL,hR] at hli <;> omega

/-- Under a star, its shared index propagates to both children, but each
child has at most one older index, on only its old endpoint. -/
theorem star_shared {q t : Nat} {s : State} {tr : Tree} (h : good q s tr)
    (hb : bounded t tr) (hs : commonOld s = false) (hq : q = s.a) :
    support q s tr ≤ 1+2*t := by
  cases tr with
  | nil => simp [support]
  | node d l r =>
    obtain ⟨hv,hf,hd,hl,hr⟩ := h
    obtain ⟨_,_,hbl,hbr⟩ := hb
    have bl : support q (childL s d) l ≤ t := by
      by_cases hOld : s.b < q
      · have ho : onlyOlder (childL s d) q s.b := by
          simp [childL,hs,onlyOlder]; omega
        have hn : ¬onR (childL s d) s.b := by
          simp [childL,hs,onR]; omega
        exact one_old_endpoint hl hbl ho hOld hn
      · have hg : allGE (childL s d) q := by simp [childL,hs,allGE]; omega
        rw [oldest_zero hl hg]; omega
    have br : support q (childR s d) r ≤ t := by
      by_cases hOld : s.c < q
      · have ho : onlyOlder (childR s d) q s.c := by
          simp [childR,hs,onlyOlder]; omega
        have hn : ¬onR (childR s d) s.c := by
          simp [childR,hs,onR]; omega
        exact one_old_endpoint hr hbr ho hOld hn
      · have hg : allGE (childR s d) q := by simp [childR,hs,allGE]; omega
        rw [oldest_zero hr hg]; omega
    simp [support]
    split <;> omega

/-- An exclusive index is not on the new vertex and survives in at most one
child. This bound also applies to an absent index (whose support is zero). -/
theorem star_exclusive {q t : Nat} {s : State} {tr : Tree} (h : good q s tr)
    (hb : bounded t tr) (hs : commonOld s = false) (hq : q ≠ s.a) :
    support q s tr ≤ 2*t := by
  cases tr with
  | nil => simp [support]
  | node d l r =>
    obtain ⟨hv,hf,hd,hl,hr⟩ := h
    obtain ⟨_,_,hbl,hbr⟩ := hb
    have hn : ¬newHas s d q := by simp [newHas,newLabel,hs]; omega
    obtain ⟨hsl,hsr⟩ := star_drops s d q hd hs
    have hbc : ¬(live (childL s d) q ∧ live (childR s d) q) := by
      simp [live,childL,childR,hs,valid] at *; omega
    by_cases ha : live (childL s d) q
    · have hnot : ¬live (childR s d) q := fun hh => hbc ⟨ha,hh⟩
      have bl := small_old_bound hl hbl (hsl ha)
      simp [support,hn,(absent_zero hr hnot).1]; omega
    · have bl := (absent_zero hl ha).1
      by_cases hb' : live (childR s d) q
      · have br := small_old_bound hr hbr (hsr hb')
        simp [support,hn,bl]; omega
      · simp [support,hn,bl,(absent_zero hr hb').1]

theorem star_bound {q t : Nat} {s : State} {tr : Tree} (h : good q s tr)
    (hb : bounded t tr) (hs : commonOld s = false) : support q s tr ≤ 1+2*t := by
  by_cases hq : q = s.a
  · exact star_shared h hb hs hq
  · have hh := star_exclusive h hb hs hq; omega

/-- Uniform support bound, independent of the total number of triangles.
After a triangle move both children must use stars. For either surviving
exclusive index, one child sees it as shared and the other as exclusive. -/
theorem age_bound {q t : Nat} {s : State} {tr : Tree} (h : good q s tr)
    (hb : bounded t tr) : support q s tr ≤ 2+4*t := by
  cases hs : commonOld s with
  | false => have hh := star_bound h hb hs; omega
  | true =>
    cases tr with
    | nil => simp [support]
    | node d l r =>
      obtain ⟨hv,hf,hd,hl,hr⟩ := h
      obtain ⟨_,_,hbl,hbr⟩ := hb
      obtain ⟨hsl,hsr⟩ := triangle_then_star s d hs
      by_cases hq : q = s.a
      · have hg : allGE s q := by simp [commonOld,allGE] at *; omega
        have zz := oldest_zero (show good q s (node d l r) from ⟨hv,hf,hd,hl,hr⟩) hg
        rw [zz]; omega
      · by_cases hqb : q = s.b
        · have eL : q = (childL s d).a := by simp [childL,hs,hqb]
          have eR : q ≠ (childR s d).a := by simp [childR,hs,hqb]; exact hv.2.2
          have bl := star_shared hl hbl hsl eL
          have br := star_exclusive hr hbr hsr eR
          simp [support]; split <;> omega
        · by_cases hqc : q = s.c
          · have eL : q ≠ (childL s d).a := by simp [childL,hs,hqc]; exact hv.2.2.symm
            have eR : q = (childR s d).a := by simp [childR,hs,hqc]
            have bl := star_exclusive hl hbl hsl eL
            have br := star_shared hr hbr hsr eR
            simp [support]; split <;> omega
          · have ha : ¬ live s q := by simp [live,hq,hqb,hqc]
            have zz := (absent_zero (show good q s (node d l r) from ⟨hv,hf,hd,hl,hr⟩) ha).1
            rw [zz]; omega

/-- A new index is born at one vertex, with two descendant edge subtrees. -/
theorem birth_bound {q t : Nat} {s1 s2 : State} {l r : Tree}
    (h1 : good q s1 l) (h2 : good q s2 r) (b1 : bounded t l) (b2 : bounded t r) :
    1+support q s1 l+support q s2 r ≤ 5+8*t := by
  have a := age_bound h1 b1
  have b := age_bound h2 b2
  omega

/-- Root triangle labels {0,1},{0,2},{1,2}. Every root index initially
occurs twice, and the three entering edge triples are as displayed. -/
theorem root_bound {q t : Nat} {l r z : Tree} (hq : q < 3)
    (h1 : good q ⟨0,1,2⟩ l) (h2 : good q ⟨1,0,2⟩ r) (h3 : good q ⟨2,0,1⟩ z)
    (b1 : bounded t l) (b2 : bounded t r) (b3 : bounded t z) :
    2+support q ⟨0,1,2⟩ l+support q ⟨1,0,2⟩ r+support q ⟨2,0,1⟩ z ≤ 5+8*t := by
  have hq' : q = 0 ∨ q = 1 ∨ q = 2 := by omega
  rcases hq' with rfl | rfl | rfl
  · rw [oldest_zero h1 (by simp [allGE]),oldest_zero h2 (by simp [allGE]),oldest_zero h3 (by simp [allGE])]; omega
  · have a := small_old_bound h1 b1 (by decide)
    have b := small_old_bound h2 b2 (by decide)
    have c := small_old_bound h3 b3 (by decide)
    omega
  · have a := age_bound h1 b1
    have b := star_exclusive h2 b2 (by decide) (by decide)
    have c := star_shared h3 b3 (by decide) (by decide)
    omega

/-- Simple exact pigeonhole lower bound: distributing d distinct neighbors
between the two symbols of the central face. -/
theorem central_pigeonhole (d a b : Nat) (h : a+b = d) : (d+1)/2 ≤ a ∨ (d+1)/2 ≤ b := by omega

theorem private_edge_lower (d e a b : Nat) (h : a+b=d) :
    1+((d+1)/2)*(e+1) ≤ 1+a*(e+1) ∨
    1+((d+1)/2)*(e+1) ≤ 1+b*(e+1) := by
  rcases central_pigeonhole d a b h with ha | hb
  · exact Or.inl (Nat.add_le_add_left (Nat.mul_le_mul_right (e+1) ha) 1)
  · exact Or.inr (Nat.add_le_add_left (Nat.mul_le_mul_right (e+1) hb) 1)

/-- The selected middle contributes one outer edge and, for each private
leaf, either its outer edge or its middle edge. Both edges are present in
the constructed graph and the pairs for distinct leaves are disjoint. -/
def bit (b : Bool) : Nat := if b then 1 else 0
def leafCost (m l : Bool) : Nat := bit l + bit (m != l)
def leafCosts (m : Bool) : List Bool → Nat
  | [] => 0
  | l::ls => leafCost m l + leafCosts m ls

theorem leaf_pair_exact (l : Bool) : leafCost true l = 1 := by cases l <;> decide

theorem selected_middle_cost (ls : List Bool) : 1+leafCosts true ls = ls.length+1 := by
  induction ls with
  | nil => decide
  | cons l ls ih => simp [leafCosts,leaf_pair_exact]; omega

def gadgetCost : List (Bool × List Bool) → Nat
  | [] => 0
  | (m,ls)::rest => bit m+leafCosts m ls+gadgetCost rest

def middleCount : List (Bool × List Bool) → Nat
  | [] => 0
  | (m,_)::rest => bit m+middleCount rest

def sized (e : Nat) (xs : List (Bool × List Bool)) : Prop := ∀ p ∈ xs, p.2.length = e

theorem gadget_cost_lower (e : Nat) (xs : List (Bool × List Bool)) (h : sized e xs) :
    middleCount xs * (e+1) ≤ gadgetCost xs := by
  induction xs with
  | nil => simp [middleCount,gadgetCost]
  | cons p xs ih =>
    obtain ⟨m,ls⟩ := p
    have hlen := h (m,ls) (by simp)
    have htail : sized e xs := by intro p hp; exact h p (by simp [hp])
    have hh := ih htail
    cases m with
    | false => simp [middleCount,gadgetCost,bit]; omega
    | true =>
      have hc := selected_middle_cost ls
      simp only [hlen] at hc
      simp [middleCount,gadgetCost,bit,Nat.add_mul]; omega

/-- The two central indices partition middle vertices by their unique
intersection with the central pair. This boolean count is literal. -/
def countTrue : List Bool → Nat
  | [] => 0
  | m::rest => bit m + countTrue rest

theorem count_complement (xs : List Bool) : countTrue xs+countTrue (xs.map (! ·)) = xs.length := by
  induction xs with
  | nil => decide
  | cons m xs ih => cases m <;> simp [countTrue,bit] <;> omega

theorem middleCount_map (xs : List (Bool × List Bool)) : middleCount xs = countTrue (xs.map Prod.fst) := by
  induction xs with
  | nil => rfl
  | cons p xs ih => simp [middleCount,countTrue,ih]

/-- Exact lower certificate for two cut supports on the private-edge
subgraph. The center belongs to both supports, all leaf occurrences are
arbitrary, and each middle belongs to exactly one. -/
theorem quadratic_lower (e : Nat) (xs ys : List (Bool × List Bool))
    (hx : sized e xs) (hy : sized e ys)
    (hpart : ys.map Prod.fst = (xs.map Prod.fst).map (! ·)) :
    1+((xs.length+1)/2)*(e+1) ≤ 1+gadgetCost xs ∨
    1+((xs.length+1)/2)*(e+1) ≤ 1+gadgetCost ys := by
  have hsum : middleCount xs+middleCount ys = xs.length := by
    rw [middleCount_map,middleCount_map,hpart,count_complement]; simp
  have h1 := gadget_cost_lower e xs hx
  have h2 := gadget_cost_lower e ys hy
  rcases private_edge_lower xs.length e (middleCount xs) (middleCount ys) hsum with h | h <;> omega

#print axioms child_valid
#print axioms no_new_oldest
#print axioms children_inherit
#print axioms child_ports
#print axioms child_ge
#print axioms child_onlyOlder
#print axioms oldCount_small
#print axioms star_drops
#print axioms triangle_then_star
#print axioms absent_zero
#print axioms oldest_zero
#print axioms oldest_live_bound
#print axioms one_old_charge
#print axioms small_old_bound
#print axioms one_old_endpoint
#print axioms star_shared
#print axioms star_exclusive
#print axioms star_bound
#print axioms age_bound
#print axioms birth_bound
#print axioms root_bound
#print axioms central_pigeonhole
#print axioms private_edge_lower
#print axioms leaf_pair_exact
#print axioms selected_middle_cost
#print axioms gadget_cost_lower
#print axioms count_complement
#print axioms quadratic_lower
end ShortCDCAge76
