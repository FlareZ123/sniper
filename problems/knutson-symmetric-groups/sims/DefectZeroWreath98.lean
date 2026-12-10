import Std

/-! Cost-filtered tensor expansion. The character-theoretic construction
uses a telescoping list of normalized common inverse envelopes at each
coordinate. This file checks the all-length finite expansion, rather than
assuming that a truncated symmetric tensor still vanishes. The numerical
specialization is to rational coefficients; the manuscript proves the
same elementary expansion over the complex numbers. -/
namespace DefectZeroWreath98

structure Term where
  cost : Nat
  value : Rat
  deriving Repr

def combine (a b : Term) : Term := ⟨a.cost+b.cost, a.value*b.value⟩

def expand : List (List Term) → List Term
  | [] => [⟨0, 1⟩]
  | row::rows => row.flatMap fun a => (expand rows).map (combine a)

def eval (l : List Term) : Rat := (l.map Term.value).sum

def rowBound (row : List Term) (b : Nat) : Prop :=
  ∀ t ∈ row, t.value ≠ 0 → t.cost ≤ b

def bounded : List (List Term) → List Nat → Prop
  | [], [] => True
  | r::rs, b::bs => rowBound r b ∧ bounded rs bs
  | _, _ => False

theorem sum_mul_left (a : Rat) (l : List Rat) :
    (l.map (a*·)).sum = a*l.sum := by
  induction l with
  | nil => simp [Rat.mul_zero]
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih,Rat.mul_add]

theorem eval_scaled (a : Term) (l : List Term) :
    eval (l.map (combine a)) = a.value*eval l := by
  unfold eval
  rw [List.map_map]
  change ((l.map (fun x => a.value*x.value)).sum) = a.value*(l.map Term.value).sum
  rw [← sum_mul_left]
  simp [List.map_map,Function.comp_def]

theorem eval_append (l m : List Term) : eval (l++m) = eval l+eval m := by
  simp [eval,List.sum_append]

theorem eval_flatMap (l m : List Term) :
    eval (l.flatMap fun a => m.map (combine a)) = eval l*eval m := by
  induction l with
  | nil => simp [eval,Rat.zero_mul]
  | cons a l ih =>
    simp only [List.flatMap_cons,eval_append,eval_scaled,ih]
    change a.value*eval m+eval l*eval m = (a.value+eval l)*eval m
    exact (Rat.add_mul ..).symm

theorem expansion_identity (rows : List (List Term)) :
    eval (expand rows) = (rows.map eval).prod := by
  induction rows with
  | nil => simp [expand,eval,Rat.add_zero]
  | cons row rows ih => simp [expand,eval_flatMap,ih]

theorem cost_bound (rows : List (List Term)) (bs : List Nat)
    (hb : bounded rows bs) (t : Term) (ht : t ∈ expand rows)
    (hv : t.value ≠ 0) : t.cost ≤ bs.sum := by
  induction rows generalizing bs t with
  | nil =>
    cases bs with
    | nil =>
      simp [expand] at ht
      subst t
      simp
    | cons b bs => simp [bounded] at hb
  | cons row rows ih =>
    cases bs with
    | nil => simp [bounded] at hb
    | cons b bs =>
      have hr : rowBound row b ∧ bounded rows bs := hb
      simp only [expand,List.mem_flatMap,List.mem_map] at ht
      obtain ⟨a,ha,c,hc,rfl⟩ := ht
      have hva : a.value ≠ 0 := by
        intro he; apply hv; simp [combine,he,Rat.zero_mul]
      have hvc : c.value ≠ 0 := by
        intro he; apply hv; simp [combine,he,Rat.mul_zero]
      have h1 := hr.1 a ha hva
      have h2 := ih bs hr.2 c hc hvc
      simp [combine]; omega

theorem discard_zero (l : List Term) (b : Nat)
    (hb : ∀ t ∈ l, t.value ≠ 0 → t.cost ≤ b) :
    eval (l.filter fun t => t.cost ≤ b) = eval l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ht := ih (fun t ht => hb t (by simp [ht]))
    by_cases h : a.cost ≤ b
    · simp [eval,h] at ht ⊢
      rw [ht]
    · have hzero : a.value = 0 := by
        by_cases hn : a.value = 0
        · exact hn
        · exact False.elim (h (hb a (by simp) hn))
      simp [eval,h,hzero,Rat.zero_add] at ht ⊢
      exact ht

