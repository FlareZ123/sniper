import Std

/-! Independent review: a nonconstant positive normalized barycentric monomial
    map needs at least as many output states as input barycentric coordinates.
    Only the finite rational core is formalized here. Polynomial UFD, the
    real-exponent integrality and complex dimension bridges are mathematical. -/
namespace SimplexMarginals43

def monomial {n : Nat} (c : Rat) (e : Fin n → Nat) (s : Fin n → Rat) : Rat :=
  c * (List.ofFn (fun j => (s j) ^ (e j))).prod

def vertex {n : Nat} (v : Fin n) (j : Fin n) : Rat := if j = v then 1 else 0

def isConst {n : Nat} (e : Fin n → Nat) : Prop := ∀ j, e j = 0

def pureAt {n : Nat} (e : Fin n → Nat) (v : Fin n) : Prop :=
  ∀ j, j ≠ v → e j = 0

private theorem fin_card_le {m n : Nat} (f : Fin m → Fin n)
    (inj : ∀ a b, f a = f b → a = b) : m ≤ n := by
  have hd : (List.ofFn f).Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj h
    rw [List.getElem_ofFn, List.getElem_ofFn] at h
    exact congrArg Fin.val (inj _ _ h)
  have hs : List.ofFn f ⊆ List.ofFn (fun i : Fin n => i) := by
    intro x _
    exact List.mem_ofFn.mpr ⟨x, rfl⟩
  simpa using hd.length_le_of_subset hs

