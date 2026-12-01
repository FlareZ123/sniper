import Std

/-! Kernel-checked geometric decomposition of length-two mesh occurrences.
    Points are natural-coordinate pairs; a mask is any Boolean grid predicate.
    No mathlib, external axioms, or finite-mask enumeration are used. -/
namespace Mesh

abbrev Point := Nat × Nat
abbrev Mask := Nat → Nat → Bool

def bit (a b : Nat) : Nat := if a < b then 1 else 0

def before (e : Bool) (a b : Point) : Prop :=
  a.1 < b.1 ∧ (if e then b.2 < a.2 else a.2 < b.2)

def separated (e : Bool) (L H : List Point) : Prop :=
  ∀ a ∈ L, ∀ b ∈ H, before e a b

def cleanOne (R : Mask) (a c : Point) : Bool :=
  decide (c = a) || !(R (bit a.1 c.1) (bit a.2 c.2))

def cleanPair (R : Mask) (a b c : Point) : Bool :=
  decide (c = a) || decide (c = b) ||
    !(R (bit a.1 c.1 + bit b.1 c.1) (bit a.2 c.2 + bit b.2 c.2))

def one (R : Mask) (L : List Point) (a : Point) : Bool :=
  L.all (cleanOne R a)

def orient (e : Bool) (a b : Point) : Bool :=
  decide (a.1 < b.1) && (if e then decide (b.2 < a.2) else decide (a.2 < b.2))

def pair (R : Mask) (theta : Bool) (L : List Point) (a b : Point) : Bool :=
  orient theta a b && L.all (cleanPair R a b)

def leftMask (R : Mask) (theta : Bool) : Mask :=
  fun i j => R i (j + if theta then 1 else 0)

def rightMask (R : Mask) (theta : Bool) : Mask :=
  fun i j => R (i+1) (j + if theta then 0 else 1)

def keepOneL (R : Mask) (e : Bool) : Bool := !(R 1 (if e then 0 else 1))
def keepOneR (R : Mask) (e : Bool) : Bool := !(R 0 (if e then 1 else 0))
def keepPairL (R : Mask) (e : Bool) : Bool := !(R 2 (if e then 0 else 2))
def keepPairR (R : Mask) (e : Bool) : Bool := !(R 0 (if e then 2 else 0))

theorem all_congr_mem {α : Type} {L : List α} {f g : α → Bool}
    (h : ∀ a ∈ L, f a = g a) : L.all f = L.all g := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true]
  constructor <;> intro H a ha
  · rw [← h a ha]; exact H a ha
  · rw [h a ha]; exact H a ha

theorem all_const_nonempty {α : Type} (L : List α) (h : L ≠ []) (b : Bool) :
    L.all (fun _ => b) = b := by
  cases L with
  | nil => contradiction
  | cons a l =>
    cases b with
    | false => simp
    | true => simp

theorem all_const_of_mem {α : Type} {L : List α} {f : α → Bool} (hL : L ≠ [])
    (b : Bool) (h : ∀ a ∈ L, f a = b) : L.all f = b := by
  rw [all_congr_mem (g := fun _ => b) h, all_const_nonempty L hL b]

theorem before_ne {e : Bool} {a b : Point} (h : before e a b) : a ≠ b := by
  intro hab; subst b
  exact Nat.lt_irrefl _ h.1

theorem orient_before {e : Bool} {a b : Point} (h : before e a b) : orient e a b = true := by
  cases e <;> simp_all [before, orient]

theorem orient_opposite {e theta : Bool} {a b : Point} (h : before e a b)
    (ht : e ≠ theta) : orient theta a b = false := by
  cases e <;> cases theta <;> simp_all [before, orient] <;> omega

theorem orient_reverse {e theta : Bool} {a b : Point} (h : before e a b) :
    orient theta b a = false := by
  simp [orient, Nat.not_lt_of_ge (Nat.le_of_lt h.1)]

theorem bit_lt {a b : Nat} (h : a < b) : bit a b = 1 := by
  simp [bit,h]

theorem bit_gt {a b : Nat} (h : a < b) : bit b a = 0 := by
  simp [bit,Nat.not_lt_of_ge (Nat.le_of_lt h)]

-- A point in the opposite component always lies in a fixed exterior corner.
theorem outside_one_left (R : Mask) {e : Bool} {a c : Point} (h : before e a c) :
    cleanOne R a c = keepOneL R e := by
  have hn : c ≠ a := Ne.symm (before_ne h)
  cases e with
  | false => simp [cleanOne, keepOneL, hn, bit_lt h.1, bit_lt h.2]
  | true => simp [cleanOne, keepOneL, hn, bit_lt h.1, bit_gt h.2]

