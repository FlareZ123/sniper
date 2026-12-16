import Lean

namespace EqualInradiusStrip

/-- Integer signed crossing count of the edge between i and i+1. -/
def crossing (i a b : Int) : Int :=
  (if a ≤ i ∧ i < b then 1 else 0) - (if b ≤ i ∧ i < a then 1 else 0)

/-- Signed crossings telescope as endpoint indicators, even without the unit-step hypothesis. -/
theorem crossing_eq (i a b : Int) :
    crossing i a b = (if i < b then 1 else 0) - (if i < a then 1 else 0) := by
  unfold crossing
  split <;> split <;> split <;> split <;> omega

theorem crossing_add (i a b c : Int) : crossing i a b + crossing i b c = crossing i a c := by
  simp only [crossing_eq]
  omega

/-- Total signed crossings of a finite walk. -/
def walkCrossing (i a : Int) : List Int → Int
  | [] => 0
  | b::bs => crossing i a b + walkCrossing i b bs

def walkEnd (a : Int) : List Int → Int
  | [] => a
  | b::bs => walkEnd b bs

theorem walk_crossing_end (i a : Int) (bs : List Int) :
    walkCrossing i a bs = crossing i a (walkEnd a bs) := by
  induction bs generalizing a with
  | nil => simp [walkCrossing, walkEnd, crossing_eq]
  | cons b bs ih =>
    simp only [walkCrossing, walkEnd, ih]
    exact crossing_add i a b (walkEnd b bs)

/-- Up minus down crossings on a positive backbone is exactly one. -/
theorem backbone (k i : Int) (hk : 0 ≤ k) :
    crossing i 0 k = if 0 ≤ i ∧ i < k then 1 else 0 := by
  unfold crossing
  have hn : ¬ (k ≤ i ∧ i < 0) := by omega
  simp [hn]

/-- Finite-support difference coefficients determine a sequence by backward telescoping. -/
theorem const_below (M : Nat → Int) (k n : Nat) (c : Int)
    (h : ∀ j, M j - M (j+1) = if j+1 = k then c else 0)
    (hz : M (n+k) = 0) :
    M k = 0 := by
  have step : ∀ t, M (k+t) = M k := by
    intro t
    induction t with
    | zero => simp
    | succ t ih =>
      have ht := h (k+t)
      have hne : k+t+1 ≠ k := by omega
      simp [hne] at ht
      rw [← Nat.add_assoc]
      omega
  have hnk : M (n+k) = M k := by rw [Nat.add_comm n k]; exact step n
  omega

theorem all_below (M : Nat → Int) (k n : Nat) (c : Int)
    (hk : 0 < k)
    (h : ∀ j, M j - M (j+1) = if j+1 = k then c else 0)
    (hz : M (n+k) = 0) : M 0 = c := by
  have hMk := const_below M k n c h hz
  have h0 : ∀ j, j < k → M j = M 0 := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      intro hj
      have hj' : j < k := by omega
      have ht := h j
      have hne : j+1 ≠ k := by omega
      simp [hne] at ht
      have hi := ih hj'
      omega
  have hp := h (k-1)
  have he : k-1+1 = k := by omega
  rw [he] at hp
  simp at hp
  have hi := h0 (k-1) (by omega)
  omega

#print axioms crossing_eq
#print axioms crossing_add
#print axioms walk_crossing_end
#print axioms backbone
#print axioms const_below
#print axioms all_below
end EqualInradiusStrip
