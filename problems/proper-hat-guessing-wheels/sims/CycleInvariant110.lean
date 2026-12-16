import Std

namespace CycleInvariant110
abbrev V := Fin 5
abbrev Rel := V → V → Bool
abbrev Rule := V → V → V

def cnt (f : V → Bool) : Nat :=
  (f 0).toNat + (f 1).toNat + (f 2).toNat + (f 3).toNat + (f 4).toNat

def cnt3 (f : Fin 3 → Bool) : Nat := (f 0).toNat + (f 1).toNat + (f 2).toNat

def total (R : Rel) : Nat :=
  cnt (R 0) + cnt (R 1) + cnt (R 2) + cnt (R 3) + cnt (R 4)

def tpose (R : Rel) : Rel := fun c u => R u c

def blocked (R : Rel) (c u : V) : Bool := c != u && !R c u

def valid (R : Rel) : Prop := ∀ c, R c c = false

def disjoint (R : Rel) (a b : V) : Prop := ∀ u, ¬ (R a u = true ∧ R b u = true)

def overlap (R : Rel) (a b : V) : Prop := ∃ u, R a u = true ∧ R b u = true

def step (R : Rel) (f : Rule) (c z : V) : Bool :=
  z != c && ([0,1,2,3,4] : List V).any (fun u => R z u && f u c != z)

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem cases5 (c : V) : c = 0 ∨ c = 1 ∨ c = 2 ∨ c = 3 ∨ c = 4 := by
  have h := c.isLt
  simp only [Fin.ext_iff]
  change c.val = 0 ∨ c.val = 1 ∨ c.val = 2 ∨ c.val = 3 ∨ c.val = 4
  omega

theorem bool_nat_le (b : Bool) : b.toNat ≤ 1 := by cases b <;> decide

theorem bool_nat_of_false (b : Bool) (h : b = false) : b.toNat = 0 := by simp [h]

theorem bool_true_nat (b : Bool) : b = true ↔ b.toNat = 1 := by cases b <;> decide

theorem bool_pair (a b : Bool) (h : ¬ (a = true ∧ b = true)) : a.toNat + b.toNat ≤ 1 := by
  cases a <;> cases b <;> simp_all <;> decide

theorem cnt_pos (f : V → Bool) (h : ∃ c, f c = true) : 1 ≤ cnt f := by
  rcases h with ⟨c,hc⟩
  have hs := cases5 c
  rcases hs with rfl|rfl|rfl|rfl|rfl <;> simp [cnt,hc] <;> omega

theorem cnt_le_one (f : V → Bool) (h : ∀ a b, a ≠ b → ¬ (f a = true ∧ f b = true)) : cnt f ≤ 1 := by
  have h01 := bool_pair _ _ (h 0 1 (by decide))
  have h02 := bool_pair _ _ (h 0 2 (by decide))
  have h03 := bool_pair _ _ (h 0 3 (by decide))
  have h04 := bool_pair _ _ (h 0 4 (by decide))
  have h12 := bool_pair _ _ (h 1 2 (by decide))
  have h13 := bool_pair _ _ (h 1 3 (by decide))
  have h14 := bool_pair _ _ (h 1 4 (by decide))
  have h23 := bool_pair _ _ (h 2 3 (by decide))
  have h24 := bool_pair _ _ (h 2 4 (by decide))
  have h34 := bool_pair _ _ (h 3 4 (by decide))
  unfold cnt
  omega

theorem cnt_c5 (f : V → Bool) (h01 : ¬ (f 0 = true ∧ f 1 = true))
    (h12 : ¬ (f 1 = true ∧ f 2 = true)) (h23 : ¬ (f 2 = true ∧ f 3 = true))
    (h34 : ¬ (f 3 = true ∧ f 4 = true)) (h40 : ¬ (f 4 = true ∧ f 0 = true)) : cnt f ≤ 2 := by
  have a := bool_pair _ _ h01
  have b := bool_pair _ _ h12
  have c := bool_pair _ _ h23
  have d := bool_pair _ _ h34
  have e := bool_pair _ _ h40
  unfold cnt
  omega

theorem total_transpose (R : Rel) : total R = total (tpose R) := by
  simp only [total,cnt,tpose]
  omega

