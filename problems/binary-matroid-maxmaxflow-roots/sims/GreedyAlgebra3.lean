import Std

namespace SparseGreedy3

-- All subsets of a finite list of distinguished column IDs, with no
-- quotient by equal vectors. The insertion state can be a linear span.
def subsets {A : Type} : List A → List (List A)
  | [] => [[]]
  | e::es => subsets es ++ (subsets es).map (fun xs => e::xs)

def weightedSum {A S : Type} (insert : S → A → S) (w : A → Rat)
    (value : S → Rat) (s : S) (es : List A) : Rat :=
  ((subsets es).map fun ts => (ts.map w).prod * value (ts.foldl insert s)).sum

def expand {A S : Type} (insert : S → A → S) (w : A → Rat)
    (value : S → Rat) : List A → S → Rat
  | [], s => value s
  | e::es, s => expand insert w value es s + w e * expand insert w value es (insert s e)

-- If the vector is already spanned, merge the selected/unselected branches
-- into (1+w). Otherwise retain both branches. This computes the entire
-- greedy interval expansion (including all parallel and zero test vectors).
def greedy {A S : Type} (insert : S → A → S) (closed : S → A → Bool)
    (w : A → Rat) (value : S → Rat) : List A → S → Rat
  | [], s => value s
  | e::es, s =>
    if closed s e then (1+w e) * greedy insert closed w value es s
    else greedy insert closed w value es s + w e * greedy insert closed w value es (insert s e)

private theorem sum_scale (a : Rat) (xs : List Rat) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Rat.mul_add]

-- Kernel-check the exact finite subset sum expansion independently of
-- the greedy procedure; this avoids assuming an interval identity.
theorem weightedSum_expand {A S : Type} (insert : S → A → S) (w : A → Rat)
    (value : S → Rat) (es : List A) (s : S) :
    weightedSum insert w value s es = expand insert w value es s := by
  induction es generalizing s with
  | nil => simp [weightedSum,subsets,expand,Rat.add_zero]
  | cons e es ih =>
    simp only [weightedSum,subsets,List.map_append,List.sum_append,List.map_map,Function.comp_def,
      List.map_cons,List.prod_cons,List.foldl_cons,expand]
    rw [← ih s, ← ih (insert s e)]
    unfold weightedSum
    congr 1
    have he : (fun ts : List A => (w e * (ts.map w).prod) * value (ts.foldl insert (insert s e))) =
        (fun ts : List A => w e * ((ts.map w).prod * value (ts.foldl insert (insert s e)))) := by
      funext ts
      exact Rat.mul_assoc _ _ _
    rw [he]
    simpa [List.map_map,Function.comp_def] using
      sum_scale (w e) ((subsets es).map fun ts => (ts.map w).prod * value (ts.foldl insert (insert s e)))

-- Exact greedy cancellation for all finite lists and all weight functions.
-- The sole span-specific hypothesis is that adding a dependent vector does
-- not change the state; no assumption on cardinality of a dependence class.
theorem greedy_exact {A S : Type} (insert : S → A → S) (closed : S → A → Bool)
    (hclosed : ∀ s e, closed s e = true → insert s e = s)
    (w : A → Rat) (value : S → Rat) (es : List A) (s : S) :
    weightedSum insert w value s es = greedy insert closed w value es s := by
  rw [weightedSum_expand]
  induction es generalizing s with
  | nil => rfl
  | cons e es ih =>
    cases hc : closed s e with
    | false => simp [expand,greedy,hc,ih]
    | true => simp [expand,greedy,hc,hclosed s e hc,ih,Rat.add_mul]

