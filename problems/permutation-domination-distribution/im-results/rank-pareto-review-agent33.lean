import Std

/-! Independent Agent33 formalization of the rank-Pareto recurrence.
    Lean 4.36.0-rc2, Std only. No Mathlib or external axioms. -/
namespace RankParetoReview

abbrev State := Nat × Nat

def le (a b : State) : Prop := a.1 ≤ b.1 ∧ a.2 ≤ b.2

def leB (a b : State) : Bool := decide (a.1 ≤ b.1 ∧ a.2 ≤ b.2)

@[simp] theorem leB_iff (a b : State) : leB a b = true ↔ le a b := by
  simp [leB, le]

theorem le_refl (a : State) : le a a := by simp [le]
theorem le_trans {a b c : State} (h : le a b) (j : le b c) : le a c :=
  ⟨Nat.le_trans h.1 j.1, Nat.le_trans h.2 j.2⟩

def score (a : State) := a.1 + a.2

theorem score_strict {a b : State} (h : le a b) (ne : a ≠ b) : score a < score b := by
  rcases a with ⟨a,u⟩; rcases b with ⟨b,v⟩
  simp [le] at h
  simp [score]
  simp at ne
  omega

def maxB (xs : List State) (a : State) : Bool :=
  !(xs.any fun b => leB a b && decide (a ≠ b))

theorem maxB_spec (xs : List State) (a : State) : maxB xs a = true ↔
    ∀ b, b ∈ xs → le a b → a = b := by
  simp [maxB, List.any_eq_false, leB_iff]