theorem cnt_complement (f g : V → Bool) (h : ∀ i, g i = !f i) : cnt f + cnt g = 5 := by
  have aux (b : Bool) : b.toNat + (!b).toNat = 1 := by cases b <;> decide
  have h0 := aux (f 0); have h1 := aux (f 1); have h2 := aux (f 2)
  have h3 := aux (f 3); have h4 := aux (f 4)
  simp only [cnt,h]
  omega

theorem pair_step (R : Rel) (f : Rule) (c z : V) : step R f c z = true ↔
    z ≠ c ∧ ∃ u, R z u = true ∧ f u c ≠ z := by
  simp only [step,Bool.and_eq_true,bne_iff_ne,List.any_eq_true]
  constructor
  · rintro ⟨h,u,_,hu⟩
    refine ⟨h,u,?_⟩
    simpa [Bool.and_eq_true,bne_iff_ne] using hu
  · rintro ⟨h,u,hu,hf⟩
    refine ⟨h,u,?_,?_⟩
    · have hU := cases5 u
      simpa using hU
    · simp [hu,hf]

theorem valid_step (R : Rel) (f : Rule) : valid (step R f) := by intro c; simp [step]

theorem blocked_pair (R : Rel) (f : Rule) (c a b : V) (hab : a ≠ b)
    (ha : blocked (step R f) c a = true) (hb : blocked (step R f) c b = true) : disjoint R a b := by
  intro u ⟨hua,hub⟩
  simp [blocked] at ha hb
  have ea : f u c = a := by
    by_cases h : f u c = a
    · exact h
    · have H := (pair_step R f c a).2 ⟨(fun e => ha.1 e.symm),u,hua,h⟩
      simp [ha.2] at H
  have eb : f u c = b := by
    by_cases h : f u c = b
    · exact h
    · have H := (pair_step R f c b).2 ⟨(fun e => hb.1 e.symm),u,hub,h⟩
      simp [hb.2] at H
  exact hab (ea.symm.trans eb)

-- If the new relation has a cyclically ordered disjointness pentagon, all
-- columns and all predecessor multiplicities are exactly two by double count.
theorem pentagon_regular (R : Rel) (hd : ∀ c, 2 ≤ cnt (R c))
    (h01 : disjoint R 0 1) (h12 : disjoint R 1 2) (h23 : disjoint R 2 3)
    (h34 : disjoint R 3 4) (h40 : disjoint R 4 0) :
    (∀ c, cnt (R c) = 2) ∧ (∀ u, cnt (tpose R u) = 2) := by
  have hrow (u : V) : cnt (tpose R u) ≤ 2 := cnt_c5 (tpose R u) (h01 u) (h12 u) (h23 u) (h34 u) (h40 u)
  have h0 := hd 0; have h1 := hd 1; have h2 := hd 2; have h3 := hd 3; have h4 := hd 4
  have j0 := hrow 0; have j1 := hrow 1; have j2 := hrow 2; have j3 := hrow 3; have j4 := hrow 4
  have ht := total_transpose R
  unfold total at ht
  constructor <;> intro i <;> have hi := cases5 i
  all_goals rcases hi with h|h|h|h|h <;> rw [h] <;> omega

-- A proper retained mask and its blocked mask partition the four eligible
-- colours. This identity holds on either axis of a valid relation.
theorem eligible_partition (R : Rel) (hv : valid R) (c u : V) :
    (decide (c = u)).toNat + (R c u).toNat + (blocked R c u).toNat = 1 := by
  by_cases h : c = u
  · subst u; simp [blocked,hv c]
  · cases hh : R c u <;> simp [blocked,h,hh]

theorem cnt_eq_left (c : V) : cnt (fun u => decide (c = u)) = 1 := by
  rcases cases5 c with rfl|rfl|rfl|rfl|rfl <;> decide

theorem cnt_eq_right (u : V) : cnt (fun c => decide (c = u)) = 1 := by
  rcases cases5 u with rfl|rfl|rfl|rfl|rfl <;> decide

