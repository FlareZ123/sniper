import Std

/-! Clipped quadrant recurrence for inversion-graph minimum domination.
    Reversed words: the head is the last scanned vertex. Boolean marks choose
    vertices, not edges. The literal test quantifies over ordered occurrences. -/
namespace QuadrantCritic
abbrev Mark := Nat × Bool
abbrev State := Nat × Nat

def selectedMax : List Mark → Nat
  | [] => 0
  | (x,b)::xs => if b then max x (selectedMax xs) else selectedMax xs

def pending (f : Nat) : List Mark → List Nat
  | [] => []
  | (x,b)::xs =>
    if b then pending (min f x) xs
    else if selectedMax xs ≤ x ∧ x ≤ f then x :: pending f xs else pending f xs

-- Decreasing the bound on later chosen labels filters precisely the literal
-- uncovered occurrences. No independence or graph approximation is used.
theorem pending_min (f y : Nat) (xs : List Mark) :
    pending (min f y) xs = (pending f xs).filter (fun a => decide (a ≤ y)) := by
  induction xs generalizing f with
  | nil => rfl
  | cons v xs ih =>
    rcases v with ⟨x,b⟩
    cases b
    · simp only [pending, Bool.false_eq_true, ite_false]
      by_cases h : selectedMax xs ≤ x ∧ x ≤ f
      · by_cases j : x ≤ y
        · have hh : selectedMax xs ≤ x ∧ x ≤ min f y := by omega
          simp [h, j, hh, ih]
        · have hh : ¬ (selectedMax xs ≤ x ∧ x ≤ min f y) := by omega
          simp [h, j, hh, ih] <;> omega
      · have hh : ¬ (selectedMax xs ≤ x ∧ x ≤ min f y) := by omega
        simp [h, hh, ih]
    · simp only [pending, ite_true]
      have he : min (min f y) x = min (min f x) y := by omega
      rw [he, ih]

def summary (L : Nat) (xs : List Mark) : State :=
  (selectedMax xs, (pending L xs).foldr min L)

def skip (y : Nat) (s : State) : State :=
  (s.1, if s.1 ≤ y then min s.2 y else s.2)
def take (L y : Nat) (s : State) : State :=
  (max s.1 y, if y < s.2 then L else s.2)

theorem foldMin_filter (xs : List Nat) (L y : Nat) (hy : y < L) :
    (xs.filter (fun a => decide (a ≤ y))).foldr min L =
      if y < xs.foldr min L then L else xs.foldr min L := by
  induction xs with
  | nil => simp [hy]
  | cons x xs ih =>
    simp only [List.filter_cons, decide_eq_true_eq, List.foldr_cons]
    by_cases h : x ≤ y <;> by_cases j : y < xs.foldr min L <;>
      simp [h,j,ih] <;> by_cases k : y < min x (xs.foldr min L) <;> simp [k] <;> omega

theorem summary_skip (L y : Nat) (xs : List Mark) (hy : y < L) :
    summary L ((y,false)::xs) = skip y (summary L xs) := by
  simp only [summary, selectedMax, pending, skip, Bool.false_eq_true, ite_false]
  by_cases h : selectedMax xs ≤ y
  · simp [h, Nat.le_of_lt hy, Nat.min_comm]
  · simp [h]

theorem summary_take (L y : Nat) (xs : List Mark) (hy : y < L) :
    summary L ((y,true)::xs) = take L y (summary L xs) := by
  simp only [summary, selectedMax, pending, take, ite_true]
  rw [pending_min, foldMin_filter _ _ _ hy, Nat.max_comm]
  rfl

-- A principal upper quadrant is a pair of threshold tests.
def quad (a b : Nat) (s : State) : Bool := decide (a ≤ s.1 ∧ b ≤ s.2)
def skipThreshold (y a b : Nat) := if y < b then max a (y+1) else a
def takeThresholdM (y a : Nat) := if a ≤ y then 0 else a
def takeThresholdU (y b : Nat) := min b (y+1)

theorem quad_skip (y a b : Nat) (s : State) :
    quad a b (skip y s) = quad (skipThreshold y a b) b s := by
  rcases s with ⟨m,u⟩
  apply Bool.eq_iff_iff.mpr
  simp only [quad, decide_eq_true_eq]
  change (a ≤ m ∧ b ≤ (if m ≤ y then min u y else u)) ↔
    ((if y < b then max a (y+1) else a) ≤ m ∧ b ≤ u)
  by_cases h : m ≤ y <;> by_cases j : y < b <;> simp [h,j] <;> omega

