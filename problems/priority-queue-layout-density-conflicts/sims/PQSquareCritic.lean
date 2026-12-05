import Std

namespace PQSquareCritic

-- Source F.1, with exact rank-encoded positions and integer weights.
structure Edge where
  l : Nat
  r : Nat
  w : Int

def seg (a b : Nat) (w : Int) : Edge :=
  if a < b then ⟨a,b,w⟩ else ⟨b,a,w⟩

def conflict (e f : Edge) : Prop :=
  (e.r < f.r ∧ f.l < e.r ∧ f.w < e.w) ∨
  (f.r < e.r ∧ e.l < f.r ∧ e.w < f.w)

def active (t : Nat) (e : Edge) : Prop := e.l < t ∧ t ≤ e.r

def compatible (e f : Edge) : Prop := ¬ conflict e f

theorem seg_of_lt {a b : Nat} {w : Int} (h : a < b) : seg a b w = ⟨a,b,w⟩ := by
  simp [seg,h]

theorem seg_of_gt {a b : Nat} {w : Int} (h : b < a) : seg a b w = ⟨b,a,w⟩ := by
  simp [seg, show ¬ a < b by omega]

-- Same-page edges crossing a cut, with distinct right endpoints, follow weight order.
theorem cut_order (e f : Edge) (t : Nat) (he : active t e) (hf : active t f)
    (hc : compatible e f) (hw : e.w < f.w) (hn : e.r ≠ f.r) : e.r < f.r := by
  unfold active compatible conflict at *
  omega

-- Two crossing edge families sharing each target, but ordering the targets oppositely,
-- cannot both be monochromatic (the two family colors need not coincide).
theorem opposite_at_shared_targets (t x y u v s z : Nat) (w1 w2 h1 h2 : Int)
    (hx : x < t) (hy : y < t) (hu : u < t) (hv : v < t)
    (hs : t ≤ s) (hz : t ≤ z) (hne : s ≠ z)
    (hw : w1 < w2) (hh : h2 < h1)
    (c1 : compatible ⟨x,s,w1⟩ ⟨y,z,w2⟩)
    (c2 : compatible ⟨u,s,h1⟩ ⟨v,z,h2⟩) : False := by
  have ha := cut_order ⟨x,s,w1⟩ ⟨y,z,w2⟩ t ⟨hx,hs⟩ ⟨hy,hz⟩ c1 hw hne
  have hb := cut_order ⟨v,z,h2⟩ ⟨u,s,h1⟩ t ⟨hv,hz⟩ ⟨hu,hs⟩ (by
    unfold compatible conflict at *; omega) hh (Ne.symm hne)
  simp at ha hb
  omega

-- Opposite orders at two late root-neighbor families imply strict nesting.
theorem nested_roots (a1 a2 b1 b2 : Nat)
    (ha : a1 < a2) (hb : b2 < b1)
    (_h1 : a1 < b1) (h2 : a2 < b2) : a1 < a2 ∧ a2 < b2 ∧ b2 < b1 :=
  ⟨ha,h2,hb⟩

-- Matching obstruction.  x order is 1,2,3, y order is 2,3,1 (pattern 312),
-- and edge weights strictly decrease in y order.  A common page is impossible
-- for either uniform orientation of these three matching edges.
theorem matching_312 (x1 x2 x3 y1 y2 y3 : Nat) (w1 w2 w3 : Int)
    (hx : x1 < x2 ∧ x2 < x3) (hy : y2 < y3 ∧ y3 < y1)
    (hw : w1 < w3 ∧ w3 < w2)
    (hor : (x1 < y1 ∧ x2 < y2 ∧ x3 < y3) ∨
           (y1 < x1 ∧ y2 < x2 ∧ y3 < x3))
    (c12 : compatible (seg x1 y1 w1) (seg x2 y2 w2))
    (c23 : compatible (seg x2 y2 w2) (seg x3 y3 w3)) : False := by
  rcases hor with h | h
  · rw [seg_of_lt h.1, seg_of_lt h.2.1] at c12
    unfold compatible conflict at c12
    simp at c12
    omega
  · rw [seg_of_gt h.2.1, seg_of_gt h.2.2] at c23
    unfold compatible conflict at c23
    simp at c23
    omega