-- Existence of a maximal element above any occurrence, proved via maximum
-- coordinate sum in the finite upper cone. This is not assumed as an axiom.
theorem maximal_above (xs : List State) (x : State) (hx : x ∈ xs) :
    ∃ y, y ∈ xs ∧ le x y ∧ maxB xs y = true := by
  let above := xs.filter (leB x)
  have hxabove : x ∈ above := List.mem_filter.mpr ⟨hx, (leB_iff x x).mpr (le_refl x)⟩
  let vals := above.map score
  have hn : vals ≠ [] := by
    have hm : score x ∈ vals := List.mem_map.mpr ⟨x, hxabove, rfl⟩
    intro he; rw [he] at hm; simp at hm
  cases hmax : vals.max? with
  | none => exact False.elim (hn (List.max?_eq_none_iff.mp hmax))
  | some s =>
    have hs := List.max?_eq_some_iff.mp hmax
    obtain ⟨y, hy, hys⟩ := List.mem_map.mp hs.1
    have hy' := List.mem_filter.mp hy
    refine ⟨y, hy'.1, (leB_iff x y).mp hy'.2, (maxB_spec xs y).mpr ?_⟩
    intro b hb hle
    by_cases hn : y = b
    · exact hn
    · exfalso
      have hxb := le_trans ((leB_iff x y).mp hy'.2) hle
      have hb' : b ∈ above := List.mem_filter.mpr ⟨hb, (leB_iff x b).mpr hxb⟩
      have hv : score b ∈ vals := List.mem_map.mpr ⟨b, hb', rfl⟩
      have hbound := hs.2 _ hv
      have hlt := score_strict hle hn
      omega

-- A deterministic deduplication, preserving only the last copy of each value.
def uniq : List State → List State
  | [] => []
  | a :: xs => if a ∈ xs then uniq xs else a :: uniq xs

theorem mem_uniq (a : State) (xs : List State) : a ∈ uniq xs ↔ a ∈ xs := by
  induction xs with
  | nil => simp [uniq]
  | cons b xs ih =>
    simp only [uniq]
    split
    · rename_i h
      rw [ih, List.mem_cons]
      constructor
      · exact Or.inr
      · intro hh; rcases hh with hh | hh
        · simpa [hh] using h
        · exact hh
    · simp [ih]

theorem uniq_nodup (xs : List State) : (uniq xs).Nodup := by
  induction xs with
  | nil => simp [uniq]
  | cons a xs ih =>
    simp only [uniq]
    split
    · exact ih
    · rename_i h
      exact List.nodup_cons.mpr ⟨fun hm => h ((mem_uniq a xs).mp hm), ih⟩

def front (xs : List State) : List State := (uniq xs).filter (maxB xs)

theorem mem_front (xs : List State) (a : State) : a ∈ front xs ↔ a ∈ xs ∧ maxB xs a = true := by
  simp [front, List.mem_filter, mem_uniq]

theorem front_nodup (xs : List State) : (front xs).Nodup := by
  exact (uniq_nodup xs).sublist (List.filter_sublist ..)

-- Remove exactly one occurrence of each listed element.
def removeOnce : List State → List State → List State
  | xs, [] => xs
  | xs, a :: as => removeOnce (xs.erase a) as

theorem removeOnce_perm (xs ys : List State) (hn : ys.Nodup)
    (hsub : ∀ a, a ∈ ys → a ∈ xs) : xs.Perm (ys ++ removeOnce xs ys) := by
  induction ys generalizing xs with
  | nil => simp [removeOnce]
  | cons a ys ih =>
    have hn' := List.nodup_cons.mp hn
    have ha := hsub a (by simp)
    have hsub' : ∀ b, b ∈ ys → b ∈ xs.erase a := by
      intro b hb
      have hne : b ≠ a := by
        intro h; exact hn'.1 (h ▸ hb)
      exact (List.mem_erase_of_ne hne).mpr (hsub b (by simp [hb]))
    have hp := ih (xs.erase a) hn'.2 hsub'
    exact (List.perm_cons_erase ha).trans (hp.cons a)

def rest (xs : List State) : List State := removeOnce xs (front xs)

theorem front_rest_perm (xs : List State) : xs.Perm (front xs ++ rest xs) :=
  removeOnce_perm xs (front xs) (front_nodup xs) (fun a h => ((mem_front xs a).mp h).1)

theorem rest_mem {xs : List State} {a : State} (h : a ∈ rest xs) : a ∈ xs :=
  (front_rest_perm xs).mem_iff.mpr (List.mem_append.mpr (Or.inr h))

def Upper (w : State → Bool) : Prop := ∀ a b, le a b → w a = true → w b = true

def peel : Nat → List State → List State × List State
  | 0, xs => ([], xs)
  | t+1, xs => let p := peel t (rest xs); (front xs ++ p.1, p.2)

theorem peel_perm (t : Nat) (xs : List State) :
    xs.Perm ((peel t xs).1 ++ (peel t xs).2) := by
  induction t generalizing xs with
  | zero => simp [peel]
  | succ t ih =>
    simpa [peel, List.append_assoc] using
      (front_rest_perm xs).trans ((ih (rest xs)).append_left (front xs))

theorem positive_count_of_mem {w : State → Bool} {xs : List State} {a : State}
    (ha : a ∈ xs) (hw : w a = true) : 0 < xs.countP w := by
  have hn : xs.countP w ≠ 0 := by
    intro h
    exact (List.countP_eq_zero.mp h a ha) hw
  omega

theorem front_hits {w : State → Bool} (hu : Upper w) {xs : List State}
    {a : State} (ha : a ∈ xs) (hw : w a = true) : 0 < (front xs).countP w := by
  obtain ⟨y, hy, hle, hm⟩ := maximal_above xs a ha
  exact positive_count_of_mem ((mem_front xs y).mpr ⟨hy, hm⟩) (hu a y hle hw)

-- If a marked upper-set occurrence survives t rounds, the kept list has at
-- least t marked OCCURRENCES, not just distinct values.
theorem survivor_budget (t : Nat) (xs : List State) (w : State → Bool) (hu : Upper w) :
    (∃ a, a ∈ (peel t xs).2 ∧ w a = true) → t ≤ (peel t xs).1.countP w := by
  induction t generalizing xs with
  | zero => simp [peel]
  | succ t ih =>
    intro h
    obtain ⟨a, ha, hw⟩ := h
    change a ∈ (peel t (rest xs)).2 at ha
    have ham : a ∈ rest xs := (peel_perm t (rest xs)).mem_iff.mpr (List.mem_append.mpr (Or.inr ha))
    have hf := front_hits hu (rest_mem ham) hw
    have hi := ih (rest xs) ⟨a, ha, hw⟩
    simp only [peel, List.countP_append]
    omega

theorem peel_clip (t : Nat) (xs : List State) (w : State → Bool) (hu : Upper w) :
    min t (xs.countP w) = min t ((peel t xs).1.countP w) := by
  have hcount := (peel_perm t xs).countP_eq w
  rw [List.countP_append] at hcount
  by_cases h : (peel t xs).2.countP w = 0
  · omega
  · have hs : ∃ a, a ∈ (peel t xs).2 ∧ w a = true := by
      apply Classical.byContradiction
      intro hn
      apply h
      exact List.countP_eq_zero.mpr (fun a ha hw => hn ⟨a,ha,hw⟩)
    have hbudget := survivor_budget t xs w hu hs
    omega

-- Capped count equivalence, pushforward and multiset addition.
def EqClip (t : Nat) (xs ys : List State) : Prop :=
  ∀ w, Upper w → min t (xs.countP w) = min t (ys.countP w)

def Mono (f : State → State) : Prop := ∀ a b, le a b → le (f a) (f b)

theorem push_clip (t : Nat) (xs ys : List State) (f : State → State)
    (hf : Mono f) (h : EqClip t xs ys) : EqClip t (xs.map f) (ys.map f) := by
  intro w hw
  simp only [List.countP_map]
  apply h
  intro a b hab ha
  exact hw (f a) (f b) (hf a b hab) ha

theorem add_clip (t : Nat) (xs ys us vs : List State)
    (h : EqClip t xs ys) (j : EqClip t us vs) : EqClip t (xs ++ us) (ys ++ vs) := by
  intro w hw
  have h' := h w hw; have j' := j w hw
  simp only [List.countP_append]
  omega

theorem prune_clip (t : Nat) (xs : List State) : EqClip t xs (peel t xs).1 := by
  intro w hw
  exact peel_clip t xs w hw

-- The source's coordinate maps on states.
def skip (y : Nat) (a : State) : State := (a.1, if a.1 < y then min a.2 y else a.2)
def take (L y : Nat) (a : State) : State := (max a.1 y, if y < a.2 then L else a.2)
def insertRank (y x : Nat) : Nat := if x < y then x else x + 1
def relabel (y : Nat) (a : State) : State := (insertRank y a.1, insertRank y a.2)

theorem skip_mono (y : Nat) : Mono (skip y) := by
  intro a b h
  rcases a with ⟨a,u⟩; rcases b with ⟨b,v⟩
  simp [le] at h
  by_cases ha : a < y <;> by_cases hb : b < y <;> simp [le, skip, ha, hb] <;> omega

theorem take_mono_on (L y : Nat) (a b : State) (ha : a.2 ≤ L) (hb : b.2 ≤ L)
    (h : le a b) : le (take L y a) (take L y b) := by
  rcases a with ⟨a,u⟩; rcases b with ⟨b,v⟩
  simp [le] at h
  by_cases hu : y < u <;> by_cases hv : y < v <;> simp [le, take, hu, hv] <;> omega

-- Global monotonicity via capping the sentinel branch at max L U;
-- it agrees with the original take map on the legal state rectangle U≤L.
def takeTotal (L y : Nat) (a : State) : State :=
  (max a.1 y, if y < a.2 then max L a.2 else a.2)

theorem takeTotal_mono (L y : Nat) : Mono (takeTotal L y) := by
  intro a b h
  rcases a with ⟨a,u⟩; rcases b with ⟨b,v⟩
  simp [le] at h
  by_cases hu : y < u <;> by_cases hv : y < v <;> simp [le, takeTotal, hu, hv] <;> omega

theorem takeTotal_eq (L y : Nat) (a : State) (h : a.2 ≤ L) :
    takeTotal L y a = take L y a := by
  simp [takeTotal, take, Nat.max_eq_left h]

theorem relabel_mono (y : Nat) : Mono (relabel y) := by
  intro a b h
  rcases a with ⟨a,u⟩; rcases b with ⟨b,v⟩
  simp [le] at h
  constructor <;> simp [relabel, insertRank] <;> split <;> split <;> omega

theorem relabel_strict (y a b : Nat) (h : a < b) : insertRank y a < insertRank y b := by
  simp [insertRank]; split <;> split <;> omega

-- On bounded states, the success test U=L is an upper set. Its globally
-- upper extension is U>=L, agreeing on every legal history.
def success (L : Nat) (a : State) : Bool := decide (L ≤ a.2)
theorem success_upper (L : Nat) : Upper (success L) := by
  intro a b h ha
  simp [success] at *
  exact Nat.le_trans ha h.2

theorem success_exact (L : Nat) (a : State) (h : a.2 ≤ L) :
    success L a = true ↔ a.2 = L := by simp [success]; omega

-- Complete one-row rank-append recurrence equivalence, with the totalized
-- take map and arbitrary capped-equivalent input lists. On legal states
-- takeTotal equals the paper's map; hence the theorem applies to its row.
def rowStep (t L y : Nat) (x prev : List State) : List State :=
  (peel t ((x.map (relabel y)).map (skip y) ++
    (prev.map (relabel y)).map (takeTotal L y))).1

theorem rowStep_correct (t L y : Nat) (x x' prev prev' : List State)
    (h : EqClip t x x') (j : EqClip t prev prev') :
    EqClip t ((x.map (relabel y)).map (skip y) ++
    (prev.map (relabel y)).map (takeTotal L y)) (rowStep t L y x' prev') := by
  have h1 := push_clip t _ _ (skip y) (skip_mono y)
    (push_clip t _ _ (relabel y) (relabel_mono y) h)
  have j1 := push_clip t _ _ (takeTotal L y) (takeTotal_mono L y)
    (push_clip t _ _ (relabel y) (relabel_mono y) j)
  have heq := add_clip t _ _ _ _ h1 j1
  intro w hw
  exact (heq w hw).trans (prune_clip t _ w hw)

#print axioms peel_clip
#print axioms rowStep_correct
#print axioms takeTotal_eq
#print axioms success_exact

/-! Literal graph semantics, independent of the two-coordinate automaton.
    An ordered inversion edge is (earlier label, later label), with earlier
    label strictly greater. Undirected adjacency tests either orientation. -/
def invEdges : List Nat → List (Nat × Nat)
  | [] => []
  | a :: xs => (xs.filter (fun b => decide (b < a))).map (fun b => (a,b)) ++ invEdges xs

theorem inv_mem {xs : List Nat} {a b : Nat} (h : (a,b) ∈ invEdges xs) :
    a ∈ xs ∧ b ∈ xs ∧ b < a := by
  induction xs with
  | nil => simp [invEdges] at h
  | cons c xs ih =>
    simp only [invEdges, List.mem_append, List.mem_map, List.mem_filter, decide_eq_true_eq,
      Prod.mk.injEq] at h
    rcases h with ⟨z, ⟨hz,hlt⟩, rfl, rfl⟩ | he
    · exact ⟨by simp, by simp [hz], hlt⟩
    · have h' := ih he
      exact ⟨by simp [h'.1], by simp [h'.2.1], h'.2.2⟩

theorem inv_append (xs : List Nat) (y a b : Nat) :
    (a,b) ∈ invEdges (xs ++ [y]) ↔ (a,b) ∈ invEdges xs ∨ (a ∈ xs ∧ b = y ∧ y < a) := by
  induction xs with
  | nil => simp [invEdges]
  | cons c xs ih =>
    simp only [List.cons_append, invEdges, List.mem_append, List.mem_map, List.mem_filter,
      decide_eq_true_eq, Prod.mk.injEq, ih, List.mem_cons, List.mem_nil_iff, or_false]
    constructor
    · intro h
      rcases h with ⟨z, ⟨hz,hlt⟩, hc,hz'⟩ | h
      · rcases hz with hz | rfl
        · exact Or.inl (Or.inl ⟨z,⟨hz,hlt⟩,hc,hz'⟩)
        · exact Or.inr ⟨Or.inl hc.symm, hz'.symm, by omega⟩
      · rcases h with he | ⟨ha,hb,hlt⟩
        · exact Or.inl (Or.inr he)
        · exact Or.inr ⟨Or.inr ha,hb,hlt⟩
    · intro h
      rcases h with (⟨z,⟨hz,hlt⟩,hc,hz'⟩ | he) | ⟨ha,hb,hlt⟩
      · exact Or.inl ⟨z,⟨Or.inl hz,hlt⟩,hc,hz'⟩
      · exact Or.inr (Or.inl he)
      · rcases ha with rfl | ha
        · exact Or.inl ⟨y,⟨Or.inr rfl,hlt⟩,rfl,hb.symm⟩
        · exact Or.inr (Or.inr ⟨ha,hb,hlt⟩)

def Adj (xs : List Nat) (a b : Nat) : Prop := (a,b) ∈ invEdges xs ∨ (b,a) ∈ invEdges xs

theorem adj_old {xs : List Nat} {y a b : Nat} (ha : a ∈ xs) (hb : b ∈ xs) (hy : y ∉ xs) :
    Adj (xs ++ [y]) a b ↔ Adj xs a b := by
  simp only [Adj, inv_append]
  have han : a ≠ y := fun h => hy (h ▸ ha)
  have hbn : b ≠ y := fun h => hy (h ▸ hb)
  simp [han,hbn]

theorem adj_new {xs : List Nat} {y a : Nat} (ha : a ∈ xs) (hy : y ∉ xs) :
    Adj (xs ++ [y]) a y ↔ y < a := by
  have h1 : (a,y) ∉ invEdges xs := fun h => hy (inv_mem h).2.1
  have h2 : (y,a) ∉ invEdges xs := fun h => hy (inv_mem h).1
  simp [Adj, inv_append, ha, hy, h1, h2]

theorem adj_symm (xs : List Nat) (a b : Nat) : Adj xs a b ↔ Adj xs b a := by
  simp [Adj, or_comm]

-- A selected subset is stored as a list; membership is used, not order.
-- The literal inversion graph is recomputed for the following definition.
def Covered (xs sel : List Nat) (a : Nat) : Prop := a ∈ sel ∨ ∃ b, b ∈ sel ∧ Adj xs a b

def coveredB (xs sel : List Nat) (a : Nat) : Bool :=
  decide (a ∈ sel) || sel.any (fun b => decide ((a,b) ∈ invEdges xs ∨ (b,a) ∈ invEdges xs))

theorem coveredB_iff (xs sel : List Nat) (a : Nat) : coveredB xs sel a = true ↔ Covered xs sel a := by
  simp [coveredB, Covered, Adj, List.any_eq_true]

theorem cover_skip_old {xs sel : List Nat} {a y : Nat} (ha : a ∈ xs) (hy : y ∉ xs)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) : Covered (xs ++ [y]) sel a ↔ Covered xs sel a := by
  unfold Covered
  constructor
  · intro h; rcases h with h | ⟨b,hb,h⟩
    · exact Or.inl h
    · exact Or.inr ⟨b,hb,(adj_old ha (hsub b hb) hy).mp h⟩
  · intro h; rcases h with h | ⟨b,hb,h⟩
    · exact Or.inl h
    · exact Or.inr ⟨b,hb,(adj_old ha (hsub b hb) hy).mpr h⟩

theorem cover_skip_new {xs sel : List Nat} {y : Nat} (hy : y ∉ xs)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) : Covered (xs ++ [y]) sel y ↔ ∃ b, b ∈ sel ∧ y < b := by
  have hys : y ∉ sel := fun h => hy (hsub y h)
  simp only [Covered, hys, false_or]
  constructor
  · intro ⟨b,hb,h⟩
    exact ⟨b,hb,(adj_new (hsub b hb) hy).mp ((adj_symm _ _ _).mp h)⟩
  · intro ⟨b,hb,h⟩
    exact ⟨b,hb,(adj_symm _ _ _).mpr ((adj_new (hsub b hb) hy).mpr h)⟩

theorem cover_take_old {xs sel : List Nat} {a y : Nat} (ha : a ∈ xs) (hy : y ∉ xs)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) :
    Covered (xs ++ [y]) (y :: sel) a ↔ Covered xs sel a ∨ y < a := by
  have hne : a ≠ y := fun h => hy (h ▸ ha)
  simp only [Covered, List.mem_cons, hne, false_or]
  constructor
  · intro h
    rcases h with h | ⟨b,hb,hab⟩
    · exact Or.inl (Or.inl h)
    · rcases hb with rfl | hb
      · exact Or.inr ((adj_new ha hy).mp hab)
      · exact Or.inl (Or.inr ⟨b,hb,(adj_old ha (hsub b hb) hy).mp hab⟩)
  · intro h
    rcases h with (h | ⟨b,hb,hab⟩) | hlt
    · exact Or.inl h
    · exact Or.inr ⟨b,Or.inr hb,(adj_old ha (hsub b hb) hy).mpr hab⟩
    · exact Or.inr ⟨y,Or.inl rfl,(adj_new ha hy).mpr hlt⟩