theorem outside_one_right (R : Mask) {e : Bool} {a c : Point} (h : before e c a) :
    cleanOne R a c = keepOneR R e := by
  have hn : c ≠ a := before_ne h
  cases e with
  | false => simp [cleanOne, keepOneR, hn, bit_gt h.1, bit_gt h.2]
  | true => simp [cleanOne, keepOneR, hn, bit_gt h.1, bit_lt h.2]

theorem outside_pair_left (R : Mask) {e : Bool} {a b c : Point}
    (ha : before e a c) (hb : before e b c) :
    cleanPair R a b c = keepPairL R e := by
  have hna : c ≠ a := Ne.symm (before_ne ha)
  have hnb : c ≠ b := Ne.symm (before_ne hb)
  cases e with
  | false => simp [cleanPair, keepPairL, hna, hnb, bit_lt ha.1, bit_lt hb.1, bit_lt ha.2, bit_lt hb.2]
  | true => simp [cleanPair, keepPairL, hna, hnb, bit_lt ha.1, bit_lt hb.1, bit_gt ha.2, bit_gt hb.2]

theorem outside_pair_right (R : Mask) {e : Bool} {a b c : Point}
    (ha : before e c a) (hb : before e c b) :
    cleanPair R a b c = keepPairR R e := by
  have hna : c ≠ a := before_ne ha
  have hnb : c ≠ b := before_ne hb
  cases e with
  | false => simp [cleanPair, keepPairR, hna, hnb, bit_gt ha.1, bit_gt hb.1, bit_gt ha.2, bit_gt hb.2]
  | true => simp [cleanPair, keepPairR, hna, hnb, bit_gt ha.1, bit_gt hb.1, bit_lt ha.2, bit_lt hb.2]

-- A crossing pair pulls the global mask back to the two singleton windows.
theorem crossing_clean_left (R : Mask) {e : Bool} {a b c : Point}
    (h : before e c b) : cleanPair R a b c = cleanOne (leftMask R e) a c := by
  have hnb : c ≠ b := before_ne h
  cases e with
  | false => simp [cleanPair, cleanOne, leftMask, hnb, bit_gt h.1, bit_gt h.2]
  | true => simp [cleanPair, cleanOne, leftMask, hnb, bit_gt h.1, bit_lt h.2]

theorem crossing_clean_right (R : Mask) {e : Bool} {a b c : Point}
    (h : before e a c) : cleanPair R a b c = cleanOne (rightMask R e) b c := by
  have hna : c ≠ a := Ne.symm (before_ne h)
  cases e with
  | false => simp [cleanPair, cleanOne, rightMask, hna, bit_lt h.1, bit_lt h.2, Nat.add_comm]
  | true => simp [cleanPair, cleanOne, rightMask, hna, bit_lt h.1, bit_gt h.2, Nat.add_comm]

theorem one_left (R : Mask) {e : Bool} {L H : List Point} (hs : separated e L H)
    (hH : H ≠ []) {a : Point} (ha : a ∈ L) :
    one R (L ++ H) a = (one R L a && keepOneL R e) := by
  unfold one
  rw [List.all_append]
  rw [all_const_of_mem hH (keepOneL R e) (fun c hc => outside_one_left R (hs a ha c hc))]

theorem one_right (R : Mask) {e : Bool} {L H : List Point} (hs : separated e L H)
    (hL : L ≠ []) {a : Point} (ha : a ∈ H) :
    one R (L ++ H) a = (one R H a && keepOneR R e) := by
  unfold one
  rw [List.all_append]
  rw [all_const_of_mem hL (keepOneR R e) (fun c hc => outside_one_right R (hs c hc a ha))]
  exact Bool.and_comm _ _

theorem pair_left (R : Mask) (theta : Bool) {e : Bool} {L H : List Point}
    (hs : separated e L H) (hH : H ≠ []) {a b : Point} (ha : a ∈ L) (hb : b ∈ L) :
    pair R theta (L ++ H) a b = (pair R theta L a b && keepPairL R e) := by
  unfold pair
  rw [List.all_append]
  rw [all_const_of_mem hH (keepPairL R e)
    (fun c hc => outside_pair_left R (hs a ha c hc) (hs b hb c hc))]
  exact (Bool.and_assoc _ _ _).symm