-- The actual mixed-square configuration: two families cross the same cut and
-- force the endpoint orders, then the third family joins the late endpoints.
-- This is the complete local obstruction for either orientation of the third edge.
theorem crossing_square_312 (t x1 x2 x3 y1 y2 y3 u1 u2 u3 v1 v2 v3 : Nat)
    (A1 A2 A3 B1 B2 B3 W1 W2 W3 : Int)
    (hu : u1 < t ∧ u2 < t ∧ u3 < t) (hv : v1 < t ∧ v2 < t ∧ v3 < t)
    (hx : t ≤ x1 ∧ t ≤ x2 ∧ t ≤ x3) (hy : t ≤ y1 ∧ t ≤ y2 ∧ t ≤ y3)
    (nx : x1 ≠ x2 ∧ x2 ≠ x3) (ny : y2 ≠ y3 ∧ y3 ≠ y1)
    (hA : A1 < A2 ∧ A2 < A3) (hB : B2 < B3 ∧ B3 < B1)
    (hW : W1 < W3 ∧ W3 < W2)
    (hor : (x1 < y1 ∧ x2 < y2 ∧ x3 < y3) ∨
           (y1 < x1 ∧ y2 < x2 ∧ y3 < x3))
    (ca12 : compatible ⟨u1,x1,A1⟩ ⟨u2,x2,A2⟩)
    (ca23 : compatible ⟨u2,x2,A2⟩ ⟨u3,x3,A3⟩)
    (cb23 : compatible ⟨v2,y2,B2⟩ ⟨v3,y3,B3⟩)
    (cb31 : compatible ⟨v3,y3,B3⟩ ⟨v1,y1,B1⟩)
    (cw12 : compatible (seg x1 y1 W1) (seg x2 y2 W2))
    (cw23 : compatible (seg x2 y2 W2) (seg x3 y3 W3)) : False := by
  have ax12 := cut_order ⟨u1,x1,A1⟩ ⟨u2,x2,A2⟩ t ⟨hu.1,hx.1⟩ ⟨hu.2.1,hx.2.1⟩ ca12 hA.1 nx.1
  have ax23 := cut_order ⟨u2,x2,A2⟩ ⟨u3,x3,A3⟩ t ⟨hu.2.1,hx.2.1⟩ ⟨hu.2.2,hx.2.2⟩ ca23 hA.2 nx.2
  have by23 := cut_order ⟨v2,y2,B2⟩ ⟨v3,y3,B3⟩ t ⟨hv.2.1,hy.2.1⟩ ⟨hv.2.2,hy.2.2⟩ cb23 hB.1 ny.1
  have by31 := cut_order ⟨v3,y3,B3⟩ ⟨v1,y1,B1⟩ t ⟨hv.2.2,hy.2.2⟩ ⟨hv.1,hy.1⟩ cb31 hB.2 ny.2
  exact matching_312 x1 x2 x3 y1 y2 y3 W1 W2 W3 ⟨ax12,ax23⟩ ⟨by23,by31⟩ hW hor cw12 cw23

-- Whole square before the root.  A heavier internal edge incident with the
-- later root neighbor and the earlier neighbor's root edge form an inversion.
theorem square_base (a b c r : Nat) (W w : Int)
    (ha : a < b) (hb : b < r) (hc : c < r) (hn : b ≠ c) (hw : w < W) :
    conflict (seg b c W) ⟨a,r,w⟩ := by
  by_cases h : b < c
  · rw [seg_of_lt h]; unfold conflict; simp; omega
  · have hh : c < b := by omega
    rw [seg_of_gt hh]; unfold conflict; simp; omega