-- Cross-multiplied two-factor bucket inequality. Rational arithmetic is
-- used only to certify the polynomial identity and its sign; the same
-- identity holds in the ordered real field in the analytic proof.
theorem bucket_two (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (1+a)*(1+b)*(1-(a+b)) ≤ (1-a)*(1-b)*(1+(a+b)) := by
  have h : 0 ≤ 2*a*b*(a+b) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg
      · exact Rat.mul_nonneg (by decide) ha
      · exact hb
    · grind
  have he : (1-a)*(1-b)*(1+(a+b)) - (1+a)*(1+b)*(1-(a+b)) = 2*a*b*(a+b) := by grind
  exact (Rat.le_iff_sub_nonneg _ _).mpr (he ▸ h)

-- Finite bucket product inequality, including empty buckets.
def pprod : List Rat → Rat
  | [] => 1
  | a::xs => (1+a) * pprod xs

def mprod : List Rat → Rat
  | [] => 1
  | a::xs => (1-a) * mprod xs

private theorem sum_nonneg (xs : List Rat) (h : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons]
    grind

private theorem mprod_nonneg (xs : List Rat) (h : ∀ a ∈ xs, 0 ≤ a)
    (hs : xs.sum < 1) : 0 ≤ mprod xs := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, 0 ≤ b := fun b hb => h b (by simp [hb])
    have hsum := sum_nonneg xs ht
    simp only [List.sum_cons] at hs
    have hb : xs.sum < 1 := by grind
    have hc : 0 ≤ 1-a := by grind
    exact Rat.mul_nonneg hc (ih ht hb)

theorem bucket_list (xs : List Rat) (h : ∀ a ∈ xs, 0 ≤ a)
    (hs : xs.sum < 1) : pprod xs * (1-xs.sum) ≤ mprod xs * (1+xs.sum) := by
  induction xs with
  | nil => simp [pprod,mprod,Rat.add_zero]; grind
  | cons a xs ih =>
    let b := xs.sum
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    have hb : 0 ≤ b := sum_nonneg xs ht
    have hab : a+b < 1 := hs
    have hb1 : b < 1 := by grind
    have hm := mprod_nonneg xs ht hb1
    have h1 : pprod xs * (1-b) ≤ mprod xs * (1+b) := ih ht hb1
    have hf : 0 ≤ (1+a)*(1-(a+b)) := Rat.mul_nonneg (by grind) (by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_right h1 hf
    have h3 := Rat.mul_le_mul_of_nonneg_left (bucket_two a b ha hb) hm
    have h23 : ((1+a)*pprod xs*(1-(a+b))) * (1-b) ≤
        ((1-a)*mprod xs*(1+(a+b))) * (1-b) := by
      calc
        _ = (pprod xs*(1-b))*((1+a)*(1-(a+b))) := by grind
        _ ≤ (mprod xs*(1+b))*((1+a)*(1-(a+b))) := h2
        _ = mprod xs*((1+a)*(1+b)*(1-(a+b))) := by grind
        _ ≤ mprod xs*((1-a)*(1-b)*(1+(a+b))) := h3
        _ = _ := by grind
    have hp : 0 < 1-b := by grind
    exact Rat.le_of_mul_le_mul_right h23 hp

-- If the entire scaled row weight x satisfies 1+x <= C(1-x),
-- its product ratio is <= C. No lower bound on individual weights.
theorem bucket_cap (xs : List Rat) (C : Rat) (h : ∀ a ∈ xs, 0 ≤ a)
    (hs : xs.sum < 1) (hc : 1+xs.sum ≤ C*(1-xs.sum)) :
    pprod xs ≤ C*mprod xs := by
  have h1 := bucket_list xs h hs
  have hm := mprod_nonneg xs h hs
  have h2 := Rat.mul_le_mul_of_nonneg_left hc hm
  have h3 : pprod xs*(1-xs.sum) ≤ (C*mprod xs)*(1-xs.sum) := by
    calc
      _ ≤ mprod xs*(1+xs.sum) := h1
      _ ≤ mprod xs*(C*(1-xs.sum)) := h2
      _ = _ := by grind
  exact Rat.le_of_mul_le_mul_right h3 (by grind)

-- General weighted decision-tree bound: adaptively changing the available
-- next children does not cost a factor for the state or row choice.
def choices {S : Type} (next : S → List (Nat × S)) : Nat → S → Nat
  | 0, _ => 1
  | n+1, s => ((next s).map fun p => p.1 * choices next n p.2).sum

private theorem sum_le_weighted (K : Nat) (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.2 ≤ K) :
    (xs.map fun p => p.1*p.2).sum ≤ (xs.map Prod.fst).sum * K := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ xs, q.2 ≤ K := fun q hq => h q (by simp [hq])
    simp only [List.map_cons,List.sum_cons,Nat.add_mul]
    exact Nat.add_le_add (Nat.mul_le_mul_left p.1 hp) (ih ht)

theorem adaptive_bound {S : Type} (next : S → List (Nat × S)) (K : Nat)
    (h : ∀ s, ((next s).map Prod.fst).sum ≤ K) (n : Nat) (s : S) :
    choices next n s ≤ K^n := by
  induction n generalizing s with
  | zero => simp [choices]
  | succ n ih =>
    simp only [choices]
    let xs := (next s).map fun p => (p.1,choices next n p.2)
    have hx : ∀ p ∈ xs, p.2 ≤ K^n := by
      intro p hp
      obtain ⟨q,hq,he⟩ := List.mem_map.mp hp
      rw [← he]
      exact ih q.2
    have hh := sum_le_weighted (K^n) xs hx
    simp only [xs,List.map_map,Function.comp_def] at hh
    exact Nat.le_trans hh (by rw [Nat.pow_succ,Nat.mul_comm (K^n) K]; exact Nat.mul_le_mul_right _ (h s))

#print axioms weightedSum_expand
#print axioms greedy_exact
#print axioms bucket_two
#print axioms bucket_list
#print axioms bucket_cap
#print axioms adaptive_bound
end SparseGreedy3