def pending (xs sel : List Nat) : List Nat := xs.filter (fun a => !(coveredB xs sel a))

def mSel (sel : List Nat) : Nat := sel.foldr max 0

def uMin (L : Nat) (xs sel : List Nat) : Nat := (pending xs sel).foldr min L

def summary (L : Nat) (xs sel : List Nat) : State := (mSel sel, uMin L xs sel)

theorem maxSel_lt_iff (sel : List Nat) (y : Nat) (hy : 0 < y) :
    mSel sel < y ↔ ∀ b, b ∈ sel → b < y := by
  induction sel with
  | nil => simp [mSel, hy]
  | cons a xs ih =>
    simp only [mSel, List.foldr_cons] at *
    rw [Nat.max_lt, ih]
    constructor
    · intro ⟨ha,hs⟩ b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact ha
      · exact hs b hb
    · intro h
      exact ⟨h a (by simp), fun b hb => h b (by simp [hb])⟩

theorem skip_new_uncovered {xs sel : List Nat} {y : Nat} (hy : y ∉ xs) (hp : 0 < y)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) :
    (!(coveredB (xs ++ [y]) sel y)) = true ↔ mSel sel < y := by
  rw [maxSel_lt_iff sel y hp]
  simp only [Bool.not_eq_true', Bool.eq_false_iff]
  change (¬ (coveredB (xs ++ [y]) sel y = true)) ↔ _
  rw [coveredB_iff, cover_skip_new hy hsub]
  constructor
  · intro h b hb
    have hne : b ≠ y := fun he => hy (he ▸ hsub b hb)
    have hnb : ¬ y < b := fun he => h ⟨b,hb,he⟩
    omega
  · intro h ⟨b,hb,hlt⟩
    have := h b hb
    omega

theorem pending_skip {xs sel : List Nat} {y : Nat} (hy : y ∉ xs) (hp : 0 < y)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) :
    pending (xs ++ [y]) sel = pending xs sel ++ (if mSel sel < y then [y] else []) := by
  unfold pending
  rw [List.filter_append]
  congr 1
  · apply List.filter_congr
    intro a ha
    have he := cover_skip_old ha hy hsub
    have hb : coveredB (xs ++ [y]) sel a = coveredB xs sel a := by
      apply Bool.eq_iff_iff.mpr
      rw [coveredB_iff, coveredB_iff]
      exact he
    rw [hb]
  · simp only [List.filter_cons, List.filter_nil]
    by_cases h : mSel sel < y
    · have hp := (skip_new_uncovered hy hp hsub).mpr h
      simp [hp, h]
    · have hn := fun he => h ((skip_new_uncovered hy hp hsub).mp he)
      cases hc : coveredB (xs ++ [y]) sel y
      · exact False.elim (hn (by simp [hc]))
      · simp [hc, h]

