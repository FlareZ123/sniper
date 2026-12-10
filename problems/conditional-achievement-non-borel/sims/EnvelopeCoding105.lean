import Std

namespace EnvelopeCoding105

/-- Finite allocation to nonnegative capacities, without overfilling a slot. -/
inductive Fits : List Rat → List Rat → Prop where
  | nil : Fits [] []
  | cons {a c : Rat} {as cs : List Rat} (ha : 0 ≤ a) (hc : a ≤ c)
      (ht : Fits as cs) : Fits (a :: as) (c :: cs)

def allocate (t : Rat) : List Rat → List Rat
  | [] => []
  | c :: cs => min t c :: allocate (t - min t c) cs

theorem nonnegative_sum (cs : List Rat) (h : ∀ c ∈ cs, 0 ≤ c) : 0 ≤ cs.sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc := h c (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons]
    grind

theorem allocate_correct (cs : List Rat) (t : Rat) (ht : 0 ≤ t)
    (hc : ∀ c ∈ cs, 0 ≤ c) :
    Fits (allocate t cs) cs ∧ (allocate t cs).sum = min t cs.sum := by
  induction cs generalizing t with
  | nil =>
    constructor
    · exact Fits.nil
    · simp [allocate, Rat.min_def]; grind
  | cons c cs ih =>
    have hp := hc c (by simp)
    have hs := nonnegative_sum cs (fun x hx => hc x (by simp [hx]))
    have htail : ∀ x ∈ cs, 0 ≤ x := fun x hx => hc x (by simp [hx])
    by_cases h : t ≤ c
    · have hmin : min t c = t := by simp [Rat.min_def, h]
      have hz := ih 0 (by decide) htail
      have hd : t - t = 0 := by grind
      simp only [allocate, hmin, hd, List.sum_cons]
      constructor
      · exact Fits.cons ht h hz.1
      · rw [hz.2, Rat.min_def, ite_eq_left hs, Rat.min_def]
        split <;> grind
    · have hmin : min t c = c := by simp [Rat.min_def, h]
      have hd : 0 ≤ t - c := by grind
      have hz := ih (t-c) hd htail
      simp only [allocate, hmin, List.sum_cons]
      constructor
      · exact Fits.cons hp (by grind) hz.1
      · rw [hz.2, Rat.min_def, Rat.min_def]
        split <;> split <;> grind

theorem allocate_exact (cs : List Rat) (t : Rat) (ht : 0 ≤ t)
    (hc : ∀ c ∈ cs, 0 ≤ c) (hs : t ≤ cs.sum) :
    Fits (allocate t cs) cs ∧ (allocate t cs).sum = t := by
  have h := allocate_correct cs t ht hc
  rw [Rat.min_def, ite_eq_left hs] at h
  exact h

/-- Given a nonnegative slot choice and its binary complement, exactly one is selected. -/
theorem exclusive_choice (a z : Nat) (ha : a ≤ 1) (_hz : z ≤ 1)
    (h : a+z=1) : (a=1 ∧ z=0) ∨ (a=0 ∧ z=1) := by omega

theorem copy_choice (a z rep : Nat) (ha : a ≤ 1) (_hz : z ≤ 1)
    (h : a+z=1) (heq : z=rep) : a = 1-rep ∧ z=rep := by omega

/-- For nonnegative budgets with sum t, all copies selected yields t; none yields zero. -/
theorem all_or_none (parts : List Rat) (z : Rat) (hz : z=0 ∨ z=1) :
    (parts.map (fun q => z*q)).sum = z * parts.sum := by
  induction parts with
  | nil => simp
  | cons a as ih =>
    rcases hz with h | h
    · have htail := ih; rw [h] at htail
      simp [h] at htail ⊢
      grind
    · simp [h]

/-- If the leading row is +w and the signed tail has magnitude <= w/3,
    the encoded rational column is strictly positive and fits the horizontal budget. -/
theorem positive_column_budget (w tail r : Rat) (hw : 0 < w)
    (ht1 : -(w/3) ≤ tail) (ht2 : tail ≤ w/3) (hr : w ≤ r/4) :
    0 < w+tail ∧ w+tail ≤ r/3 := by grind