-- Common-cut pair extension is the combinatorial heart of the anchored induction.
def descending (e f : Edge) : Prop := e.r < f.r ∧ f.w < e.w

def inversion (xs : List Edge) (t : Nat) : Prop :=
  xs.Pairwise descending ∧ ∀ e ∈ xs, active t e

theorem inversion_append_anchor (xs : List Edge) (t x r : Nat) (w : Int)
    (hi : inversion xs t) (hxt : x < t) (htr : t ≤ r)
    (h : ∀ e ∈ xs, e.r < r ∧ w < e.w) : inversion (xs ++ [⟨x,r,w⟩]) t := by
  unfold inversion at *
  refine ⟨?_,?_⟩
  · rw [List.pairwise_append]
    refine ⟨hi.1, by simp, ?_⟩
    intro a ha b hb
    simp at hb
    subst b
    exact h a ha
  · intro e he
    rcases List.mem_append.mp he with he | he
    · exact hi.2 e he
    · simp at he; subst e; exact ⟨hxt,htr⟩

theorem inversion_pair_conflict (xs : List Edge) (t : Nat) (h : inversion xs t) :
    xs.Pairwise conflict := by
  have aux : ∀ (ys : List Edge), ys.Pairwise descending → (∀ e ∈ ys, active t e) → ys.Pairwise conflict := by
    intro ys
    induction ys with
    | nil => simp
    | cons a ys ih =>
      simp only [List.pairwise_cons]
      intro hp ha
      refine ⟨?_, ih hp.2 (fun e he => ha e (List.mem_cons_of_mem _ he))⟩
      intro b hb
      have hd := hp.1 b hb
      have h1 := ha a (List.mem_cons_self ..)
      have h2 := ha b (List.mem_cons_of_mem _ hb)
      unfold conflict descending active at *
      omega
  exact aux xs h.1 h.2

-- The second branch: retain each child inversion's last edge.  If its first
-- right endpoint is <= x and its last right endpoint > x, it crosses x+1.
theorem retained_last_active (e : Edge) (t x : Nat) (he : active t e)
    (ht : t ≤ x) (hr : x < e.r) : active (x+1) e := by
  unfold active at *; omega

-- Explicit 5-adic inflation permutation, represented by fixed-length words.
def digitRank (d : Nat) : Nat :=
  match d with
  | 0 => 1
  | 1 => 4
  | 2 => 2
  | 3 => 0
  | _ => 3

def lexLT : List Nat → List Nat → Prop
  | a::as, b::bs => a < b ∨ (a = b ∧ lexLT as bs)
  | _, _ => False

def oriented (inc : Bool) (x y : List Nat) : Prop :=
  if inc then lexLT x y else lexLT y x

def pattern (s t : Bool) (x y z : List Nat) : Prop :=
  oriented s x y ∧ oriented s y z ∧
  oriented t (y.map digitRank) (z.map digitRank) ∧
  oriented t (z.map digitRank) (x.map digitRank)

def hasPattern (s t : Bool) (xs : List (List Nat)) : Prop :=
  ∃ x ∈ xs, ∃ y ∈ xs, ∃ z ∈ xs, pattern s t x y z

def goodWord (n : Nat) (w : List Nat) : Prop :=
  w.length = n ∧ ∀ d ∈ w, d < 5

def tails (k : Nat) (xs : List (List Nat)) : List (List Nat) :=
  (xs.filter fun w => w.head? == some k).map List.tail

@[simp] theorem tails_mem (k : Nat) (xs : List (List Nat)) (w : List Nat) :
    w ∈ tails k xs ↔ k :: w ∈ xs := by
  unfold tails
  constructor
  · intro h
    obtain ⟨v,hv,he⟩ := List.mem_map.mp h
    have hh := List.mem_filter.mp hv
    cases v with
    | nil => simp at hh
    | cons a as =>
      simp at hh he
      rcases hh with ⟨hm, rfl⟩
      subst w; exact hm
  · intro h
    apply List.mem_map.mpr
    exact ⟨k::w, List.mem_filter.mpr ⟨h,by simp⟩, rfl⟩

