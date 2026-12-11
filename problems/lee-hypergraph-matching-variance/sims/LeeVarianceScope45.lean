import Std

/-! Literal finite uniform matching semantics for Lee, arXiv:2611.17197v1,
Question 9.1 (p.55) and the separate pointwise question (p.56).
This file formalizes necessary unit-activity consequences and exact moment
algebra; it does not assert the asymptotic construction or prove it in Lean. -/
namespace LeeVarianceScope45

abbrev Edge := List Nat
abbrev Family := List Edge

def LinearPair (e f : Edge) : Prop :=
  ∀ a b : Nat, a ∈ e → b ∈ e → a ∈ f → b ∈ f → a = b

def Legal (n d k : Nat) (E : Family) : Prop :=
  E.Nodup ∧
  (∀ e ∈ E, e.Nodup ∧ e.length = k ∧ ∀ v ∈ e, v < n) ∧
  E.Pairwise LinearPair ∧
  (∀ v < n, (E.filter (fun e => e.contains v)).length = d)

def selections {α : Type} : List α → List (List α)
  | [] => [[]]
  | a :: as => selections as ++ (selections as).map (fun l => a :: l)

theorem mem_selections {α : Type} (E M : List α) :
    M ∈ selections E ↔ M.Sublist E := by
  induction E generalizing M with
  | nil => simp [selections]
  | cons a E ih =>
    simp only [selections, List.mem_append, List.mem_map, ih, List.sublist_cons_iff]
    constructor
    · rintro (h | ⟨r, hr, h⟩)
      · exact Or.inl h
      · exact Or.inr ⟨r, h.symm, hr⟩
    · rintro (h | ⟨r, h, hr⟩)
      · exact Or.inl h
      · exact Or.inr ⟨r, hr, h.symm⟩

theorem selections_nodup {α : Type} (E : List α) (h : E.Nodup) :
    (selections E).Nodup := by
  induction E with
  | nil => simp [selections]
  | cons a E ih =>
    obtain ⟨ha, he⟩ := List.nodup_cons.mp h
    rw [selections, List.nodup_append]
    refine ⟨ih he, ?_, ?_⟩
    · unfold List.Nodup
      rw [List.pairwise_map]
      apply (ih he).imp
      intro x y hxy hcon
      exact hxy (List.cons.inj hcon).2
    · intro x hx y hy hxy
      subst y
      obtain ⟨z, _, hz⟩ := List.mem_map.mp hy
      have hs := (mem_selections E x).mp hx
      apply ha (hs.subset _)
      rw [← hz]
      simp