theorem block_row (R : Rel) (hv : valid R) (c : V) : cnt (blocked R c) + cnt (R c) = 4 := by
  have e0 := eligible_partition R hv c 0; have e1 := eligible_partition R hv c 1
  have e2 := eligible_partition R hv c 2; have e3 := eligible_partition R hv c 3
  have e4 := eligible_partition R hv c 4
  have hc := cnt_eq_left c
  simp only [cnt] at hc ⊢
  omega

theorem block_col (R : Rel) (hv : valid R) (u : V) : cnt (tpose (blocked R) u) + cnt (tpose R u) = 4 := by
  have e0 := eligible_partition R hv 0 u; have e1 := eligible_partition R hv 1 u
  have e2 := eligible_partition R hv 2 u; have e3 := eligible_partition R hv 3 u
  have e4 := eligible_partition R hv 4 u
  have hc := cnt_eq_right u
  simp only [cnt,tpose] at hc ⊢
  omega

-- Counting two colours on the blocked incidence graph yields the parity
-- obstruction, without any native evaluator or unverified SAT instance.
def filterSide (B : Rel) (side : V → Bool) : Rel := fun c u => B c u && side u

theorem filter_partition (B : Rel) (side : V → Bool) (c : V) :
    cnt (filterSide B side c) + cnt (filterSide B (fun u => !side u) c) = cnt (B c) := by
  have aux (a b : Bool) : (a && b).toNat + (a && !b).toNat = a.toNat := by cases a <;> cases b <;> decide
  have h0 := aux (B c 0) (side 0); have h1 := aux (B c 1) (side 1)
  have h2 := aux (B c 2) (side 2); have h3 := aux (B c 3) (side 3); have h4 := aux (B c 4) (side 4)
  simp only [cnt,filterSide]
  omega

theorem bipartite_regular_impossible (B : Rel) (side : V → Bool)
    (hr : ∀ c, cnt (B c) = 2) (hc : ∀ u, cnt (tpose B u) = 2)
    (hcross : ∀ c a b, a ≠ b → B c a = true → B c b = true → side a ≠ side b) : False := by
  let F := filterSide B side
  have le1 (c : V) : cnt (F c) ≤ 1 := by
    apply cnt_le_one
    intro a b hab ⟨ha,hb⟩
    simp only [F,filterSide,Bool.and_eq_true] at ha hb
    exact (hcross c a b hab ha.1 hb.1) (ha.2.trans hb.2.symm)
  have le2 (c : V) : cnt (filterSide B (fun u => !side u) c) ≤ 1 := by
    apply cnt_le_one
    intro a b hab ⟨ha,hb⟩
    simp [filterSide] at ha hb
    exact (hcross c a b hab ha.1 hb.1) (ha.2.trans hb.2.symm)
  have one (c : V) : cnt (F c) = 1 := by
    have h := filter_partition B side c
    change cnt (F c) + cnt (filterSide B (fun u => !side u) c) = cnt (B c) at h
    have a := le1 c; have b := le2 c; have r := hr c; omega
  have even (u : V) : cnt (tpose F u) = 2 * (side u).toNat := by
    cases h : side u
    · simp [cnt,tpose,F,filterSide,h]
    · have hh : tpose F u = tpose B u := by
        funext c; simp [tpose,F,filterSide,h]
      rw [hh,hc]; decide
  have h := total_transpose F
  simp only [total,one,even] at h
  omega

-- The exact legal-rule recurrence forbids a new disjointness pentagon if
-- the old disjointness graph has a two-colouring. Labels of the hypothetical
-- pentagon may be relabelled simultaneously before applying this theorem.
theorem dense_no_pentagon (R : Rel) (f : Rule) (side : V → Bool)
    (hold : ∀ a b, a ≠ b → disjoint R a b → side a ≠ side b)
    (hd : ∀ c, 2 ≤ cnt (step R f c))
    (h01 : disjoint (step R f) 0 1) (h12 : disjoint (step R f) 1 2)
    (h23 : disjoint (step R f) 2 3) (h34 : disjoint (step R f) 3 4)
    (h40 : disjoint (step R f) 4 0) : False := by
  let S := step R f
  let B := blocked S
  have ⟨hr,hc⟩ := pentagon_regular S hd h01 h12 h23 h34 h40
  have hv := valid_step R f
  apply bipartite_regular_impossible B side
  · intro c; have h := block_row S hv c; change cnt (B c) + cnt (S c) = 4 at h; rw [hr] at h; omega
  · intro u; have h := block_col S hv u; change cnt (tpose B u) + cnt (tpose S u) = 4 at h; rw [hc] at h; omega
  · intro c a b hab ha hb; exact hold a b hab (blocked_pair R f c a b hab ha hb)