theorem pair_right (R : Mask) (theta : Bool) {e : Bool} {L H : List Point}
    (hs : separated e L H) (hL : L ≠ []) {a b : Point} (ha : a ∈ H) (hb : b ∈ H) :
    pair R theta (L ++ H) a b = (pair R theta H a b && keepPairR R e) := by
  unfold pair
  rw [List.all_append]
  rw [all_const_of_mem hL (keepPairR R e)
    (fun c hc => outside_pair_right R (hs c hc a ha) (hs c hc b hb))]
  rw [Bool.and_comm (keepPairR R e), Bool.and_assoc]

theorem pair_cross (R : Mask) (theta : Bool) {e : Bool} {L H : List Point}
    (hs : separated e L H) {a b : Point} (ha : a ∈ L) (hb : b ∈ H) :
    pair R theta (L ++ H) a b =
      (if e = theta then one (leftMask R theta) L a && one (rightMask R theta) H b else false) := by
  by_cases he : e = theta
  · subst theta
    unfold pair one
    rw [if_pos rfl, orient_before (hs a ha b hb), Bool.true_and, List.all_append]
    rw [all_congr_mem (fun c hc => crossing_clean_left R (hs c hc b hb))]
    rw [all_congr_mem (fun c hc => crossing_clean_right R (hs a ha c hc))]
  · simp [pair, orient_opposite (hs a ha b hb) he, he]

theorem pair_cross_reverse (R : Mask) (theta : Bool) {e : Bool} {L H : List Point}
    (hs : separated e L H) {a b : Point} (ha : a ∈ H) (hb : b ∈ L) :
    pair R theta (L ++ H) a b = false := by
  simp [pair, orient_reverse (theta := theta) (hs b hb a ha)]

-- Finite counting, with list multiplicity (ordinary permutations have no repeated points).
def weight (b : Bool) (n : Nat) : Nat := if b then n else 0

def Q (R : Mask) (L : List Point) : Nat := L.countP (one R L)

def pairCount {α : Type} (p : α → α → Bool) (L H : List α) : Nat :=
  (L.map (fun a => H.countP (p a))).sum

def K (R : Mask) (theta : Bool) (L : List Point) : Nat := pairCount (pair R theta L) L L

theorem count_weight {α : Type} (p : α → Bool) (L : List α) (b : Bool) :
    L.countP (fun a => p a && b) = weight b (L.countP p) := by
  cases b <;> simp [weight, List.countP_false, Function.const]

theorem pc_left_append {α : Type} (p : α → α → Bool) (L M H : List α) :
    pairCount p (L ++ M) H = pairCount p L H + pairCount p M H := by
  simp [pairCount, List.map_append, List.sum_append]

theorem pc_right_append {α : Type} (p : α → α → Bool) (L M H : List α) :
    pairCount p L (M ++ H) = pairCount p L M + pairCount p L H := by
  induction L with
  | nil => simp [pairCount]
  | cons a l ih =>
    simp [pairCount, List.countP_append] at ih ⊢
    omega

theorem pc_congr {α : Type} {p q : α → α → Bool} (L H : List α)
    (h : ∀ a ∈ L, ∀ b ∈ H, p a b = q a b) : pairCount p L H = pairCount q L H := by
  induction L with
  | nil => simp [pairCount]
  | cons a l ih =>
    have hhead : H.countP (p a) = H.countP (q a) := List.countP_congr
      (fun b hb => by rw [h a (by simp) b hb])
    have htail := ih (fun c hc b hb => h c (by simp [hc]) b hb)
    simp [pairCount] at htail ⊢
    rw [hhead, htail]

theorem pc_zero {α : Type} (L H : List α) : pairCount (fun _ _ => false) L H = 0 := by
  induction L with
  | nil => simp [pairCount]
  | cons a l ih => simp [pairCount, List.countP_false, Function.const] at ih ⊢; exact ih

theorem pc_weight {α : Type} (p : α → α → Bool) (L H : List α) (b : Bool) :
    pairCount (fun a c => p a c && b) L H = weight b (pairCount p L H) := by
  cases b with
  | false => simpa [weight] using (pc_zero L H)
  | true => simp [weight]

theorem pc_product {α : Type} (p q : α → Bool) (L H : List α) :
    pairCount (fun a b => p a && q b) L H = L.countP p * H.countP q := by
  induction L with
  | nil => simp [pairCount]
  | cons a l ih =>
    cases hp : p a with
    | false => simpa [pairCount, hp, List.countP_false, Function.const] using ih
    | true =>
      simp only [pairCount, List.map_cons, List.sum_cons, hp, Bool.true_and, List.countP_cons,
        if_true, Nat.add_mul] at ih ⊢
      rw [ih]
      simp [Nat.add_comm]