-- A sublist of a fixed distinct edge ordering is the unique canonical
-- representative of the set of its members.
theorem canonical_selection {α : Type} [BEq α] [LawfulBEq α]
    (E M : List α) (he : E.Nodup) (hm : M.Sublist E) :
    E.filter (fun e => M.contains e) = M := by
  induction E generalizing M with
  | nil =>
    have h : M = [] := by simpa using hm
    simp [h]
  | cons a E ih =>
    obtain ⟨ha, he'⟩ := List.nodup_cons.mp he
    rcases List.sublist_cons_iff.mp hm with hm' | ⟨r, hr, hm'⟩
    · have hnot : ¬ a ∈ M := fun h => ha (hm'.subset h)
      have hb : ¬ M.contains a = true := by simpa using hnot
      rw [List.filter_cons_of_neg hb, ih M he' hm']
    · subst M
      have hc : (a :: r).contains a = true := by simp
      rw [List.filter_cons_of_pos hc]
      have hfil : E.filter (fun e => (a :: r).contains e) =
          E.filter (fun e => r.contains e) := by
        apply List.filter_congr
        intro e hmem
        have hne : e ≠ a := fun h => ha (h ▸ hmem)
        simp [hne]
      rw [hfil, ih r he' hm']

def matchings (E : Family) : List Family :=
  (selections E).filter (fun M => decide M.flatten.Nodup)

theorem mem_matchings (E M : Family) :
    M ∈ matchings E ↔ M.Sublist E ∧ M.flatten.Nodup := by
  simp [matchings, mem_selections]

theorem matchings_nodup (E : Family) (h : E.Nodup) : (matchings E).Nodup := by
  exact List.Nodup.sublist List.filter_sublist (selections_nodup E h)

theorem matching_nonempty (E : Family) : 0 < (matchings E).length := by
  have hempty : [] ∈ matchings E := (mem_matchings E []).mpr ⟨by simp, by simp⟩
  cases hm : matchings E with
  | nil => simp [hm] at hempty
  | cons a l => simp

def uncovered (n : Nat) (M : Family) : Nat :=
  ((List.range n).filter (fun v => ! M.flatten.contains v)).length

theorem flatten_length_uniform (M : Family) (k : Nat)
    (h : ∀ e ∈ M, e.length = k) : M.flatten.length = k * M.length := by
  induction M with
  | nil => simp
  | cons a M ih =>
    simp only [List.flatten_cons, List.length_append, List.length_cons]
    rw [h a (by simp), ih (fun e he => h e (by simp [he])), Nat.mul_succ]
    omega

theorem uncovered_exact (n d k : Nat) (E M : Family)
    (hE : Legal n d k E) (hm : M ∈ matchings E) :
    uncovered n M + k * M.length = n := by
  obtain ⟨hs, hn⟩ := (mem_matchings E M).mp hm
  let C := (List.range n).filter (fun v => M.flatten.contains v)
  have hC : C.Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have hv : ∀ v ∈ M.flatten, v < n := by
    intro v h
    obtain ⟨e, he, hv⟩ := List.mem_flatten.mp h
    exact (hE.2.1 e (hs.subset he)).2.2 v hv
  have hsub1 : M.flatten ⊆ C := by
    intro v h
    exact List.mem_filter.mpr ⟨List.mem_range.mpr (hv v h), by simpa using h⟩
  have hsub2 : C ⊆ M.flatten := by
    intro v h
    simpa using (List.mem_filter.mp h).2
  have heq : C.length = M.flatten.length :=
    Nat.le_antisymm (hC.length_le_of_subset hsub2) (hn.length_le_of_subset hsub1)
  have hf : M.flatten.length = k * M.length :=
    flatten_length_uniform M k (fun e he => (hE.2.1 e (hs.subset he)).2.1)
  have hcount := List.length_eq_countP_add_countP (fun v => M.flatten.contains v) (l := List.range n)
  rw [List.countP_eq_length_filter, List.countP_eq_length_filter] at hcount
  have hneg : (List.range n).filter (fun v => decide ¬ M.flatten.contains v = true) =
      (List.range n).filter (fun v => ! M.flatten.contains v) := by
    apply List.filter_congr
    intro v _
    cases M.flatten.contains v <;> decide
  rw [hneg, List.length_range] at hcount
  change n = C.length + uncovered n M at hcount
  omega

def s1 (xs : List Int) : Int := xs.sum
def s2 (xs : List Int) : Int := (xs.map fun x => x*x).sum
-- For the uniform law: variance = varianceNumerator / xs.length^2.
def varianceNumerator (xs : List Int) : Int := (xs.length : Int) * s2 xs - (s1 xs)^2

theorem affine_s1 (xs : List Int) (a b : Int) :
    s1 (xs.map fun x => a + b*x) = (xs.length : Int)*a + b*s1 xs := by
  induction xs with
  | nil => simp [s1]
  | cons x xs ih =>
    simp only [s1, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add] at ih ⊢
    grind

theorem affine_s2 (xs : List Int) (a b : Int) :
    s2 (xs.map fun x => a+b*x) = (xs.length : Int)*a*a + 2*a*b*s1 xs + b*b*s2 xs := by
  induction xs with
  | nil => simp [s1, s2]
  | cons x xs ih =>
    simp only [s2, s1, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add] at ih ⊢
    grind

theorem affine_variance (xs : List Int) (a b : Int) :
    varianceNumerator (xs.map fun x => a+b*x) = b*b*varianceNumerator xs := by
  unfold varianceNumerator
  rw [affine_s1, affine_s2, List.length_map]
  grind

def sqdistSum (x : Int) (xs : List Int) : Int := (xs.map fun y => (x-y)*(x-y)).sum

theorem sqdist_sum (x : Int) (xs : List Int) :
    sqdistSum x xs = (xs.length : Int)*x*x - 2*x*s1 xs + s2 xs := by
  induction xs with
  | nil => simp [sqdistSum, s1, s2]
  | cons y ys ih =>
    simp only [sqdistSum, s1, s2, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add] at ih ⊢
    grind

theorem sum_sqdist_nonneg (x : Int) (xs : List Int) : 0 ≤ sqdistSum x xs := by
  induction xs with
  | nil => simp [sqdistSum]
  | cons y ys ih =>
    simp only [sqdistSum, List.map_cons, List.sum_cons] at ih ⊢
    have h : 0 ≤ (x-y)*(x-y) := by
      by_cases hp : 0 ≤ x-y
      · exact Int.mul_nonneg hp hp
      · have hn : x-y ≤ 0 := by omega
        exact Int.mul_nonneg_of_nonpos_of_nonpos hn hn
    omega

theorem variance_nonneg (xs : List Int) : 0 ≤ varianceNumerator xs := by
  induction xs with
  | nil => simp [varianceNumerator, s1, s2]
  | cons x xs ih =>
    have h := sum_sqdist_nonneg x xs
    have heq : varianceNumerator (x :: xs) = varianceNumerator xs + sqdistSum x xs := by
      rw [sqdist_sum]
      simp only [varianceNumerator, s1, s2, List.map_cons, List.sum_cons,
        List.length_cons, Int.natCast_add]
      grind
    rw [heq]
    omega

def vacancyValues (n : Nat) (E : Family) : List Int :=
  (matchings E).map fun M => (uncovered n M : Int)
def matchingValues (E : Family) : List Int := (matchings E).map fun M => (M.length : Int)

theorem vacancy_variance_exact (n d k : Nat) (E : Family) (hE : Legal n d k E) :
    varianceNumerator (vacancyValues n E) = (k : Int)^2 * varianceNumerator (matchingValues E) := by
  have heq : vacancyValues n E = (matchingValues E).map (fun x => (n : Int) + -(k : Int)*x) := by
    unfold vacancyValues matchingValues
    rw [List.map_map]
    apply List.map_congr_left
    intro M hm
    have h := uncovered_exact n d k E M hE hm
    simp only [Function.comp_apply]
    have hi : (uncovered n M : Int) + (k : Int)*(M.length : Int) = n := by
      exact_mod_cast h
    grind
  rw [heq, affine_variance]
  grind

-- Since n <= d^C is equivalent to d >= n^(1/C) for positive n,d,C,
-- this is a necessary upper bound for the uniform sharp-variance assertion.
-- Multiplication by the positive matching-count squared and the k-th power
-- avoid importing real exponentiation. The factor 2 can be any constant >1.
def UnitUpper : Prop :=
  ∀ k C : Nat, 3 ≤ k → 0 < C → ∃ D : Nat, ∀ n d : Nat, ∀ E : Family,
    D ≤ d → 0 < d → 0 < n → n ≤ d^C → Legal n d k E →
    (d : Int) * varianceNumerator (vacancyValues n E)^k ≤
      ((2 : Int) * n * ((matchings E).length : Int)^2)^k

def UnitDivergence : Prop :=
  ∃ k C : Nat, 3 ≤ k ∧ 0 < C ∧ ∀ R D : Nat, 0 < R →
    ∃ n d : Nat, ∃ E : Family, D ≤ d ∧ 0 < d ∧ 0 < n ∧ n ≤ d^C ∧ Legal n d k E ∧
    ((R : Int) * n * ((matchings E).length : Int)^2)^k <
      (d : Int) * varianceNumerator (vacancyValues n E)^k

theorem divergence_refutes_unit_upper : UnitDivergence → ¬ UnitUpper := by
  intro h hu
  obtain ⟨k, C, hk, hC, hc⟩ := h
  obtain ⟨D, hD⟩ := hu k C hk hC
  obtain ⟨n,d,E,hd,hpos,hn,hpoly,hE,hgt⟩ := hc 2 D (by decide)
  exact Int.not_lt_of_ge (hD n d E hd hpos hn hpoly hE) hgt

def vacancyCount (E : Family) (v : Nat) : Nat :=
  ((matchings E).filter (fun M => ! M.flatten.contains v)).length

-- Necessary eventual pointwise upper bound for the separate p.56 question.
def PointwiseUpper : Prop :=
  ∀ k C : Nat, 3 ≤ k → 0 < C → ∃ D : Nat, ∀ n d v : Nat, ∀ E : Family,
    D ≤ d → 0 < d → v < n → n ≤ d^C → Legal n d k E →
    d * vacancyCount E v ^ k ≤ (2 * (matchings E).length)^k

def PointwiseDivergence : Prop :=
  ∃ k C : Nat, 3 ≤ k ∧ 0 < C ∧ ∀ R D : Nat, 0 < R →
    ∃ n d v : Nat, ∃ E : Family, D ≤ d ∧ 0 < d ∧ v < n ∧ n ≤ d^C ∧ Legal n d k E ∧
    (R * (matchings E).length)^k < d * vacancyCount E v ^ k

theorem pointwise_divergence_refutes_upper : PointwiseDivergence → ¬ PointwiseUpper := by
  intro h hu
  obtain ⟨k,C,hk,hC,hc⟩ := h
  obtain ⟨D,hD⟩ := hu k C hk hC
  obtain ⟨n,d,v,E,hd,hpos,hv,hpoly,hE,hgt⟩ := hc 2 D (by decide)
  have hle := hD n d v E hd hpos hv hpoly hE
  omega

#print axioms mem_selections
#print axioms selections_nodup
#print axioms canonical_selection
#print axioms mem_matchings
#print axioms matchings_nodup
#print axioms matching_nonempty
#print axioms uncovered_exact
#print axioms affine_variance
#print axioms variance_nonneg
#print axioms vacancy_variance_exact
#print axioms divergence_refutes_unit_upper
#print axioms pointwise_divergence_refutes_upper
end LeeVarianceScope45
