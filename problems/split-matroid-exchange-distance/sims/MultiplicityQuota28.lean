import Std

namespace MultiplicityQuota28

def excess (n : Nat) : Nat := n / 3 - 1

def weakCost (n : Nat) : Nat := if n = 2 then 1 else n + excess n

-- The three occurrences are at the owner and at two distinct cyclic offsets.
theorem strict_three_rows (s j : Nat) (hs : 6 <= s) (hj : j < s) :
    let l := if 2 <= j then j - 2 else s + j - 2
    let r := if j + 3 < s then j + 3 else j + 3 - s
    l < s ∧ r < s ∧ l ≠ j ∧ r ≠ j ∧ l ≠ r := by
  dsimp
  split <;> split <;> omega

-- Numerical form of the weak adjacent-peel recurrence.
theorem peel (s : Nat) (hs : 3 <= s) :
    1 + weakCost (s - 1) <= weakCost s := by
  unfold weakCost excess
  split <;> split <;> omega

-- A nonadjacent present chord splits a periodic cycle into lengths >= 3.
theorem periodic_split (s x y : Nat) (hs : 6 <= s) (hmod : s % 3 = 0)
    (hx : 3 <= x) (hy : 3 <= y) (hxy : x + y = s + 1) :
    weakCost x + weakCost y <= weakCost s := by
  unfold weakCost excess
  split <;> split <;> split <;> omega

theorem cost_four_thirds (s : Nat) (hs : 2 <= s) :
    3 * weakCost s <= 4 * s - 2 := by
  unfold weakCost excess
  split <;> omega

theorem excess_superadd (a b : Nat) : excess a + excess b <= excess (a + b) := by
  unfold excess
  omega

theorem sum_excess (xs : List Nat) :
    (xs.map excess).sum <= excess xs.sum := by
  induction xs with
  | nil => simp [excess]
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.le_trans (Nat.add_le_add_left ih (excess a)) (by
      have h := excess_superadd a xs.sum
      omega)

-- Extra occurrence budgets: with each mover at most twice, its owner
-- consumes one occurrence, so there is insufficient budget for two anchors
-- per row. With each mover at most three times equality forces all three.
def extra (ms : List Nat) : Nat := (ms.map (fun m => m - 1)).sum

theorem extra_le_two (ms : List Nat) (h : ∀ m ∈ ms, m <= 2) :
    extra ms <= ms.length := by
  induction ms with
  | nil => simp [extra]
  | cons m ms ih =>
    have hm := h m (by simp)
    have ht : ∀ a ∈ ms, a <= 2 := fun a ha => h a (by simp [ha])
    have htail := ih ht
    simp only [extra, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem no_hard_core_double (ms : List Nat) (hne : 0 < ms.length)
    (h : ∀ m ∈ ms, m <= 2) : ¬ (2 * ms.length <= extra ms) := by
  have hb := extra_le_two ms h
  omega

theorem extra_le_three (ms : List Nat) (h : ∀ m ∈ ms, m <= 3) :
    extra ms <= 2 * ms.length := by
  induction ms with
  | nil => simp [extra]
  | cons m ms ih =>
    have hm := h m (by simp)
    have ht : ∀ a ∈ ms, a <= 3 := fun a ha => h a (by simp [ha])
    have htail := ih ht
    simp only [extra, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem triple_core_all_three (ms : List Nat) (h : ∀ m ∈ ms, m <= 3)
    (hcore : 2 * ms.length <= extra ms) : ∀ m ∈ ms, m = 3 := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := h m (by simp)
    have ht : ∀ a ∈ ms, a <= 3 := fun a ha => h a (by simp [ha])
    have hb := extra_le_three ms ht
    simp only [extra, List.map_cons, List.sum_cons, List.length_cons] at hcore
    have hb' : (ms.map (fun m => m - 1)).sum <= 2 * ms.length := hb
    have hm3 : m = 3 := by omega
    have hc : 2 * ms.length <= extra ms := by unfold extra; omega
    intro a ha
    rcases List.mem_cons.mp ha with he | he
    · omega
    · exact ih ht hc a he

-- At least one anchor outside a fixed color at every hard-core row.
-- If outside movers all have multiplicity <=2, their count must cover
-- every row, excluding any mover in that fixed color.
theorem outside_color_obstruction (n outsideCount outsideExtra : Nat)
    (hcount : outsideCount < n) (hextra : outsideExtra <= outsideCount) :
    ¬ (n <= outsideExtra) := by omega

-- When the whole local excess is charged to a budget v, the global bound
-- follows from superadditivity; v can be any of several incidence budgets.
theorem global_bound (costs lengths budgets : List Nat)
    (hl : costs.length = lengths.length)
    (hb : lengths.length = budgets.length)
    (hc : ∀ i (hi : i < costs.length),
      costs[i] <= lengths[i]'(by omega) + excess (budgets[i]'(by omega))) :
    costs.sum <= lengths.sum + excess budgets.sum := by
  induction costs generalizing lengths budgets with
  | nil =>
    have hlen : lengths = [] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
    have hbud : budgets = [] := List.length_eq_zero_iff.mp (by simp [hlen] at hb; omega)
    simp [hlen, hbud, excess]
  | cons c cs ih =>
    cases lengths with
    | nil => simp at hl
    | cons l ls =>
      cases budgets with
      | nil => simp at hb
      | cons b bs =>
        simp only [List.length_cons] at hl hb
        have h0 := hc 0 (by simp)
        simp only [List.getElem_cons_zero] at h0
        have ht : ∀ i (hi : i < cs.length),
            cs[i] <= ls[i]'(by omega) + excess (bs[i]'(by omega)) := by
          intro i hi
          have hh := hc (i+1) (by simp; omega)
          simpa using hh
        have hh := ih ls bs (by omega) (by omega) ht
        simp only [List.sum_cons]
        have hsum := excess_superadd b bs.sum
        omega