theorem tails_nodup (k : Nat) (xs : List (List Nat)) (h : xs.Nodup) :
    (tails k xs).Nodup := by
  induction xs with
  | nil => simp [tails]
  | cons a xs ih =>
    have hn := List.nodup_cons.mp h
    cases a with
    | nil => simpa [tails] using ih hn.2
    | cons b bs =>
      by_cases he : b = k
      · subst b
        have hs : tails k ((k::bs)::xs) = bs :: tails k xs := by simp [tails]
        rw [hs,List.nodup_cons]
        exact ⟨fun hm => hn.1 ((tails_mem _ _ _).mp hm), ih hn.2⟩
      · simpa [tails,he] using ih hn.2

theorem prefix_pattern (s t : Bool) (k : Nat) (x y z : List Nat) :
    pattern s t (k::x) (k::y) (k::z) ↔ pattern s t x y z := by
  cases s <;> cases t <;> simp [pattern,oriented,lexLT]

theorem lift_pattern (s t : Bool) (k : Nat) (xs : List (List Nat)) :
    hasPattern s t (tails k xs) → hasPattern s t xs := by
  intro h
  obtain ⟨x,hx,y,hy,z,hz,hp⟩ := h
  exact ⟨k::x,(tails_mem _ _ _).mp hx,k::y,(tails_mem _ _ _).mp hy,
    k::z,(tails_mem _ _ _).mp hz,(prefix_pattern _ _ _ _ _ _).mpr hp⟩

-- Each of the four signed 312 patterns is already present in [1,4,2,0,3].
theorem full_buckets (s t : Bool) (xs : List (List Nat))
    (h : ∀ k, k < 5 → ∃ w, k::w ∈ xs) : hasPattern s t xs := by
  cases s <;> cases t
  · obtain ⟨x,hx⟩ := h 3 (by decide)
    obtain ⟨y,hy⟩ := h 1 (by decide)
    obtain ⟨z,hz⟩ := h 0 (by decide)
    exact ⟨3::x,hx,1::y,hy,0::z,hz,by simp [pattern,oriented,lexLT,digitRank]⟩
  · obtain ⟨x,hx⟩ := h 4 (by decide)
    obtain ⟨y,hy⟩ := h 3 (by decide)
    obtain ⟨z,hz⟩ := h 0 (by decide)
    exact ⟨4::x,hx,3::y,hy,0::z,hz,by simp [pattern,oriented,lexLT,digitRank]⟩
  · obtain ⟨x,hx⟩ := h 0 (by decide)
    obtain ⟨y,hy⟩ := h 1 (by decide)
    obtain ⟨z,hz⟩ := h 2 (by decide)
    exact ⟨0::x,hx,1::y,hy,2::z,hz,by simp [pattern,oriented,lexLT,digitRank]⟩
  · obtain ⟨x,hx⟩ := h 1 (by decide)
    obtain ⟨y,hy⟩ := h 2 (by decide)
    obtain ⟨z,hz⟩ := h 4 (by decide)
    exact ⟨1::x,hx,2::y,hy,4::z,hz,by simp [pattern,oriented,lexLT,digitRank]⟩

theorem tails_partition (n : Nat) (xs : List (List Nat))
    (h : ∀ w ∈ xs, goodWord (n+1) w) :
    xs.length = (tails 0 xs).length + (tails 1 xs).length + (tails 2 xs).length +
      (tails 3 xs).length + (tails 4 xs).length := by
  induction xs with
  | nil => simp [tails]
  | cons w xs ih =>
    have hw := h w (List.mem_cons_self ..)
    have ht := ih (fun v hv => h v (List.mem_cons_of_mem _ hv))
    cases w with
    | nil => simp [goodWord] at hw
    | cons a as =>
      have ha := hw.2 a (List.mem_cons_self ..)
      have hc : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by omega
      rcases hc with rfl | rfl | rfl | rfl | rfl <;> simp [tails] at ht ⊢ <;> omega