theorem pending_take {xs sel : List Nat} {y : Nat} (hy : y ∉ xs)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) :
    pending (xs ++ [y]) (y :: sel) = (pending xs sel).filter (fun a => decide (a ≤ y)) := by
  unfold pending
  rw [List.filter_append, List.filter_filter]
  have hc : coveredB (xs ++ [y]) (y :: sel) y = true :=
    (coveredB_iff _ _ _).mpr (Or.inl (by simp))
  simp only [List.filter_cons, List.filter_nil, hc, Bool.not_true, Bool.false_eq_true,
    ite_false, List.append_nil]
  apply List.filter_congr
  intro a ha
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.not_eq_true', Bool.eq_false_iff, Bool.and_eq_true, decide_eq_true_eq]
  change (¬ (coveredB (xs ++ [y]) (y :: sel) a = true)) ↔ a ≤ y ∧ ¬ (coveredB xs sel a = true)
  rw [coveredB_iff, coveredB_iff, cover_take_old ha hy hsub, not_or]
  constructor
  · intro ⟨h1,h2⟩; exact ⟨by omega,h1⟩
  · intro ⟨h1,h2⟩; exact ⟨h2,by omega⟩

theorem foldMin_append (xs : List Nat) (L y : Nat) (hy : y ≤ L) :
    (xs ++ [y]).foldr min L = min (xs.foldr min L) y := by
  induction xs with
  | nil => simp [Nat.min_eq_left hy, Nat.min_eq_right hy]
  | cons a xs ih =>
    simp only [List.cons_append, List.foldr_cons, ih]
    omega

