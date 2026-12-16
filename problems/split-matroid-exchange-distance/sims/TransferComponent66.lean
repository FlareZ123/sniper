import Std

namespace TransferComponent66

/-- A row occurrence is recorded as `(row index, actual ground-set label)`. -/
abbrev Occurrence := Nat × Nat

/-- Collapse each occurrence to its transfer-component and actual label. -/
def componentLabel (part : Nat -> Nat) (o : Occurrence) : Occurrence :=
  (part o.1, o.2)

/-- A transfer matching is a permutation after forgetting the individual row
    and retaining only its component and actual label. -/
def ComponentBalanced (part : Nat -> Nat)
    (source target : List Occurrence) : Prop :=
  (source.map (componentLabel part)).Perm
    (target.map (componentLabel part))

/-- Every ground-set label has the same multiplicity on the two sides of each
    transfer component. -/
theorem component_label_multiplicity
    (part : Nat -> Nat) (source target : List Occurrence)
    (h : ComponentBalanced part source target) (c a : Nat) :
    List.count (c, a) (source.map (componentLabel part)) =
      List.count (c, a) (target.map (componentLabel part)) := by
  exact List.Perm.count h (c, a)

theorem sum_sub_plus_length (sizes : List Nat)
    (hpos : forall s, s ∈ sizes -> 1 <= s) :
    (sizes.map (fun s => s - 1)).sum + sizes.length = sizes.sum := by
  induction sizes with
  | nil => simp
  | cons s rest ih =>
      have hs : 1 <= s := hpos s (by simp)
      have hrest : forall t, t ∈ rest -> 1 <= t := by
        intro t ht
        exact hpos t (by simp [ht])
      have hr := ih hrest
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega

theorem sum_map_mul {alpha : Type} (xs : List alpha) (f : alpha -> Nat) (c : Nat) :
    (xs.map (fun x => c * f x)).sum = c * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x rest ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [ih, Nat.mul_add]

/-- Concatenating local paths of cost at most 3(s-1) over a nonempty
    partition stays within the global 3(k-1) budget. -/
theorem sum_component_budget (sizes : List Nat) (k : Nat)
    (hsum : sizes.sum = k)
    (hpos : forall s, s ∈ sizes -> 1 <= s)
    (hnonempty : sizes != []) :
    (sizes.map (fun s => 3 * (s - 1))).sum <= 3 * (k - 1) := by
  have hsub := sum_sub_plus_length sizes hpos
  have hlen : 1 <= sizes.length := by
    cases sizes with
    | nil => simp at hnonempty
    | cons s rest => simp
  have hsuble : (sizes.map (fun s => s - 1)).sum <= k - 1 := by
    rw [hsum] at hsub
    omega
  calc
    (sizes.map (fun s => 3 * (s - 1))).sum
        = 3 * (sizes.map (fun s => s - 1)).sum := by
            exact sum_map_mul sizes (fun s => s - 1) 3
    _ <= 3 * (k - 1) := Nat.mul_le_mul_left 3 hsuble

/-- Local path lengths concatenate additively and are bounded by their
    component budgets. -/
theorem sum_pair_costs_le_local_budget (components : List (Nat × Nat))
    (hpos : forall p, p ∈ components -> 1 <= p.1)
    (hlocal : forall p, p ∈ components -> p.2 <= 3 * (p.1 - 1)) :
    (components.map Prod.snd).sum <=
      3 * (components.map (fun p => p.1 - 1)).sum := by
  have haux : forall xs : List (Nat × Nat),
      (forall p, p ∈ xs -> 1 <= p.1) ->
      (forall p, p ∈ xs -> p.2 <= 3 * (p.1 - 1)) ->
      (xs.map Prod.snd).sum <= 3 * (xs.map (fun p => p.1 - 1)).sum := by
    intro xs
    induction xs with
    | nil => intro _ _; simp
    | cons p rest ih =>
        intro hp hl
        have hp1 : 1 <= p.1 := hp p (by simp)
        have hp2 : p.2 <= 3 * (p.1 - 1) := hl p (by simp)
        have hpr : forall q, q ∈ rest -> 1 <= q.1 := by
          intro q hq
          exact hp q (by simp [hq])
        have hlr : forall q, q ∈ rest -> q.2 <= 3 * (q.1 - 1) := by
          intro q hq
          exact hl q (by simp [hq])
        have hr := ih hpr hlr
        simp only [List.map_cons, List.sum_cons]
        omega
  exact haux components hpos hlocal

/-- Full componentwise cost gluing. The first coordinate is component size;
    the second is the cost of the local exchange path. -/
theorem sum_component_costs (components : List (Nat × Nat)) (k : Nat)
    (hsum : (components.map Prod.fst).sum = k)
    (hpos : forall p, p ∈ components -> 1 <= p.1)
    (hlocal : forall p, p ∈ components -> p.2 <= 3 * (p.1 - 1))
    (hnonempty : components != []) :
    (components.map Prod.snd).sum <= 3 * (k - 1) := by
  have hlocalSum := sum_pair_costs_le_local_budget components hpos hlocal
  have hparts : (components.map Prod.fst) != [] := by
    cases components with
    | nil => simp at hnonempty
    | cons p rest => simp
  have hpos' : forall s, s ∈ components.map Prod.fst -> 1 <= s := by
    intro s hs
    rcases List.mem_map.mp hs with ⟨p, hp, hps⟩
    simpa [hps] using hpos p hp
  have hbudget := sum_component_budget (components.map Prod.fst) k hsum hpos' hparts
  have hbudget2 : (components.map (fun p => 3 * (p.1 - 1))).sum <= 3 * (k - 1) := by
    simpa [List.map_map, Function.comp_def] using hbudget
  have hbudget' : 3 * (components.map (fun p => p.1 - 1)).sum <= 3 * (k - 1) := by
    rw [← sum_map_mul components (fun p => p.1 - 1) 3]
    exact hbudget2
  exact Nat.le_trans hlocalSum hbudget'

#print axioms component_label_multiplicity
#print axioms sum_sub_plus_length
#print axioms sum_map_mul
#print axioms sum_component_budget
#print axioms sum_pair_costs_le_local_budget
#print axioms sum_component_costs

end TransferComponent66