theorem bool_three (a b c : Bool) (h : ¬ (a = true ∧ b = true ∧ c = true)) :
    a.toNat + b.toNat + c.toNat ≤ 2 := by
  cases a <;> cases b <;> cases c <;> simp_all <;> decide

theorem cnt_le_two (f : V → Bool)
    (h : ∀ a b c, a ≠ b → a ≠ c → b ≠ c → ¬ (f a = true ∧ f b = true ∧ f c = true)) : cnt f ≤ 2 := by
  have h012 := bool_three _ _ _ (h 0 1 2 (by decide) (by decide) (by decide))
  have h013 := bool_three _ _ _ (h 0 1 3 (by decide) (by decide) (by decide))
  have h014 := bool_three _ _ _ (h 0 1 4 (by decide) (by decide) (by decide))
  have h023 := bool_three _ _ _ (h 0 2 3 (by decide) (by decide) (by decide))
  have h024 := bool_three _ _ _ (h 0 2 4 (by decide) (by decide) (by decide))
  have h034 := bool_three _ _ _ (h 0 3 4 (by decide) (by decide) (by decide))
  have h123 := bool_three _ _ _ (h 1 2 3 (by decide) (by decide) (by decide))
  have h124 := bool_three _ _ _ (h 1 2 4 (by decide) (by decide) (by decide))
  have h134 := bool_three _ _ _ (h 1 3 4 (by decide) (by decide) (by decide))
  have h234 := bool_three _ _ _ (h 2 3 4 (by decide) (by decide) (by decide))
  unfold cnt
  omega

theorem three_disjoint_impossible (R : Rel) (a b c : V)
    (da : 2 ≤ cnt (R a)) (db : 2 ≤ cnt (R b)) (dc : 2 ≤ cnt (R c))
    (ab : disjoint R a b) (ac : disjoint R a c) (bc : disjoint R b c) : False := by
  have atMost (u : V) : (R a u).toNat + (R b u).toNat + (R c u).toNat ≤ 1 := by
    have x := bool_pair _ _ (ab u); have y := bool_pair _ _ (ac u); have z := bool_pair _ _ (bc u)
    omega
  have h0 := atMost 0; have h1 := atMost 1; have h2 := atMost 2; have h3 := atMost 3; have h4 := atMost 4
  unfold cnt at da db dc
  omega

theorem dense_step (R : Rel) (f : Rule) (hd : ∀ z, 2 ≤ cnt (R z)) : ∀ c, 2 ≤ cnt (step R f c) := by
  intro c
  have H : cnt (blocked (step R f) c) ≤ 2 := by
    apply cnt_le_two
    intro a b d hab had hbd ⟨ha,hb,hh⟩
    exact three_disjoint_impossible R a b d (hd a) (hd b) (hd d)
      (blocked_pair R f c a b hab ha hb) (blocked_pair R f c a d had ha hh) (blocked_pair R f c b d hbd hb hh)
  have h := block_row (step R f) (valid_step R f) c
  omega

theorem no_disjoint_step (R : Rel) (f : Rule)
    (h : ∀ a b, a ≠ b → ¬ disjoint R a b) : ∀ c, 3 ≤ cnt (step R f c) := by
  intro c
  have H : cnt (blocked (step R f) c) ≤ 1 := by
    apply cnt_le_one
    intro a b hab ⟨ha,hb⟩
    exact h a b hab (blocked_pair R f c a b hab ha hb)
  have h := block_row (step R f) (valid_step R f) c
  omega

theorem disjoint_bound (R : Rel) (a b : V) (h : disjoint R a b) : cnt (R a) + cnt (R b) ≤ 5 := by
  have h0 := bool_pair _ _ (h 0); have h1 := bool_pair _ _ (h 1); have h2 := bool_pair _ _ (h 2)
  have h3 := bool_pair _ _ (h 3); have h4 := bool_pair _ _ (h 4)
  unfold cnt; omega