private theorem prod_pos_of_mem {xs : List Rat} (h : ∀ x ∈ xs, 0 < x) :
    0 < xs.prod := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rw [List.prod_cons]
    exact Rat.mul_pos (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

private theorem prod_nonneg_of_mem {xs : List Rat} (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ xs.prod := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rw [List.prod_cons]
    exact Rat.mul_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

private theorem prod_one_of_mem {xs : List Rat} (h : ∀ x ∈ xs, x = 1) :
    xs.prod = 1 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.prod_cons, h x (by simp), ih (fun y hy => h y (by simp [hy]))]
    exact Rat.mul_one 1

private theorem prod_zero_of_mem {xs : List Rat} (h : (0 : Rat) ∈ xs) :
    xs.prod = 0 := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    rw [List.prod_cons]
    rcases List.mem_cons.mp h with h | h
    · simp [← h]
    · simp [ih h]

private theorem pow_one_base (n : Nat) : (1 : Rat)^n = 1 := by
  induction n with
  | zero => simp
  | succ n ih => simp [Rat.pow_succ, ih]

private theorem pow_zero_base {n : Nat} (h : n ≠ 0) : (0 : Rat)^n = 0 := by
  cases n with
  | zero => exact False.elim (h rfl)
  | succ n => simp [Rat.pow_succ]

private theorem mono_const {n : Nat} (c : Rat) (e : Fin n → Nat) (s : Fin n → Rat)
    (h : isConst e) : monomial c e s = c := by
  unfold monomial
  rw [prod_one_of_mem, Rat.mul_one]
  intro x hx
  obtain ⟨j, hj⟩ := List.mem_ofFn.mp hx
  rw [← hj, h j, Rat.pow_zero]

private theorem mono_positive {n : Nat} (c : Rat) (e : Fin n → Nat) (s : Fin n → Rat)
    (hc : 0 < c) (hs : ∀ j, 0 < s j) : 0 < monomial c e s := by
  apply Rat.mul_pos hc
  apply prod_pos_of_mem
  intro x hx
  obtain ⟨j, rfl⟩ := List.mem_ofFn.mp hx
  exact Rat.pow_pos (hs j)

private theorem mono_nonnegative {n : Nat} (c : Rat) (e : Fin n → Nat) (s : Fin n → Rat)
    (hc : 0 ≤ c) (hs : ∀ j, 0 ≤ s j) : 0 ≤ monomial c e s := by
  apply Rat.mul_nonneg hc
  apply prod_nonneg_of_mem
  intro x hx
  obtain ⟨j, rfl⟩ := List.mem_ofFn.mp hx
  exact Rat.pow_nonneg (hs j)

open Classical in
/-- Exact rational vertex evaluation: only empty or singleton support survives. -/
theorem vertex_eval {n : Nat} (c : Rat) (e : Fin n → Nat) (v : Fin n) :
    monomial c e (vertex v) = if pureAt e v then c else 0 := by
  classical
  by_cases h : pureAt e v
  · rw [ite_eq_left h]
    unfold monomial
    rw [prod_one_of_mem, Rat.mul_one]
    intro x hx
    obtain ⟨j, hj⟩ := List.mem_ofFn.mp hx
    rw [← hj]
    by_cases hjv : j = v
    · simp [vertex, hjv, pow_one_base]
    · simp [vertex, hjv, h j hjv]
  · rw [ite_eq_right h]
    have ex : ∃ j, j ≠ v ∧ e j ≠ 0 := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro j hj
      apply Classical.byContradiction
      intro he
      exact hn ⟨j, hj, he⟩
    obtain ⟨j, hj, he⟩ := ex
    unfold monomial
    rw [prod_zero_of_mem, Rat.mul_zero]
    apply List.mem_ofFn.mpr
    exact ⟨j, by simp [vertex, hj, pow_zero_base he]⟩

private theorem sum_nonneg_of_mem {xs : List Rat} (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ xs.sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rw [List.sum_cons]
    exact Rat.add_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

private theorem sum_pos_of_some {xs : List Rat} (h : ∀ x ∈ xs, 0 ≤ x)
    (hex : ∃ x ∈ xs, 0 < x) : 0 < xs.sum := by
  induction xs with
  | nil => simp at hex
  | cons x xs ih =>
    rw [List.sum_cons]
    obtain ⟨y, hy, hp⟩ := hex
    have hx : 0 ≤ x := h x (by simp)
    have ht : ∀ z ∈ xs, 0 ≤ z := fun z hz => h z (by simp [hz])
    rcases List.mem_cons.mp hy with hxy | hy
    · subst y
      have hsum := sum_nonneg_of_mem ht
      have h1 : 0 + 0 < x + 0 := Rat.add_lt_add_right.mpr hp
      have h2 : x + 0 ≤ x + xs.sum := Rat.add_le_add_left.mpr hsum
      simp only [Rat.add_zero] at h1 h2
      exact Std.lt_of_lt_of_le h1 h2
    · have hp' := ih ht ⟨y, hy, hp⟩
      have h1 : 0 + 0 < 0 + xs.sum := Rat.add_lt_add_left.mpr hp'
      have h2 : 0 + xs.sum ≤ x + xs.sum := Rat.add_le_add_right.mpr hx
      simp only [Rat.add_zero, Rat.zero_add] at h1 h2
      exact Std.lt_of_lt_of_le h1 h2

private theorem sum_split {n : Nat} (f g h : Fin n → Rat)
    (hfg : ∀ i, f i = g i + h i) :
    (List.ofFn f).sum = (List.ofFn g).sum + (List.ofFn h).sum := by
  induction n with
  | zero => simp [List.ofFn_zero, Rat.add_zero]
  | succ n ih =>
    simp only [List.ofFn_succ, List.sum_cons]
    rw [hfg 0, ih _ _ _ (fun i => hfg i.succ)]
    simp only [Rat.add_assoc]
    rw [Rat.add_left_comm (h 0) ((List.ofFn fun i : Fin n => g i.succ).sum)]

noncomputable def constWeight {n k : Nat} (c : Fin k → Rat) (e : Fin k → Fin n → Nat)
    (i : Fin k) : Rat := by
  classical exact if isConst (e i) then c i else 0

noncomputable def movingWeight {n k : Nat} (c : Fin k → Rat) (e : Fin k → Fin n → Nat)
    (s : Fin n → Rat) (i : Fin k) : Rat := by
  classical exact if isConst (e i) then 0 else monomial (c i) (e i) s

private theorem split_weight {n k : Nat} (c : Fin k → Rat) (e : Fin k → Fin n → Nat)
    (s : Fin n → Rat) :
    (List.ofFn (fun i => monomial (c i) (e i) s)).sum =
      (List.ofFn (constWeight c e)).sum + (List.ofFn (movingWeight c e s)).sum := by
  classical
  apply sum_split
  intro i
  by_cases hi : isConst (e i)
  · simp [constWeight, movingWeight, hi, mono_const _ _ _ hi, Rat.add_zero]
  · simp [constWeight, movingWeight, hi, Rat.zero_add]

private theorem zero_sum_ofFn (k : Nat) : (List.ofFn (fun _ : Fin k => (0 : Rat))).sum = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [List.ofFn_succ, ih, Rat.zero_add]

/-- Every input vertex has a nonconstant output with singleton exponent support.
The hypotheses are consequences of normalization on the rational simplex:
`interior` is any strictly positive simplex point, e.g. the uniform one.
The result even needs only this point and all vertices. -/
theorem singleton_witness {n k : Nat} (c : Fin k → Rat) (e : Fin k → Fin n → Nat)
    (hc : ∀ i, 0 < c i) (interior : Fin n → Rat) (hp : ∀ j, 0 < interior j)
    (hnorm : (List.ofFn (fun i => monomial (c i) (e i) interior)).sum = 1)
    (hvnorm : ∀ v, (List.ofFn (fun i => monomial (c i) (e i) (vertex v))).sum = 1)
    (hnon : ∃ i, ¬ isConst (e i)) (v : Fin n) :
    ∃ i, ¬ isConst (e i) ∧ pureAt (e i) v := by
  classical
  have hi : 0 < (List.ofFn (movingWeight c e interior)).sum := by
    apply sum_pos_of_some
    · intro x hx
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
      unfold movingWeight
      by_cases h : isConst (e i)
      · simp [h]
      · simp [h]; exact Rat.le_of_lt (mono_positive _ _ _ (hc i) hp)
    · obtain ⟨i, hi⟩ := hnon
      refine ⟨movingWeight c e interior i, List.mem_ofFn.mpr ⟨i, rfl⟩, ?_⟩
      simpa [movingWeight, hi] using mono_positive (c i) (e i) interior (hc i) hp
  have hsumI := split_weight c e interior
  have hsumV := split_weight c e (vertex v)
  rw [hnorm] at hsumI
  rw [hvnorm v] at hsumV
  have heq : (List.ofFn (movingWeight c e interior)).sum =
      (List.ofFn (movingWeight c e (vertex v))).sum :=
    Rat.add_left_cancel _ (hsumI.symm.trans hsumV)
  rw [heq] at hi
  apply Classical.byContradiction
  intro hnone
  have hzero : (List.ofFn (movingWeight c e (vertex v))).sum = 0 := by
    have hm : (List.ofFn (movingWeight c e (vertex v))) = List.ofFn (fun _ : Fin k => (0 : Rat)) := by
      congr 1
      funext i
      unfold movingWeight
      by_cases h : isConst (e i)
      · simp [h]
      · have hv : ¬ pureAt (e i) v := fun hv => hnone ⟨i,h,hv⟩
        simp [h, vertex_eval, hv]
    rw [hm]
    exact zero_sum_ofFn k
  rw [hzero] at hi
  exact Rat.lt_irrefl hi

/-- Pure nonempty supports at distinct vertices are disjoint categories. -/
theorem pure_injection_bound {n k : Nat} (e : Fin k → Fin n → Nat)
    (h : ∀ v, ∃ i, ¬ isConst (e i) ∧ pureAt (e i) v) : n ≤ k := by
  classical
  let f : Fin n → Fin k := fun v => Classical.choose (h v)
  have hs : ∀ v, ¬ isConst (e (f v)) ∧ pureAt (e (f v)) v :=
    fun v => Classical.choose_spec (h v)
  apply fin_card_le f
  intro a b hab
  apply Classical.byContradiction
  intro hn
  apply (hs a).1
  intro j
  by_cases hj : j = a
  · have hb := (hs b).2 j (fun h => hn (hj.symm.trans h))
    simpa [← hab] using hb
  · exact (hs a).2 j hj

/-- Main finite-rational theorem, all n,k, no finite search. -/
theorem nonconstant_needs_vertices {n k : Nat} (c : Fin k → Rat)
    (e : Fin k → Fin n → Nat) (hc : ∀ i, 0 < c i)
    (interior : Fin n → Rat) (hp : ∀ j, 0 < interior j)
    (hnorm : (List.ofFn (fun i => monomial (c i) (e i) interior)).sum = 1)
    (hvnorm : ∀ v, (List.ofFn (fun i => monomial (c i) (e i) (vertex v))).sum = 1)
    (hnon : ∃ i, ¬ isConst (e i)) : n ≤ k := by
  apply pure_injection_bound e
  exact singleton_witness c e hc interior hp hnorm hvnorm hnon

/-- Dimension obstruction for two nontrivial independent factors (r parameters).
For more factors, their dimension is at least the displayed sum. -/
theorem two_factor_nondominance (r a b dim : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hD : a-1 + (b-1) ≤ dim)
    (hdom : dim ≤ r) (hstates : r+1 ≤ a) : False := by omega

/-- For a varying factor the ambient parameter dimension is at most k-1. -/
theorem factor_dimension_bound (r k d : Nat) (hd : d ≤ r) (h : r+1 ≤ k) : d ≤ k-1 := by omega

#print axioms vertex_eval
#print axioms singleton_witness
#print axioms pure_injection_bound
#print axioms nonconstant_needs_vertices
#print axioms two_factor_nondominance
#print axioms factor_dimension_bound

end SimplexMarginals43