theorem foldMin_filter (xs : List Nat) (L y : Nat) (hy : y < L) :
    (xs.filter (fun a => decide (a ≤ y))).foldr min L =
      if y < xs.foldr min L then L else xs.foldr min L := by
  induction xs with
  | nil => simp [hy]
  | cons a xs ih =>
    simp only [List.filter_cons, decide_eq_true_eq, List.foldr_cons]
    by_cases ha : a ≤ y <;> by_cases ht : y < xs.foldr min L
    · simp [ha, ht, ih]; first | (split <;> omega) | (by_cases hc : y < min a (xs.foldr min L) <;> simp [hc] <;> omega)
    · simp [ha, ht, ih]; first | (split <;> omega) | (by_cases hc : y < min a (xs.foldr min L) <;> simp [hc] <;> omega)
    · simp [ha, ht, ih]; first | (split <;> omega) | (by_cases hc : y < min a (xs.foldr min L) <;> simp [hc] <;> omega)
    · simp [ha, ht, ih]; first | (split <;> omega) | (by_cases hc : y < min a (xs.foldr min L) <;> simp [hc] <;> omega)

theorem summary_skip {xs sel : List Nat} {L y : Nat} (hy : y ∉ xs) (hp : 0 < y) (hl : y < L)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) :
    summary L (xs ++ [y]) sel = skip y (summary L xs sel) := by
  simp only [summary, skip, uMin, pending_skip hy hp hsub, Prod.mk.injEq, true_and]
  by_cases h : mSel sel < y
  · simp [h, foldMin_append _ _ _ (Nat.le_of_lt hl)]
  · simp [h]