theorem initial_dense_bipartite (R : Rel) (x y : V) (hxy : x ≠ y)
    (hzero : ∀ c, R c x = false) (hd : ∀ c, 2 ≤ cnt (R c)) :
    ∀ a b, a ≠ b → disjoint R a b → R a y ≠ R b y := by
  intro a b _hab hdj hsame
  have hz : R a y = false := by
    cases hy : R a y
    · rfl
    · exact False.elim (hdj y ⟨hy,hsame.symm.trans hy⟩)
  have hz' : R b y = false := hsame.symm.trans hz
  have h0 := bool_pair _ _ (hdj 0); have h1 := bool_pair _ _ (hdj 1); have h2 := bool_pair _ _ (hdj 2)
  have h3 := bool_pair _ _ (hdj 3); have h4 := bool_pair _ _ (hdj 4)
  have hA := hd a; have hB := hd b
  unfold cnt at hA hB
  have ha := hzero a; have hb := hzero b
  rcases cases5 x with rfl|rfl|rfl|rfl|rfl <;> rcases cases5 y with rfl|rfl|rfl|rfl|rfl <;>
    simp_all <;> omega

-- A pairwise-overlapping triple of old columns forces a common predecessor
-- in at least three new columns. This is stronger than preserving a triangle.
def commonTriangle (R : Rel) : Prop := ∃ u, 3 ≤ cnt (tpose R u)

theorem overlap_not_disjoint (R : Rel) (a b : V) (h : overlap R a b) : ¬ disjoint R a b := by
  rcases h with ⟨u,ha,hb⟩; intro hd; exact hd u ⟨ha,hb⟩

theorem overlapping_step (R : Rel) (f : Rule) (a b c : V)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ab : overlap R a b) (ac : overlap R a c) (bc : overlap R b c) : commonTriangle (step R f) := by
  let S := step R f
  have hv := valid_step R f
  have pair (x z w : V) (hne : z ≠ w) (ho : overlap R z w) :
      (blocked S x z).toNat + (blocked S x w).toNat ≤ 1 := by
    apply bool_pair
    intro ⟨hz,hw⟩
    exact overlap_not_disjoint R z w ho (blocked_pair R f x z w hne hz hw)
  have rowLower (x : V) : 2 ≤ (S x a).toNat + (S x b).toNat + (S x c).toNat +
      (decide (x = a)).toNat + (decide (x = b)).toNat + (decide (x = c)).toNat := by
    have e1 := eligible_partition S hv x a; have e2 := eligible_partition S hv x b; have e3 := eligible_partition S hv x c
    have p1 := pair x a b hab ab; have p2 := pair x a c hac ac; have p3 := pair x b c hbc bc
    omega
  have h0 := rowLower 0; have h1 := rowLower 1; have h2 := rowLower 2; have h3 := rowLower 3; have h4 := rowLower 4
  have eA := cnt_eq_right a; have eB := cnt_eq_right b; have eC := cnt_eq_right c
  simp only [cnt] at eA eB eC
  have sumLower : 7 ≤ cnt (tpose S a) + cnt (tpose S b) + cnt (tpose S c) := by
    simp only [cnt,tpose]; omega
  by_cases ha : 3 ≤ cnt (tpose S a)
  · exact ⟨a,ha⟩
  by_cases hb : 3 ≤ cnt (tpose S b)
  · exact ⟨b,hb⟩
  exact ⟨c,by change 3 ≤ cnt (tpose S c); omega⟩

theorem exists_three_true (f : V → Bool) (h : 3 ≤ cnt f) :
    ∃ a b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ f a = true ∧ f b = true ∧ f c = true := by
  classical
  by_cases H : ∃ a b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ f a = true ∧ f b = true ∧ f c = true
  · exact H
  · have H' : cnt f ≤ 2 := by
      apply cnt_le_two
      intro a b c hab hac hbc ⟨ha,hb,hc⟩
      exact H ⟨a,b,c,hab,hac,hbc,ha,hb,hc⟩
    omega

