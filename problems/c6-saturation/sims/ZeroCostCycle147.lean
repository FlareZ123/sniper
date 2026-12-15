import Std
set_option autoImplicit false
namespace ZeroCostCycle147

theorem countP_unique_of_nodup
    {α : Type} [DecidableEq α] (P : α → Bool) (a : α)
    (l : List α) (hnd : l.Nodup) (ha : a ∈ l)
    (hP : ∀ x, x ∈ l → (P x = true ↔ x = a)) :
    List.countP P l = 1 := by
  induction l with
  | nil => simp at ha
  | cons x xs ih =>
      have hnd' := List.nodup_cons.mp hnd
      have hnot : x ∉ xs := hnd'.1
      have hxs : xs.Nodup := hnd'.2
      by_cases hxa : x = a
      · subst x
        have hzero : List.countP P xs = 0 := by
          apply List.countP_eq_zero.mpr
          intro y hy hPy
          have hya : y = a := (hP y (by simp [hy])).mp hPy
          subst y
          exact hnot hy
        have hhead : P a = true := (hP a (by simp)).2 rfl
        simp [hzero, hhead]
      · have ha' : a ∈ xs := by
          rcases List.mem_cons.mp ha with h | h
          · exact (hxa h.symm).elim
          · exact h
        have hP' : ∀ y, y ∈ xs → (P y = true ↔ y = a) := by
          intro y hy
          exact hP y (by simp [hy])
        have hzero : P x = false := by
          have hiff := hP x (by simp)
          cases hp : P x with
          | false => rfl
          | true => exact (hxa (hiff.mp hp)).elim
        simp [hzero, ih hxs ha' hP']

/-- Cycles with private edges are linearly independent over F_2:
no nonempty subfamily has every edge occurring an even number of times. -/
theorem private_edge_cycles_independent
    {E : Type} [DecidableEq E] {n : Nat}
    (cycles : Fin n → List E) (privateEdge : Fin n → E)
    (hself : ∀ i, privateEdge i ∈ cycles i)
    (hunique : ∀ i j, privateEdge i ∈ cycles j → i = j)
    (I : List (Fin n)) (hI : I.Nodup)
    (heven : ∀ e : E, List.countP (fun i => decide (e ∈ cycles i)) I % 2 = 0) :
    I = [] := by
  cases I with
  | nil => rfl
  | cons i rest =>
      have hi : i ∈ i :: rest := by simp
      have hP : ∀ j, j ∈ i :: rest →
          (decide (privateEdge i ∈ cycles j) = true ↔ j = i) := by
        intro j hj
        constructor
        · intro hmem
          exact (hunique i j (of_decide_eq_true hmem)).symm
        · intro hji
          subst j
          exact of_decide_eq_true (by simp [hself i])
      have hcount : List.countP (fun j => decide (privateEdge i ∈ cycles j)) (i :: rest) = 1 :=
        countP_unique_of_nodup _ i (i :: rest) hI hi hP
      have hp := heven (privateEdge i)
      rw [hcount] at hp
      omega

/-- Relative version: if each cycle has a private edge outside the old edge
    set, then no nonempty subfamily can have its symmetric difference
    contained in the old edge set. This is independence modulo the old cycle
    space, and yields a lower bound on the cycle-rank increment. -/
theorem private_new_edge_cycles_independent_mod_old
    {E : Type} [DecidableEq E] {n : Nat}
    (cycles : Fin n → List E) (privateNewEdge : Fin n → E)
    (isOld : E → Bool)
    (hself : ∀ i, privateNewEdge i ∈ cycles i)
    (hnew : ∀ i, isOld (privateNewEdge i) = false)
    (hunique : ∀ i j, privateNewEdge i ∈ cycles j → i = j)
    (I : List (Fin n)) (hI : I.Nodup)
    (hevenNew : ∀ e : E, isOld e = false →
      List.countP (fun i => decide (e ∈ cycles i)) I % 2 = 0) :
    I = [] := by
  cases I with
  | nil => rfl
  | cons i rest =>
      have hi : i ∈ i :: rest := by simp
      have hP : ∀ j, j ∈ i :: rest →
          (decide (privateNewEdge i ∈ cycles j) = true ↔ j = i) := by
        intro j hj
        constructor
        · intro hmem
          exact (hunique i j (of_decide_eq_true hmem)).symm
        · intro hji
          subst j
          exact of_decide_eq_true (by simp [hself i])
      have hcount : List.countP (fun j => decide (privateNewEdge i ∈ cycles j)) (i :: rest) = 1 :=
        countP_unique_of_nodup _ i (i :: rest) hI hi hP
      have hp := hevenNew (privateNewEdge i) (hnew i)
      rw [hcount] at hp
      omega

