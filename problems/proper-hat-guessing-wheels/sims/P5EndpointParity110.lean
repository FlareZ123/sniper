import Std

namespace P5EndpointParity110

/-- The alternating sum of the first `2*r` edges of a path. -/
def evenAlt (x : Nat → Int) : Nat → Int
  | 0 => 0
  | r+1 => evenAlt x r + x (2*r) - x (2*r+1)

/-- On an edge-sum potential, alternating sums telescope. -/
theorem evenAlt_tel (x u : Nat → Int) (r : Nat)
    (h : ∀ i, i < 2*r → x i = u i + u (i+1)) :
    evenAlt x r = u 0 - u (2*r) := by
  induction r with
  | zero => simp [evenAlt]
  | succ r ih =>
    rw [evenAlt, ih (fun i hi => h i (by omega))]
    rw [h (2*r) (by omega), h (2*r+1) (by omega)]
    have he : 2 * (r+1) = 2*r+1+1 := by omega
    rw [he]
    omega

/-- The corresponding alternating sum along an odd-length path. -/
theorem oddAlt_tel (x u : Nat → Int) (r : Nat)
    (h : ∀ i, i < 2*r+1 → x i = u i + u (i+1)) :
    evenAlt x r + x (2*r) = u 0 + u (2*r+1) := by
  rw [evenAlt_tel x u r (fun i hi => h i (by omega)), h (2*r) (by omega)]
  omega

/-- Nonnegative counts of edges with alternating signs. -/
def posCount (x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | r+1 => posCount x r + x (2*r)

def negCount (x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | r+1 => negCount x r + x (2*r+1)

theorem alt_counts (x : Nat → Nat) (r : Nat) :
    evenAlt (fun i => (x i : Int)) r = (posCount x r : Int) - (negCount x r : Int) := by
  induction r with
  | zero => simp [evenAlt,posCount,negCount]
  | succ r ih =>
    simp only [evenAlt, posCount, negCount, ih, Int.natCast_add]
    omega

/-- In an odd cycle with a fixed target colour removed, the two end
potentials are -1. Thus the negative edges need two more directed target
occurrences than the positive edges. -/
theorem odd_target_balance (x : Nat → Nat) (u : Nat → Int) (r : Nat)
    (h : ∀ i, i < 2*r+1 → (x i : Int) = u i + u (i+1))
    (hstart : u 0 = -1) (hend : u (2*r+1) = -1) :
    negCount x r = posCount x (r+1) + 2 := by
  have ht := oddAlt_tel (fun i => (x i : Int)) u r h
  rw [alt_counts, hstart, hend] at ht
  simp only [posCount]
  omega

/-- Summing the two-per-colour lower bound. -/
theorem count_lower (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, 2 ≤ x.1) :
    2 * xs.length ≤ (xs.map (fun x => x.1 + x.2)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    omega

/-- There are only two ordered observations per cycle edge, so every
negative count is exactly two and every positive/outside count is zero. -/
theorem budget_saturation (xs : List (Nat × Nat)) (outside : Nat)
    (h : ∀ x ∈ xs, 2 ≤ x.1)
    (hb : (xs.map (fun x => x.1 + x.2)).sum + outside ≤ 2 * xs.length) :
    outside = 0 ∧ ∀ x ∈ xs, x.1 = 2 ∧ x.2 = 0 := by
  have hlow := count_lower xs h
  have hz : outside = 0 := by omega
  refine ⟨hz, ?_⟩
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 2 ≤ x.1 := fun x hx => h x (by simp [hx])
    have htl := count_lower xs ht
    simp only [List.length_cons, List.map_cons, List.sum_cons] at hb
    have hae : a.1 = 2 ∧ a.2 = 0 := by omega
    have hbt : (xs.map (fun x => x.1 + x.2)).sum + outside ≤ 2 * xs.length := by omega
    have htail := ih ht hbt (count_lower xs ht)
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · simpa [he] using hae
    · exact htail x hm

theorem evenAlt_zero (r : Nat) : evenAlt (fun _ => 0) r = 0 := by
  induction r with
  | zero => rfl
  | succ r ih => simp [evenAlt, ih]

/-- A target not occurring at any of the directed observations around an
odd cycle has potential zero at every vertex of that cycle. -/
theorem zero_odd_cycle (u : Nat → Int) (r : Nat)
    (hc : u (2*r+1) = u 0)
    (hz : ∀ i, i < 2*r+1 → u i + u (i+1) = 0) :
    ∀ i, i ≤ 2*r+1 → u i = 0 := by
  have hs := evenAlt_zero r
  have he := oddAlt_tel (fun _ => 0) u r (fun i hi => (hz i hi).symm)
  simp only [hs, Int.add_zero, hc] at he
  have h0 : u 0 = 0 := by omega
  intro i hi
  induction i with
  | zero => exact h0
  | succ i ih =>
    have hprev := ih (by omega)
    have hn := hz i (by omega)
    omega

/-- In particular an outside colour cannot be adjacent to a cycle vertex:
its potential there would be -1. -/
theorem outside_neighbor_impossible (u : Nat → Int) (r i : Nat)
    (hc : u (2*r+1) = u 0)
    (hz : ∀ j, j < 2*r+1 → u j + u (j+1) = 0)
    (hi : i ≤ 2*r+1) (hadj : u i = -1) : False := by
  have he := zero_odd_cycle u r hc hz i hi
  omega

#print axioms evenAlt_tel
#print axioms oddAlt_tel
#print axioms alt_counts
#print axioms odd_target_balance
#print axioms count_lower
#print axioms budget_saturation
#print axioms zero_odd_cycle
#print axioms outside_neighbor_impossible

end P5EndpointParity110
