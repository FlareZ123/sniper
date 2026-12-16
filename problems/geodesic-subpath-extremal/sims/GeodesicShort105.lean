import Std

/-! Diameter <=3: all distinct-endpoint geodesics have the same number
of internal vertices (0, 1, or 2), and can be coded by lists over the
n-2 vertices other than the endpoints. This file checks the resulting
literal finite counting bound and the five numerical inequalities. -/
namespace GeodesicShort105

def codes (m : Nat) : Nat → List (List (Fin m))
  | 0 => [[]]
  | k+1 => (List.finRange m).flatMap (fun x => (codes m k).map (x :: ·))

theorem codes_complete {m k : Nat} (xs : List (Fin m)) (h : xs.length = k) :
    xs ∈ codes m k := by
  induction xs generalizing k with
  | nil => subst k; simp [codes]
  | cons x xs ih =>
    cases k with
    | zero => simp at h
    | succ k =>
      have hx : xs.length = k := by simpa using h
      simp only [codes, List.mem_flatMap, List.mem_map]
      exact ⟨x, List.mem_finRange x, xs, ih hx, rfl⟩

-- A helper for a sum of a constant list.
theorem sum_const_map {α : Type} (l : List α) (c : Nat) :
    (l.map (fun _ => c)).sum = l.length * c := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem codes_length (m k : Nat) : (codes m k).length = m^k := by
  induction k with
  | zero => simp [codes]
  | succ k ih =>
    simp only [codes, List.length_flatMap, List.length_map, ih]
    rw [sum_const_map]
    simp [Nat.pow_succ, Nat.mul_comm]

/-- The list contains actual different internal vertex sequences, all
of the fixed geodesic length; no injectivity assumption beyond nodup. -/
theorem path_code_bound (m k : Nat) (paths : List (List (Fin m)))
    (h : paths.Nodup) (len : ∀ p ∈ paths, p.length = k) :
    paths.length ≤ m^k := by
  have sub : paths ⊆ codes m k := fun p hp => codes_complete p (len p hp)
  simpa [codes_length] using h.length_le_of_subset sub

theorem diameter_three_pair (m k : Nat) (paths : List (List (Fin m)))
    (hm : 1 ≤ m) (hk : k ≤ 2) (h : paths.Nodup)
    (len : ∀ p ∈ paths, p.length = k) : paths.length ≤ m*m := by
  have hb := path_code_bound m k paths h len
  have hpow : m^k ≤ m*m := by
    have hcases : k=0 ∨ k=1 ∨ k=2 := by omega
    rcases hcases with rfl | rfl | rfl
    · simpa using Nat.mul_le_mul hm hm
    · simpa using Nat.mul_le_mul_left m hm
    · simp [Nat.pow_succ]
  exact Nat.le_trans hb hpow

-- A finite family of unordered distinct-endpoint pairs, one per entry.
theorem sum_bound (counts : List Nat) (cap : Nat)
    (h : ∀ c ∈ counts, c ≤ cap) : counts.sum ≤ counts.length * cap := by
  induction counts with
  | nil => simp
  | cons c cs ih =>
    have hc := h c (by simp)
    have hs := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

def pairs : Nat → List (Nat × Nat)
  | 0 => []
  | n+1 => pairs n ++ (List.range n).map (fun i => (i,n))

theorem pairs_complete {n i j : Nat} (hij : i < j) (hjn : j < n) :
    (i,j) ∈ pairs n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hj : j < n
    · simp [pairs, ih hj]
    · have he : j = n := by omega
      subst j
      simp only [pairs, List.mem_append, List.mem_map, List.mem_range]
      exact Or.inr ⟨i, hij, rfl⟩

theorem pairs_length_twice (n : Nat) : 2*(pairs n).length = n*(n-1) := by
  induction n with
  | zero => simp [pairs]
  | succ n ih =>
    simp only [pairs, List.length_append, List.length_map, List.length_range, Nat.mul_add, ih]
    cases n with
    | zero => decide
    | succ n => simp [Nat.add_mul, Nat.mul_add]; omega

/-- Sum of counts over a duplicate-free collection of oriented endpoint
pairs (smaller endpoint first), plus the n singleton paths. -/
theorem short_total_bound (n : Nat) (es : List (Nat × Nat))
    (nodup : es.Nodup) (within : ∀ e ∈ es, e.1 < e.2 ∧ e.2 < n)
    (c : Nat × Nat → Nat) (cap : ∀ e ∈ es, c e ≤ (n-2)*(n-2)) :
    n + (es.map c).sum ≤ n + (n*(n-1)/2)*((n-2)*(n-2)) := by
  have hs : es ⊆ pairs n := fun e he => pairs_complete (within e he).1 (within e he).2
  have hl := nodup.length_le_of_subset hs
  have hpair := pairs_length_twice n
  have hlen : es.length ≤ n*(n-1)/2 := by omega
  have hsum := sum_bound (es.map c) ((n-2)*(n-2)) (by
    intro x hx
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
    exact cap e he)
  rw [List.length_map] at hsum
  exact Nat.add_le_add_left (Nat.le_trans hsum (Nat.mul_le_mul_right _ hlen)) _

def K : Nat → Nat
  | 35 => 1245101
  | 36 => 1786395
  | 37 => 2603233
  | 38 => 3735017
  | 39 => 5358876
  | _ => 0

theorem five_short_diameters (i : Fin 5) :
    let n := i.val+35
    n + (n*(n-1)/2)*((n-2)*(n-2)) < K n := by
  decide +revert

#print axioms path_code_bound
#print axioms diameter_three_pair
#print axioms pairs_complete
#print axioms pairs_length_twice
#print axioms short_total_bound
#print axioms five_short_diameters
end GeodesicShort105