theorem common_step (R : Rel) (f : Rule) (h : commonTriangle R) : commonTriangle (step R f) := by
  rcases h with ⟨u,hu⟩
  obtain ⟨a,b,c,hab,hac,hbc,ha,hb,hc⟩ := exists_three_true (tpose R u) hu
  exact overlapping_step R f a b c hab hac hbc ⟨u,ha,hb⟩ ⟨u,ha,hc⟩ ⟨u,hb,hc⟩

def steps (R : Rel) (fs : List Rule) : Rel := fs.foldl step R

theorem common_steps (R : Rel) (fs : List Rule) (h : commonTriangle R) : commonTriangle (steps R fs) := by
  induction fs generalizing R with
  | nil => exact h
  | cons f fs ih => exact ih (step R f) (common_step R f h)

theorem common_terminal_obstruction (R : Rel) (a : V)
    (h : commonTriangle R) (safe : ∀ b c, b ≠ c → b ≠ a → c ≠ a → disjoint R b c) : False := by
  rcases h with ⟨u,hu⟩
  obtain ⟨b,c,d,hbc,hbd,hcd,hb,hc,hd⟩ := exists_three_true (tpose R u) hu
  by_cases e : b = a
  · exact safe c d hcd (fun x => hbc (e.trans x.symm)) (fun x => hbd (e.trans x.symm)) u ⟨hc,hd⟩
  by_cases e' : c = a
  · exact safe b d hbd e (fun x => hcd (e'.trans x.symm)) u ⟨hb,hd⟩
  exact safe b c hbc e e' u ⟨hb,hc⟩

-- Initial safe set, and monotonicity of actual path reachability.
def initial (A : V → Bool) (b : V) (f : Rule) : Rel := fun c u =>
  A u && u != c && f b c != u

theorem initial_bound (A : V → Bool) (b : V) (f : Rule) (c : V) :
    cnt A ≤ cnt (initial A b f c) + 2 := by
  have p (u : V) : (A u).toNat ≤ (initial A b f c u).toNat + (decide (u = c)).toNat + (decide (u = f b c)).toNat := by
    by_cases h : u = c
    · have H := bool_nat_le (A u); rw [h] at H ⊢; simp; omega
    by_cases h' : u = f b c
    · have H := bool_nat_le (A u); rw [h'] at H ⊢; simp; omega
    · have e1 : (u != c) = true := bne_iff_ne.mpr h
      have e2 : (f b c != u) = true := bne_iff_ne.mpr (Ne.symm h')
      simp [initial,e1,e2,h,h']
  have p0 := p 0; have p1 := p 1; have p2 := p 2; have p3 := p 3; have p4 := p 4
  have e1 := cnt_eq_right c; have e2 := cnt_eq_right (f b c)
  simp only [cnt] at e1 e2 ⊢
  omega

def contained (R S : Rel) : Prop := ∀ c u, R c u = true → S c u = true

theorem step_mono (R S : Rel) (f : Rule) (h : contained R S) : contained (step R f) (step S f) := by
  intro c z hz
  rcases (pair_step R f c z).1 hz with ⟨hzc,u,hu,hf⟩
  exact (pair_step S f c z).2 ⟨hzc,u,h z u hu,hf⟩

theorem cnt_mono (f g : V → Bool) (h : ∀ u, f u = true → g u = true) : cnt f ≤ cnt g := by
  have each (u : V) : (f u).toNat ≤ (g u).toNat := by
    cases e : f u
    · simp
    · simp [h u e]
  have e0 := each 0; have e1 := each 1; have e2 := each 2; have e3 := each 3; have e4 := each 4
  unfold cnt; omega

theorem common_mono (R S : Rel) (h : contained R S) (ht : commonTriangle R) : commonTriangle S := by
  rcases ht with ⟨u,hu⟩
  exact ⟨u,Nat.le_trans hu (cnt_mono (tpose R u) (tpose S u) (fun c => h c u))⟩

theorem cnt_ge_three (f : V → Bool) (a b c : V)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : f a = true) (hb : f b = true) (hc : f c = true) : 3 ≤ cnt f := by
  rcases cases5 a with rfl|rfl|rfl|rfl|rfl <;> rcases cases5 b with rfl|rfl|rfl|rfl|rfl <;>
    rcases cases5 c with rfl|rfl|rfl|rfl|rfl <;> simp_all [cnt] <;> omega

theorem common_three (R : Rel) (a b c u : V)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : R a u = true) (hb : R b u = true) (hc : R c u = true) : commonTriangle R :=
  ⟨u,cnt_ge_three (tpose R u) a b c hab hac hbc ha hb hc⟩

-- Sparse subrelation: three nonempty columns, two equal singletons, on two
-- distinct supporting labels outside the three columns. Extra entries in R
-- are allowed. The selected empty pair is {x,y}, duplicate pair is {a,b}.
def distinct5 (a b c x y : V) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
  a ≠ x ∧ a ≠ y ∧ b ≠ x ∧ b ≠ y ∧ c ≠ x ∧ c ≠ y ∧ x ≠ y

def sparseAt (R : Rel) (a b c x y : V) : Prop := distinct5 a b c x y ∧
  R a x = true ∧ R b x = true ∧ R c y = true

def samePair (x y u v : V) : Prop := (x = u ∧ y = v) ∨ (x = v ∧ y = u)

-- This finite choice is constructive: among three selections from a pair,
-- not all the same, exactly two coincide. We do not assert R itself sparse.
theorem sparse_choice (R : Rel) (a b c x y : V) (hd : distinct5 a b c x y)
    (ha : R a x = true ∨ R a y = true) (hb : R b x = true ∨ R b y = true)
    (hc : R c x = true ∨ R c y = true) (hn : ¬commonTriangle R) :
    ∃ a' b' c' x' y', sparseAt R a' b' c' x' y' ∧ samePair x' y' x y := by
  rcases hd with ⟨hab,hac,hbc,hax,hay,hbx,hby,hcx,hcy,hxy⟩
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc
  · exact False.elim (hn (common_three R a b c x hab hac hbc ha hb hc))
  · exact ⟨a,b,c,x,y,⟨⟨hab,hac,hbc,hax,hay,hbx,hby,hcx,hcy,hxy⟩,ha,hb,hc⟩,Or.inl ⟨rfl,rfl⟩⟩
  · exact ⟨a,c,b,x,y,⟨⟨hac,hab,Ne.symm hbc,hax,hay,hcx,hcy,hbx,hby,hxy⟩,ha,hc,hb⟩,Or.inl ⟨rfl,rfl⟩⟩
  · exact ⟨b,c,a,y,x,⟨⟨hbc,Ne.symm hab,Ne.symm hac,hby,hbx,hcy,hcx,hay,hax,Ne.symm hxy⟩,hb,hc,ha⟩,Or.inr ⟨rfl,rfl⟩⟩
  · exact ⟨b,c,a,x,y,⟨⟨hbc,Ne.symm hab,Ne.symm hac,hbx,hby,hcx,hcy,hax,hay,hxy⟩,hb,hc,ha⟩,Or.inl ⟨rfl,rfl⟩⟩
  · exact ⟨a,c,b,y,x,⟨⟨hac,hab,Ne.symm hbc,hay,hax,hcy,hcx,hby,hbx,Ne.symm hxy⟩,ha,hc,hb⟩,Or.inr ⟨rfl,rfl⟩⟩
  · exact ⟨a,b,c,y,x,⟨⟨hab,hac,hbc,hay,hax,hby,hbx,hcy,hcx,Ne.symm hxy⟩,ha,hb,hc⟩,Or.inr ⟨rfl,rfl⟩⟩
  · exact False.elim (hn (common_three R a b c y hab hac hbc ha hb hc))

theorem initial_sparse (A : V → Bool) (b0 : V) (f : Rule) (a b c x y : V)
    (hd : distinct5 a b c x y) (hx : A x = true) (hy : A y = true)
    (hn : ¬ commonTriangle (initial A b0 f)) :
    ∃ a' b' c' x' y', sparseAt (initial A b0 f) a' b' c' x' y' ∧ samePair x' y' x y := by
  have surv (z : V) (hzx : z ≠ x) (hzy : z ≠ y) : initial A b0 f z x = true ∨ initial A b0 f z y = true := by
    by_cases h : f b0 z = x
    · right; simp [initial,hy,Ne.symm hzy,h,hd.2.2.2.2.2.2.2.2.2]
    · left; simp [initial,hx,Ne.symm hzx,h]
  exact sparse_choice _ a b c x y hd (surv a hd.2.2.2.1 hd.2.2.2.2.1)
    (surv b hd.2.2.2.2.2.1 hd.2.2.2.2.2.2.1)
    (surv c hd.2.2.2.2.2.2.2.1 hd.2.2.2.2.2.2.2.2.1) hn

-- Candidate new memberships through the SPECIFIC selected predecessor x.
-- This is stronger than merely existence in the actual next relation.
def sparseCand (f : Rule) (x a b : V) : Rel := fun z u => z != u && (u == a || u == b) && f x z != u

theorem sparse_advance (R : Rel) (f : Rule) (a b c x y : V)
    (hs : sparseAt R a b c x y) (hn : ¬ commonTriangle (step R f)) :
    ∃ a' b' c' x' y', sparseAt (step R f) a' b' c' x' y' ∧ samePair x' y' a b ∧
      f x a' ≠ x' ∧ f x b' ≠ x' ∧ f x c' ≠ y' := by
  rcases hs with ⟨⟨hab,hac,hbc,hax,hay,hbx,hby,hcx,hcy,hxy⟩,ha,hb,hc⟩
  let M := sparseCand f x a b
  have sub : contained M (step R f) := by
    intro z u hu
    simp [M,sparseCand] at hu
    rcases hu with ⟨⟨hzu,e|e⟩,hf⟩ <;> subst u
    · exact (pair_step R f z a).2 ⟨Ne.symm hzu,x,ha,hf⟩
    · exact (pair_step R f z b).2 ⟨Ne.symm hzu,x,hb,hf⟩
  have noM : ¬ commonTriangle M := fun h => hn (common_mono M _ sub h)
  have surv (z : V) (hza : z ≠ a) (hzb : z ≠ b) : M z a = true ∨ M z b = true := by
    by_cases hf : f x z = a
    · right; simp [M,sparseCand,hzb,hf,hab]
    · left; simp [M,sparseCand,hza,hf]
  have dist : distinct5 c x y a b := ⟨hcx,hcy,hxy,Ne.symm hac,Ne.symm hbc,Ne.symm hax,Ne.symm hbx,Ne.symm hay,Ne.symm hby,hab⟩
  obtain ⟨a',b',c',x',y',⟨hd,h1,h2,h3⟩,hp⟩ := sparse_choice M c x y a b dist
    (surv c (Ne.symm hac) (Ne.symm hbc)) (surv x (Ne.symm hax) (Ne.symm hbx)) (surv y (Ne.symm hay) (Ne.symm hby)) noM
  have miss (z u : V) (h : M z u = true) : f x z ≠ u := by simp [M,sparseCand] at h; exact h.2
  exact ⟨a',b',c',x',y',⟨hd,sub a' x' h1,sub b' x' h2,sub c' y' h3⟩,hp,miss _ _ h1,miss _ _ h2,miss _ _ h3⟩

theorem sparse_terminal (R : Rel) (a b c x y e : V) (hs : sparseAt R a b c x y)
    (safe : ∀ v w, v ≠ w → v ≠ e → w ≠ e → disjoint R v w) : e = a ∨ e = b := by
  by_cases ha : e = a
  · exact Or.inl ha
  by_cases hb : e = b
  · exact Or.inr hb
  exact False.elim (safe a b hs.1.1 (Ne.symm ha) (Ne.symm hb) x ⟨hs.2.1,hs.2.2.1⟩)

#print axioms pair_step
#print axioms blocked_pair
#print axioms pentagon_regular
#print axioms bipartite_regular_impossible
#print axioms dense_no_pentagon
#print axioms dense_step
#print axioms no_disjoint_step
#print axioms initial_dense_bipartite
#print axioms overlapping_step
#print axioms common_steps
#print axioms common_terminal_obstruction
#print axioms initial_bound
#print axioms step_mono
#print axioms initial_sparse
#print axioms sparse_advance
#print axioms sparse_terminal
end CycleInvariant110