theorem pair_budget (h b r : Rat) (hh : 0 ≤ h) (_hb : 0 ≤ b)
    (h1 : h ≤ r/3) (h2 : b ≤ r/2) : h+b ≤ r := by grind

/-- Vertical increments of an unsmoothed nonincreasing floor telescope and have
    total variation <=2 including initial 1. -/
def floorPartial (g : Nat → Rat) : Nat → Rat
  | 0 => g 0
  | n+1 => floorPartial g n + (g (n+1)-g n)

def variation (g : Nat → Rat) : Nat → Rat
  | 0 => g 0
  | n+1 => variation g n + (g n-g (n+1))

theorem floor_telescopes (g : Nat → Rat) (n : Nat) : floorPartial g n = g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [floorPartial, ih]; grind

theorem floor_variation (g : Nat → Rat) (h0 : g 0=1)
    (hg : ∀ n, 0 ≤ g n) (n : Nat) :
    variation g n = 2-g n ∧ variation g n ≤ 2 := by
  induction n with
  | zero => simp [variation,h0]; grind
  | succ n ih =>
    have h := hg (n+1)
    simp only [variation,ih.1]
    grind

/-- A common off selector makes all the on selectors identical, even for
    unequal-length compensated groups. -/
theorem common_off (a : Nat) (zs : List Nat) (ha : a ≤ 1)
    (h : ∀ z ∈ zs, a+z=1) : ∀ z ∈ zs, z=1-a := by
  intro z hz
  have he := h z hz
  omega

theorem fits_nonnegative {xs cs : List Rat} (h : Fits xs cs) :
    ∀ x ∈ xs, 0 ≤ x := by
  induction h with
  | nil => simp
  | cons ha hc ht ih =>
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · rw [he]; exact ha
    · exact ih x hm