theorem count_one (R : Mask) {e : Bool} {L H : List Point} (hs : separated e L H)
    (hL : L ≠ []) (hH : H ≠ []) :
    Q R (L ++ H) = weight (keepOneL R e) (Q R L) + weight (keepOneR R e) (Q R H) := by
  unfold Q
  rw [List.countP_append]
  have hl : L.countP (one R (L ++ H)) = L.countP (fun a => one R L a && keepOneL R e) :=
    List.countP_congr (fun a ha => by rw [one_left R hs hH ha])
  have hr : H.countP (one R (L ++ H)) = H.countP (fun a => one R H a && keepOneR R e) :=
    List.countP_congr (fun a ha => by rw [one_right R hs hL ha])
  rw [hl, hr, count_weight, count_weight]

theorem count_pair (R : Mask) (theta : Bool) {e : Bool} {L H : List Point}
    (hs : separated e L H) (hL : L ≠ []) (hH : H ≠ []) :
    K R theta (L ++ H) =
      weight (keepPairL R e) (K R theta L) + weight (keepPairR R e) (K R theta H) +
      (if e = theta then Q (leftMask R theta) L * Q (rightMask R theta) H else 0) := by
  unfold K Q
  rw [pc_left_append, pc_right_append, pc_right_append]
  rw [pc_congr L L (fun a ha b hb => pair_left R theta hs hH ha hb)]
  rw [pc_congr H H (fun a ha b hb => pair_right R theta hs hL ha hb)]
  rw [pc_congr H L (fun a ha b hb => pair_cross_reverse R theta hs ha hb)]
  rw [pc_congr L H (fun a ha b hb => pair_cross R theta hs ha hb)]
  rw [pc_zero, pc_weight, pc_weight]
  by_cases he : e = theta
  · simp [he, pc_product]
    omega
  · simp [he, pc_zero]

-- Simultaneous recurrence: the two one-point window statistics and pair count.
theorem mesh_recurrence (R : Mask) (theta : Bool) {e : Bool} {L H : List Point}
    (hs : separated e L H) (hL : L ≠ []) (hH : H ≠ []) :
    let A := leftMask R theta
    let B := rightMask R theta
    (Q A (L ++ H), Q B (L ++ H), K R theta (L ++ H)) =
    (weight (keepOneL A e) (Q A L) + weight (keepOneR A e) (Q A H),
     weight (keepOneL B e) (Q B L) + weight (keepOneR B e) (Q B H),
     weight (keepPairL R e) (K R theta L) + weight (keepPairR R e) (K R theta H) +
       (if e = theta then Q A L * Q B H else 0)) := by
  simp only
  rw [count_one (leftMask R theta) hs hL hH, count_one (rightMask R theta) hs hL hH,
      count_pair R theta hs hL hH]

-- A separating decomposition tree can carry arbitrary natural coordinates.
inductive Tree where
  | leaf : Point → Tree
  | join : Bool → Tree → Tree → Tree

def points : Tree → List Point
  | .leaf p => [p]
  | .join _ L H => points L ++ points H

def Valid : Tree → Prop
  | .leaf _ => True
  | .join e L H => Valid L ∧ Valid H ∧ separated e (points L) (points H)

theorem points_nonempty (T : Tree) : points T ≠ [] := by
  induction T with
  | leaf p => simp [points]
  | join e L H ihL ihH => simp [points, ihL]

def stats (R : Mask) (theta : Bool) : Tree → Nat × Nat × Nat
  | .leaf _ => (1, 1, 0)
  | .join e L H =>
    let A := leftMask R theta
    let B := rightMask R theta
    let (a,b,k) := stats R theta L
    let (c,d,l) := stats R theta H
    (weight (keepOneL A e) a + weight (keepOneR A e) c,
     weight (keepOneL B e) b + weight (keepOneR B e) d,
     weight (keepPairL R e) k + weight (keepPairR R e) l +
       (if e = theta then a*d else 0))

theorem stats_correct (R : Mask) (theta : Bool) (T : Tree) (h : Valid T) :
    stats R theta T = (Q (leftMask R theta) (points T),
      Q (rightMask R theta) (points T), K R theta (points T)) := by
  induction T with
  | leaf p =>
    simp [stats, points, Q, one, cleanOne, K, pairCount, pair, orient]
  | join e L H ihL ihH =>
    obtain ⟨hl,hh,hs⟩ := h
    simp only [stats, points, ihL hl, ihH hh]
    exact (mesh_recurrence R theta hs (points_nonempty L) (points_nonempty H)).symm

