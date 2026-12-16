import Std

/- Abstract finite weighted moment comparison. Natural weights model a common
   denominator clearing for rational weights. The accompanying proof applies
   to arbitrary positive real weights by the same strict weighted-average argument. -/
namespace WeakTopFiber60

def mass : List (Nat × Nat) → Nat
  | [] => 0
  | (w, _) :: xs => w + mass xs

def total : List (Nat × Nat) → Nat
  | [] => 0
  | (w, j) :: xs => w*j + total xs

theorem lower (xs : List (Nat × Nat)) (m : Nat)
    (h : ∀ p ∈ xs, m ≤ p.2) : m * mass xs ≤ total xs := by
  induction xs with
  | nil => simp [mass, total]
  | cons p xs ih =>
    have hp : m ≤ p.2 := h p (by simp)
    have ht : ∀ q ∈ xs, m ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hmul := Nat.mul_le_mul_left p.1 hp
    have hi := ih ht
    simp only [mass, total, Nat.mul_add]
    rw [Nat.mul_comm m p.1]
    omega

theorem upper (xs : List (Nat × Nat)) (m : Nat)
    (h : ∀ p ∈ xs, p.2 ≤ m) : total xs ≤ m * mass xs := by
  induction xs with
  | nil => simp [mass, total]
  | cons p xs ih =>
    have hp : p.2 ≤ m := h p (by simp)
    have ht : ∀ q ∈ xs, q.2 ≤ m := by
      intro q hq
      exact h q (by simp [hq])
    have hmul := Nat.mul_le_mul_left p.1 hp
    have hi := ih ht
    simp only [mass, total, Nat.mul_add]
    rw [Nat.mul_comm m p.1]
    omega

theorem strict_lower (xs : List (Nat × Nat)) (m : Nat)
    (h : ∀ p ∈ xs, m ≤ p.2)
    (hs : ∃ p ∈ xs, 0 < p.1 ∧ m < p.2) : m * mass xs < total xs := by
  induction xs with
  | nil => simp at hs
  | cons p xs ih =>
    have hp : m ≤ p.2 := h p (by simp)
    have ht : ∀ q ∈ xs, m ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hmul := Nat.mul_le_mul_left p.1 hp
    obtain ⟨q, hq, hw, hj⟩ := hs
    simp only [List.mem_cons] at hq
    rcases hq with he | he
    · subst q
      have hh := Nat.mul_lt_mul_of_pos_left hj hw
      have hi := lower xs m ht
      simp only [mass, total, Nat.mul_add]
      rw [Nat.mul_comm m p.1]
      omega
    · have hi := ih ht ⟨q, he, hw, hj⟩
      simp only [mass, total, Nat.mul_add]
      rw [Nat.mul_comm m p.1]
      omega

theorem separated_cross_products (xs ys : List (Nat × Nat)) (m : Nat)
    (hx : ∀ p ∈ xs, m ≤ p.2)
    (hs : ∃ p ∈ xs, 0 < p.1 ∧ m < p.2)
    (hy : ∀ p ∈ ys, p.2 ≤ m) (hm : 0 < mass ys) :
    total ys * mass xs < total xs * mass ys := by
  have h1 := Nat.mul_le_mul_right (mass xs) (upper ys m hy)
  have h2 := Nat.mul_lt_mul_of_pos_right (strict_lower xs m hx hs) hm
  rw [Nat.mul_assoc, Nat.mul_comm (mass ys) (mass xs), ← Nat.mul_assoc] at h1
  omega

/- No fixed nonzero signed perturbation can make the two unnormalized
   affine averages proportional; this is the cancellation after equating
   the mean/all-survive ratio. -/
theorem affine_cancellation (l dx dy wx wy delta : Int)
    (hd : delta ≠ 0)
    (he : (l*wx + delta*dx)*wy = (l*wy + delta*dy)*wx) :
    dx*wy = dy*wx := by
  have h0 : l*wx*wy = l*wy*wx := by
    rw [Int.mul_assoc, Int.mul_comm wx wy, ← Int.mul_assoc]
  simp only [Int.add_mul, Int.mul_assoc delta] at he
  have h1 : delta * (dx*wy) = delta * (dy*wx) := by omega
  exact Int.eq_of_mul_eq_mul_left hd h1

#print axioms lower
#print axioms upper
#print axioms strict_lower
#print axioms separated_cross_products
#print axioms affine_cancellation
end WeakTopFiber60
