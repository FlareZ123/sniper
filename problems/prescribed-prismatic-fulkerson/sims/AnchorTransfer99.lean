import Std

namespace AnchorTransfer99

-- A component switch is a single xor bit, for both edge and label constraints.
theorem force_bit (original target flip : Bool) :
    Bool.xor original flip = target ↔ flip = Bool.xor original target := by
  cases original <;> cases target <;> cases flip <;> decide

theorem force_conflict (f : Nat → Bool) (i : Nat) (a b : Bool)
    (ha : f i = a) (hb : f i = b) : a = b := by rw [← ha, ← hb]

-- Local alternating path matching before the insertion of its two endpoints.
theorem path_alternates (e : Nat → Bool) (L : Nat)
    (h0 : e 0 = true) (h : ∀ i, i+1 < L → e (i+1) = !(e i)) :
    ∀ i, i < L → e i = (i % 2 == 0) := by
  intro i
  induction i with
  | zero => intro _; simpa using h0
  | succ i ih =>
    intro hi
    rw [h i (by omega), ih (by omega)]
    have hp : (i+1)%2 = 1-i%2 := by omega
    rw [hp]
    have hor : i%2 = 0 ∨ i%2 = 1 := by omega
    rcases hor with hz | ho
    · simp [hz]
    · simp [ho]

theorem odd_path_last (e : Nat → Bool) (L : Nat)
    (hL : L % 2 = 1) (h0 : e 0 = true)
    (h : ∀ i, i+1 < L → e (i+1) = !(e i)) : e (L-1) = true := by
  have p := path_alternates e L h0 h (L-1) (by omega)
  have q : (L-1)%2 = 0 := by omega
  simpa [q] using p

theorem path_flip_internal (a b : Bool) (h : b = !a) :
    !b = !(!a) := by cases a <;> cases b <;> simp_all

theorem path_flip_endpoints (e : Nat → Bool) (L : Nat)
    (hL : L%2=1) (h0 : e 0=true)
    (h : ∀ i, i+1<L → e (i+1)=!(e i)) :
    !(e 0) = false ∧ !(e (L-1)) = false := by
  rw [h0, odd_path_last e L hL h0 h]
  decide

-- An even number of odd gaps cannot be the entire gap list of an odd cycle.
theorem odd_gap_sum (xs : List Nat) (h : ∀ x ∈ xs, x%2=1) :
    xs.sum%2=xs.length%2 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx : x%2=1 := h x (by simp)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons]
    omega

theorem odd_cycle_even_anchors (xs : List Nat)
    (he : xs.length%2=0) (ho : xs.sum%2=1) :
    ∃ x ∈ xs, x%2=0 := by
  by_cases hn : ∃ x ∈ xs, x%2=0
  · exact hn
  · exfalso
    have h : ∀ x ∈ xs, x%2=1 := by
      intro x hx
      have hne : x%2 ≠ 0 := by intro hz; exact hn ⟨x,hx,hz⟩
      omega
    have p := odd_gap_sum xs h
    omega

#print axioms force_bit
#print axioms force_conflict
#print axioms path_alternates
#print axioms odd_path_last
#print axioms path_flip_internal
#print axioms path_flip_endpoints
#print axioms odd_gap_sum
#print axioms odd_cycle_even_anchors
end AnchorTransfer99