-- The bounded-window condition: both diagonal directions have a shaded corner.
def Bounded (R : Mask) : Prop :=
  ∀ e : Bool, (keepOneL R e && keepOneR R e) = false

def DistinctCoords (L : List Point) : Prop :=
  ∀ a ∈ L, ∀ b ∈ L, a ≠ b → a.1 ≠ b.1 ∧ a.2 ≠ b.2

theorem either_before {a b : Point} (hx : a.1 ≠ b.1) (hy : a.2 ≠ b.2) :
    (∃ e, before e a b) ∨ (∃ e, before e b a) := by
  rcases Nat.lt_or_gt_of_ne hx with h | h <;>
    rcases Nat.lt_or_gt_of_ne hy with v | v
  · exact Or.inl ⟨false,h,v⟩
  · exact Or.inl ⟨true,h,v⟩
  · exact Or.inr ⟨true,h,v⟩
  · exact Or.inr ⟨false,h,v⟩

theorem pair_true {R : Mask} {theta : Bool} {L : List Point} {a b : Point}
    (h : pair R theta L a b = true) :
    before theta a b ∧ ∀ c ∈ L, cleanPair R a b c = true := by
  simp only [pair, Bool.and_eq_true, List.all_eq_true] at h
  refine ⟨?_,h.2⟩
  cases theta <;> simpa [orient, before] using h.1

theorem bounded_unique_one (R : Mask) (hr : Bounded R) {a b : Point}
    (hx : a.1 ≠ b.1) (hy : a.2 ≠ b.2) :
    ¬ (cleanOne R a b = true ∧ cleanOne R b a = true) := by
  intro h
  rcases either_before hx hy with ⟨e,he⟩ | ⟨e,he⟩
  · have hL := outside_one_left R he
    have hR := outside_one_right R he
    have hh := hr e
    rw [← hL, ← hR, h.1, h.2] at hh
    contradiction
  · have hL := outside_one_left R he
    have hR := outside_one_right R he
    have hh := hr e
    rw [← hL, ← hR, h.2, h.1] at hh
    contradiction

theorem bounded_left_unique (R : Mask) (theta : Bool) {L : List Point}
    (hr : Bounded (leftMask R theta)) (hd : DistinctCoords L)
    {a b c : Point} (ha : a ∈ L) (hc : c ∈ L)
    (hab : pair R theta L a b = true) (hcb : pair R theta L c b = true) : a = c := by
  by_cases hn : a = c
  · exact hn
  exfalso
  have ⟨hx,hy⟩ := hd a ha c hc hn
  apply bounded_unique_one (leftMask R theta) hr hx hy
  have H := pair_true hab
  have J := pair_true hcb
  refine ⟨?_,?_⟩
  · rw [← crossing_clean_left R J.1]; exact H.2 c hc
  · rw [← crossing_clean_left R H.1]; exact J.2 a ha

theorem bounded_right_unique (R : Mask) (theta : Bool) {L : List Point}
    (hr : Bounded (rightMask R theta)) (hd : DistinctCoords L)
    {a b c : Point} (hb : b ∈ L) (hc : c ∈ L)
    (hab : pair R theta L a b = true) (hac : pair R theta L a c = true) : b = c := by
  by_cases hn : b = c
  · exact hn
  exfalso
  have ⟨hx,hy⟩ := hd b hb c hc hn
  apply bounded_unique_one (rightMask R theta) hr hx hy
  have H := pair_true hab
  have J := pair_true hac
  refine ⟨?_,?_⟩
  · rw [← crossing_clean_right R J.1]; exact H.2 c hc
  · rw [← crossing_clean_right R H.1]; exact J.2 b hb

theorem countP_unique {α : Type} (p : α → Bool) (L : List α) (h : L.Nodup)
    (hu : ∀ a ∈ L, ∀ b ∈ L, p a = true → p b = true → a = b) : L.countP p ≤ 1 := by
  induction L with
  | nil => simp
  | cons a l ih =>
    have hn := List.nodup_cons.mp h
    have ht := ih hn.2 (fun b hb c hc => hu b (by simp [hb]) c (by simp [hc]))
    rw [List.countP_cons]
    by_cases ha : p a = true
    · have hzero : l.countP p = 0 := List.countP_eq_zero.mpr (fun b hb hp =>
        hn.1 ((hu a (by simp) b (by simp [hb]) ha hp).symm ▸ hb))
      simp [ha,hzero]
    · simp [ha,ht]

