import Std

namespace WeightedForests15

/-- Elementary symmetric sum: one contribution for every subset of k
    distinct indexed elements, regardless of repeated weight values. -/
def elementary : List Rat → Nat → Rat
  | _, 0 => 1
  | [], _+1 => 0
  | a::xs, k+1 => elementary xs (k+1) + a*elementary xs k

def factorial : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*factorial k

def Nonneg (xs : List Rat) : Prop := ∀ a ∈ xs, 0 ≤ a

theorem sum_nonneg (xs : List Rat) (h : Nonneg xs) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a List.mem_cons_self
    have ht : Nonneg xs := fun b hb => h b (List.mem_cons_of_mem _ hb)
    have hs := ih ht
    simp only [List.sum_cons]
    grind

theorem elementary_nonneg (xs : List Rat) (h : Nonneg xs) (k : Nat) : 0 ≤ elementary xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [elementary] <;> grind
  | cons a xs ih =>
    have ha := h a List.mem_cons_self
    have ht : Nonneg xs := fun b hb => h b (List.mem_cons_of_mem _ hb)
    cases k with
    | zero => simp [elementary]; grind
    | succ k =>
      have h1 := ih ht (k+1)
      have h2 := Rat.mul_nonneg ha (ih ht k)
      simp only [elementary]
      grind

/-- Each k+1-subset is counted once for each of its k+1 elements.
    The right side also allows repeats, yielding an upper bound. -/
theorem elementary_step (xs : List Rat) (h : Nonneg xs) (k : Nat) :
    ((k+1 : Nat) : Rat)*elementary xs (k+1) ≤ xs.sum*elementary xs k := by
  induction xs generalizing k with
  | nil => simp [elementary]
  | cons a xs ih =>
    have ha := h a List.mem_cons_self
    have ht : Nonneg xs := fun b hb => h b (List.mem_cons_of_mem _ hb)
    cases k with
    | zero =>
      have hi := ih ht 0
      simp [elementary] at hi ⊢
      grind
    | succ k =>
      have hi1 := ih ht (k+1)
      have hi2 := ih ht k
      have he := elementary_nonneg xs ht k
      have hp := Rat.mul_le_mul_of_nonneg_left hi2 ha
      have hq := Rat.mul_nonneg (Rat.mul_nonneg ha ha) he
      simp only [elementary, List.sum_cons]
      simp only [Rat.natCast_add, Rat.natCast_ofNat] at hi1 hi2 hp ⊢
      grind

theorem factorial_bound (xs : List Rat) (h : Nonneg xs) (k : Nat) :
    (factorial k : Rat)*elementary xs k ≤ xs.sum^k := by
  induction k with
  | zero => simp [factorial,elementary]
  | succ k ih =>
    have h1 := elementary_step xs h k
    have hf : 0 ≤ (factorial k : Rat) := by grind
    have h2 := Rat.mul_le_mul_of_nonneg_left h1 hf
    have h3 := Rat.mul_le_mul_of_nonneg_left ih (sum_nonneg xs h)
    simp only [factorial, Rat.natCast_mul, Rat.pow_succ]
    grind

/-- A conditional choice lists next states with the product weights of
    the batch chosen at this parent. Different histories may have
    completely different choice lists. -/
def mass (choices : Nat → S → List (S × Rat)) : List Nat → S → Rat
  | [], _ => 1
  | d::ds, s => ((choices d s).map fun (t,w) => w*mass choices ds t).sum

def budgetProduct (bound : Nat → Rat) : List Nat → Rat
  | [] => 1
  | d::ds => bound d*budgetProduct bound ds

theorem sum_weighted_bound (xs : List (S × Rat)) (f : S → Rat) (B : Rat)
    (hw : ∀ x ∈ xs, 0 ≤ x.2) (hf : ∀ x ∈ xs, f x.1 ≤ B) :
    (xs.map (fun x => x.2*f x.1)).sum ≤ (xs.map Prod.snd).sum*B := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hp := Rat.mul_le_mul_of_nonneg_left (hf x List.mem_cons_self) (hw x List.mem_cons_self)
    have ht := ih (fun y hy => hw y (List.mem_cons_of_mem _ hy))
      (fun y hy => hf y (List.mem_cons_of_mem _ hy))
    simp only [List.map_cons,List.sum_cons]
    grind

theorem budget_nonneg (bound : Nat → Rat) (hb : ∀ d, 0 ≤ bound d) (ds : List Nat) :
    0 ≤ budgetProduct bound ds := by
  induction ds with
  | nil => simp [budgetProduct]; grind
  | cons d ds ih => exact Rat.mul_nonneg (hb d) ih

/-- Universal adaptive batch bound, with no independence assumption. -/
theorem adaptive_bound (choices : Nat → S → List (S × Rat)) (bound : Nat → Rat)
    (hb : ∀ d, 0 ≤ bound d)
    (hw : ∀ d s x, x ∈ choices d s → 0 ≤ x.2)
    (hc : ∀ d s, ((choices d s).map Prod.snd).sum ≤ bound d)
    (ds : List Nat) (s : S) : mass choices ds s ≤ budgetProduct bound ds := by
  induction ds generalizing s with
  | nil => simp [mass,budgetProduct]
  | cons d ds ih =>
    have h1 := sum_weighted_bound (choices d s) (mass choices ds) (budgetProduct bound ds)
      (fun x hx => hw d s x hx) (fun x _ => ih x.1)
    have h2 := Rat.mul_le_mul_of_nonneg_right (hc d s) (budget_nonneg bound hb ds)
    exact Rat.le_trans h1 h2

#print axioms elementary_nonneg
#print axioms elementary_step
#print axioms factorial_bound
#print axioms sum_weighted_bound
#print axioms adaptive_bound

end WeightedForests15
