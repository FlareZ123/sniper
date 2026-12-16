import Std

/- Arithmetic and finite-colour sublemmas for the repeated-label quota-cycle
   construction. Counts refer to distinct labels of a row. The combinatorial
   pairing, list of actual swaps, and their global concatenation are proved
   in the accompanying manuscript, not asserted as axioms here. -/
namespace QuotaCycles28

/-- A feasible row cannot be tight in two colours with strictly super-rank
    combined quota. -/
theorem unique_tight (r u v x y : Nat)
    (hstrict : r < u + v) (hdisj : x + y ≤ r)
    (hx : x = u) (hy : y = v) : False := by omega

/-- After removing one tight-colour element and adding a different colour,
    if the new colour becomes tight then every original outside element
    has that new colour. Here w counts all other original colours. -/
theorem new_tight_no_third (r u v x y w : Nat)
    (hstrict : r < u + v) (htotal : x + y + w = r)
    (hx : x = u) (hy : y + 1 = v) : w = 0 := by omega

/-- If a receiver legally accepts an element of colour c in place of a
    non-c element, it has fewer c labels than a c-tight donor. -/
theorem buffer_count_gap (u receiver donor : Nat)
    (hd : donor = u) (hr : receiver + 1 ≤ u) : receiver < donor := by omega

/-- Finite, distinct lists: a larger list cannot be contained in a smaller
    list. This establishes that the tight pivot has a buffer label absent
    from the slack receiver, rather than only a spare colour. -/
theorem absent_buffer {α : Type} [DecidableEq α] (p q : List α)
    (hp : p.Nodup) (h : q.length < p.length) : ∃ a, a ∈ p ∧ a ∉ q := by
  apply Classical.byContradiction
  intro hc
  have sub : p ⊆ q := by
    intro a ha
    apply Classical.byContradiction
    intro hn
    exact hc ⟨a, ha, hn⟩
  have le : p.length ≤ q.length := List.Nodup.length_le_of_subset hp sub
  omega

/-- A forbidden crossed transition at a tight colour means the other cross
    is legal. The booleans indicate membership in that tight colour. -/
def ok (a b : Bool) : Prop := b = true → a = true

theorem crossed_pair (a b c d : Bool) (hab : ok a b) (hcd : ok c d) :
    ok a d ∨ ok c b := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [ok]

/-- Cost envelope for recursive legal-chord splitting. -/
def bound (s : Nat) : Nat := 3 * (s - 1) / 2

theorem base_cost : bound 2 = 1 := by decide

theorem cheap_leaf (s : Nat) (_hs : 2 ≤ s) : s - 1 ≤ bound s := by
  unfold bound; omega

theorem buffer_leaf (s : Nat) (hs : 3 ≤ s) : s ≤ bound s := by
  unfold bound; omega

theorem split_cost (s t u : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (h : t + u = s + 1) : bound t + bound u ≤ bound s := by
  unfold bound; omega

theorem length_le_sum (ss : List Nat) (h : ∀ s ∈ ss, 2 ≤ s) : ss.length ≤ ss.sum := by
  induction ss with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have hb := ih (fun t ht => h t (by simp [ht]))
    simp only [List.length_cons, List.sum_cons]
    omega

/-- Sum the local bounds over a decomposition into simple cycles. -/
theorem total_cost (lengths : List Nat) (h : ∀ s ∈ lengths, 2 ≤ s) :
    (lengths.map bound).sum ≤ 3 * (lengths.sum - lengths.length) / 2 := by
  induction lengths with
  | nil => simp
  | cons s ss ih =>
    have hs : 2 ≤ s := h s (by simp)
    have ht : ∀ t ∈ ss, 2 ≤ t := fun t ht => h t (by simp [ht])
    have hh := ih ht
    have hl := length_le_sum ss ht
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    unfold bound at *
    omega

/-- Exact arithmetic reduction of the average-discrepancy condition.
    Rather than assume an average real number, use the integer inequalities
    W ≤ k*D and 3*W ≤ 2*r*k. -/
theorem low_average (r k W D : Nat) (hk : 1 ≤ k)
    (hmax : W ≤ k * D) (havg : 3 * W ≤ 2 * r * k)
    (_hDW : D ≤ W) : 3 * (W - D) / 2 ≤ r * (k - 1) := by
  have h2 : k * (W - D) ≤ (k - 1) * W := by
    rw [Nat.mul_sub_left_distrib, Nat.sub_mul]
    omega
  have h3 : 3 * (k * (W - D)) ≤ 3 * ((k - 1) * W) := Nat.mul_le_mul_left 3 h2
  have h4 := Nat.mul_le_mul_left (k - 1) havg
  have h5 : k * (3 * (W - D)) ≤ k * (2 * (r * (k - 1))) := by
    calc
      k * (3 * (W - D)) = 3 * (k * (W - D)) := by ac_rfl
      _ ≤ 3 * ((k - 1) * W) := h3
      _ = (k - 1) * (3 * W) := by ac_rfl
      _ ≤ (k - 1) * (2 * r * k) := h4
      _ = k * (2 * (r * (k - 1))) := by ac_rfl
  have h6 := Nat.le_of_mul_le_mul_left h5 (by omega : 0 < k)
  omega

#print axioms unique_tight
#print axioms new_tight_no_third
#print axioms absent_buffer
#print axioms crossed_pair
#print axioms split_cost
#print axioms total_cost
#print axioms low_average
end QuotaCycles28
