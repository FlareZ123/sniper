import Std

namespace NaplesMixed6

-- t = 0 leaves an unused slot; t > 0 marks an allowance threshold.
-- A marked slot needs t distinct earlier unused slots for its right block.
def cost (t : Nat) : Nat := if t = 0 then 0 else t + 1

def feasible (h : Nat) : List Nat → Prop
  | [] => True
  | t :: ts => if t = 0 then feasible (h+1) ts
               else t ≤ h ∧ feasible (h-t) ts

def prefixBudget (h : Nat) (ts : List Nat) : Prop :=
  ∀ j ≤ ts.length, ((ts.take j).map cost).sum ≤ h+j

theorem prefix_budget_iff (h : Nat) (ts : List Nat) :
    feasible h ts ↔ prefixBudget h ts := by
  induction ts generalizing h with
  | nil => simp [feasible, prefixBudget]
  | cons t ts ih =>
    unfold prefixBudget
    by_cases hz : t = 0
    · subst t
      simp only [feasible, if_pos rfl]
      rw [ih]
      unfold prefixBudget
      constructor
      · intro H j hj
        cases j with
        | zero => simp
        | succ j =>
          simp only [List.take_succ_cons, List.map_cons, List.sum_cons, show cost 0 = 0 by rfl, Nat.zero_add]
          have hj' : j ≤ ts.length := by simpa using hj
          have hh := H j hj'
          omega
      · intro H j hj
        have hs : j+1 ≤ (0::ts).length := by simpa using hj
        have hh := H (j+1) hs
        simp only [List.take_succ_cons, List.map_cons, List.sum_cons, show cost 0 = 0 by rfl, Nat.zero_add] at hh
        omega
    · simp only [feasible, if_neg hz]
      rw [ih]
      unfold prefixBudget
      constructor
      · rintro ⟨ht,H⟩ j hj
        cases j with
        | zero => simp
        | succ j =>
          simp only [List.take_succ_cons, List.map_cons, List.sum_cons, cost, if_neg hz]
          have hj' : j ≤ ts.length := by simpa using hj
          have hh := H j hj'
          omega
      · intro H
        have h1 := H 1 (by simp)
        simp [cost,hz] at h1
        have ht : t ≤ h := by omega
        refine ⟨ht, ?_⟩
        intro j hj
        have hs : j+1 ≤ (t::ts).length := by simpa using hj
        have hh := H (j+1) hs
        simp only [List.take_succ_cons, List.map_cons, List.sum_cons, cost, if_neg hz] at hh
        omega

-- Real index allocation: returned blocks each contain the current marked
-- index first and its t previously unused indices next; spare indices are
-- returned separately. All values are literal zero-based slot labels.
def allocate (i : Nat) (pool : List Nat) : List Nat → Option (List (List Nat) × List Nat)
  | [] => some ([], pool)
  | t :: ts =>
      if t = 0 then allocate (i+1) (i::pool) ts
      else if t ≤ pool.length then
        match allocate (i+1) (pool.drop t) ts with
        | none => none
        | some (blocks, spare) => some ((i :: pool.take t)::blocks, spare)
      else none

theorem allocation_exists_iff (i : Nat) (pool : List Nat) (ts : List Nat) :
    (∃ bs spare, allocate i pool ts = some (bs,spare)) ↔ feasible pool.length ts := by
  induction ts generalizing i pool with
  | nil => simp [allocate, feasible]
  | cons t ts ih =>
    by_cases hz : t = 0
    · subst t
      simpa [allocate, feasible] using ih (i+1) (i::pool)
    · by_cases ht : t ≤ pool.length
      · simp only [allocate, feasible, if_neg hz, if_pos ht, true_and]
        have h := ih (i+1) (pool.drop t)
        rw [List.length_drop] at h
        cases e : allocate (i+1) (pool.drop t) ts with
        | none => simp [e,ht] at h ⊢; exact h
        | some pair =>
          rcases pair with ⟨bs,spare⟩
          simp [e,ht] at h ⊢
          exact h
      · simp [allocate, feasible, hz, ht]

theorem literal_allocate_iff (i : Nat) (pool : List Nat) (ts : List Nat) :
    (∃ bs spare, allocate i pool ts = some (bs,spare)) ↔ prefixBudget pool.length ts :=
  (allocation_exists_iff i pool ts).trans (prefix_budget_iff pool.length ts)

theorem move_head (i : Nat) (pool tail : List Nat) :
    List.Perm (i::pool++tail) (pool++i::tail) := by
  induction pool with
  | nil => simp
  | cons a pool ih =>
    simp only [List.cons_append]
    exact (List.Perm.swap a i (pool++tail)).trans (List.Perm.cons a ih)