-- Finite incidence counting, with actual physical rows and mover columns.
-- Entries are nonnegative; binary incidence matrices are the special case.
theorem sum_map_add {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_map_le {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x <= g x) : (xs.map f).sum <= (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_map_const {α : Type} (xs : List α) (c : Nat) :
    (xs.map (fun _ => c)).sum = c * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_succ, Nat.add_comm]

theorem incidence_transpose {α β : Type} (xs : List α) (ys : List β)
    (a : α → β → Nat) :
    (xs.map (fun x => (ys.map (a x)).sum)).sum =
    (ys.map (fun y => (xs.map (fun x => a x y)).sum)).sum := by
  induction xs with
  | nil => simp [sum_map_const]
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    rw [sum_map_add]

def rowDegree {n : Nat} (a : Fin n → Fin n → Nat) (i : Fin n) : Nat :=
    ((List.finRange n).map (a i)).sum

def colDegree {n : Nat} (a : Fin n → Fin n → Nat) (j : Fin n) : Nat :=
    ((List.finRange n).map (fun i => a i j)).sum

theorem hard_core_budget {n : Nat} (a : Fin n → Fin n → Nat) (mu : Fin n → Nat)
    (hrow : ∀ i, 2 <= rowDegree a i)
    (hcol : ∀ j, colDegree a j <= mu j - 1) :
    2 * n <= ((List.finRange n).map (fun j => mu j - 1)).sum := by
  let is := List.finRange n
  have hl := sum_map_le is (fun _ => 2) (rowDegree a) (fun i _ => hrow i)
  have hr := sum_map_le is (colDegree a) (fun j => mu j - 1) (fun j _ => hcol j)
  have he := incidence_transpose is is a
  have hc : (is.map (fun _ => 2)).sum = 2 * n := by simp [sum_map_const, is]
  change (is.map (rowDegree a)).sum = (is.map (colDegree a)).sum at he
  change 2 * n <= (is.map (fun j => mu j - 1)).sum
  omega

theorem hard_core_no_doubles {n : Nat} (a : Fin n → Fin n → Nat) (mu : Fin n → Nat)
    (hn : 0 < n) (hrow : ∀ i, 2 <= rowDegree a i)
    (hcol : ∀ j, colDegree a j <= mu j - 1) (hm : ∀ j, mu j <= 2) : False := by
  have h := hard_core_budget a mu hrow hcol
  have hb := sum_map_le (List.finRange n) (fun j => mu j - 1) (fun _ => 1)
    (fun j _ => by have hj := hm j; omega)
  rw [sum_map_const, List.length_finRange] at hb
  omega

theorem hard_core_triples {n : Nat} (a : Fin n → Fin n → Nat) (mu : Fin n → Nat)
    (hrow : ∀ i, 2 <= rowDegree a i)
    (hcol : ∀ j, colDegree a j <= mu j - 1) (hm : ∀ j, mu j <= 3) :
    ∀ j, mu j = 3 := by
  let ms := (List.finRange n).map mu
  have h := hard_core_budget a mu hrow hcol
  have hl : ms.length = n := by simp [ms]
  have he : extra ms = ((List.finRange n).map (fun j => mu j - 1)).sum := by
    simp [extra, ms, List.map_map, Function.comp_def]
  have ha : ∀ m ∈ ms, m <= 3 := by
    intro m hh
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hh
    exact hm j
  have ht := triple_core_all_three ms ha (by omega)
  intro j
  apply ht
  exact List.mem_map.mpr ⟨j, List.mem_finRange j, rfl⟩

-- Restricted columns (e.g. all movers outside a specified color).
theorem outside_core_budget {n : Nat} (a : Fin n → Fin n → Nat) (mu : Fin n → Nat)
    (cols : List (Fin n))
    (hrow : ∀ i, 1 <= (cols.map (a i)).sum)
    (hcol : ∀ j, colDegree a j <= mu j - 1) :
    n <= (cols.map (fun j => mu j - 1)).sum := by
  let is := List.finRange n
  have hl := sum_map_le is (fun _ => 1) (fun i => (cols.map (a i)).sum)
    (fun i _ => hrow i)
  have hr := sum_map_le cols (colDegree a) (fun j => mu j - 1) (fun j _ => hcol j)
  have he := incidence_transpose is cols a
  have hc : (is.map (fun _ => 1)).sum = n := by simp [sum_map_const, is]
  change (is.map (fun i => (cols.map (a i)).sum)).sum = (cols.map (colDegree a)).sum at he
  omega

#print axioms hard_core_budget
#print axioms hard_core_no_doubles
#print axioms hard_core_triples
#print axioms outside_core_budget

#print axioms strict_three_rows
#print axioms peel
#print axioms periodic_split
#print axioms cost_four_thirds
#print axioms sum_excess
#print axioms no_hard_core_double
#print axioms triple_core_all_three
#print axioms outside_color_obstruction
#print axioms global_bound

end MultiplicityQuota28
