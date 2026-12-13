import Std

def altSign : Nat -> Int
  | 0 => 1
  | k + 1 => -altSign k

theorem altSign_pm1 (k : Nat) : altSign k = 1 ∨ altSign k = -1 := by
  induction k with
  | zero => simp [altSign]
  | succ k ih =>
      rcases ih with h | h <;> simp [altSign, h]

theorem list_prod_pm1 (xs : List Int)
    (hs : ∀ x ∈ xs, x = 1 ∨ x = -1) : xs.prod = 1 ∨ xs.prod = -1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x = 1 ∨ x = -1 := hs x (by simp)
      have hxs : ∀ y ∈ xs, y = 1 ∨ y = -1 := by
        intro y hy
        exact hs y (by simp [hy])
      rcases hx with hx | hx <;> rcases ih hxs with hp | hp <;>
        simp [hx, hp]

theorem sign_pair_mod4 (s p x y : Int)
    (hs : s % 4 = p % 4)
    (hp : p = 1 ∨ p = -1)
    (hx : x = 1 ∨ x = -1)
    (hy : y = 1 ∨ y = -1) :
    (s + x + y) % 4 = (-p * x * y) % 4 := by
  rcases hp with rfl | rfl <;> rcases hx with rfl | rfl <;>
    rcases hy with rfl | rfl <;> simp_all <;> omega

theorem list_sum_pm1_mod4 (k : Nat) (xs : List Int)
    (hlen : xs.length = 2 * k + 1)
    (hs : ∀ x ∈ xs, x = 1 ∨ x = -1) :
    xs.sum % 4 = (altSign k * xs.prod) % 4 := by
  induction k generalizing xs with
  | zero =>
      cases xs with
      | nil => simp at hlen
      | cons x xs =>
          cases xs with
          | nil =>
              simp at hlen
              simp [altSign]
          | cons y ys => simp at hlen
  | succ k ih =>
      cases xs with
      | nil => simp at hlen
      | cons x xs =>
          cases xs with
          | nil => simp at hlen
          | cons y ys =>
              have hlen' : ys.length = 2 * k + 1 := by
                simp at hlen
                omega
              have hys : ∀ z ∈ ys, z = 1 ∨ z = -1 := by
                intro z hz
                exact hs z (by simp [hz])
              have hx : x = 1 ∨ x = -1 := hs x (by simp)
              have hy : y = 1 ∨ y = -1 := hs y (by simp)
              have htail := ih ys hlen' hys
              have hp : altSign k * ys.prod = 1 ∨ altSign k * ys.prod = -1 := by
                rcases altSign_pm1 k with ha | ha <;>
                  rcases list_prod_pm1 ys hys with hb | hb <;>
                  simp [ha, hb]
              have hpair := sign_pair_mod4 ys.sum (altSign k * ys.prod) x y htail hp hx hy
              simpa [List.sum_cons, List.prod_cons, altSign, add_assoc,
                add_comm, add_left_comm, mul_assoc, mul_comm, mul_left_comm] using hpair