theorem quad_take (L y a b : Nat) (s : State) (hb : b ≤ L) :
    quad a b (take L y s) = quad (takeThresholdM y a) (takeThresholdU y b) s := by
  rcases s with ⟨m,u⟩
  apply Bool.eq_iff_iff.mpr
  simp only [quad, decide_eq_true_eq]
  change (a ≤ max m y ∧ b ≤ (if y < u then L else u)) ↔
    ((if a ≤ y then 0 else a) ≤ m ∧ min b (y+1) ≤ u)
  by_cases h : y < u <;> by_cases j : a ≤ y <;> simp [h,j] <;> omega

def hist : List Nat → List (List Mark)
  | [] => [[]]
  | y::ys => (hist ys).map (fun h => (y,false)::h) ++
              (hist ys).map (fun h => (y,true)::h)

def cardinal (h : List Mark) := h.countP Prod.snd

def countQuery (T L : Nat) (xs : List Nat) (d a b : Nat) : Nat :=
  min T ((hist xs).countP (fun h => decide (cardinal h = d) && quad a b (summary L h)))

-- Executable uncompressed query table, read as a recursive function. Store
-- evaluations by (prefix,d,a,b) for the actual polynomial-cost transition.
def dp (T L : Nat) : List Nat → Nat → Nat → Nat → Nat
  | [],d,a,b => if d = 0 ∧ a = 0 ∧ b ≤ L then min T 1 else 0
  | y::ys,d,a,b => min T
    (dp T L ys d (skipThreshold y a b) b +
      if d = 0 then 0 else dp T L ys (d-1) (takeThresholdM y a) (takeThresholdU y b))

theorem countQuery_step (T L y : Nat) (ys : List Nat) (d a b : Nat)
    (hy : y < L) (hb : b ≤ L) :
    countQuery T L (y::ys) d a b = min T
      (countQuery T L ys d (skipThreshold y a b) b +
        if d = 0 then 0 else countQuery T L ys (d-1) (takeThresholdM y a) (takeThresholdU y b)) := by
  simp only [countQuery, hist, List.countP_append, List.countP_map, Function.comp_def]
  simp only [cardinal, List.countP_cons, Prod.snd, Bool.false_eq_true, ite_false, ite_true,
    summary_skip L y _ hy, summary_take L y _ hy, quad_skip, quad_take L y _ _ _ hb]
  cases d with
  | zero =>
    have he : ∀ h : List Mark, decide (h.countP Prod.snd + 1 = 0) = false := by simp
    simp [he] <;> rfl
  | succ d =>
    have he : ∀ h : List Mark, decide (h.countP Prod.snd + 1 = d+1) = decide (h.countP Prod.snd = d) := by simp
    simp only [he, Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel, Nat.add_zero]
    have clip (A B : Nat) : min T (A+B) = min T (min T A + min T B) := by omega
    exact clip _ _

theorem dp_correct (T L : Nat) (xs : List Nat) (d a b : Nat)
    (hbound : ∀ x, x ∈ xs → x < L) (hb : b ≤ L) :
    dp T L xs d a b = countQuery T L xs d a b := by
  induction xs generalizing d a b with
  | nil =>
    change (if d = 0 ∧ a = 0 ∧ b ≤ L then min T 1 else 0) =
      min T (if (decide (0 = d) && decide (a ≤ 0 ∧ b ≤ L)) = true then 1 else 0)
    by_cases h : d = 0 <;> by_cases j : a = 0 <;> simp [h, j, hb, eq_comm (a := 0)]
  | cons y ys ih =>
    have hy := hbound y (by simp)
    have hys : ∀ x, x ∈ ys → x < L := fun x hx => hbound x (by simp [hx])
    rw [countQuery_step T L y ys d a b hy hb]
    simp only [dp]
    rw [ih _ _ _ hys hb]
    by_cases h : d = 0
    · simp [h]
    · simp only [h, ite_false]
      rw [ih _ _ _ hys (by unfold takeThresholdU; omega)]

-- The flags enumerate exactly all choices for a fixed word, once each.
theorem mem_hist (xs : List Nat) (h : List Mark) :
    h ∈ hist xs ↔ h.map Prod.fst = xs := by
  induction xs generalizing h with
  | nil => cases h <;> simp [hist]
  | cons y ys ih =>
    cases h with
    | nil => simp [hist]
    | cons v h =>
      rcases v with ⟨x,b⟩
      cases b <;> simp [hist, ih] <;> constructor <;> intro ⟨h1,h2⟩ <;> first | exact ⟨h2.symm,h1⟩ | exact ⟨h2,h1.symm⟩



