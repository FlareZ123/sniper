import Std

/-! Core finite arithmetic and order-amalgamation certificates for the
    linear-arity companion to Lehtonen P7.4. The statements below expose
    the hypotheses supplied by the analytic content and order bridges. -/
namespace LinearCsDirector

-- A content with only multiplicities 1,2,3 has sum 2e-l+t.
theorem triple_count (e l d t n : Nat) (hc : e = l + d + t)
    (hs : n = l + 2*d + 3*t) (hn : 2*e <= n) : l <= t := by omega

theorem triple_count_strict (e l d t n : Nat) (hc : e = l + d + t)
    (hs : n = l + 2*d + 3*t) (hn : 2*e < n) : l < t := by omega

theorem one_singleton_boundary (e l d t n : Nat)
    (hc : e = l + d + t) (hs : n = l + 2*d + 3*t)
    (hn : 2*e <= n) (hl : l = 1) (ht : t < 2) :
    n = 2*e /\ t = 1 := by omega

-- The exact multiplicity changes on the three distinct special variables.
theorem promote_singleton (a b : Nat) (ha : 4 <= a) (hb : b = 1) :
    a + b = (a-1)+(b+1) /\ 2 <= a-1 /\ b+1 = 2 := by omega

theorem reverse_two_triples (a b c : Nat) (ha : a = 3) (hb : b = 3)
    (hc : c = 1) :
    a+b+c = (a-1)+(b-1)+(c+2) /\ a-1=2 /\ b-1=2 /\ c+2=3 := by omega

theorem boundary_bridge : (2:Nat)+2+2 = 4+1+1 /\ 4+1+1 = 3+2+1 := by decide

theorem odd_surplus_bridge : (3:Nat)+2 = 1+4 /\ 1+4=2+3 := by decide

section Glue
variable {V D : Type} (R : V → V → Prop) (mem : D → V → Prop)
  (rank : D → V → Nat) (r n : Nat)

-- A witness is a bounded set forcing a strict comparison in every local
-- domain that contains it. The analytic weak-order proof supplies it.
def Witness (x y : V) (w : List V) : Prop :=
  x ∈ w ∧ y ∈ w ∧ w.length <= r ∧
  ∀ d, (∀ z ∈ w, mem d z) → rank d x < rank d y

def Cover : Prop := ∀ w : List V, w.length <= n-2 → ∃ d, ∀ z ∈ w, mem d z

theorem no_opposite (hn : 2*r+2 <= n) (cover : Cover mem n)
    (wit : ∀ x y, R x y → ∃ w, Witness mem rank r x y w) :
    ∀ x y, R x y → ¬ R y x := by
  intro x y hxy hyx
  obtain ⟨w, hw⟩ := wit x y hxy
  obtain ⟨u, hu⟩ := wit y x hyx
  obtain ⟨d,hd⟩ := cover (w ++ u) (by
    rw [List.length_append]; have := hw.2.2.1; have := hu.2.2.1; omega)
  have h1 := hw.2.2.2 d (fun z hz => hd z (List.mem_append_left _ hz))
  have h2 := hu.2.2.2 d (fun z hz => hd z (List.mem_append_right _ hz))
  omega

-- The rank inequality for any global comparison follows from absence of
-- opposite comparisons and the definition of local strict comparisons.
theorem weak_comparison (hn : 2*r+2 <= n) (cover : Cover mem n)
    (wit : ∀ x y, R x y → ∃ w, Witness mem rank r x y w)
    (local_edge : ∀ d x y, mem d x → mem d y → rank d x < rank d y → R x y) :
    ∀ d x y, mem d x → mem d y → R x y → rank d x <= rank d y := by
  intro d x y hx hy he
  by_cases h : rank d x <= rank d y
  · exact h
  · exact False.elim (no_opposite R mem rank r n hn cover wit x y he
      (local_edge d y x hy hx (by omega)))

-- A nondecreasing sequence whose last element is <= its first is constant.
theorem constant_cycle_ranks (t : Nat) (ht : 0 < t) (f : Nat → Nat)
    (step : ∀ i, i+1<t → f i <= f (i+1)) (back : f (t-1) <= f 0) :
    ∀ i, i<t → f i = f 0 := by
  have mono : ∀ i j, i<=j → j<t → f i <= f j := by
    intro i j
    induction j with
    | zero =>
      intro hij _
      have hi : i = 0 := by omega
      rw [hi]
      exact Nat.le_refl _
    | succ j ih =>
      intro hij hj
      by_cases h : i = j+1
      · subst i; exact Nat.le_refl _
      · exact Nat.le_trans (ih (by omega) (by omega)) (step j (by omega))
  intro i hi
  have h1 := mono 0 i (by omega) hi
  have h2 := mono i (t-1) (by omega) (by omega)
  omega

-- Lists of the first t vertices of a cyclic enumeration.
def vertices (c : Nat → V) (t : Nat) : List V := (List.range t).map c

theorem vertices_length (c : Nat → V) (t : Nat) : (vertices c t).length = t := by
  simp [vertices]

theorem vertices_mem (c : Nat → V) (t i : Nat) (hi : i<t) : c i ∈ vertices c t := by
  simp [vertices, List.mem_map]; exact ⟨i, hi, rfl⟩