theorem truncated_tensor (rows : List (List Term)) (bs : List Nat)
    (hb : bounded rows bs) :
    eval ((expand rows).filter fun t => t.cost ≤ bs.sum) = (rows.map eval).prod := by
  rw [discard_zero _ _ (fun t ht hv => cost_bound rows bs hb t ht hv), expansion_identity]

theorem product_zero_at_row (rows : List (List Term)) (r : List Term)
    (hr : r ∈ rows) (hz : eval r = 0) : (rows.map eval).prod = 0 := by
  induction rows with
  | nil => simp at hr
  | cons a l ih =>
    simp only [List.mem_cons] at hr
    simp only [List.map_cons,List.prod_cons]
    rcases hr with h | h
    · subst r; rw [hz,Rat.zero_mul]
    · rw [ih h,Rat.mul_zero]

theorem truncated_vanish (rows : List (List Term)) (bs : List Nat)
    (hb : bounded rows bs) (r : List Term) (hr : r ∈ rows) (hz : eval r = 0) :
    eval ((expand rows).filter fun t => t.cost ≤ bs.sum) = 0 := by
  rw [truncated_tensor rows bs hb,product_zero_at_row rows r hr hz]

-- Each envelope is represented by (cost, normalized value). Differences
-- telescope, retaining the current envelope's cost.
def differences (prev : Rat) : List Term → List Term
  | [] => []
  | a::as => ⟨a.cost,a.value-prev⟩ :: differences a.value as

def lastValue (prev : Rat) : List Term → Rat
  | [] => prev
  | a::as => lastValue a.value as

theorem diff_sum (prev : Rat) (l : List Term) :
    eval (differences prev l) = lastValue prev l - prev := by
  induction l generalizing prev with
  | nil => simp [differences,eval,lastValue,Rat.sub_self]
  | cons a l ih =>
    change a.value-prev + eval (differences a.value l) = lastValue a.value l-prev
    rw [ih]
    rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
    calc
      a.value + -prev + (lastValue a.value l + -a.value) =
          lastValue a.value l + -prev + (a.value + -a.value) := by ac_rfl
      _ = _ := by rw [Rat.add_neg_cancel,Rat.add_zero]

theorem diff_append (prev : Rat) (l m : List Term) :
    differences prev (l++m) = differences prev l ++
      differences (lastValue prev l) m := by
  induction l generalizing prev with
  | nil => rfl
  | cons a l ih => simp [differences,lastValue,ih]

theorem diff_zero (l : List Term) (hz : ∀ t ∈ l, t.value = 0) :
    ∀ t ∈ differences 0 l, t.value = 0 := by
  induction l with
  | nil => simp [differences]
  | cons a l ih =>
    have ha := hz a (by simp)
    have hl := ih (fun t ht => hz t (by simp [ht]))
    intro t ht
    simp only [differences,List.mem_cons] at ht
    rcases ht with h|h
    · subst t; simp [ha,Rat.sub_self]
    · rw [ha] at h; exact hl t h

theorem diff_bound (prev : Rat) (l : List Term) (b : Nat)
    (hb : ∀ t ∈ l, t.cost ≤ b) : rowBound (differences prev l) b := by
  induction l generalizing prev with
  | nil => simp [differences,rowBound]
  | cons a l ih =>
    intro t ht hv
    simp only [differences,List.mem_cons] at ht
    rcases ht with h|h
    · subst t; exact hb a (by simp)
    · exact ih a.value (fun t ht => hb t (by simp [ht])) t h hv

-- At a supported nonidentity coordinate: prefix ends at a vanishing
-- matched envelope, and every later envelope also vanishes.
theorem matched_row (pre suf : List Term) (b : Nat)
    (hb : ∀ t ∈ pre, t.cost ≤ b)
    (he : lastValue 0 pre = 0)
    (hz : ∀ t ∈ suf, t.value = 0) :
    rowBound (differences 0 (pre++suf)) b := by
  rw [diff_append,he]
  intro t ht hv
  rw [List.mem_append] at ht
  rcases ht with h|h
  · exact diff_bound 0 pre b hb t h hv
  · exact False.elim (hv (diff_zero suf hz t h))

-- At identity all normalized envelopes equal 1, so only the first
-- (least-cost) term can contribute.
theorem diff_one (l : List Term) (hz : ∀ t ∈ l, t.value = 1) :
    ∀ t ∈ differences 1 l, t.value = 0 := by
  induction l with
  | nil => simp [differences]
  | cons a l ih =>
    have ha := hz a (by simp)
    have hl := ih (fun t ht => hz t (by simp [ht]))
    intro t ht
    simp only [differences,List.mem_cons] at ht
    rcases ht with h|h
    · subst t; simp [ha,Rat.sub_self]
    · rw [ha] at h; exact hl t h

