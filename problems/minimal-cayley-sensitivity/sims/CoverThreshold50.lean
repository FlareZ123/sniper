import Lean

/-! Core-only formalization of the threshold reduction for finite bipartite covers.
The two lists enumerate fiber occupancies on the two opposite bipartition classes.
The final statements do not assume any unproved mathematical axioms. -/
namespace CoverThreshold50

def countAtLeast (l : List Nat) (t : Nat) : Nat :=
  l.countP (fun x => decide (t ≤ x))

private theorem countAtLeast_cons (x : Nat) (l : List Nat) (t : Nat) :
    countAtLeast (x::l) t = countAtLeast l t + (if t ≤ x then 1 else 0) := by
  simp [countAtLeast, List.countP_cons]

private theorem sum_pred (l : List Nat) :
    (l.map Nat.pred).sum + countAtLeast l 1 = l.sum := by
  induction l with
  | nil => simp [countAtLeast]
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons, countAtLeast_cons, List.sum_cons]
    cases x with
    | zero => simp [Nat.pred] at *; omega
    | succ x => simp [Nat.pred] at *; omega

private theorem sum_clip (r : Nat) (l : List Nat)
    (h : ∀ x ∈ l, x ≤ r+1) :
    (l.map (fun x => min r x)).sum + countAtLeast l (r+1) = l.sum := by
  induction l with
  | nil => simp [countAtLeast]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ r+1 := fun y hy => h y (by simp [hy])
    have hh := ih ht
    rw [List.map_cons, List.sum_cons, countAtLeast_cons, List.sum_cons]
    by_cases hc : r+1 ≤ x
    · have he : x = r+1 := by omega
      subst x
      simp; omega
    · have he : x ≤ r := by omega
      simp [hc, Nat.min_eq_right he]; omega

private theorem count_pred (l : List Nat) (t : Nat) (ht : 1 ≤ t) :
    countAtLeast (l.map Nat.pred) t = countAtLeast l (t+1) := by
  induction l with
  | nil => simp [countAtLeast]
  | cons x xs ih =>
    rw [List.map_cons, countAtLeast_cons, countAtLeast_cons, ih]
    have hh : t ≤ x-1 ↔ t+1 ≤ x := by omega
    simp [Nat.pred_eq_sub_one, hh]

private theorem count_clip (r : Nat) (l : List Nat) (t : Nat) (ht : t ≤ r) :
    countAtLeast (l.map (fun x => min r x)) t = countAtLeast l t := by
  induction l with
  | nil => simp [countAtLeast]
  | cons x xs ih =>
    rw [List.map_cons, countAtLeast_cons, countAtLeast_cons, ih]
    have hh : t ≤ min r x ↔ t ≤ x := by omega
    simp [hh]

/-- Exact opposite-threshold majority principle. N is the size of one base part. -/
theorem opposite_threshold (r N : Nat) (a b : List Nat)
    (ha : ∀ x ∈ a, x ≤ r) (hb : ∀ x ∈ b, x ≤ r)
    (h : r*N < a.sum+b.sum) :
    ∃ t, 1 ≤ t ∧ t ≤ r ∧ N < countAtLeast a t + countAtLeast b (r+1-t) := by
  induction r generalizing a b with
  | zero =>
    have zsum (l : List Nat) (hl : ∀ x ∈ l, x ≤ 0) : l.sum = 0 := by
      induction l with
      | nil => simp
      | cons x xs ih =>
        have hx := hl x (by simp)
        have ht : ∀ y ∈ xs, y ≤ 0 := fun y hy => hl y (by simp [hy])
        rw [List.sum_cons, ih ht]; omega
    have az := zsum a ha
    have bz := zsum b hb
    omega
  | succ r ih =>
    by_cases hfirst : N < countAtLeast a 1 + countAtLeast b (r+1)
    · exact ⟨1, by omega, by omega, by simpa using hfirst⟩
    · have ha' : ∀ x ∈ a.map Nat.pred, x ≤ r := by
        intro x hx
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
        have hh := ha y hy
        simp [Nat.pred_eq_sub_one]
        omega
      have hb' : ∀ x ∈ b.map (fun x => min r x), x ≤ r := by
        intro x hx
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
        omega
      have hsum : r*N < (a.map Nat.pred).sum + (b.map (fun x => min r x)).sum := by
        have h1 := sum_pred a
        have h2 := sum_clip r b hb
        rw [Nat.succ_mul] at h
        omega
      obtain ⟨t,ht1,ht2,ht3⟩ := ih (a.map Nat.pred) (b.map (fun x => min r x)) ha' hb' hsum
      refine ⟨t+1, by omega, by omega, ?_⟩
      rw [count_pred a t ht1, count_clip r b (r+1-t) (by omega)] at ht3
      have eq : r.succ+1-(t+1) = r+1-t := by omega
      rw [eq]
      exact ht3