-- A list of chosen flags is not allowed to introduce any additional history.
-- This is exact counting of vertex subsets when the label word is injective.
theorem nodup_map_inj {α β : Type} (f : α → β) (hf : ∀ a b, f a = f b → a = b)
    (xs : List α) (h : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih h.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact h.1 (hf b a he ▸ hb)

theorem hist_nodup (xs : List Nat) : (hist xs).Nodup := by
  induction xs with
  | nil => simp [hist]
  | cons y ys ih =>
    rw [hist, List.nodup_append]
    refine ⟨nodup_map_inj _ (by simp) _ ih, nodup_map_inj _ (by simp) _ ih, ?_⟩
    intro a ha b hb he
    obtain ⟨ha',_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨hb',_,rfl⟩ := List.mem_map.mp hb
    simp at he

-- A source graph adjacency is an inversion of distinct labels at their
-- positions. In a reversed marked word, preceding marks are LATER vertices.
-- The following literal bad-vertex predicate is independent of the recurrence.
def Bad (xs : List Mark) (x : Nat) : Prop :=
  ∃ pre post : List Mark, xs = pre ++ (x,false)::post ∧
    (∀ a, (a,true) ∈ pre → x ≤ a) ∧ (∀ a, (a,true) ∈ post → a ≤ x)

def Dominates (xs : List Mark) : Prop := ∀ x, ¬ Bad xs x

theorem selectedMax_le (xs : List Mark) (x : Nat) :
    selectedMax xs ≤ x ↔ ∀ a, (a,true) ∈ xs → a ≤ x := by
  induction xs with
  | nil => simp [selectedMax]
  | cons v xs ih =>
    rcases v with ⟨a,b⟩
    cases b
    · simp [selectedMax, ih]
    · simp only [selectedMax, ite_true, Nat.max_le, ih, List.mem_cons, Prod.mk.injEq, and_true]
      constructor
      · intro ⟨ha,hs⟩ z hz
        rcases hz with rfl | hz
        · exact ha
        · exact hs z hz
      · intro h
        exact ⟨h a (Or.inl rfl), fun z hz => h z (Or.inr hz)⟩

-- This iff connects the minimum-undominated coordinate to the original graph,
-- not merely to a second implementation of the recurrence.
theorem mem_pending (f : Nat) (xs : List Mark) (x : Nat) :
    x ∈ pending f xs ↔ x ≤ f ∧ Bad xs x := by
  induction xs generalizing f with
  | nil => simp [pending, Bad]
  | cons v xs ih =>
    rcases v with ⟨a,b⟩
    constructor
    · intro h
      cases b
      · simp only [pending, Bool.false_eq_true, ite_false] at h
        by_cases hc : selectedMax xs ≤ a ∧ a ≤ f
        · rw [if_pos hc] at h
          rcases List.mem_cons.mp h with rfl | h
          · refine ⟨hc.2, [], xs, rfl, ?_, (selectedMax_le xs x).mp hc.1⟩
            simp
          · obtain ⟨hf,pre,post,he,hpre,hpost⟩ := (ih f).mp h
            refine ⟨hf,(a,false)::pre,post,by simp [he],?_,hpost⟩
            simpa using hpre
        · rw [if_neg hc] at h
          obtain ⟨hf,pre,post,he,hpre,hpost⟩ := (ih f).mp h
          refine ⟨hf,(a,false)::pre,post,by simp [he],?_,hpost⟩
          simpa using hpre
      · simp only [pending, ite_true] at h
        obtain ⟨hf,pre,post,he,hpre,hpost⟩ := (ih (min f a)).mp h
        refine ⟨by omega,(a,true)::pre,post,by simp [he],?_,hpost⟩
        intro z hz
        simp only [List.mem_cons, Prod.mk.injEq, and_true] at hz
        rcases hz with rfl | hz
        · omega
        · exact hpre z hz
    · intro ⟨hf,pre,post,he,hpre,hpost⟩
      cases pre with
      | nil =>
        simp only [List.nil_append, List.cons.injEq, Prod.mk.injEq] at he
        obtain ⟨⟨rfl,rfl⟩,rfl⟩ := he
        have ha : selectedMax xs ≤ a := (selectedMax_le xs a).mpr hpost
        simp [pending, ha, hf]
      | cons v pre =>
        simp only [List.cons_append, List.cons.injEq] at he
        obtain ⟨rfl,he⟩ := he
        have hbad : Bad xs x := ⟨pre,post,he,fun z hz => hpre z (by simp [hz]),hpost⟩
        cases b
        · have hm := (ih f).mpr ⟨hf,hbad⟩
          simp only [pending, Bool.false_eq_true, ite_false]
          split <;> simp [hm]
        · have hxa : x ≤ a := hpre a (by simp)
          have hm := (ih (min f a)).mpr ⟨by omega,hbad⟩
          simpa [pending] using hm

theorem bad_mem {xs : List Mark} {x : Nat} (h : Bad xs x) : (x,false) ∈ xs := by
  obtain ⟨pre,post,he,_,_⟩ := h
  simp [he]

theorem pending_empty (L : Nat) (xs : List Mark)
    (hb : ∀ v, v ∈ xs → v.1 < L) :
    pending L xs = [] ↔ Dominates xs := by
  rw [List.eq_nil_iff_forall_not_mem]
  constructor
  · intro h x hbad
    exact h x ((mem_pending L xs x).mpr ⟨Nat.le_of_lt (hb _ (bad_mem hbad)),hbad⟩)
  · intro h x hx
    exact h x ((mem_pending L xs x).mp hx).2

theorem foldMin_le (L : Nat) (xs : List Nat) : xs.foldr min L ≤ L := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.foldr_cons]; omega