theorem tails_good (n k : Nat) (xs : List (List Nat))
    (h : ∀ w ∈ xs, goodWord (n+1) w) : ∀ w ∈ tails k xs, goodWord n w := by
  intro w hw
  have hh := h (k::w) ((tails_mem _ _ _).mp hw)
  refine ⟨?_, fun d hd => hh.2 d (List.mem_cons_of_mem _ hd)⟩
  simpa [goodWord] using hh.1

-- Universal finite pattern-capacity theorem, not an enumeration of t.
theorem avoid_bound (n : Nat) (s t : Bool) (xs : List (List Nat))
    (hn : xs.Nodup) (hg : ∀ w ∈ xs, goodWord n w)
    (ha : ¬ hasPattern s t xs) : xs.length ≤ 4^n := by
  induction n generalizing xs with
  | zero =>
    have hs : xs ⊆ ([[]] : List (List Nat)) := by
      intro w hw
      have hh := (hg w hw).1
      have he : w = [] := List.length_eq_zero_iff.mp hh
      simp [he]
    simpa using hn.length_le_of_subset hs
  | succ n ih =>
    classical
    have miss : ∃ k, k < 5 ∧ ¬ ∃ w, k::w ∈ xs := by
      apply Classical.byContradiction
      intro h
      apply ha (full_buckets s t xs ?_)
      intro k hk
      apply Classical.byContradiction
      intro hmissing
      exact h ⟨k,hk,hmissing⟩
    obtain ⟨k,hk,hmissing⟩ := miss
    have hz : (tails k xs).length = 0 := by
      apply List.length_eq_zero_iff.mpr
      cases htail : tails k xs with
      | nil => rfl
      | cons w ws =>
        exfalso
        have hm : w ∈ tails k xs := by rw [htail]; simp
        exact hmissing ⟨w,(tails_mem _ _ _).mp hm⟩
    have bound (j : Nat) : (tails j xs).length ≤ 4^n :=
      ih (tails j xs) (tails_nodup j xs hn) (tails_good n j xs hg)
        (fun h => ha (lift_pattern s t j xs h))
    have hp := tails_partition n xs hg
    have hc : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
    have h0 := bound 0
    have h1 := bound 1
    have h2 := bound 2
    have h3 := bound 3
    have h4 := bound 4
    rw [Nat.pow_succ]
    rcases hc with rfl | rfl | rfl | rfl | rfl <;> omega

theorem rich_above_bound (n : Nat) (s t : Bool) (xs : List (List Nat))
    (hn : xs.Nodup) (hg : ∀ w ∈ xs, goodWord n w)
    (hl : 4^n < xs.length) : hasPattern s t xs := by
  classical
  apply Classical.byContradiction
  intro h
  have hh := avoid_bound n s t xs hn hg h
  omega

-- Bridge the word formulation to the actual numeric edge-weight ranks.
def value : List Nat → Nat
  | [] => 0
  | a::as => a * 5^as.length + value as

theorem value_bound (w : List Nat) (h : ∀ d ∈ w, d < 5) : value w < 5^w.length := by
  induction w with
  | nil => decide
  | cons a as ih =>
    have ha := h a (List.mem_cons_self ..)
    have ht := ih (fun d hd => h d (List.mem_cons_of_mem _ hd))
    have hm := Nat.mul_le_mul_right (5^as.length) (show a+1 ≤ 5 by omega)
    rw [Nat.add_mul, Nat.one_mul] at hm
    simp only [value,List.length_cons,Nat.pow_succ]
    rw [Nat.mul_comm (5^as.length) 5]
    omega