theorem pc_transpose {α : Type} (p : α → α → Bool) (L H : List α) :
    pairCount p L H = pairCount (fun b a => p a b) H L := by
  have hsing (a : α) (S : List α) : pairCount (fun b a => p a b) S [a] = S.countP (p a) := by
    induction S with
    | nil => simp [pairCount]
    | cons b l ih =>
      simp only [pairCount, List.map_cons, List.sum_cons, List.countP_cons, List.countP_nil, Nat.zero_add] at ih ⊢
      rw [ih]
      omega
  induction L with
  | nil =>
    simp only [pairCount,List.map_nil,List.sum_nil,List.countP_nil]
    induction H with
    | nil => simp
    | cons b l ih => simp only [List.map_cons,List.sum_cons,Nat.zero_add]; exact ih
  | cons a l ih =>
    change pairCount p ([a] ++ l) H = pairCount (fun b a => p a b) H ([a] ++ l)
    rw [pc_left_append,pc_right_append,hsing,ih]
    simp [pairCount]

-- A sum of at most one per vertex, with at least one zero, is at most n−1.
theorem sum_map_bound {α : Type} (f : α → Nat) (L : List α)
    (h : ∀ a ∈ L, f a ≤ 1) : (L.map f).sum ≤ L.length := by
  induction L with
  | nil => simp
  | cons a l ih =>
    have H := h a (by simp)
    have J := ih (fun b hb => h b (by simp [hb]))
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem sum_map_bound_zero {α : Type} (f : α → Nat) (L : List α)
    (h : ∀ a ∈ L, f a ≤ 1) (hz : ∃ a ∈ L, f a = 0) : (L.map f).sum + 1 ≤ L.length := by
  induction L with
  | nil => simp at hz
  | cons a l ih =>
    have H := h a (by simp)
    have J := fun b hb => h b (List.mem_cons_of_mem a hb)
    obtain ⟨b,hb,hb0⟩ := hz
    simp only [List.mem_cons] at hb
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    rcases hb with hab | hb
    · subst b
      have B := sum_map_bound f l J
      omega
    · have B := ih J ⟨b,hb,hb0⟩
      omega

theorem extremum_first (L : List Point) (hn : L ≠ []) : ∃ a ∈ L, ∀ b ∈ L, a.1 ≤ b.1 := by
  induction L with
  | nil => contradiction
  | cons a l ih =>
    by_cases h : l = []
    · subst l; exact ⟨a,by simp,by simp⟩
    · obtain ⟨b,hb,hmin⟩ := ih h
      by_cases hab : a.1 ≤ b.1
      · refine ⟨a,by simp,?_⟩
        intro c hc
        simp only [List.mem_cons] at hc
        rcases hc with rfl | hc
        · exact Nat.le_refl _
        · exact Nat.le_trans hab (hmin c hc)
      · refine ⟨b,by simp [hb],?_⟩
        intro c hc
        simp only [List.mem_cons] at hc
        rcases hc with rfl | hc
        · omega
        · exact hmin c hc

theorem extremum_last (L : List Point) (hn : L ≠ []) : ∃ a ∈ L, ∀ b ∈ L, b.1 ≤ a.1 := by
  induction L with
  | nil => contradiction
  | cons a l ih =>
    by_cases h : l = []
    · subst l; exact ⟨a,by simp,by simp⟩
    · obtain ⟨b,hb,hmax⟩ := ih h
      by_cases hab : b.1 ≤ a.1
      · refine ⟨a,by simp,?_⟩
        intro c hc
        simp only [List.mem_cons] at hc
        rcases hc with rfl | hc
        · exact Nat.le_refl _
        · exact Nat.le_trans (hmax c hc) hab
      · refine ⟨b,by simp [hb],?_⟩
        intro c hc
        simp only [List.mem_cons] at hc
        rcases hc with rfl | hc
        · omega
        · exact hmax c hc