inductive PortGraphEdge (n m : Nat) where
  | port : Fin n → Fin m → PortGraphEdge n m
  | bb : Fin m → Fin m → PortGraphEdge n m
  | marked : Fin n → Fin n → PortGraphEdge n m
  deriving DecidableEq

def fourCycle {n m : Nat} (a b : Fin n) (u v : Fin m) : List (PortGraphEdge n m) :=
  [.port a u, .bb u v, .port b v, .marked a b]

def PairwiseDistinct4 {n : Nat} (a b c d : Fin n) : Prop :=
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

def NoOldSixCycle {n m : Nat} (present : PortGraphEdge n m → Prop) : Prop :=
  ∀ a b c d : Fin n, ∀ u v : Fin m,
    PairwiseDistinct4 a b c d → u ≠ v →
    ¬ (present (.port a u) ∧ present (.marked a b) ∧ present (.port b v) ∧
       present (.port d v) ∧ present (.marked c d) ∧ present (.port c u))

/-- Distinct marked pairs cannot share a BB support edge in a C6-free old
    port/marked graph: the two four-cycles would leave an old six-cycle. -/
theorem distinct_group_supports_have_private_bb_edges
    {n m : Nat} (present : PortGraphEdge n m → Prop)
    (hNoC6 : NoOldSixCycle present)
    (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hdisjoint : ∀ i j, i ≠ j → PairwiseDistinct4 (a i) (b i) (a j) (b j))
    (huv : ∀ i, u i ≠ v i)
    (hcycles : ∀ i e, e ∈ fourCycle (a i) (b i) (u i) (v i) → present e) :
    ∀ i j, PortGraphEdge.bb (u i) (v i) ∈ fourCycle (a j) (b j) (u j) (v j) → i = j := by
  intro i j hmem
  by_cases hij : i = j
  · exact hij
  · have horient : u i = u j ∧ v i = v j := by
      simp [fourCycle] at hmem
      exact hmem
    rcases hdisjoint i j hij with ⟨hab, hac, had, hbc, hbd, hcd⟩
    have hp := hNoC6 (a i) (b i) (a j) (b j) (u i) (v i)
      ⟨hab, hac, had, hbc, hbd, hcd⟩ (huv i)
    have hPresent :
        present (.port (a i) (u i)) ∧ present (.marked (a i) (b i)) ∧
        present (.port (b i) (v i)) ∧ present (.port (b j) (v i)) ∧
        present (.marked (a j) (b j)) ∧ present (.port (a j) (u i)) := by
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · rw [horient.2]
        exact hcycles j _ (by simp [fourCycle])
      constructor
      · exact hcycles j _ (by simp [fourCycle])
      · rw [horient.1]
        exact hcycles j _ (by simp [fourCycle])
    exact (hp hPresent).elim

theorem fourCycle_nodup {n m : Nat} {a b : Fin n} {u v : Fin m}
    (hab : a ≠ b) (huv : u ≠ v) :
    (fourCycle a b u v).Nodup := by
  simp [fourCycle, hab, huv]

theorem four_cycle_has_private_marked_edge
    {n m : Nat} (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hpair : ∀ i j, a i = a j → b i = b j → i = j) :
    ∀ i j, PortGraphEdge.marked (a i) (b i) ∈ fourCycle (a j) (b j) (u j) (v j) → i = j := by
  intro i j h
  simp [fourCycle] at h
  exact hpair i j h.1 h.2