theorem lex_value (x y : List Nat) (he : x.length = y.length)
    (hx : ∀ d ∈ x, d < 5) (hy : ∀ d ∈ y, d < 5) :
    lexLT x y ↔ value x < value y := by
  induction x generalizing y with
  | nil =>
    have h : y = [] := List.length_eq_zero_iff.mp he.symm
    subst y; simp [lexLT,value]
  | cons a as ih =>
    cases y with
    | nil => simp at he
    | cons b bs =>
      have hn : as.length = bs.length := by simpa using he
      have hxa : ∀ d ∈ as, d < 5 := fun d hd => hx d (List.mem_cons_of_mem _ hd)
      have hyb : ∀ d ∈ bs, d < 5 := fun d hd => hy d (List.mem_cons_of_mem _ hd)
      have ha := value_bound as hxa
      have hb := value_bound bs hyb
      rw [← hn] at hb
      simp only [lexLT,value,← hn]
      by_cases hlt : a < b
      · have hm := Nat.mul_le_mul_right (5^as.length) (show a+1 ≤ b by omega)
        rw [Nat.add_mul,Nat.one_mul] at hm
        have hv : a*5^as.length + value as < b*5^as.length + value bs := by omega
        simp [hlt,hv]
      · by_cases heq : a = b
        · subst b
          have hh := ih bs hn hxa hyb
          simp [hh]
        · have hm := Nat.mul_le_mul_right (5^as.length) (show b+1 ≤ a by omega)
          rw [Nat.add_mul,Nat.one_mul] at hm
          have hv : ¬ a*5^as.length + value as < b*5^as.length + value bs := by omega
          simp [hlt,heq,hv]

theorem digitRank_bound (a : Nat) (h : a < 5) : digitRank a < 5 := by
  have hh : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl <;> decide

theorem map_digits_bound (x : List Nat) (hx : ∀ d ∈ x, d < 5) :
    ∀ d ∈ x.map digitRank, d < 5 := by
  intro d hd
  obtain ⟨a,ha,he⟩ := List.mem_map.mp hd
  rw [← he]
  exact digitRank_bound a (hx a ha)

def natOriented (inc : Bool) (x y : Nat) : Prop := if inc then x<y else y<x

theorem oriented_value (s : Bool) (x y : List Nat) (he : x.length=y.length)
    (hx : ∀ d ∈ x, d<5) (hy : ∀ d ∈ y, d<5) :
    oriented s x y ↔ natOriented s (value x) (value y) := by
  cases s
  · exact lex_value y x he.symm hy hx
  · exact lex_value x y he hx hy

theorem numerical_pattern (s t : Bool) (n : Nat) (x y z : List Nat)
    (hx : goodWord n x) (hy : goodWord n y) (hz : goodWord n z)
    (h : pattern s t x y z) :
    natOriented s (value x) (value y) ∧ natOriented s (value y) (value z) ∧
    natOriented t (value (y.map digitRank)) (value (z.map digitRank)) ∧
    natOriented t (value (z.map digitRank)) (value (x.map digitRank)) := by
  refine ⟨(oriented_value s x y (hx.1.trans hy.1.symm) hx.2 hy.2).mp h.1,
    (oriented_value s y z (hy.1.trans hz.1.symm) hy.2 hz.2).mp h.2.1, ?_, ?_⟩
  · apply (oriented_value t _ _ (by simp [hy.1,hz.1]) (map_digits_bound y hy.2) (map_digits_bound z hz.2)).mp
    exact h.2.2.1
  · apply (oriented_value t _ _ (by simp [hz.1,hx.1]) (map_digits_bound z hz.2) (map_digits_bound x hx.2)).mp
    exact h.2.2.2

#print axioms cut_order
#print axioms opposite_at_shared_targets
#print axioms matching_312
#print axioms crossing_square_312
#print axioms square_base
#print axioms inversion_append_anchor
#print axioms inversion_pair_conflict
#print axioms retained_last_active
#print axioms rich_above_bound
#print axioms numerical_pattern

end PQSquareCritic