-- 'tie_bound' is exactly the maximum possible size of a tied block,
-- expressed on distinct vertex enumerations. No global order is assumed.
-- Any cycle fitting into one local domain must then be too short to
-- escape a domain containing the witness of its first edge.
theorem no_short_cycle (hn : 2*r+2 <= n) (cover : Cover mem n)
    (wit : ∀ x y, R x y → ∃ w, Witness mem rank r x y w)
    (local_edge : ∀ d x y, mem d x → mem d y → rank d x < rank d y → R x y)
    (tie_bound : ∀ d (c : Nat → V) t,
      (∀ i, i<t → mem d (c i)) →
      (∀ i j, i<t → j<t → c i = c j → i=j) →
      (∀ i, i<t → rank d (c i) = rank d (c 0)) → t<=r)
    (c : Nat → V) (t : Nat) (ht : 2 <= t) (hshort : t <= n-2)
    (distinct : ∀ i j, i<t → j<t → c i = c j → i=j)
    (step : ∀ i, i+1<t → R (c i) (c (i+1))) (back : R (c (t-1)) (c 0)) : False := by
  have weak := weak_comparison R mem rank r n hn cover wit local_edge
  obtain ⟨d,hd⟩ := cover (vertices c t) (by rw [vertices_length]; exact hshort)
  have hdm : ∀ i, i<t → mem d (c i) := fun i hi => hd _ (vertices_mem c t i hi)
  have eqd : ∀ i, i<t → rank d (c i) = rank d (c 0) :=
    constant_cycle_ranks t (by omega) (fun i => rank d (c i))
      (fun i hi => weak d _ _ (hdm i (by omega)) (hdm (i+1) hi) (step i hi))
      (weak d _ _ (hdm (t-1) (by omega)) (hdm 0 (by omega)) back)
  have htr := tie_bound d c t hdm distinct eqd
  obtain ⟨w,hw⟩ := wit (c 0) (c 1) (step 0 (by omega))
  obtain ⟨e,he⟩ := cover (vertices c t ++ w) (by
    rw [List.length_append, vertices_length]; have := hw.2.2.1; omega)
  have hem : ∀ i, i<t → mem e (c i) := fun i hi =>
    he _ (List.mem_append_left _ (vertices_mem c t i hi))
  have eqe : ∀ i, i<t → rank e (c i) = rank e (c 0) :=
    constant_cycle_ranks t (by omega) (fun i => rank e (c i))
      (fun i hi => weak e _ _ (hem i (by omega)) (hem (i+1) hi) (step i hi))
      (weak e _ _ (hem (t-1) (by omega)) (hem 0 (by omega)) back)
  have strict := hw.2.2.2 e (fun z hz => he _ (List.mem_append_right _ hz))
  have h := eqe 1 (by omega)
  omega

-- A prefix of at least four distinct cycle vertices contains a vertex
-- not adjacent to any selected vertex, when needed for a chord.
theorem spare_non_neighbor (m t i : Nat) (hm : 4<=m) (hmt : m<t) (hi : i<m) :
    ∃ j, j<m ∧ j≠i ∧ j+1≠i ∧ i+1≠j ∧ ¬(i=0 ∧ j+1=t) ∧ ¬(j=0 ∧ i+1=t) := by
  by_cases h0 : i=0
  · exact ⟨2, by omega, by omega, by omega, by omega, by omega, by omega⟩
  by_cases h1 : i=1
  · exact ⟨3, by omega, by omega, by omega, by omega, by omega, by omega⟩
  · exact ⟨0, by omega, by omega, by omega, by omega, by omega, by omega⟩

-- In a long shortest cycle use a middle element in a covered prefix;
-- its strict comparison to a non-neighbor is a forbidden chord.
theorem no_long_chordless_cycle (hr : 2<=r) (hn : 2*r+2<=n)
    (cover : Cover mem n)
    (local_edge : ∀ d x y, mem d x → mem d y → rank d x < rank d y → R x y)
    (middle : ∀ d (c : Nat → V) m, r<m →
      (∀ i, i<m → mem d (c i)) →
      (∀ i j, i<m → j<m → c i = c j → i=j) →
      ∃ i, i<m ∧ ∀ j, j<m → i≠j → rank d (c i) ≠ rank d (c j))
    (c : Nat → V) (t : Nat) (ht : n-2<t)
    (distinct : ∀ i j, i<t → j<t → c i = c j → i=j)
    (chordless : ∀ i j, i<t → j<t → i≠j → i+1≠j → j+1≠i →
      ¬(i=0 ∧ j+1=t) → ¬(j=0 ∧ i+1=t) → ¬ R (c i) (c j) ∧ ¬ R (c j) (c i)) : False := by
  let m := n-2
  obtain ⟨d,hd⟩ := cover (vertices c m) (by rw [vertices_length]; exact Nat.le_refl _)
  have hdm : ∀ i, i<m → mem d (c i) := fun i hi => hd _ (vertices_mem c m i hi)
  obtain ⟨i,hi,hu⟩ := middle d c m (by dsimp [m]; omega) hdm
    (fun i j hi hj he => distinct i j (by omega) (by omega) he)
  obtain ⟨j,hj,hji,hj1,hi1,hwrap1,hwrap2⟩ := spare_non_neighbor m t i (by dsimp [m]; omega) ht hi
  have hc := chordless i j (by omega) (by omega) (Ne.symm hji) hi1 hj1 hwrap1 hwrap2
  have hne := hu j hj (Ne.symm hji)
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · exact hc.1 (local_edge d _ _ (hdm i hi) (hdm j hj) hlt)
  · exact hc.2 (local_edge d _ _ (hdm j hj) (hdm i hi) hgt)

end Glue

#print axioms triple_count
#print axioms triple_count_strict
#print axioms one_singleton_boundary
#print axioms promote_singleton
#print axioms reverse_two_triples
#print axioms boundary_bridge
#print axioms odd_surplus_bridge
#print axioms no_opposite
#print axioms weak_comparison
#print axioms constant_cycle_ranks
#print axioms no_short_cycle
#print axioms spare_non_neighbor
#print axioms no_long_chordless_cycle
end LinearCsDirector