def isOldPortOrMarked {n m : Nat} : PortGraphEdge n m → Bool
  | .bb _ _ => false
  | .port _ _ => true
  | .marked _ _ => true

theorem zero_cost_four_cycles_independent_mod_old
    {n m : Nat} (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hbbUnique : ∀ i j,
      PortGraphEdge.bb (u i) (v i) ∈ fourCycle (a j) (b j) (u j) (v j) → i = j)
    (I : List (Fin n)) (hI : I.Nodup)
    (hevenBB : ∀ e : PortGraphEdge n m, isOldPortOrMarked e = false →
      List.countP (fun i => decide (e ∈ fourCycle (a i) (b i) (u i) (v i))) I % 2 = 0) :
    I = [] := by
  apply private_new_edge_cycles_independent_mod_old
    (cycles := fun i => fourCycle (a i) (b i) (u i) (v i))
    (privateNewEdge := fun i => PortGraphEdge.bb (u i) (v i))
    (isOld := isOldPortOrMarked) (I := I) (hI := hI) (hevenNew := hevenBB)
  · intro i
    simp [fourCycle]
  · intro i
    simp [isOldPortOrMarked]
  · exact hbbUnique

def symmetricDifference {E : Type} [DecidableEq E] (xs ys : List E) : List E :=
  xs.filter (fun e => decide (e ∉ ys)) ++ ys.filter (fun e => decide (e ∉ xs))

def sharedBBExampleOne : List (PortGraphEdge 4 2) := fourCycle 0 1 0 1
def sharedBBExampleTwo : List (PortGraphEdge 4 2) := fourCycle 2 3 0 1

/-- Two cycles sharing a BB edge can have their symmetric difference entirely
    in the old port/marked edge set. Thus private marked edges alone do not
    imply independence modulo the old cycle space. -/
theorem shared_bb_edge_counterexample_old_cycle :
    symmetricDifference sharedBBExampleOne sharedBBExampleTwo =
      [PortGraphEdge.port 0 0, PortGraphEdge.port 1 1,
       PortGraphEdge.marked 0 1, PortGraphEdge.port 2 0,
       PortGraphEdge.port 3 1, PortGraphEdge.marked 2 3] := by
  decide

theorem shared_bb_edge_counterexample_is_old :
    ∀ e ∈ symmetricDifference sharedBBExampleOne sharedBBExampleTwo,
      isOldPortOrMarked e = true := by
  decide

theorem zero_cost_four_cycles_independent_mod_old_of_c6free
    {n m : Nat} (present : PortGraphEdge n m → Prop)
    (hNoC6 : NoOldSixCycle present)
    (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hdisjoint : ∀ i j, i ≠ j → PairwiseDistinct4 (a i) (b i) (a j) (b j))
    (huv : ∀ i, u i ≠ v i)
    (hcycles : ∀ i e, e ∈ fourCycle (a i) (b i) (u i) (v i) → present e)
    (I : List (Fin n)) (hI : I.Nodup)
    (hevenBB : ∀ e : PortGraphEdge n m, isOldPortOrMarked e = false →
      List.countP (fun i => decide (e ∈ fourCycle (a i) (b i) (u i) (v i))) I % 2 = 0) :
    I = [] := by
  exact zero_cost_four_cycles_independent_mod_old a b u v
    (distinct_group_supports_have_private_bb_edges present hNoC6 a b u v hdisjoint huv hcycles)
    I hI hevenBB

theorem zero_cost_four_cycles_independent
    {n m : Nat} (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hpair : ∀ i j, a i = a j → b i = b j → i = j)
    (I : List (Fin n)) (hI : I.Nodup)
    (heven : ∀ e : PortGraphEdge n m,
      List.countP (fun i => decide (e ∈ fourCycle (a i) (b i) (u i) (v i))) I % 2 = 0) :
    I = [] := by
  apply private_edge_cycles_independent
    (cycles := fun i => fourCycle (a i) (b i) (u i) (v i))
    (privateEdge := fun i => PortGraphEdge.marked (a i) (b i))
    (I := I) (hI := hI) (heven := heven)
  · intro i
    simp [fourCycle]
  · exact four_cycle_has_private_marked_edge a b u v hpair