theorem min_success (L : Nat) (xs : List Nat) (hb : ∀ x, x ∈ xs → x < L) :
    L ≤ xs.foldr min L ↔ xs = [] := by
  cases xs with
  | nil => simp
  | cons x xs =>
    have h := hb x (by simp)
    simp only [List.foldr_cons, List.cons_ne_nil, iff_false]
    omega

theorem quad_dom (L : Nat) (h : List Mark) (hb : ∀ v, v ∈ h → v.1 < L) :
    quad 0 L (summary L h) = true ↔ Dominates h := by
  have hp : ∀ x, x ∈ pending L h → x < L := by
    intro x hx
    exact hb _ (bad_mem ((mem_pending L h x).mp hx).2)
  change decide (0 ≤ selectedMax h ∧ L ≤ (pending L h).foldr min L) = true ↔ _
  simp only [decide_eq_true_eq, Nat.zero_le, true_and]
  exact (min_success L _ hp).trans (pending_empty L h hb)

-- Literal closed-neighborhood domination in the source definition:
-- every occurrence is selected, or a later smaller selected vertex, or an
-- earlier greater selected vertex exists. This directly uses inversions.
theorem dominates_iff (xs : List Mark) : Dominates xs ↔
    ∀ pre x b post, xs = pre ++ (x,b)::post →
      b = true ∨ (∃ a, (a,true) ∈ pre ∧ a < x) ∨ (∃ a, (a,true) ∈ post ∧ x < a) := by
  classical
  constructor
  · intro h pre x b post he
    by_cases hsel : b = true
    · exact Or.inl hsel
    · have hfalse : b = false := Bool.eq_false_iff.mpr hsel
      by_cases hl : ∃ a, (a,true) ∈ pre ∧ a < x
      · exact Or.inr (Or.inl hl)
      · by_cases hr : ∃ a, (a,true) ∈ post ∧ x < a
        · exact Or.inr (Or.inr hr)
        · exfalso
          apply h x
          refine ⟨pre,post,by simpa [hfalse] using he,?_,?_⟩
          · intro a ha
            by_cases hn : x ≤ a
            · exact hn
            · exact False.elim (hl ⟨a,ha,by omega⟩)
          · intro a ha
            by_cases hn : a ≤ x
            · exact hn
            · exact False.elim (hr ⟨a,ha,by omega⟩)
  · intro h x hbad
    obtain ⟨pre,post,he,hp,hq⟩ := hbad
    rcases h pre x false post he with hn | ⟨a,ha,hl⟩ | ⟨a,ha,hl⟩
    · simp at hn
    · have := hp a ha; omega
    · have := hq a ha; omega

-- A decidable direct literal predicate independent of the query recurrence.
-- Use a classical decidability instance only for the specification; the DP
-- itself remains executable and uses no classical choice.
noncomputable def literalCount (xs : List Nat) (d : Nat) : Nat := by
  classical
  exact (hist xs).countP (fun h => decide (cardinal h = d ∧ Dominates h))

theorem clipped_dom_count (T L : Nat) (xs : List Nat) (d : Nat)
    (hb : ∀ x, x ∈ xs → x < L) :
    dp T L xs d 0 L = min T (literalCount xs d) := by
  rw [dp_correct T L xs d 0 L hb (Nat.le_refl L)]
  unfold countQuery literalCount
  congr 1
  apply List.countP_congr
  intro h hm
  have hp : ∀ v, v ∈ h → v.1 < L := by
    intro v hv
    apply hb
    rw [← (mem_hist xs h).mp hm]
    exact List.mem_map.mpr ⟨v,hv,rfl⟩
  simp only [Bool.and_eq_true, decide_eq_true_eq, quad_dom L h hp]

-- Fully quantified source f/g tests. The external count of permutations is
-- simply a countP over the population, so clipped queries can replace the
-- literal counts before aggregating weighted profiles.
def dpMinimum (T L : Nat) (xs : List Nat) (k : Nat) : Bool :=
  (List.range k).all (fun d => decide (dp T L xs d 0 L = 0)) &&
    decide (0 < dp T L xs k 0 L)

noncomputable def litMinimum (xs : List Nat) (k : Nat) : Prop :=
  (∀ d, d < k → literalCount xs d = 0) ∧ 0 < literalCount xs k

