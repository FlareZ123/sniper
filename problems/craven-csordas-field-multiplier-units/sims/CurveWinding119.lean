import Init
import Init.Omega

namespace CurveWinding119

-- A winding identity for the Cayley square and its M-th root.
theorem winding_double_cancel (L u v : Int)
    (h : (2 * L) * u = 2 * v) : v = L * u := by
  have h' : 2 * (L * u) = 2 * v := by
    rw [← Int.mul_assoc]
    exact h
  omega

theorem winding_factor (m L u v : Int) (hm : m ∣ L)
    (h : (2 * L) * u = 2 * v) : m ∣ v := by
  obtain ⟨k, hk⟩ := hm
  refine ⟨k * u, ?_⟩
  rw [winding_double_cancel L u v h, hk, Int.mul_assoc]

-- If a map has period m at x, every multiple of m fixes x.
def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | k+1, x => f (iter f k x)

theorem iter_add {α : Type} (f : α → α) (a b : Nat) (x : α) :
    iter f (a + b) x = iter f a (iter f b x) := by
  induction a with
  | zero => simp [iter]
  | succ a ih => rw [Nat.succ_add]; simp [iter, ih]

theorem period_multiple {α : Type} (f : α → α) (m k : Nat) (x : α)
    (hm : iter f m x = x) : iter f (m*k) x = x := by
  induction k with
  | zero => simp [iter]
  | succ k ih => rw [Nat.mul_succ, iter_add, hm, ih]

theorem period_divides {α : Type} (f : α → α) (m L : Nat) (x : α)
    (hm : iter f m x = x) (h : m ∣ L) : iter f L x = x := by
  obtain ⟨k, hk⟩ := h
  rw [hk]
  exact period_multiple f m k x hm

#print axioms winding_double_cancel
#print axioms winding_factor
#print axioms iter_add
#print axioms period_multiple
#print axioms period_divides
end CurveWinding119