theorem identity_row (a : Term) (l : List Term) (b : Nat)
    (ha : a.value = 1) (hb : a.cost ≤ b)
    (hl : ∀ t ∈ l, t.value = 1) : rowBound (differences 0 (a::l)) b := by
  intro t ht hv
  simp only [differences,List.mem_cons] at ht
  rcases ht with h|h
  · subst t; exact hb
  · rw [ha] at h; exact False.elim (hv (diff_one l hl t h))

-- Wreath cycles of length r incur r times the cost of the selected
-- envelope. The value is supplied by the cycle trace, independently of r.
def weightedRow (r : Nat) (l : List Term) : List Term :=
  l.map fun t => ⟨r*t.cost,t.value⟩

theorem weighted_row_bound (r b : Nat) (l : List Term) (hb : rowBound l b) :
    rowBound (weightedRow r l) (r*b) := by
  intro t ht hv
  simp only [weightedRow,List.mem_map] at ht
  obtain ⟨u,hu,rfl⟩ := ht
  exact Nat.mul_le_mul_left r (hb u hu hv)

def weightedRows : List (Nat × List Term) → List (List Term)
  | [] => []
  | (r,l)::ls => weightedRow r l :: weightedRows ls

def weightedBounds : List (Nat × Nat) → List Nat
  | [] => []
  | (r,b)::bs => r*b :: weightedBounds bs

def weightedCompatible : List (Nat × List Term) → List (Nat × Nat) → Prop
  | [], [] => True
  | (r,l)::ls, (s,b)::bs => r=s ∧ rowBound l b ∧ weightedCompatible ls bs
  | _, _ => False

theorem weighted_compatible (ls : List (Nat × List Term)) (bs : List (Nat × Nat))
    (h : weightedCompatible ls bs) : bounded (weightedRows ls) (weightedBounds bs) := by
  induction ls generalizing bs with
  | nil => cases bs <;> simp [weightedCompatible,weightedRows,weightedBounds,bounded] at h ⊢
  | cons a ls ih =>
    cases bs with
    | nil => simp [weightedCompatible] at h
    | cons b bs =>
      obtain ⟨r,l⟩ := a
      obtain ⟨s,b⟩ := b
      obtain ⟨he,hrow,hs⟩ := h
      subst s
      exact ⟨weighted_row_bound r b l hrow, ih bs hs⟩

theorem truncated_cycle_tensor (ls : List (Nat × List Term)) (bs : List (Nat × Nat))
    (h : weightedCompatible ls bs) :
    eval ((expand (weightedRows ls)).filter fun t => t.cost ≤ (weightedBounds bs).sum) =
      ((weightedRows ls).map eval).prod :=
  truncated_tensor _ _ (weighted_compatible ls bs h)

-- Combine the permutation and base filtrations with an enlarged budget.
theorem convolution_truncation (u v : List Term) (a b C : Nat)
    (hu : rowBound u a) (hv : rowBound v b) (hC : a+b ≤ C) :
    eval ((expand [u,v]).filter fun t => t.cost ≤ C) = eval u * eval v := by
  have hb : bounded [u,v] [a,b] := ⟨hu,hv,True.intro⟩
  have he := discard_zero (expand [u,v]) C (fun t ht hz => by
    have ht' := cost_bound [u,v] [a,b] hb t ht hz
    simp at ht'
    omega)
  rw [he,expansion_identity]
  simp [Rat.mul_one]

-- If a costed term contributes to the filtered sum, multiplication by
-- p^budget clears its displayed power-of-p denominator (exact identity).
theorem clear_power (p : Nat) (budget cost : Nat) (h : cost ≤ budget) :
    p^cost * p^(budget-cost) = p^budget := by
  rw [← Nat.pow_add]; congr 1; omega

#print axioms expansion_identity
#print axioms cost_bound
#print axioms discard_zero
#print axioms truncated_tensor
#print axioms truncated_vanish
#print axioms clear_power
#print axioms diff_sum
#print axioms matched_row
#print axioms identity_row
#print axioms weighted_row_bound
#print axioms truncated_cycle_tensor
#print axioms convolution_truncation
end DefectZeroWreath98