theorem dpMinimum_iff (T L : Nat) (xs : List Nat) (k : Nat)
    (hT : 0 < T) (hb : ∀ x, x ∈ xs → x < L) :
    dpMinimum T L xs k = true ↔ litMinimum xs k := by
  simp only [dpMinimum, litMinimum, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq,
    clipped_dom_count T L xs _ hb]
  constructor
  · intro ⟨h1,h2⟩
    exact ⟨fun d hd => by have := h1 d hd; omega, by omega⟩
  · intro ⟨h1,h2⟩
    exact ⟨fun d hd => by rw [h1 d hd]; simp, by omega⟩

def dpExact (L : Nat) (xs : List Nat) (k t : Nat) : Bool :=
  dpMinimum (t+1) L xs k && decide (dp (t+1) L xs k 0 L = t)

theorem dpExact_iff (L : Nat) (xs : List Nat) (k t : Nat)
    (hb : ∀ x, x ∈ xs → x < L) :
    dpExact L xs k t = true ↔ litMinimum xs k ∧ literalCount xs k = t := by
  simp only [dpExact, Bool.and_eq_true, decide_eq_true_eq, dpMinimum_iff (t+1) L xs k (by omega) hb,
    clipped_dom_count (t+1) L xs k hb]
  constructor
  · intro ⟨hm,he⟩; exact ⟨hm,by omega⟩
  · intro ⟨hm,he⟩; exact ⟨hm,by omega⟩

-- Rank standardization: a new label y leaves an exact gap in the old labels.
def liftRank (y x : Nat) : Nat := if x < y then x else x+1
def lowerRank (y x : Nat) : Nat := if x ≤ y then x else x-1

theorem lower_lift (y x : Nat) : lowerRank y (liftRank y x) = x := by
  unfold lowerRank liftRank
  split <;> split <;> omega

theorem lift_lower (y x : Nat) (h : x ≠ y) : liftRank y (lowerRank y x) = x := by
  unfold lowerRank liftRank
  split <;> split <;> omega

theorem lift_ne (y x : Nat) : liftRank y x ≠ y := by
  unfold liftRank; split <;> omega

theorem lift_le (y a b : Nat) : liftRank y a ≤ liftRank y b ↔ a ≤ b := by
  unfold liftRank
  split <;> split <;> omega

theorem lift_threshold (y a x : Nat) : a ≤ liftRank y x ↔ lowerRank y a ≤ x := by
  unfold liftRank lowerRank
  split <;> split <;> omega

theorem lift_inj (y a b : Nat) (h : liftRank y a = liftRank y b) : a = b := by
  have := congrArg (lowerRank y) h
  simpa [lower_lift] using this

theorem lift_min (y a b : Nat) : liftRank y (min a b) = min (liftRank y a) (liftRank y b) := by
  by_cases h : a ≤ b
  · rw [Nat.min_eq_left h, Nat.min_eq_left ((lift_le y a b).mpr h)]
  · have hh : b ≤ a := by omega
    rw [Nat.min_eq_right hh, Nat.min_eq_right ((lift_le y b a).mpr hh)]

theorem lift_max (y a b : Nat) : liftRank y (max a b) = max (liftRank y a) (liftRank y b) := by
  by_cases h : a ≤ b
  · rw [Nat.max_eq_right h, Nat.max_eq_right ((lift_le y a b).mpr h)]
  · have hh : b ≤ a := by omega
    rw [Nat.max_eq_left hh, Nat.max_eq_left ((lift_le y b a).mpr hh)]

def liftMark (y : Nat) (v : Mark) : Mark := (liftRank y v.1,v.2)

theorem selectedMax_lift (y : Nat) (hy : 0 < y) (xs : List Mark) :
    selectedMax (xs.map (liftMark y)) = liftRank y (selectedMax xs) := by
  induction xs with
  | nil => simp [selectedMax, liftRank, hy]
  | cons v xs ih =>
    rcases v with ⟨a,b⟩
    cases b <;> simp [selectedMax, liftMark, ih, lift_max]

theorem pending_lift (y f : Nat) (hy : 0 < y) (xs : List Mark) :
    pending (liftRank y f) (xs.map (liftMark y)) = (pending f xs).map (liftRank y) := by
  induction xs generalizing f with
  | nil => rfl
  | cons v xs ih =>
    rcases v with ⟨a,b⟩
    cases b
    · simp [pending, liftMark, selectedMax_lift y hy, lift_le]
      split <;> simp [ih]
    · simp [pending, liftMark, ← lift_min, ih]

theorem foldMin_lift (y f : Nat) (xs : List Nat) :
    (xs.map (liftRank y)).foldr min (liftRank y f) = liftRank y (xs.foldr min f) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [ih, lift_min]

theorem summary_lift (y L : Nat) (hy : 0 < y) (xs : List Mark) :
    summary (liftRank y L) (xs.map (liftMark y)) =
      (liftRank y (summary L xs).1, liftRank y (summary L xs).2) := by
  simp [summary, selectedMax_lift y hy, pending_lift y L hy, foldMin_lift]