/-- The selected sets on both ends of a matching. Each pair is a matched edge. -/
def leftCount (l : List (Bool × Bool)) : Nat := l.countP Prod.fst

def rightCount (l : List (Bool × Bool)) : Nat := l.countP Prod.snd

def bothCount (l : List (Bool × Bool)) : Nat := l.countP (fun p => p.1 && p.2)

/-- Inclusion-exclusion lower bound for edges with both endpoints selected. -/
theorem matching_intersection (l : List (Bool × Bool)) :
    leftCount l + rightCount l ≤ l.length + bothCount l := by
  induction l with
  | nil => simp [leftCount,rightCount,bothCount]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;>
      simp [leftCount,rightCount,bothCount] at * <;> omega

/-- Opposite thresholds force each selected base neighbor to contribute at least
    k+1-t matching edges, where k is the occupancy of the fiber being counted. -/
theorem threshold_matching (l : List (Bool × Bool)) (r t k : Nat)
    (hlen : l.length = r) (hk : leftCount l = k)
    (ht : t ≤ k) (hr : t ≤ r) (hy : r+1-t ≤ rightCount l) :
    k+1-t ≤ bothCount l := by
  have h := matching_intersection l
  omega

private theorem sum_lower (l : List Nat) (s : Nat) (h : ∀ x ∈ l, s ≤ x) :
    l.length*s ≤ l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    rw [List.length_cons, Nat.succ_mul, List.sum_cons]
    omega

/-- Sharper row bound, not just r times the cover degree. If every selected
    neighboring fiber contributes at least k+1-t edges, and each of the k
    selected lifts has degree at most D, the base row degree is at most tD. -/
theorem threshold_row_bound (l : List Nat) (t k D : Nat)
    (ht : 1 ≤ t) (hk : t ≤ k)
    (hl : ∀ x ∈ l, k+1-t ≤ x) (hdeg : l.sum ≤ k*D) :
    l.length ≤ t*D := by
  let e := k-t
  have he : k = t+e := by omega
  have hke : k+1-t = e+1 := by omega
  have h1 : k ≤ t*(e+1) := by
    rw [Nat.mul_succ, he]
    have hh := Nat.mul_le_mul_right e ht
    simp at hh
    omega
  have h2 : l.length*(e+1) ≤ k*D := by
    have h := sum_lower l (k+1-t) hl
    rw [hke] at h
    omega
  have h3 := Nat.mul_le_mul_right D h1
  have h4 : l.length*(e+1) ≤ (t*D)*(e+1) := by
    calc
      l.length*(e+1) ≤ k*D := h2
      _ ≤ (t*(e+1))*D := h3
      _ = (t*D)*(e+1) := by ac_rfl
  exact Nat.le_of_mul_le_mul_right h4 (by omega)

#print axioms opposite_threshold
#print axioms matching_intersection
#print axioms threshold_matching
#print axioms threshold_row_bound
end CoverThreshold50