-- Allocation consumes all original labels exactly once, either in one
-- marked block or in the spare list. Permutation, not mere cardinality.
theorem allocation_partition (i : Nat) (pool ts : List Nat) (bs : List (List Nat)) (spare : List Nat)
    (H : allocate i pool ts = some (bs,spare)) :
    List.Perm (bs.flatten ++ spare) (pool ++ List.range' i ts.length) := by
  induction ts generalizing i pool bs spare with
  | nil =>
    simp [allocate] at H
    rcases H with ⟨hbs,hsp⟩
    subst bs
    subst spare
    simp
  | cons t ts ih =>
    by_cases hz : t = 0
    · subst t
      simp only [allocate, if_pos rfl] at H
      have hp := ih (i+1) (i::pool) bs spare H
      simp only [List.length_cons, List.range'_succ, List.cons_append] at hp ⊢
      exact hp.trans (move_head i pool (List.range' (i+1) ts.length))
    · by_cases ht : t ≤ pool.length
      · simp only [allocate, if_neg hz, if_pos ht] at H
        cases e : allocate (i+1) (pool.drop t) ts with
        | none => simp [e] at H
        | some p =>
          rcases p with ⟨bs',spare'⟩
          simp [e] at H
          rcases H with ⟨hbs,hsp⟩
          subst bs
          subst spare
          have hp := ih (i+1) (pool.drop t) bs' spare' e
          simp only [List.flatten_cons, List.append_assoc, List.cons_append, List.length_cons, List.range'_succ]
          have hp' := hp.append_left (pool.take t)
          have heq : pool.take t ++ (pool.drop t ++ List.range' (i+1) ts.length) = pool ++ List.range' (i+1) ts.length := by
            rw [← List.append_assoc, List.take_append_drop]
          rw [heq] at hp' 
          exact (List.Perm.cons i hp').trans (move_head i pool (List.range' (i+1) ts.length))
      · simp [allocate, hz, ht] at H

-- Every marked slot is the maximum of one block of the required size.
def rootSpec (i : Nat) (ts : List Nat) (bs : List (List Nat)) : Prop :=
  match ts with
  | [] => bs = []
  | t::ts => if t=0 then rootSpec (i+1) ts bs
    else ∃ R rest, bs=(i::R)::rest ∧ R.length=t ∧
      (∀ x ∈ R, x<i) ∧ rootSpec (i+1) ts rest

theorem allocation_roots (i : Nat) (pool ts : List Nat) (bs : List (List Nat)) (spare : List Nat)
    (H : allocate i pool ts = some (bs,spare)) (old : ∀ x ∈ pool, x<i) :
    rootSpec i ts bs := by
  induction ts generalizing i pool bs spare with
  | nil =>
    simp [allocate] at H
    simpa [rootSpec] using H.1
  | cons t ts ih =>
    by_cases hz : t=0
    · subst t
      simp only [allocate, if_pos rfl] at H
      simp only [rootSpec, if_pos rfl]
      apply ih _ _ _ _ H
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · omega
      · have := old x hx
        omega
    · by_cases ht : t≤pool.length
      · simp only [allocate, if_neg hz, if_pos ht] at H
        cases e : allocate (i+1) (pool.drop t) ts with
        | none => simp [e] at H
        | some pair =>
          rcases pair with ⟨bs',spare'⟩
          simp [e] at H
          rcases H with ⟨hbs,hsp⟩
          subst bs
          subst spare
          simp only [rootSpec, if_neg hz]
          refine ⟨pool.take t,bs',rfl,List.length_take_of_le ht,?_,?_⟩
          · intro x hx
            exact old x (List.mem_of_mem_take hx)
          · apply ih _ _ _ _ e
            intro x hx
            have := old x (List.mem_of_mem_drop hx)
            omega
      · simp [allocate,hz,ht] at H

-- The literal number of admissible last-car preferences is min(j,p+b).
-- For t>0, the unit increment t-1 to t adds precisely one preference iff
-- the right interval has at least t positions.
theorem last_kernel_increment (j p t : Nat) (ht : 0 < t) (hp : p ≤ j) :
    min j (p+t) - min j (p+(t-1)) = if t ≤ j-p then 1 else 0 := by
  by_cases h : t ≤ j-p
  · simp [h]; omega
  · simp [h]; omega

-- A product of independent last-spine factors has mixed alternating sum
-- equal to the product of their individual increments, in Z.
def signedProducts : List (Int × Int) → List Int
  | [] => [1]
  | (hi,lo)::xs => (signedProducts xs).map (fun v => hi*v) ++
                      (signedProducts xs).map (fun v => -(lo*v))

theorem sum_mul_map (a : Int) (xs : List Int) :
    (xs.map (fun v => a*v)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem sum_neg_mul_map (a : Int) (xs : List Int) :
    (xs.map (fun v => -(a*v))).sum = -(a*xs.sum) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add, Int.neg_add]

theorem cube_factorization (xs : List (Int × Int)) :
    (signedProducts xs).sum = (xs.map (fun p => p.1-p.2)).prod := by
  induction xs with
  | nil => simp [signedProducts]
  | cons x xs ih =>
    rcases x with ⟨hi,lo⟩
    simp only [signedProducts,List.sum_append,sum_mul_map,sum_neg_mul_map,List.map_cons,List.prod_cons,ih]
    rw [Int.sub_mul, Int.sub_eq_add_neg]

#print axioms prefix_budget_iff
#print axioms allocation_exists_iff
#print axioms literal_allocate_iff
#print axioms allocation_partition
#print axioms allocation_roots
#print axioms last_kernel_increment
#print axioms cube_factorization
end NaplesMixed6