/-- Euler-rank cancellation: the augmented-graph cycle-rank payment
    Q + z <= rho, combined with the exact quotient and peripheral rank
    formulas, forces G + z + N <= R + b + 1. -/
theorem global_component_zero_group_budget
    (R b N G z k mu m Q rho : Nat)
    (hQ : Q + b + m = k + mu + G)
    (hR : rho + N + m = R + k + mu + 1)
    (hcycles : Q + z ≤ rho) :
    G + z + N ≤ R + b + 1 := by
  omega



/-- The cycle-rank payment gives a direct lower bound on the defect. -/
theorem global_defect_lower_bound_from_cycle_budget
    (G z N R b Q rho k mu m S W E : Nat) (d : Int)
    (hQ : Q + b + m = k + mu + G)
    (hR : rho + N + m = R + k + mu + 1)
    (hcycles : Q + z ≤ rho)
    (hdefect : d = (R : Int) + W + S + Q + E - N - G) :
    d ≥ (S : Int) + W + Q + E + z - b - 1 := by
  have hbudget := global_component_zero_group_budget G z N R b Q rho k mu m hQ hR hcycles
  omega

/-- Combining the component-count bound G ≤ t + E + z with W = 2t-p
forces a second necessary condition whenever the integer defect is negative. -/
theorem negative_defect_requires_charge_budget
    (G z N R t S Q E p W : Nat) (d : Int)
    (hG : G ≤ t + E + z)
    (hW : W + p = 2 * t)
    (hdefect : d = (R : Int) + W + S + Q + E - N - G)
    (hneg : d < 0) :
    p + N + z ≥ R + t + S + Q + 1 := by
  omega

#print axioms global_defect_lower_bound_from_cycle_budget
#print axioms negative_defect_requires_charge_budget

/-!
## Undirected edge model

The original PortGraphEdge model above stores BB and marked edges as
ordered pairs. That model is useful for the generic parity lemma, but an
undirected BB support edge may be traversed in either direction. The
following model uses canonical representatives of unordered vertex pairs,
so the relative cycle-space argument identifies both traversal directions.
-/
namespace Undirected

/-- Canonical representative of an undirected pair of vertices. -/
def unorderedPair {n : Nat} (a b : Fin n) : Prod Nat Nat :=
  if a.val ≤ b.val then (a.val, b.val) else (b.val, a.val)

theorem unorderedPair_comm {n : Nat} (a b : Fin n) :
    unorderedPair a b = unorderedPair b a := by
  by_cases hab : a.val ≤ b.val
  · by_cases hba : b.val ≤ a.val
    · have heq : a.val = b.val := Nat.le_antisymm hab hba
      have heq' : a = b := Fin.ext heq
      subst b
      simp [unorderedPair]
    · simp [unorderedPair, hab, hba]
  · have hba : b.val ≤ a.val := Nat.le_of_not_ge hab
    simp [unorderedPair, hab, hba]

theorem unorderedPair_ne_diag {n : Nat} (a b : Fin n) (hab : a ≠ b) :
    (unorderedPair a b).1 ≠ (unorderedPair a b).2 := by
  by_cases h : a.val ≤ b.val
  · simp [unorderedPair, h]
    intro heq
    exact hab (Fin.ext heq)
  · simp [unorderedPair, h]
    intro heq
    exact hab (Fin.ext heq.symm)

