import Std

/-! Exact arithmetic lemmas for the phase-refutation checker. These verify
    the abstract ledger and bounded-conflict principles, not the C++ execution. -/
namespace Agent148

def total {A : Type} (f : A → Int) (xs : List A) : Int := (xs.map f).sum

theorem total_append {A : Type} (f : A → Int) (xs ys : List A) :
    total f (xs ++ ys) = total f xs + total f ys := by
  simp [total, List.sum_append]

theorem total_perm {A : Type} (f : A → Int) {xs ys : List A} (h : xs.Perm ys) :
    total f xs = total f ys := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp only [total, List.map_cons, List.sum_cons] at *; omega
  | swap a b l => simp only [total, List.map_cons, List.sum_cons]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem total_sub {A : Type} (c p : A → Int) (xs : List A) :
    total (fun x => c x - p x) xs = total c xs - total p xs := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp only [total, List.map_cons, List.sum_cons] at *; omega

theorem total_add {A : Type} (c p : A → Int) (xs : List A) :
    total (fun x => c x + p x) xs = total c xs + total p xs := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp only [total, List.map_cons, List.sum_cons] at *; omega

theorem total_le {A : Type} (c p : A → Int) (xs : List A)
    (h : ∀ x ∈ xs, c x ≤ p x) : total c xs ≤ total p xs := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem total_nonneg {A : Type} (c : A → Int) (xs : List A)
    (h : ∀ x ∈ xs, 0 ≤ c x) : 0 ≤ total c xs := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem total_flatMap {A B : Type} (f : B → Int) (r : A → List B) (xs : List A) :
    total (fun x => total f (r x)) xs = total f (xs.flatMap r) := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    rw [List.flatMap_cons, total_append]
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

/-- Subtracting point potentials preserves the exact-cover ledger. -/
theorem point_rebase {A B : Type} (c : A → Int) (p : B → Int)
    (r : A → List B) (chosen : List A) (U : List B)
    (R : Int) (hc : total c chosen = R)
    (hp : (chosen.flatMap r).Perm U) :
    total (fun x => c x - total p (r x)) chosen = R - total p U := by
  rw [total_sub, total_flatMap, hc, total_perm p hp]

/-- Subtracting a group offset and a length/quota multiplier. -/
theorem quota_rebase {A : Type} (chosen : List A)
    (c b q : A → Int) (R B Q lam : Int)
    (hc : total c chosen = R) (hb : total b chosen = B)
    (hq : total (fun x => lam * q x) chosen = lam * Q) :
    total (fun x => c x - (b x + lam * q x)) chosen = R - B - lam * Q := by
  rw [total_sub, total_add, hc, hb, hq]
  omega

/-- A nonnegative exact ledger cannot have a negative residual target. -/
theorem negative_budget_impossible {A : Type} (chosen : List A)
    (c : A → Int) (R : Int) (hc : total c chosen = R)
    (hn : ∀ x ∈ chosen, 0 ≤ c x) : 0 ≤ R := by
  have h := total_nonneg c chosen hn
  omega

/-- Weighted Hall rebasing: edge potentials can be allocated to whole options.
    The chosen options encode every left and right slot once. -/
theorem matching_rebase {O L R : Type} (chosen : List O)
    (edges : O → List (L × R)) (cost : O → Int)
    (alpha : L → Int) (beta : R → Int)
    (left : List L) (right : List R)
    (budget : Int)
    (hcost : total cost chosen = budget)
    (hl : ((chosen.flatMap edges).map Prod.fst).Perm left)
    (hr : ((chosen.flatMap edges).map Prod.snd).Perm right) :
    total (fun o => cost o - total (fun e => alpha e.1 + beta e.2) (edges o)) chosen =
      budget - total alpha left - total beta right := by
  rw [total_sub, total_flatMap, hcost, total_add]
  have he₁ : total (fun e : L × R => alpha e.1) (chosen.flatMap edges) = total alpha left := by
    have h := total_perm alpha hl
    simpa [total, List.map_map, Function.comp_def] using h
  have he₂ : total (fun e : L × R => beta e.2) (chosen.flatMap edges) = total beta right := by
    have h := total_perm beta hr
    simpa [total, List.map_map, Function.comp_def] using h
  rw [he₁, he₂]
  omega

/-- Every whole option remains nonnegative when its edge allocations
    dominate the potentials edgewise. -/
theorem matching_option_nonnegative {L R : Type} (edges : List (L × R))
    (edgecost : L × R → Int) (alpha : L → Int) (beta : R → Int) (cost : Int)
    (halloc : total edgecost edges ≤ cost)
    (hdual : ∀ e ∈ edges, alpha e.1 + beta e.2 ≤ edgecost e) :
    0 ≤ cost - total (fun e => alpha e.1 + beta e.2) edges := by
  have h := total_le (fun e => alpha e.1 + beta e.2) edgecost edges hdual
  omega

/-- One point determines a unique positive phase of a fixed modulus. -/
def phase (x d : Nat) : Nat := (x - 1) % d + 1

theorem literal_phase (a d j x : Nat) (ha : 1 ≤ a) (hd : a ≤ d)
    (hx : x = a + j*d) : phase x d = a := by
  unfold phase
  have he : x - 1 = (a - 1) + j*d := by omega
  rw [he, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (by omega : a - 1 < d)]
  omega

/-- A distinct list of more candidate phases than blocked points contains a
    compatible phase. Applies with 10 vs 9 or 37 vs 36. -/
theorem phase_escape (d : Nat) (points candidates : List Nat)
    (hn : candidates.Nodup) (hlen : points.length < candidates.length) :
    ∃ a ∈ candidates, a ∉ points.map (fun x => phase x d) := by
  apply Classical.byContradiction
  intro h
  have hs : candidates ⊆ points.map (fun x => phase x d) := by
    intro a ha
    apply Classical.byContradiction
    intro hb
    exact h ⟨a, ha, hb⟩
  have hl := hn.length_le_of_subset hs
  simp at hl
  omega

end Agent148
