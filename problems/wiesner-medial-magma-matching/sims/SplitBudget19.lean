import Std

namespace SplitBudget19

-- Integer sums avoid hidden truncated subtraction in the budget.
def sm (xs : List α) (f : α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => f x + sm rest f

def pairs (xs : List α) (f : α → α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => sm rest (f x) + pairs rest f

theorem sm_add (xs : List α) (f g : α → Int) :
    sm xs (fun x => f x + g x) = sm xs f + sm xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sm, ih]; omega

theorem sm_mul (xs : List α) (f : α → Int) (r : Int) :
    sm xs (fun x => r * f x) = r * sm xs f := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp [sm, ih, Int.mul_add]

theorem sm_congr (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = g x) : sm xs f = sm xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sm, h x (by simp)]; rw [ih (fun y hy => h y (by simp [hy]))]

theorem sm_const (xs : List α) (r : Int) : sm xs (fun _ => r) = (xs.length : Int) * r := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp only [sm, ih, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul]; omega

theorem sm_nonneg (xs : List α) (f : α → Int) (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ sm xs f := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun y hy => h y (by simp [hy]))
    simp only [sm]; omega

theorem sm_le (xs : List α) (f g : α → Int) (h : ∀ x ∈ xs, f x ≤ g x) : sm xs f ≤ sm xs g := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun y hy => h y (by simp [hy]))
    simp only [sm]; omega