-- No separability assumption: bounded windows imply a linear occurrence bound.
theorem linear_bound (R : Mask) (theta : Bool) (L : List Point) (hn : L ≠ [])
    (hd : L.Nodup) (hc : DistinctCoords L)
    (h : Bounded (leftMask R theta) ∨ Bounded (rightMask R theta)) :
    K R theta L + 1 ≤ L.length := by
  rcases h with ha | hb
  · unfold K
    rw [pc_transpose]
    unfold pairCount
    apply sum_map_bound_zero
    · intro b _
      exact countP_unique (fun a => pair R theta L a b) L hd
        (fun a hma c hmc hab hcb => bounded_left_unique R theta ha hc hma hmc hab hcb)
    · obtain ⟨b,hm,hmin⟩ := extremum_first L hn
      refine ⟨b,hm,List.countP_eq_zero.mpr ?_⟩
      intro a hma htrue
      exact Nat.not_lt_of_ge (hmin a hma) (pair_true htrue).1.1
  · unfold K pairCount
    apply sum_map_bound_zero
    · intro a _
      exact countP_unique (pair R theta L a) L hd
        (fun b hmb c hmc hab hac => bounded_right_unique R theta hb hc hmb hmc hab hac)
    · obtain ⟨a,hm,hmax⟩ := extremum_last L hn
      refine ⟨a,hm,List.countP_eq_zero.mpr ?_⟩
      intro b hmb htrue
      exact Nat.not_lt_of_ge (hmax b hmb) (pair_true htrue).1.1

-- A monotone block of n+1 points, with its bounding box based at (x,y).
def chain (e : Bool) : Nat → Nat → Nat → Tree
  | 0, x, y => .leaf (x,y)
  | n+1, x, y => .join e (.leaf (x, if e then y+n+1 else y))
      (chain e n (x+1) (if e then y else y+1))

theorem chain_size (e : Bool) (n x y : Nat) : (points (chain e n x y)).length = n+1 := by
  induction n generalizing x y with
  | zero => simp [chain,points]
  | succ n ih => simp [chain,points,ih]

theorem chain_bbox (e : Bool) (n x y : Nat) :
    ∀ a ∈ points (chain e n x y),
      x ≤ a.1 ∧ a.1 < x+n+1 ∧ y ≤ a.2 ∧ a.2 < y+n+1 := by
  induction n generalizing x y with
  | zero => intro a ha; simp [chain,points] at ha; subst a; simp
  | succ n ih =>
    intro a ha
    simp only [chain,points,List.singleton_append,List.mem_cons] at ha
    rcases ha with rfl | ha
    · cases e <;> simp <;> omega
    · have h := ih (x+1) (if e then y else y+1) a ha
      cases e <;> simp at h <;> omega

theorem chain_valid (e : Bool) (n x y : Nat) : Valid (chain e n x y) := by
  induction n generalizing x y with
  | zero => simp [chain,Valid]
  | succ n ih =>
    simp only [chain,Valid,points,true_and]
    refine ⟨ih _ _,?_⟩
    intro a ha b hb
    simp at ha
    subst a
    have B := chain_bbox e n (x+1) (if e then y else y+1) b hb
    cases e <;> simp [before] at B ⊢ <;> omega

theorem chain_q (R : Mask) (e : Bool) (n x y : Nat)
    (hl : keepOneL R e = true) (hr : keepOneR R e = true) :
    Q R (points (chain e n x y)) = n+1 := by
  induction n generalizing x y with
  | zero => simp [chain,points,Q,one,cleanOne]
  | succ n ih =>
    have hv := chain_valid e (n+1) x y
    simp only [chain,Valid,points,true_and] at hv
    simp only [chain,points]
    rw [count_one R hv.2 (by simp) (points_nonempty _)]
    rw [ih]
    have hsingle : Q R [(x,if e then y+n+1 else y)] = 1 := by
      simp [Q,one,cleanOne]
    rw [hsingle]
    simp [weight,hl,hr]; omega

theorem free_diagonal (R : Mask) (h : ¬Bounded R) :
    ∃ e, keepOneL R e = true ∧ keepOneR R e = true := by
  by_cases h0 : (keepOneL R false && keepOneR R false) = true
  · exact ⟨false,by simpa only [Bool.and_eq_true] using h0⟩
  by_cases h1 : (keepOneL R true && keepOneR R true) = true
  · exact ⟨true,by simpa only [Bool.and_eq_true] using h1⟩
  exfalso
  apply h
  intro e
  cases e <;> simp_all

