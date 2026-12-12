import Std

namespace LiminalCharge47

/-- The arithmetic support window for the second charged cell. -/
theorem support_window (t s b : Nat)
    (hb : b + 1 = t) (hs : s ≤ b) (hbs : b ≤ s + 1) :
    s < t ∧ t ≤ s + 2 := by omega

/-- For positive rounds separated by at least two, their two preceding
    rounds are disjoint. Using addition avoids truncated subtraction. -/
theorem windows_disjoint (t u s : Nat)
    (hgap : t + 2 ≤ u) (ht : s < t) (hu : u ≤ s + 2) : False := by omega

private theorem charges_length {m : Nat} (l r : Nat → Fin m) (ts : List Nat) :
    (ts.flatMap (fun t => [l t, r t])).length = 2 * ts.length := by
  induction ts with
  | nil => simp
  | cons t ts ih => simp [ih]; omega

private theorem charges_nodup {m : Nat} (l r : Nat → Fin m) (cov : Fin m → Nat)
    (ts : List Nat) (sep : ts.Pairwise (fun t u => t + 2 ≤ u))
    (hwin : ∀ t ∈ ts, l t ≠ r t ∧
       (∀ x ∈ [l t, r t], cov x < t ∧ t ≤ cov x + 2)) :
    (ts.flatMap (fun t => [l t, r t])).Nodup := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have hp := List.pairwise_cons.mp sep
    have hl := hwin t (by simp)
    have htail := ih hp.2 (fun u hu => hwin u (by simp [hu]))
    change ([l t, r t] ++ ts.flatMap (fun u => [l u, r u])).Nodup
    apply List.nodup_append.mpr
    refine ⟨by simpa using hl.1, htail, ?_⟩
    intro x hx y hy heq
    subst y
    obtain ⟨u, hu, hxu⟩ := List.mem_flatMap.mp hy
    have htu := hp.1 u hu
    have ht := hl.2 x hx
    have hu' := (hwin u (by simp [hu])).2 x hxu
    omega

/-- A distinct still-uncovered cell plus two disjoint charges per idle
    round imply the exact integer idle bound. -/
theorem idle_bound {m : Nat} (l r : Nat → Fin m) (cov : Fin m → Nat)
    (ts : List Nat) (z : Fin m)
    (sep : ts.Pairwise (fun t u => t + 2 ≤ u))
    (hwin : ∀ t ∈ ts, l t ≠ r t ∧
       (∀ x ∈ [l t, r t], cov x < t ∧ t ≤ cov x + 2))
    (late : ∀ t ∈ ts, t ≤ cov z) :
    2 * ts.length + 1 ≤ m := by
  let cs := ts.flatMap (fun t => [l t, r t])
  have hn : cs.Nodup := charges_nodup l r cov ts sep hwin
  have hz : z ∉ cs := by
    intro hz
    obtain ⟨t, ht, hzt⟩ := List.mem_flatMap.mp hz
    have h := (hwin t ht).2 z hzt
    have h' := late t ht
    omega
  have hnod : (z :: cs).Nodup := List.nodup_cons.mpr ⟨hz, hn⟩
  have hcard := hnod.length_le_of_subset (fun x _ => List.mem_finRange x)
  rw [List.length_finRange, List.length_cons] at hcard
  have hlen : cs.length = 2 * ts.length := charges_length l r ts
  omega

/-- A round with coverage is charged to a cell covered in that round. -/
theorem progress_bound {m : Nat} (p : Nat → Fin m) (cov : Fin m → Nat)
    (ts : List Nat) (inc : ts.Pairwise (fun t u => t < u))
    (h : ∀ t ∈ ts, cov (p t) = t) : ts.length ≤ m := by
  have hnd : (ts.map p).Nodup := by
    change List.Pairwise (fun a b => a ≠ b) (ts.map p)
    apply List.pairwise_map.mpr
    apply inc.imp_of_mem
    intro t u ht hu htu heq
    have ht' := h t ht
    have hu' := h u hu
    rw [heq] at ht'
    omega
  have hc := hnd.length_le_of_subset (fun x _ => List.mem_finRange x)
  simpa using hc

private theorem filter_partition {α : Type} (p : α → Bool) (ts : List α) :
    (ts.filter p).length + (ts.filter (fun t => !p t)).length = ts.length := by
  induction ts with
  | nil => simp
  | cons a ts ih => cases h : p a <;> simp [h, ← ih] <;> omega