theorem hist_lift (y : Nat) (xs : List Nat) :
    hist (xs.map (liftRank y)) = (hist xs).map (List.map (liftMark y)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [hist, ih, List.map_append, List.map_map, Function.comp_def, liftMark]

theorem cardinal_lift (y : Nat) (xs : List Mark) : cardinal (xs.map (liftMark y)) = cardinal xs := by
  simp [cardinal, List.countP_map, Function.comp_def, liftMark]

theorem query_lift (T L y : Nat) (hy : 0 < y) (xs : List Nat) (d a b : Nat) :
    countQuery T (liftRank y L) (xs.map (liftRank y)) d a b =
      countQuery T L xs d (lowerRank y a) (lowerRank y b) := by
  simp only [countQuery, hist_lift, List.countP_map, Function.comp_def, cardinal_lift, summary_lift y L hy]
  congr 1
  apply List.countP_congr
  intro h hm
  simp [quad, lift_threshold]

-- The exact rank-append recurrence for the compressed population profile.
theorem rank_step (T m y : Nat) (hy : 0 < y ∧ y ≤ m+1) (xs : List Nat) (d a b : Nat)
    (hb : b ≤ m+2) :
    countQuery T (m+2) (y::xs.map (liftRank y)) d a b =
      min T (countQuery T (m+1) xs d (lowerRank y (skipThreshold y a b)) (lowerRank y b) +
        if d = 0 then 0 else countQuery T (m+1) xs (d-1)
          (lowerRank y (takeThresholdM y a)) (lowerRank y (takeThresholdU y b))) := by
  have hl : liftRank y (m+1) = m+2 := by simp [liftRank, Nat.not_lt.mpr hy.2]
  rw [countQuery_step T (m+2) y _ d a b (by omega) hb, ← hl]
  simp [query_lift T (m+1) y hy.1]

-- Every reversed permutation of [n] appears once under rank appends.
def Valid (n : Nat) (xs : List Nat) : Prop :=
  xs.Nodup ∧ ∀ x, x ∈ xs ↔ 0 < x ∧ x ≤ n

def rankPerms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range' 1 (n+1)).flatMap (fun y => (rankPerms n).map (fun xs => y::xs.map (liftRank y)))

theorem range_rank (n y : Nat) : y ∈ List.range' 1 n ↔ 0 < y ∧ y ≤ n := by
  simp only [List.mem_range', Nat.one_mul]
  constructor
  · intro ⟨i,hi,he⟩; omega
  · intro h; exact ⟨y-1,by omega,by omega⟩

theorem lift_bounds (n y x : Nat) (hy : 0 < y ∧ y ≤ n+1) :
    (0 < x ∧ x ≤ n) ↔ (0 < liftRank y x ∧ liftRank y x ≤ n+1) := by
  unfold liftRank; split <;> omega

theorem valid_extend (n y : Nat) (hy : 0 < y ∧ y ≤ n+1) (xs : List Nat) (hx : Valid n xs) :
    Valid (n+1) (y::xs.map (liftRank y)) := by
  constructor
  · refine List.nodup_cons.mpr ⟨?_,nodup_map_inj _ (lift_inj y) _ hx.1⟩
    intro hm
    obtain ⟨z,_,he⟩ := List.mem_map.mp hm
    exact lift_ne y z he
  · intro z
    simp only [List.mem_cons, List.mem_map]
    constructor
    · intro h
      rcases h with rfl | ⟨x,hx',rfl⟩
      · exact hy
      · exact (lift_bounds n y x hy).mp ((hx.2 x).mp hx')
    · intro hz
      by_cases he : z = y
      · exact Or.inl he
      · have hl := lift_lower y z he
        refine Or.inr ⟨lowerRank y z, (hx.2 _).mpr ?_, hl⟩
        apply (lift_bounds n y _ hy).mpr
        simpa [hl] using hz

theorem nodup_map_on_inj {α β : Type} (f : α → β) (xs : List α) (h : xs.Nodup)
    (hf : ∀ a, a ∈ xs → ∀ b, b ∈ xs → f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih h.2 (fun b hb c hc he => hf b (by simp [hb]) c (by simp [hc]) he)⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact h.1 (hf b (by simp [hb]) a (by simp) he ▸ hb)

theorem valid_contract (n y : Nat) (xs : List Nat) (h : Valid (n+1) (y::xs)) :
    (0 < y ∧ y ≤ n+1) ∧ Valid n (xs.map (lowerRank y)) ∧
      (xs.map (lowerRank y)).map (liftRank y) = xs := by
  have hy := (h.2 y).mp (by simp)
  have hne : ∀ z, z ∈ xs → z ≠ y := by
    intro z hz he; exact (List.nodup_cons.mp h.1).1 (he ▸ hz)
  have hb : ∀ z, z ∈ xs ↔ (0 < z ∧ z ≤ n+1) ∧ z ≠ y := by
    intro z
    constructor
    · intro hz; exact ⟨(h.2 z).mp (by simp [hz]),hne z hz⟩
    · intro ⟨hz,he⟩
      have hm := (h.2 z).mpr hz
      simpa [he] using hm
  refine ⟨hy,⟨?_,?_⟩,?_⟩
  · apply nodup_map_on_inj _ _ (List.nodup_cons.mp h.1).2
    intro a ha b hb' he
    have hl := congrArg (liftRank y) he
    simpa [lift_lower y a (hne a ha),lift_lower y b (hne b hb')] using hl
  · intro z
    rw [List.mem_map]
    constructor
    · intro ⟨a,ha,he⟩
      have hl := lift_lower y a (hne a ha)
      have hz := (lift_bounds n y (lowerRank y a) hy).mpr (by simpa [hl] using ((hb a).mp ha).1)
      simpa [he] using hz
    · intro hz
      exact ⟨liftRank y z,(hb _).mpr ⟨(lift_bounds n y z hy).mp hz,lift_ne y z⟩,lower_lift y z⟩
  · rw [List.map_map]
    change xs.map (fun x => liftRank y (lowerRank y x)) = xs
    conv => rhs; rw [← List.map_id xs]
    apply List.map_inj_left.mpr
    intro a ha; exact lift_lower y a (hne a ha)

theorem mem_rankPerms (n : Nat) (xs : List Nat) : xs ∈ rankPerms n ↔ Valid n xs := by
  induction n generalizing xs with
  | zero =>
    simp only [rankPerms, List.mem_singleton]
    constructor
    · intro h; subst xs; simp [Valid]; omega
    · intro h
      apply List.eq_nil_iff_forall_not_mem.mpr
      intro x hx
      have := (h.2 x).mp hx; omega
  | succ n ih =>
    simp only [rankPerms, List.mem_flatMap, List.mem_map, range_rank, ih]
    constructor
    · intro ⟨y,hy,z,hz,he⟩; rw [← he]; exact valid_extend n y hy z hz
    · intro h
      cases xs with
      | nil => have := (h.2 1).mpr (by omega); simp at this
      | cons y ys =>
        obtain ⟨hy,hv,he⟩ := valid_contract n y ys h
        exact ⟨y,hy,ys.map (lowerRank y),hv,by rw [he]⟩

theorem nodup_flatMap_disjoint {α β : Type} (f : α → List β) (xs : List α)
    (hn : xs.Nodup) (h1 : ∀ a, a ∈ xs → (f a).Nodup)
    (h2 : ∀ a, a ∈ xs → ∀ b, b ∈ xs → a ≠ b → ∀ c, c ∈ f a → c ∉ f b) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hp := List.nodup_cons.mp hn
    simp only [List.flatMap_cons, List.nodup_append]
    refine ⟨h1 a (by simp),ih hp.2 (fun b hb => h1 b (by simp [hb]))
      (fun b hb c hc he => h2 b (by simp [hb]) c (by simp [hc]) he),?_⟩
    intro c hc d hd he
    obtain ⟨b,hb,hdb⟩ := List.mem_flatMap.mp hd
    exact h2 a (by simp) b (by simp [hb]) (fun h => hp.1 (h ▸ hb)) c hc (he.symm ▸ hdb)

theorem rankPerms_nodup (n : Nat) : (rankPerms n).Nodup := by
  induction n with
  | zero => simp [rankPerms]
  | succ n ih =>
    rw [rankPerms]
    apply nodup_flatMap_disjoint _ _ (List.nodup_range' 1)
    · intro y hy
      apply nodup_map_inj _ _ _ ih
      intro a b he
      have he' : a.map (liftRank y) = b.map (liftRank y) := (List.cons.inj he).2
      have h := congrArg (List.map (lowerRank y)) he'
      simpa [List.map_map, Function.comp_def, lower_lift] using h
    · intro y hy z hz hne a ha hb
      obtain ⟨p,_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨q,_,he⟩ := List.mem_map.mp hb
      exact hne (List.cons.inj he).1.symm

-- Population of profiles (duplicates count as weights). Restrict the table
-- in b, since no query above the sentinel can have a nonzero count.
abbrev Profile := Nat → Nat → Nat → Nat

def prof (T m : Nat) (xs : List Nat) : Profile := fun d a b =>
  if b ≤ m+1 then countQuery T (m+1) xs d a b else 0

def profStep (T m y : Nat) (p : Profile) : Profile := fun d a b =>
  if b ≤ m+2 then min T (p d (lowerRank y (skipThreshold y a b)) (lowerRank y b) +
    if d = 0 then 0 else p (d-1) (lowerRank y (takeThresholdM y a))
      (lowerRank y (takeThresholdU y b))) else 0

theorem lower_bound (m y b : Nat) (hy : y ≤ m+1) (hb : b ≤ m+2) :
    lowerRank y b ≤ m+1 := by
  unfold lowerRank; split <;> omega

theorem prof_step (T m y : Nat) (hy : 0 < y ∧ y ≤ m+1) (xs : List Nat) :
    prof T (m+1) (y::xs.map (liftRank y)) = profStep T m y (prof T m xs) := by
  funext d a b
  have he : b ≤ m+1+1 ↔ b ≤ m+2 := by omega
  by_cases hb : b ≤ m+2
  · have hb1 := lower_bound m y b hy.2 hb
    have hb2 := lower_bound m y (takeThresholdU y b) hy.2 (by unfold takeThresholdU; omega)
    simp [prof, profStep, he, hb, hb1, hb2, rank_step T m y hy xs d a b hb]
  · simp [prof, profStep, he, hb]

def profPop (T : Nat) : Nat → List Profile
  | 0 => [prof T 0 []]
  | n+1 => (List.range' 1 (n+1)).flatMap (fun y => (profPop T n).map (profStep T n y))

theorem flatMap_congr {α β : Type} (xs : List α) (f g : α → List β)
    (h : ∀ a, a ∈ xs → f a = g a) : xs.flatMap f = xs.flatMap g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [List.flatMap_cons, List.flatMap_cons, h a (by simp), ih (fun b hb => h b (by simp [hb]))]

theorem profPop_correct (T n : Nat) : profPop T n = (rankPerms n).map (prof T n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [profPop, rankPerms, ih, List.map_flatMap]
    apply flatMap_congr
    intro y hy
    rw [List.map_map, List.map_map]
    apply List.map_congr_left
    intro xs hx
    exact (prof_step T n y ((range_rank (n+1) y).mp hy) xs).symm

def profMin (n k : Nat) (p : Profile) : Bool :=
  (List.range k).all (fun d => decide (p d 0 (n+1) = 0)) && decide (0 < p k 0 (n+1))

def profExact (n k t : Nat) (p : Profile) : Bool :=
  profMin n k p && decide (p k 0 (n+1) = t)

theorem profMin_eq (T n k : Nat) (xs : List Nat) (hb : ∀ x, x ∈ xs → x < n+1) :
    profMin n k (prof T n xs) = dpMinimum T (n+1) xs k := by
  simp [profMin, prof, dpMinimum, dp_correct T (n+1) xs _ _ _ hb (Nat.le_refl (n+1))]

theorem profExact_eq (n k t : Nat) (xs : List Nat) (hb : ∀ x, x ∈ xs → x < n+1) :
    profExact n k t (prof (t+1) n xs) = dpExact (n+1) xs k t := by
  simp [profExact, dpExact, profMin_eq (t+1) n k xs hb, prof,
    dp_correct (t+1) (n+1) xs _ _ _ hb (Nat.le_refl (n+1))]

def computedG (n k : Nat) : Nat := (profPop 1 n).countP (profMin n k)
def computedF (n k t : Nat) : Nat := (profPop (t+1) n).countP (profExact n k t)
noncomputable def sourceG (n k : Nat) : Nat := by
  classical
  exact (rankPerms n).countP (fun xs => decide (litMinimum xs k))
noncomputable def sourceF (n k t : Nat) : Nat := by
  classical
  exact (rankPerms n).countP (fun xs => decide (litMinimum xs k ∧ literalCount xs k = t))

theorem computedG_correct (n k : Nat) : computedG n k = sourceG n k := by
  classical
  rw [computedG, profPop_correct, sourceG, List.countP_map]
  apply List.countP_congr
  intro xs hx
  have hb : ∀ x, x ∈ xs → x < n+1 := by
    intro x h
    have := ((mem_rankPerms n xs).mp hx).2 x |>.mp h
    omega
  simp [Function.comp_def, profMin_eq 1 n k xs hb, dpMinimum_iff 1 (n+1) xs k (by omega) hb]

theorem computedF_correct (n k t : Nat) : computedF n k t = sourceF n k t := by
  classical
  rw [computedF, profPop_correct, sourceF, List.countP_map]
  apply List.countP_congr
  intro xs hx
  have hb : ∀ x, x ∈ xs → x < n+1 := by
    intro x h
    have := ((mem_rankPerms n xs).mp hx).2 x |>.mp h
    omega
  simp [Function.comp_def, profExact_eq n k t xs hb, dpExact_iff (n+1) xs k t hb]

#print axioms computedG_correct
#print axioms computedF_correct
#print axioms dp_correct
#print axioms hist_nodup
#print axioms dominates_iff
#print axioms clipped_dom_count
#print axioms dpMinimum_iff
#print axioms dpExact_iff
#print axioms rank_step
#print axioms mem_rankPerms
#print axioms rankPerms_nodup
end QuadrantCritic