theorem sm_perm (xs ys : List α) (h : xs.Perm ys) (f : α → Int) : sm xs f = sm ys f := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [sm, ih]
  | swap x y l => simp only [sm]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sm_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    sm xs (fun x => sm ys (f x)) = sm ys (fun y => sm xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [sm, sm_const]
  | cons x xs ih => simp only [sm]; rw [ih, sm_add]

theorem pairs_perm (xs ys : List α) (h : xs.Perm ys) (f : α → α → Int)
    (sym : ∀ x y, f x y = f y x) : pairs xs f = pairs ys f := by
  induction h with
  | nil => rfl
  | cons x h ih => simp only [pairs, ih, sm_perm _ _ h]
  | swap x y l => simp only [pairs, sm]; rw [sym x y]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem pairs_add (xs : List α) (f g : α → α → Int) :
    pairs xs (fun x y => f x y + g x y) = pairs xs f + pairs xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [pairs, sm_add, ih]; omega

theorem pairs_congr (xs : List α) (f g : α → α → Int)
    (h : ∀ x ∈ xs, ∀ y ∈ xs, f x y = g x y) : pairs xs f = pairs xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [pairs]
    rw [sm_congr xs (f x) (g x) (fun y hy => h x (by simp) y (by simp [hy])),
        ih (fun y hy z hz => h y (by simp [hy]) z (by simp [hz]))]

theorem pairs_swap (xs : List α) (ys : List β) (f : α → α → β → Int) :
    pairs xs (fun x y => sm ys (f x y)) = sm ys (fun z => pairs xs (fun x y => f x y z)) := by
  induction xs with
  | nil => simp [pairs, sm_const]
  | cons x xs ih => simp only [pairs]; rw [sm_swap xs ys (f x), ih, sm_add]

def rankSum (xs : List α) (r : Int) (f : α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => r * f x + rankSum rest (r+1) f

theorem rankSum_add (xs : List α) (r : Int) (f g : α → Int) :
    rankSum xs r (fun x => f x + g x) = rankSum xs r f + rankSum xs r g := by
  induction xs generalizing r with
  | nil => rfl
  | cons x xs ih => simp only [rankSum, Int.mul_add, ih]; omega

theorem rankSum_congr (xs : List α) (r : Int) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = g x) : rankSum xs r f = rankSum xs r g := by
  induction xs generalizing r with
  | nil => rfl
  | cons x xs ih => simp only [rankSum, h x (by simp)]; rw [ih (r+1) (fun y hy => h y (by simp [hy]))]

theorem rankSum_succ (xs : List α) (r : Int) (f : α → Int) :
    rankSum xs (r+1) f = rankSum xs r f + sm xs f := by
  induction xs generalizing r with
  | nil => rfl
  | cons x xs ih => simp only [rankSum, sm, Int.add_mul, Int.one_mul, ih (r+1)]; omega

-- Descending row counts turn min-overlap into rank-weighted mass.
theorem rank_pairs (xs : List α) (f : α → Int)
    (h : xs.Pairwise (fun x y => f y ≤ f x)) :
    pairs xs (fun x y => min (f x) (f y)) = rankSum xs 0 f := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hh := List.pairwise_cons.mp h
    simp only [pairs, rankSum, Int.zero_mul, Int.zero_add]
    rw [sm_congr xs _ f (fun y hy => Int.min_eq_right (hh.1 y hy)), ih hh.2]
    have he := rankSum_succ xs 0 f
    change rankSum xs 1 f = _ at he
    omega

def degree (xs : List α) (b : α → α → Int) (x : α) : Int := sm xs (b x)

def diagCost (xs : List α) (r : Int) (b : α → α → Int) : Int :=
  rankSum xs r (fun x => b x x)

def edgeCost (xs : List α) (r : Int) (b : α → α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => r * sm rest (b x) + rankSum rest (r+1) (b x) + edgeCost rest (r+1) b

theorem rank_degree_split (xs : List α) (r : Int) (b : α → α → Int)
    (sym : ∀ x y, b x y = b y x) :
    rankSum xs r (degree xs b) = diagCost xs r b + edgeCost xs r b := by
  induction xs generalizing r with
  | nil => rfl
  | cons x xs ih =>
    simp only [rankSum, degree, sm, diagCost, edgeCost]
    have he : rankSum xs (r+1) (degree (x :: xs) b) =
        rankSum xs (r+1) (b x) + rankSum xs (r+1) (degree xs b) := by
      change rankSum xs (r+1) (fun y => b y x + sm xs (b y)) = _
      rw [rankSum_add]
      rw [rankSum_congr xs (r+1) (fun y => b y x) (b x) (fun y _ => sym y x)]
      rfl
    rw [he, ih (r+1)]
    simp only [diagCost, Int.mul_add]
    omega

-- A selected bit pays its signed slot weight, an unselected cheap slot
-- pays its omitted baseline. All formulas are literal Int inequalities.
theorem slot_lower (w q b : Int) (hb : b = 0 ∨ b = 1) :
    q*b - max 0 (q-w) ≤ w*b := by
  rcases hb with rfl | rfl <;> simp <;> omega

def diagBase (n : Nat) (r q : Int) : Int :=
  match n with
  | 0 => 0
  | n+1 => max 0 (q-r) + diagBase n (r+1) q

def edgeBase (n : Nat) (r q : Int) : Int :=
  match n with
  | 0 => 0
  | n+1 => diagBase n (2*r+1) q + edgeBase n (r+1) q

theorem rank_lower (xs : List α) (r q : Int) (f : α → Int)
    (hb : ∀ x ∈ xs, f x = 0 ∨ f x = 1) :
    q * sm xs f - diagBase xs.length r q ≤ rankSum xs r f := by
  induction xs generalizing r with
  | nil => simp [sm, diagBase, rankSum]
  | cons x xs ih =>
    have h1 := slot_lower r q (f x) (hb x (by simp))
    have h2 := ih (r+1) (fun y hy => hb y (by simp [hy]))
    simp only [sm, diagBase, rankSum, List.length_cons, Int.mul_add]
    omega

theorem rank_shift (xs : List α) (r t : Int) (f : α → Int) :
    rankSum xs (r+t) f = r * sm xs f + rankSum xs t f := by
  induction xs generalizing t with
  | nil => simp [sm, rankSum]
  | cons x xs ih =>
    simp only [rankSum, sm, Int.add_mul, Int.mul_add]
    have hh : r+t+1 = r+(t+1) := by omega
    rw [hh, ih (t+1)]
    omega

theorem edge_lower (xs : List α) (r q : Int) (b : α → α → Int)
    (hb : ∀ x y, b x y = 0 ∨ b x y = 1) :
    q * pairs xs b - edgeBase xs.length r q ≤ edgeCost xs r b := by
  induction xs generalizing r with
  | nil => simp [pairs, edgeBase, edgeCost]
  | cons x xs ih =>
    have h1 := rank_lower xs (2*r+1) q (b x) (fun y _ => hb x y)
    have h2 := ih (r+1)
    have hh : 2*r+1 = r+(r+1) := by omega
    rw [hh, rank_shift] at h1
    simp only [pairs, edgeBase, edgeCost, List.length_cons, Int.mul_add]
    rw [hh]
    omega

theorem diag_base11 : diagBase 11 0 1 = 1 := by decide
theorem edge_base11 : edgeBase 11 0 5 = 13 := by decide

-- Actual symmetric Boolean graph, not an arbitrary degree sequence.
theorem one_color_bound (xs : List α) (b : α → α → Int)
    (sym : ∀ x y, b x y = b y x) (hb : ∀ x y, b x y = 0 ∨ b x y = 1)
    (hlen : xs.length = 11) :
    sm xs (fun x => b x x) + 5*pairs xs b - 14 ≤
      pairs xs (fun x y => min (degree xs b x) (degree xs b y)) := by
  let f := degree xs b
  let le : α → α → Bool := fun x y => decide (f y ≤ f x)
  let ys := xs.mergeSort le
  have hp : ys.Perm xs := List.mergeSort_perm xs le
  have hlen' : ys.length = 11 := hp.length_eq.trans hlen
  have hs : ys.Pairwise (fun x y => f y ≤ f x) := by
    have hsort : ys.Pairwise (fun a b => le a b = true) := List.pairwise_mergeSort (le := le)
      (fun a b c hab hbc => by simp [le] at *; omega)
      (fun a b => by simp [le]; omega) xs
    apply List.Pairwise.imp _ hsort
    intro a b hab
    simpa [le] using hab
  have hd : ∀ x, degree ys b x = f x := fun x => sm_perm ys xs hp (b x)
  have hcost : pairs ys (fun x y => min (f x) (f y)) = rankSum ys 0 (degree ys b) := by
    rw [rank_pairs ys f hs, rankSum_congr ys 0 f (degree ys b) (fun x _ => (hd x).symm)]
  change _ ≤ pairs xs (fun x y => min (f x) (f y))
  rw [← pairs_perm ys xs hp (fun x y => min (f x) (f y)) (fun x y => Int.min_comm _ _)]
  rw [hcost, rank_degree_split ys 0 b sym]
  have hD := rank_lower ys 0 1 (fun x => b x x) (fun x _ => hb x x)
  have hE := edge_lower ys 0 5 b hb
  rw [hlen', diag_base11, Int.one_mul, sm_perm ys xs hp] at hD
  rw [hlen', edge_base11, pairs_perm ys xs hp b sym] at hE
  simp only [diagCost]
  omega

-- The actual literal 11 x 11 symmetric table, with a unique color in each cell.
def bit (z w : Fin 8) : Int := if z = w then 1 else 0

def rows : List (Fin 11) := List.finRange 11
def colors : List (Fin 8) := List.finRange 8

def aaDegree (aa : Fin 11 → Fin 11 → Fin 8) (x : Fin 11) (z : Fin 8) : Int :=
  degree rows (fun x y => bit z (aa x y)) x

def aaOverlap (aa : Fin 11 → Fin 11 → Fin 8) : Int :=
  pairs rows (fun x y => sm colors (fun z => min (aaDegree aa x z) (aaDegree aa y z)))

theorem bit_sum : ∀ w : Fin 8, sm colors (fun z => bit z w) = 1 := by decide

theorem row_length : rows.length = 11 := by decide

theorem diag_total (aa : Fin 11 → Fin 11 → Fin 8) :
    sm colors (fun z => sm rows (fun x => bit z (aa x x))) = 11 := by
  rw [sm_swap]
  rw [sm_congr rows _ (fun _ => 1) (fun x _ => bit_sum (aa x x)), sm_const, row_length]
  decide

theorem pair_total (aa : Fin 11 → Fin 11 → Fin 8) :
    sm colors (fun z => pairs rows (fun x y => bit z (aa x y))) = 55 := by
  rw [← pairs_swap]
  rw [pairs_congr rows _ (fun _ _ => 1) (fun x _ y _ => bit_sum (aa x y))]
  decide

-- Kernel theorem: the universal AA-only floor for every symmetric 11x11 table.
theorem aa_floor (aa : Fin 11 → Fin 11 → Fin 8)
    (sym : ∀ x y, aa x y = aa y x) : 174 ≤ aaOverlap aa := by
  unfold aaOverlap
  rw [pairs_swap]
  have hh : ∀ z ∈ colors,
      sm rows (fun x => bit z (aa x x)) + 5*pairs rows (fun x y => bit z (aa x y)) - 14 ≤
      pairs rows (fun x y => min (aaDegree aa x z) (aaDegree aa y z)) := by
    intro z _
    exact one_color_bound rows (fun x y => bit z (aa x y))
      (fun x y => by rw [sym x y]) (fun x y => by unfold bit; split <;> simp) row_length
  have h := sm_le colors _ _ hh
  have hs : sm colors (fun z => sm rows (fun x => bit z (aa x x)) + 5*pairs rows (fun x y => bit z (aa x y)) - 14) = 174 := by
    have he : ∀ z ∈ colors, sm rows (fun x => bit z (aa x x)) + 5*pairs rows (fun x y => bit z (aa x y)) - 14 =
        (sm rows (fun x => bit z (aa x x)) + 5*pairs rows (fun x y => bit z (aa x y))) + (-14) := by intro z _; omega
    rw [sm_congr colors _ _ he, sm_add, sm_add, sm_mul, diag_total, pair_total, sm_const]
    decide
  rw [hs] at h
  exact h

-- Pointwise exact split, with the cancellation charge in opposite directions.
def cancel (u v d e : Int) : Int :=
  min (max 0 (u-v)) (max 0 (e-d)) + min (max 0 (v-u)) (max 0 (d-e))

theorem min_split (u v d e : Int) :
    min (u+d) (v+e) = min u v + min d e + cancel u v d e := by
  unfold cancel
  omega

theorem cancel_nonneg (u v d e : Int) : 0 ≤ cancel u v d e := by
  unfold cancel
  omega

theorem heavy_excess (u v : Int) (a b : Bool)
    (hu : (if a then 1 else 0) ≤ u) (hv : (if b then 1 else 0) ≤ v) :
    0 ≤ min u v - (if a && b then 1 else 0) := by
  cases a <;> cases b <;> simp at * <;> omega

theorem split_slack (I AA Mix M X D : Int)
    (hi : I = AA + Mix + X) (hI : I+D=495) (hA : 174 ≤ AA)
    (hM : M ≤ Mix) (hX : 0 ≤ X) (hD : 0 ≤ D) :
    (AA-174)+(Mix-M)+X+D = 321-M ∧
    0 ≤ AA-174 ∧ 0 ≤ Mix-M ∧ 0 ≤ 321-M := by omega


-- Whole literal AA+mixed table. The mixed block has one entry for each
-- A-row and each B-column, without any further relaxation.
def mixedDegree (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) : Int :=
  sm colors (fun b => bit z (ab x b))

def fullDegree (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8)
    (x : Fin 11) (z : Fin 8) : Int := aaDegree aa x z + mixedDegree ab x z

def mixOverlap (ab : Fin 11 → Fin 8 → Fin 8) : Int :=
  pairs rows (fun x y => sm colors (fun z => min (mixedDegree ab x z) (mixedDegree ab y z)))

def fullPair (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8) (x y : Fin 11) : Int :=
  sm colors (fun z => min (fullDegree aa ab x z) (fullDegree aa ab y z))

def fullOverlap (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8) : Int :=
  pairs rows (fullPair aa ab)

def cancelSum (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8) : Int :=
  pairs rows (fun x y => sm colors (fun z => cancel (mixedDegree ab x z) (mixedDegree ab y z)
    (aaDegree aa x z) (aaDegree aa y z)))

def heavyBit (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) : Int := bit z (ab x z)
def heavyCount (ab : Fin 11 → Fin 8 → Fin 8) (z : Fin 8) : Int := sm rows (fun x => heavyBit ab x z)
def heavyMass (ab : Fin 11 → Fin 8 → Fin 8) : Int :=
  pairs rows (fun x y => sm colors (fun z => min (heavyBit ab x z) (heavyBit ab y z)))

theorem pairs_le_distinct (xs : List α) (f g : α → α → Int) (hn : xs.Nodup)
    (h : ∀ x y, x ≠ y → f x y ≤ g x y) : pairs xs f ≤ pairs xs g := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    have hnd := List.nodup_cons.mp hn
    have hl := sm_le xs (f x) (g x) (fun y hy => h x y (fun he => hnd.1 (he ▸ hy)))
    have hr := ih hnd.2
    simp only [pairs]; omega

theorem pairs_le (xs : List α) (f g : α → α → Int) (h : ∀ x y, f x y ≤ g x y) :
    pairs xs f ≤ pairs xs g := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    have hl := sm_le xs (f x) (g x) (fun y _ => h x y)
    simp only [pairs]; omega

theorem pairs_zero (xs : List α) : pairs xs (fun _ _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [pairs, sm_const, ih]

theorem sm_ge_mem [DecidableEq α] (xs : List α) (f : α → Int) (x : α)
    (hx : x ∈ xs) (hn : ∀ y ∈ xs, 0 ≤ f y) : f x ≤ sm xs f := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    by_cases h : a = x
    · subst a
      have hh := sm_nonneg xs f (fun y hy => hn y (by simp [hy]))
      simp only [sm]; omega
    · have hmem : x ∈ xs := by simpa [Ne.symm h] using hx
      have hh := ih hmem (fun y hy => hn y (by simp [hy]))
      have ha := hn a (by simp)
      simp only [sm]; omega

theorem heavy_le_degree (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) :
    heavyBit ab x z ≤ mixedDegree ab x z := by
  unfold heavyBit mixedDegree
  apply sm_ge_mem colors (fun b => bit z (ab x b)) z
  · simp [colors]
  · intro b _; unfold bit; split <;> decide

theorem heavy_mass_lower (ab : Fin 11 → Fin 8 → Fin 8) : heavyMass ab ≤ mixOverlap ab := by
  unfold heavyMass mixOverlap
  apply pairs_le
  intro x y
  apply sm_le
  intro z _
  have hx := heavy_le_degree ab x z
  have hy := heavy_le_degree ab y z
  omega

-- Exact binomial accounting for any Boolean column, even before checking its count.
theorem doubled_heavy_pairs (xs : List α) (f : α → Int)
    (hf : ∀ x, f x = 0 ∨ f x = 1) :
    2*pairs xs (fun x y => min (f x) (f y)) = sm xs f * (sm xs f - 1) := by
  induction xs with
  | nil => simp [pairs, sm]
  | cons x xs ih =>
    rcases hf x with h0 | h1
    · have hh : sm xs (fun y => min (f x) (f y)) = 0 := by
        rw [sm_congr xs _ (fun _ => 0) (fun y _ => by rcases hf y with hy | hy <;> rw [h0, hy] <;> decide), sm_const]
        simp
      change 2*(sm xs (fun y => min (f x) (f y)) + pairs xs (fun x y => min (f x) (f y))) = (f x + sm xs f)*((f x + sm xs f)-1)
      rw [hh, h0, Int.zero_add, Int.zero_add]
      exact ih
    · have hh : sm xs (fun y => min (f x) (f y)) = sm xs f := by
        apply sm_congr
        intro y _
        rcases hf y with hy | hy <;> rw [h1, hy] <;> decide
      change 2*(sm xs (fun y => min (f x) (f y)) + pairs xs (fun x y => min (f x) (f y))) = (f x + sm xs f)*((f x + sm xs f)-1)
      rw [hh, h1, Int.mul_add, ih]
      have he : 1 + sm xs f - 1 = sm xs f := by omega
      rw [he, Int.add_mul, Int.one_mul, Int.mul_sub, Int.mul_one]
      omega

theorem heavy_mass_binomial_doubled (ab : Fin 11 → Fin 8 → Fin 8) :
    2*heavyMass ab = sm colors (fun z => heavyCount ab z * (heavyCount ab z - 1)) := by
  unfold heavyMass heavyCount
  rw [pairs_swap, ← sm_mul]
  apply sm_congr
  intro z _
  exact doubled_heavy_pairs rows (fun x => heavyBit ab x z) (fun x => by unfold heavyBit bit; split <;> simp)

theorem whole_split (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8) :
    fullOverlap aa ab = aaOverlap aa + mixOverlap ab + cancelSum aa ab := by
  unfold fullOverlap fullPair aaOverlap mixOverlap cancelSum
  rw [← pairs_add, ← pairs_add]
  apply pairs_congr
  intro x _ y _
  rw [← sm_add, ← sm_add]
  apply sm_congr
  intro z _
  unfold fullDegree
  rw [Int.add_comm (aaDegree aa x z), Int.add_comm (aaDegree aa y z), min_split]
  omega

theorem cancelSum_nonneg (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8) :
    0 ≤ cancelSum aa ab := by
  unfold cancelSum
  rw [← pairs_zero rows]
  apply pairs_le
  intro x y
  apply sm_nonneg
  intro z _
  exact cancel_nonneg _ _ _ _

theorem full_cap (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8)
    (hcap : ∀ x y, x ≠ y → fullPair aa ab x y ≤ 9) : fullOverlap aa ab ≤ 495 := by
  unfold fullOverlap
  have h := pairs_le_distinct rows (fullPair aa ab) (fun _ _ => 9) (by decide) hcap
  have he : pairs rows (fun _ _ => 9) = 495 := by decide
  omega

-- The exact split budget is now a theorem of literal tables. No ranking,
-- color-degree feasibility, overlap identity or mixed binomial floor is assumed.
theorem literal_split_budget (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8)
    (sym : ∀ x y, aa x y = aa y x)
    (hcap : ∀ x y, x ≠ y → fullPair aa ab x y ≤ 9) :
    let P := aaOverlap aa - 174
    let C := mixOverlap ab - heavyMass ab
    let X := cancelSum aa ab
    let D := 495 - fullOverlap aa ab
    P+C+X+D = 321-heavyMass ab ∧ 0 ≤ P ∧ 0 ≤ C ∧ 0 ≤ X ∧ 0 ≤ D := by
  dsimp
  have hA := aa_floor aa sym
  have hM := heavy_mass_lower ab
  have hX := cancelSum_nonneg aa ab
  have hI := full_cap aa ab hcap
  have h := whole_split aa ab
  omega

end SplitBudget19

#print axioms SplitBudget19.rank_pairs
#print axioms SplitBudget19.rank_degree_split
#print axioms SplitBudget19.one_color_bound
#print axioms SplitBudget19.aa_floor
#print axioms SplitBudget19.min_split
#print axioms SplitBudget19.cancel_nonneg
#print axioms SplitBudget19.heavy_excess
#print axioms SplitBudget19.split_slack

#print axioms SplitBudget19.heavy_mass_binomial_doubled
#print axioms SplitBudget19.literal_split_budget