/-- Complete discrete charging theorem, from actual positive rounds. -/
theorem total_bound {m T : Nat} (idle : Nat → Bool) (l r p : Nat → Fin m)
    (cov : Fin m → Nat) (z : Fin m)
    (no_adj : ∀ t, idle t = true → idle (t + 1) = false)
    (hlocal : ∀ t ∈ List.range' 1 T, idle t = true → l t ≠ r t ∧
       (∀ x ∈ [l t, r t], cov x < t ∧ t ≤ cov x + 2))
    (hlate : ∀ t ∈ List.range' 1 T, idle t = true → t ≤ cov z)
    (hprogress : ∀ t ∈ List.range' 1 T, idle t = false → cov (p t) = t) :
    T + 2 ≤ m + (m - 1) / 2 + 2 := by
  let ts := List.range' 1 T
  let is := ts.filter idle
  let ps := ts.filter (fun t => !idle t)
  have hi : is.Pairwise (fun t u => t + 2 ≤ u) := by
    apply List.pairwise_filter.mpr
    apply (List.pairwise_lt_range' (s := 1) (n := T)).imp
    intro t u htu ht hu
    have hh := no_adj t ht
    by_cases hn : t + 2 ≤ u
    · exact hn
    ·
      have : u = t + 1 := by omega
      rw [this] at hu
      simp_all
  have hcount := idle_bound l r cov is z hi
    (fun t ht => hlocal t (List.mem_filter.mp ht).1 (List.mem_filter.mp ht).2)
    (fun t ht => hlate t (List.mem_filter.mp ht).1 (List.mem_filter.mp ht).2)
  have hp := progress_bound p cov ps
    ((List.pairwise_lt_range' (s := 1) (n := T)).filter _)
    (fun t ht => hprogress t (List.mem_filter.mp ht).1 (by simpa using (List.mem_filter.mp ht).2))
  have hpart : is.length + ps.length = T := by
    simpa [is, ps, ts] using filter_partition idle ts
  omega

/-- Each idle round has a progress round immediately before it. This
    is enough for the universal two-round-per-cell bound. -/
theorem universal_bound {m T : Nat} (idle : Nat → Bool) (p : Nat → Fin m)
    (cov : Fin m → Nat) (z : Fin m)
    (prev : ∀ t ∈ List.range' 1 T, idle t = true → 1 < t ∧ cov (p (t-1)) = t-1)
    (late : ∀ t ∈ List.range' 1 T, idle t = true → t ≤ cov z)
    (progress : ∀ t ∈ List.range' 1 T, idle t = false → cov (p t) = t) :
    T + 2 ≤ 2*m+1 := by
  let ts := List.range' 1 T
  let is := ts.filter idle
  let ps := ts.filter (fun t => !idle t)
  have hnd : (is.map (fun t => p (t-1))).Nodup := by
    change List.Pairwise (fun a b => a ≠ b) (is.map (fun t => p (t-1)))
    apply List.pairwise_map.mpr
    have inc : is.Pairwise (fun t u => t < u) :=
      (List.pairwise_lt_range' (s := 1) (n := T)).filter _
    apply inc.imp_of_mem
    intro t u ht hu htu heq
    have ht' := prev t (List.mem_filter.mp ht).1 (List.mem_filter.mp ht).2
    have hu' := prev u (List.mem_filter.mp hu).1 (List.mem_filter.mp hu).2
    rw [heq] at ht'
    omega
  have hz : z ∉ is.map (fun t => p (t-1)) := by
    intro hz
    obtain ⟨t, ht, he⟩ := List.mem_map.mp hz
    have ht' := prev t (List.mem_filter.mp ht).1 (List.mem_filter.mp ht).2
    have hlate := late t (List.mem_filter.mp ht).1 (List.mem_filter.mp ht).2
    rw [he] at ht'
    omega
  have hc := (List.nodup_cons.mpr ⟨hz,hnd⟩).length_le_of_subset
    (fun x _ => List.mem_finRange x)
  have hcard : is.length + 1 ≤ m := by simpa using hc
  have hp := progress_bound p cov ps
    ((List.pairwise_lt_range' (s := 1) (n := T)).filter _)
    (fun t ht => progress t (List.mem_filter.mp ht).1 (by simpa using (List.mem_filter.mp ht).2))
  have hpart : is.length + ps.length = T := by
    simpa [is, ps, ts] using filter_partition idle ts
  omega

/-- First ordinary-leaf reveal time in the reverse two-cell schedule,
    with cell indices starting at zero. -/
def first (i : Nat) : Nat := 3 * (i / 2) + 1 + i % 2

theorem first_increases (i j : Nat) (h : i < j) : first i < first j := by
  unfold first
  omega

theorem ordinary_spacing (i j s t : Nat) (h : i < j)
    (hs : first i ≤ s) (ht : t ≤ first j + 1) :
    t < s + 2 * (j-i) + 2 := by
  unfold first at *
  omega

theorem ordinary_same_cell (i s t : Nat) (hs : first i ≤ s)
    (ht : t ≤ first i + 1) : t < s + 2 := by omega

/-- A connector in the first (even-indexed) cell of a block is revealed
    at the second round. Its distance to a later ordinary leaf is 2(j-i). -/
theorem connector_forward (i j t : Nat) (he : i % 2 = 0) (h : i < j)
    (ht : t ≤ first j + 1) : t < first i + 1 + 2*(j-i) := by
  unfold first at *
  omega

/-- Ordinary leaf from an earlier or the same cell to the connector. -/
theorem connector_backward (i j s : Nat) (h : j ≤ i) (hs : first j ≤ s) :
    first i + 1 < s + 2*(i-j) + 2 := by
  unfold first at *
  omega

theorem connectors_spacing (i j : Nat) (h : i < j)
    (hi : i % 2 = 0) (hj : j % 2 = 0) :
    first j + 1 < first i + 1 + 2*(j-i) := by
  unfold first at *
  omega

theorem exact_gap (m : Nat) (hm : 0 < m) :
    (2*m+1) - (m+(m-1)/2+2) = m/2 := by omega

theorem exact_even (s : Nat) (hs : 0 < s) :
    2*s+(2*s-1)/2+2 = 3*s+1 := by omega

theorem exact_odd (s : Nat) :
    (2*s+1)+(2*s+1-1)/2+2 = 3*s+3 := by omega

#print axioms support_window
#print axioms windows_disjoint
#print axioms idle_bound
#print axioms progress_bound
#print axioms total_bound
#print axioms universal_bound
#print axioms first_increases
#print axioms ordinary_spacing
#print axioms ordinary_same_cell
#print axioms connector_forward
#print axioms connector_backward
#print axioms connectors_spacing
#print axioms exact_gap
#print axioms exact_even
#print axioms exact_odd

end LiminalCharge47