theorem unorderedPair_eq_or_swap
    {n : Nat} {a b c d : Fin n}
    (h : unorderedPair a b = unorderedPair c d) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  by_cases hab : a.val ≤ b.val
  · by_cases hcd : c.val ≤ d.val
    · have h' : (a.val, b.val) = (c.val, d.val) := by
        simpa [unorderedPair, hab, hcd] using h
      rcases Prod.mk.inj h' with ⟨hac, hbd⟩
      exact Or.inl ⟨Fin.ext hac, Fin.ext hbd⟩
    · have h' : (a.val, b.val) = (d.val, c.val) := by
        simpa [unorderedPair, hab, hcd] using h
      rcases Prod.mk.inj h' with ⟨had, hbc⟩
      exact Or.inr ⟨Fin.ext had, Fin.ext hbc⟩
  · have hba : b.val ≤ a.val := Nat.le_of_not_ge hab
    by_cases hcd : c.val ≤ d.val
    · have h' : (b.val, a.val) = (c.val, d.val) := by
        simpa [unorderedPair, hab, hcd] using h
      rcases Prod.mk.inj h' with ⟨hbc, had⟩
      exact Or.inr ⟨Fin.ext had, Fin.ext hbc⟩
    · have hdc : d.val ≤ c.val := Nat.le_of_not_ge hcd
      have h' : (b.val, a.val) = (d.val, c.val) := by
        simpa [unorderedPair, hab, hcd] using h
      rcases Prod.mk.inj h' with ⟨hbd, hac⟩
      exact Or.inl ⟨Fin.ext hac, Fin.ext hbd⟩

inductive Edge (n m : Nat) where
  | port : Fin n → Fin m → Edge n m
  | bb : Prod Nat Nat → Edge n m
  | marked : Prod Nat Nat → Edge n m
  deriving DecidableEq

def fourCycle {n m : Nat} (a b : Fin n) (u v : Fin m) : List (Edge n m) :=
  [.port a u, .bb (unorderedPair u v), .port b v, .marked (unorderedPair a b)]

theorem fourCycle_nodup {n m : Nat} {a b : Fin n} {u v : Fin m}
    (hab : a ≠ b) (huv : u ≠ v) :
    (fourCycle a b u v).Nodup := by
  have _hbbEnds := unorderedPair_ne_diag u v huv
  simp [fourCycle, hab]

def NoOldSixCycle {n m : Nat} (present : Edge n m → Prop) : Prop :=
  ∀ a b c d : Fin n, ∀ u v : Fin m,
    PairwiseDistinct4 a b c d → u ≠ v →
    ¬ (present (.port a u) ∧ present (.marked (unorderedPair a b)) ∧ present (.port b v) ∧
       present (.port d v) ∧ present (.marked (unorderedPair c d)) ∧ present (.port c u))

/-- Distinct marked groups have disjoint mark pairs. If their support paths
share an undirected BB edge, either orientation produces an old C6. -/
theorem distinct_group_supports_have_private_undirected_bb_edges
    {n m : Nat} (present : Edge n m → Prop)
    (hNoC6 : NoOldSixCycle present)
    (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hdisjoint : ∀ i j, i ≠ j → PairwiseDistinct4 (a i) (b i) (a j) (b j))
    (hmarks : ∀ i, a i ≠ b i)
    (huv : ∀ i, u i ≠ v i)
    (hcycles : ∀ i e, e ∈ fourCycle (a i) (b i) (u i) (v i) → present e) :
    ∀ i j, i ≠ j → unorderedPair (u i) (v i) ≠ unorderedPair (u j) (v j) := by
  have _hmarkEdges : ∀ i, (unorderedPair (a i) (b i)).1 ≠ (unorderedPair (a i) (b i)).2 := by
    intro i
    exact unorderedPair_ne_diag (a i) (b i) (hmarks i)
  intro i j hij hshared
  have horient := unorderedPair_eq_or_swap hshared
  rcases hdisjoint i j hij with ⟨hab, hac, had, hbc, hbd, hcd⟩
  rcases horient with ⟨hui, hvi⟩ | ⟨hui, hvi⟩
  · have hp := hNoC6 (a i) (b i) (a j) (b j) (u i) (v i)
      ⟨hab, hac, had, hbc, hbd, hcd⟩ (huv i)
    have hPresent :
        present (.port (a i) (u i)) ∧ present (.marked (unorderedPair (a i) (b i))) ∧
        present (.port (b i) (v i)) ∧ present (.port (b j) (v i)) ∧
        present (.marked (unorderedPair (a j) (b j))) ∧ present (.port (a j) (u i)) := by
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · simpa [hvi] using hcycles j _ (by simp [fourCycle])
      constructor
      · exact hcycles j _ (by simp [fourCycle])
      · simpa [hui] using hcycles j _ (by simp [fourCycle])
    exact (hp hPresent).elim
  · have hcd' : b j ≠ a j := by
      intro h
      exact hcd h.symm
    have hp := hNoC6 (a i) (b i) (b j) (a j) (u i) (v i)
      ⟨hab, had, hac, hbd, hbc, hcd'⟩ (huv i)
    have hPresent :
        present (.port (a i) (u i)) ∧ present (.marked (unorderedPair (a i) (b i))) ∧
        present (.port (b i) (v i)) ∧ present (.port (a j) (v i)) ∧
        present (.marked (unorderedPair (b j) (a j))) ∧ present (.port (b j) (u i)) := by
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · exact hcycles i _ (by simp [fourCycle])
      constructor
      · simpa [hvi.symm] using hcycles j _ (by simp [fourCycle, hvi.symm])
      constructor
      · simpa [unorderedPair_comm] using hcycles j _ (by simp [fourCycle])
      · simpa [hui] using hcycles j _ (by simp [fourCycle])
    exact (hp hPresent).elim