theorem summary_take {xs sel : List Nat} {L y : Nat} (hy : y ∉ xs) (hl : y < L)
    (hsub : ∀ b, b ∈ sel → b ∈ xs) :
    summary L (xs ++ [y]) (y :: sel) = take L y (summary L xs sel) := by
  simp [summary, take, mSel, uMin, pending_take hy hsub, foldMin_filter _ _ _ hl, Nat.max_comm] <;> rfl

theorem foldMin_le (xs : List Nat) (L : Nat) : xs.foldr min L ≤ L := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [List.foldr_cons]; omega

theorem foldMin_lt_of_mem (xs : List Nat) (L a : Nat) (ha : a ∈ xs) (hlt : a < L) :
    xs.foldr min L < L := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    simp only [List.foldr_cons]
    rcases List.mem_cons.mp ha with rfl | h
    · omega
    · have := ih h; omega

-- Exactly the ordinary closed-neighborhood domination predicate, provided
-- the sentinel is strictly above every vertex label.
theorem summary_success (xs sel : List Nat) (L : Nat)
    (hbound : ∀ a, a ∈ xs → a < L) :
    success L (summary L xs sel) = true ↔ ∀ a, a ∈ xs → Covered xs sel a := by
  have hmin : (summary L xs sel).2 ≤ L := foldMin_le _ _
  rw [success_exact L _ hmin]
  change (pending xs sel).foldr min L = L ↔ _
  constructor
  · intro he a ha
    by_cases hc : Covered xs sel a
    · exact hc
    · have hcb : coveredB xs sel a = false := by
        cases h : coveredB xs sel a
        · rfl
        · exact False.elim (hc ((coveredB_iff _ _ _).mp h))
      have hm : a ∈ pending xs sel := List.mem_filter.mpr ⟨ha, by simp [hcb]⟩
      have hlt := foldMin_lt_of_mem _ L a hm (hbound a ha)
      omega
  · intro h
    have hp : pending xs sel = [] := List.filter_eq_nil_iff.mpr (by
      intro a ha
      have hc := (coveredB_iff _ _ _).mpr (h a ha)
      simp [hc])
    simp [hp]

#print axioms inv_append
#print axioms summary_skip
#print axioms summary_take
#print axioms summary_success

end RankParetoReview