/-- Actual absolute values of nonnegative allocations. -/
theorem abs_map_nonnegative (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    xs.map Rat.abs = xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [Rat.abs_of_nonneg hx,ht]

theorem negated_sum (xs : List Rat) :
    (xs.map (fun x => -x)).sum = -xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem abs_map_negated (xs : List Rat) :
    (xs.map (fun x => -x)).map Rat.abs = xs.map Rat.abs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [Rat.abs_neg, ih]

/-- A signed increment can be distributed with exact sum and no extra variation. -/
theorem signed_allocation (cs : List Rat) (b : Rat)
    (hc : ∀ c ∈ cs, 0 ≤ c) (hs : b.abs ≤ cs.sum) :
    ∃ qs : List Rat, Fits (qs.map Rat.abs) cs ∧ qs.sum = b ∧
      (qs.map Rat.abs).sum = b.abs := by
  have hb : 0 ≤ b.abs := by
    by_cases h : 0 ≤ b
    · simpa [Rat.abs_of_nonneg h] using h
    · have h' : b ≤ 0 := by grind
      rw [Rat.abs_of_nonpos h']; grind
  have h := allocate_exact cs b.abs hb hc hs
  have he := abs_map_nonnegative (allocate b.abs cs) (fits_nonnegative h.1)
  by_cases hp : 0 ≤ b
  · refine ⟨allocate b.abs cs, ?_, ?_, ?_⟩
    · rw [he]; exact h.1
    · rw [h.2, Rat.abs_of_nonneg hp]
    · rw [he]; exact h.2
  · have hn : b ≤ 0 := by grind
    refine ⟨(allocate b.abs cs).map (fun x => -x), ?_, ?_, ?_⟩
    · rw [abs_map_negated,he]; exact h.1
    · rw [negated_sum,h.2,Rat.abs_of_nonpos hn]; grind
    · rw [abs_map_negated,he]; exact h.2

/-- Prefix mass in a nonnegative block cannot exceed the total mass. -/
theorem prefix_budget (pre post : List Rat) (q : Rat)
    (hp : ∀ x ∈ pre, 0 ≤ x) (ht : ∀ x ∈ post, 0 ≤ x)
    (hs : (pre++post).sum = q) : 0 ≤ pre.sum ∧ pre.sum ≤ q := by
  have h0 := nonnegative_sum pre hp
  have h1 := nonnegative_sum post ht
  rw [List.sum_append] at hs
  grind

/-- Every partial sum during a compensated group stays within its allocated
    mass, including a partial sum in the second, opposite-sign group. -/
theorem compensated_excursion (on done waiting : List Rat) (q : Rat)
    (hd : ∀ x ∈ done, 0 ≤ x) (hw : ∀ x ∈ waiting, 0 ≤ x)
    (h1 : on.sum = q) (h2 : (done++waiting).sum = q) :
    0 ≤ on.sum - done.sum ∧ on.sum - done.sum ≤ q := by
  have h := prefix_budget done waiting q hd hw h2
  grind

theorem compensated_total (on dummy : List Rat) (q : Rat)
    (h1 : on.sum = q) (h2 : dummy.sum = q) :
    on.sum + (dummy.map (fun x => -x)).sum = 0 := by
  rw [negated_sum,h1,h2]; grind

/-- Prefix capacities at an arbitrary starting slot. -/
def capList (c : Nat → Rat) : Nat → Nat → List Rat
  | _, 0 => []
  | a, n+1 => c a :: capList c (a+1) n

theorem capList_append (c : Nat → Rat) (a n m : Nat) :
    capList c a (n+m) = capList c a n ++ capList c (a+n) m := by
  induction n generalizing a with
  | zero => simp [capList]
  | succ n ih =>
    have e : n+1+m = n+m+1 := by omega
    have e' : a+1+n = a+(n+1) := by omega
    rw [e,capList,capList,ih,e']; rfl

theorem capList_nonnegative (c : Nat → Rat) (h : ∀ k, 0 ≤ c k)
    (a n : Nat) : ∀ x ∈ capList c a n, 0 ≤ x := by
  induction n generalizing a with
  | zero => simp [capList]
  | succ n ih =>
    intro x hx
    simp only [capList, List.mem_cons] at hx
    rcases hx with he | ht
    · rw [he]; exact h a
    · exact ih (a+1) x ht

theorem capList_mono (c : Nat → Rat) (h : ∀ k, 0 ≤ c k)
    (a n m : Nat) : (capList c a n).sum ≤ (capList c a (n+m)).sum := by
  rw [capList_append,List.sum_append]
  have hs := nonnegative_sum (capList c (a+n) m) (capList_nonnegative c h (a+n) m)
  grind

/-- Removing finitely many slots preserves unbounded nonnegative capacity;
    every target is attained by a finite exact greedy allocation on that tail. -/
theorem unbounded_tail_allocation (c : Nat → Rat) (h : ∀ k, 0 ≤ c k)
    (hunb : ∀ q : Rat, ∃ n : Nat, q ≤ (capList c 0 n).sum)
    (a : Nat) (q : Rat) (hq : 0 ≤ q) :
    ∃ n : Nat, Fits (allocate q (capList c a n)) (capList c a n) ∧
      (allocate q (capList c a n)).sum = q := by
  obtain ⟨n,hn⟩ := hunb (q + (capList c 0 a).sum)
  have hm := capList_mono c h 0 n a
  rw [Nat.add_comm n a, capList_append, List.sum_append, Nat.zero_add] at hm
  have hs : q ≤ (capList c a n).sum := by grind
  exact ⟨n,allocate_exact (capList c a n) q hq (capList_nonnegative c h a n) hs⟩

#print axioms allocate_correct
#print axioms allocate_exact
#print axioms exclusive_choice
#print axioms copy_choice
#print axioms all_or_none
#print axioms positive_column_budget
#print axioms pair_budget
#print axioms floor_telescopes
#print axioms floor_variation
#print axioms common_off
#print axioms signed_allocation
#print axioms prefix_budget
#print axioms compensated_excursion
#print axioms compensated_total
#print axioms unbounded_tail_allocation

end EnvelopeCoding105