def isOldPortOrMarked {n m : Nat} : Edge n m → Bool
  | .bb _ => false
  | .port _ _ => true
  | .marked _ => true

theorem zero_cost_four_cycles_independent_mod_old_of_c6free
    {n m : Nat} (present : Edge n m → Prop)
    (hNoC6 : NoOldSixCycle present)
    (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hdisjoint : ∀ i j, i ≠ j → PairwiseDistinct4 (a i) (b i) (a j) (b j))
    (hmarks : ∀ i, a i ≠ b i)
    (huv : ∀ i, u i ≠ v i)
    (hcycles : ∀ i e, e ∈ fourCycle (a i) (b i) (u i) (v i) → present e)
    (I : List (Fin n)) (hI : I.Nodup)
    (hevenBB : ∀ e : Edge n m, isOldPortOrMarked e = false →
      List.countP (fun i => decide (e ∈ fourCycle (a i) (b i) (u i) (v i))) I % 2 = 0) :
    I = [] := by
  have hbbUnique : ∀ i j,
      Edge.bb (unorderedPair (u i) (v i)) ∈ fourCycle (a j) (b j) (u j) (v j) → i = j := by
    intro i j hmem
    by_cases hij : i = j
    · exact hij
    · have hshared : unorderedPair (u i) (v i) = unorderedPair (u j) (v j) := by
        simpa [fourCycle] using hmem
      exact (distinct_group_supports_have_private_undirected_bb_edges
        present hNoC6 a b u v hdisjoint hmarks huv hcycles i j hij hshared).elim
  apply private_new_edge_cycles_independent_mod_old
    (cycles := fun i => fourCycle (a i) (b i) (u i) (v i))
    (privateNewEdge := fun i => Edge.bb (unorderedPair (u i) (v i)))
    (isOld := isOldPortOrMarked) (I := I) (hI := hI) (hevenNew := hevenBB)
  · intro i
    simp [fourCycle]
  · intro i
    simp [isOldPortOrMarked]
  · exact hbbUnique

#print axioms Undirected.unorderedPair_comm
#print axioms Undirected.unorderedPair_eq_or_swap
#print axioms Undirected.distinct_group_supports_have_private_undirected_bb_edges
#print axioms Undirected.zero_cost_four_cycles_independent_mod_old_of_c6free

end Undirected

#print axioms countP_unique_of_nodup
#print axioms private_edge_cycles_independent
#print axioms private_new_edge_cycles_independent_mod_old
#print axioms fourCycle_nodup
#print axioms distinct_group_supports_have_private_bb_edges
#print axioms four_cycle_has_private_marked_edge
#print axioms zero_cost_four_cycles_independent
#print axioms zero_cost_four_cycles_independent_mod_old
#print axioms zero_cost_four_cycles_independent_mod_old_of_c6free
#print axioms global_component_zero_group_budget
#print axioms shared_bb_edge_counterexample_old_cycle
#print axioms shared_bb_edge_counterexample_is_old

end ZeroCostCycle147