-- For any positive block sizes, if neither window is bounded, all cross pairs occur.
theorem quadratic_witness (R : Mask) (theta : Bool) (m n : Nat)
    (ha : ¬Bounded (leftMask R theta)) (hb : ¬Bounded (rightMask R theta)) :
    ∃ T : Tree, Valid T ∧ (points T).length = m+n+2 ∧
      (m+1)*(n+1) ≤ K R theta (points T) := by
  obtain ⟨e,el,er⟩ := free_diagonal _ ha
  obtain ⟨f,fl,fr⟩ := free_diagonal _ hb
  let L := chain e m 0 (if theta then n+1 else 0)
  let H := chain f n (m+1) (if theta then 0 else m+1)
  have hs : separated theta (points L) (points H) := by
    intro a hma b hmb
    have A := chain_bbox e m 0 (if theta then n+1 else 0) a hma
    have B := chain_bbox f n (m+1) (if theta then 0 else m+1) b hmb
    cases theta <;> simp [before] at A B ⊢ <;> omega
  refine ⟨.join theta L H, ⟨chain_valid _ _ _ _,chain_valid _ _ _ _,hs⟩, ?_, ?_⟩
  · simp [points,L,H,chain_size]; omega
  · simp only [points]
    rw [count_pair R theta hs (points_nonempty _) (points_nonempty _)]
    have A : Q (leftMask R theta) (points L) = m+1 := chain_q _ _ _ _ _ el er
    have B : Q (rightMask R theta) (points H) = n+1 := chain_q _ _ _ _ _ fl fr
    rw [A,B]
    simp

-- Every valid decomposition has distinct position and value coordinates.
theorem valid_nodup (T : Tree) (h : Valid T) : (points T).Nodup := by
  induction T with
  | leaf p => simp [points]
  | join e L H ihL ihH =>
    obtain ⟨hl,hh,hs⟩ := h
    simp only [points,List.nodup_append]
    exact ⟨ihL hl, ihH hh, fun a ha b hb => before_ne (hs a ha b hb)⟩

theorem valid_distinct (T : Tree) (h : Valid T) : DistinctCoords (points T) := by
  induction T with
  | leaf p =>
    intro a ha b hb hab
    simp [points] at ha hb
    subst a; subst b; contradiction
  | join e L H ihL ihH =>
    obtain ⟨hl,hh,hs⟩ := h
    intro a ha b hb hab
    simp only [points,List.mem_append] at ha hb
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · exact ihL hl a ha b hb hab
    · have h := hs a ha b hb
      constructor
      · exact Nat.ne_of_lt h.1
      · cases e
        · exact Nat.ne_of_lt h.2
        · exact Ne.symm (Nat.ne_of_lt h.2)
    · have h := hs b hb a ha
      constructor
      · exact Ne.symm (Nat.ne_of_lt h.1)
      · cases e
        · exact Ne.symm (Nat.ne_of_lt h.2)
        · exact Nat.ne_of_lt h.2
    · exact ihH hh a ha b hb hab

theorem valid_sorted (T : Tree) (h : Valid T) :
    (points T).Pairwise (fun a b => a.1 < b.1) := by
  induction T with
  | leaf p => simp [points]
  | join e L H ihL ihH =>
    obtain ⟨hl,hh,hs⟩ := h
    simp only [points,List.pairwise_append]
    exact ⟨ihL hl, ihH hh, fun a ha b hb => (hs a ha b hb).1⟩

-- Class-count certificate: nine mask bits (cell (i,j) has bit i+3*j).
def maskOfNat (r : Nat) : Mask := fun i j => r.testBit (i+3*j)

def isBounded (R : Mask) : Bool :=
  !(keepOneL R false && keepOneR R false) &&
  !(keepOneL R true && keepOneR R true)

theorem bounded_iff (R : Mask) : isBounded R = true ↔ Bounded R := by
  constructor
  · intro h e
    have H : (!(keepOneL R false && keepOneR R false)) = true ∧
        (!(keepOneL R true && keepOneR R true)) = true := by
      simpa only [isBounded,Bool.and_eq_true] using h
    cases e
    · cases A : keepOneL R false <;> cases B : keepOneR R false <;> simp_all
    · cases A : keepOneL R true <;> cases B : keepOneR R true <;> simp_all
  · intro h
    have H := h false
    have J := h true
    simp [isBounded,H,J]

def isLinear (r : Nat) (theta : Bool) : Bool :=
  isBounded (leftMask (maskOfNat r) theta) || isBounded (rightMask (maskOfNat r) theta)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2000000 in
theorem linear_mask_counts :
    (List.range 512).countP (fun r => isLinear r false) = 396 ∧
    (List.range 512).countP (fun r => isLinear r true) = 396 := by
  decide

#print axioms mesh_recurrence
#print axioms stats_correct
#print axioms linear_bound
#print axioms quadratic_witness
#print axioms valid_distinct
#print axioms linear_mask_counts
end Mesh
