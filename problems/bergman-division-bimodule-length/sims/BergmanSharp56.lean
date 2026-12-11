import Bergman56

/-! Finite incidence arithmetic for the sharp multi-block recursive theorem.
Geometric realization is supplied by the restriction/quotient manuscript. -/
namespace BergmanSharp56

universe u v w

theorem sum_map_add {A : Type u} (xs : List A) (f g : A → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_map_le {A : Type u} (xs : List A) (f g : A → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem indicator_absent {A : Type u} [DecidableEq A] (xs : List A) (x : A)
    (h : x ∉ xs) : (xs.map (fun y => if x = y then 1 else 0)).sum = 0 := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hne : x ≠ y := fun he => h (by simp [he])
    have hnot : x ∉ ys := fun hy => h (by simp [hy])
    simp [hne, ih hnot]

theorem indicator_unique {A : Type u} [DecidableEq A] (xs : List A) (x : A)
    (nd : xs.Nodup) (h : x ∈ xs) :
    (xs.map (fun y => if x = y then 1 else 0)).sum = 1 := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    obtain ⟨hy, hnd⟩ := List.nodup_cons.mp nd
    by_cases he : x = y
    · subst y
      simp [indicator_absent ys x hy]
    · have hmem : x ∈ ys := (List.mem_cons.mp h).resolve_left he
      simp [he, ih hnd hmem]

def incidence {A : Type u} {E : Type v} [DecidableEq A]
    (es : List E) (endpoint : E → A) (x : A) : Nat :=
  (es.filter (fun e => decide (endpoint e = x))).length

/-- Every edge has exactly one endpoint on a side; no incidence oracle. -/
theorem incidence_sum {A : Type u} {E : Type v} [DecidableEq A]
    (vs : List A) (es : List E) (endpoint : E → A) (nd : vs.Nodup)
    (cover : ∀ e ∈ es, endpoint e ∈ vs) :
    (vs.map (incidence es endpoint)).sum = es.length := by
  induction es with
  | nil =>
    induction vs with
    | nil => simp
    | cons x xs ih =>
      have hn := (List.nodup_cons.mp nd).2
      have hi := ih hn (by simp)
      simp [incidence] at hi ⊢
      exact hi
  | cons e es ih =>
    have he := cover e (by simp)
    have htail := ih (fun e he => cover e (by simp [he]))
    have hfun : incidence (e :: es) endpoint =
        fun x => (if endpoint e = x then 1 else 0) + incidence es endpoint x := by
      funext x
      by_cases hx : endpoint e = x <;> simp [incidence, hx, Nat.add_comm]
    rw [hfun, sum_map_add, indicator_unique vs (endpoint e) nd he, htail]
    simp [Nat.add_comm]

/-- A recursively strong space adds at least N new good points at each rank step. -/
theorem witness_budget {X : Type u} (rank pts : X → Nat) (N : Nat)
    (base : ∀ x, rank x = 0 → 1 ≤ pts x)
    (step : ∀ x, 0 < rank x → ∃ y, rank y + 1 = rank x ∧ pts y + N ≤ pts x) :
    ∀ x, 1 + N * rank x ≤ pts x := by
  have aux : ∀ k x, rank x ≤ k → 1 + N * rank x ≤ pts x := by
    intro k
    induction k with
    | zero =>
      intro x hx
      have h0 : rank x = 0 := by omega
      simpa [h0] using base x h0
    | succ k ih =>
      intro x hx
      by_cases h0 : rank x = 0
      · simpa [h0] using base x h0
      · obtain ⟨y, hr, hp⟩ := step x (by omega)
        have hy := ih y (by omega)
        rw [← hr, Nat.mul_add]
        simp only [Nat.mul_one]
        omega
  intro x
  exact aux (rank x) x (Nat.le_refl _)

/-- Degree+1 strength supplies enough points for two incident surplus factors per rank. -/
theorem point_budget (d r N P : Nat) (hd : 1 ≤ d) (hr : 1 ≤ r)
    (hN : d+1 ≤ N) (hP : 1+N*r ≤ P) : d+2*r ≤ P := by
  have hm := Nat.mul_le_mul_right r hN
  have hm' := Nat.mul_le_mul_left (d-1) hr
  have he : d+1 = 2+(d-1) := by omega
  rw [he, Nat.add_mul] at hm
  simp only [Nat.mul_one] at hm'
  omega

/-- No triple: each edge capacity is one plus its double flag. -/
theorem local_double_budget {A : Type u} {E : Type v} [DecidableEq E]
    (ps : List A) (es : List E) (assign : A → E) (double : E → Bool) (r : Nat)
    (cover : ∀ p ∈ ps, assign p ∈ es)
    (cap : ∀ e ∈ es, (ps.filter (fun p => decide (assign p = e))).length ≤
      (if double e then 2 else 1))
    (many : es.length+2*r ≤ ps.length) :
    2*r ≤ (es.filter double).length := by
  have h := Bergman56.color_cap_bound ps es assign (fun e => if double e then 2 else 1) cover cap
  rw [Bergman56.capacity_sum] at h
  omega

/-- Sum the two incidence inequalities; one surplus length per double edge pays all ranks. -/
theorem bipartite_double_budget {I : Type u} {J : Type v} {E : Type w}
    [DecidableEq I] [DecidableEq J]
    (is : List I) (js : List J) (ds : List E) (left : E → I) (right : E → J)
    (ri : I → Nat) (rj : J → Nat)
    (ni : is.Nodup) (nj : js.Nodup)
    (ci : ∀ e ∈ ds, left e ∈ is) (cj : ∀ e ∈ ds, right e ∈ js)
    (bi : ∀ i ∈ is, 2*ri i ≤ incidence ds left i)
    (bj : ∀ j ∈ js, 2*rj j ≤ incidence ds right j) :
    (is.map ri).sum + (js.map rj).sum ≤ ds.length := by
  have hi := sum_map_le is (fun i => 2*ri i) (incidence ds left) bi
  have hj := sum_map_le js (fun j => 2*rj j) (incidence ds right) bj
  rw [incidence_sum is ds left ni ci] at hi
  rw [incidence_sum js ds right nj cj] at hj
  have htwoI : (is.map (fun i => 2*ri i)).sum = 2*(is.map ri).sum := by
    induction is with
    | nil => simp
    | cons i is ih =>
      have h : (is.map (fun i => 2*ri i)).sum = 2*(is.map ri).sum := by
        -- the induction hypothesis carries unused context; establish the elementary identity directly
        clear ih hi ci bi ni
        induction is with
        | nil => simp
        | cons a as ha => simp only [List.map_cons, List.sum_cons, ha]; omega
      simp only [List.map_cons, List.sum_cons, h]; omega
  have htwoJ : (js.map (fun j => 2*rj j)).sum = 2*(js.map rj).sum := by
    clear hi hj htwoI ci cj bi bj ni nj
    induction js with
    | nil => simp
    | cons j js ih => simp only [List.map_cons, List.sum_cons, ih]; omega
  rw [htwoI] at hi
  rw [htwoJ] at hj
  omega

/-- Strict counterexample arithmetic: two big adjacent vertices, one double block. -/
theorem sharp_double_star (q : Nat) (hq : 2 ≤ q) :
    let E := 2*q-1
    let L := E+1
    L < E+2 := by simp

/-- Strict counterexample arithmetic: one big vertex, q+1 singleton leaves. -/
theorem sharp_star (q : Nat) : q+1 < q+1+1 := by omega

#print axioms incidence_sum
#print axioms witness_budget
#print axioms point_budget
#print axioms local_double_budget
#print axioms bipartite_double_budget
#print axioms sharp_double_star
#print axioms sharp_star
end BergmanSharp56
