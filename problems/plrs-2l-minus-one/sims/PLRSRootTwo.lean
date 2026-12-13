import Std

theorem bounded_gap (b R K L : Nat) (hR : 0 < R)
    (hb : R*b ≤ K) (hK : K < R*L) : b < L := by
  apply Nat.lt_of_not_ge
  intro hn
  have h := Nat.mul_le_mul_left R hn
  omega

theorem deterministic_collision {α : Type} (x : Nat → α) (f : α → α)
    (h : ∀ n, x (n+1) = f (x n)) (a b : Nat) (hab : x a = x b) :
    ∀ k, x (a+k) = x (b+k) := by
  intro k
  induction k with
  | zero => simpa using hab
  | succ k ih =>
    rw [Nat.add_succ, Nat.add_succ, h, h, ih]

theorem invertible_collision {α : Type} (x : Nat → α) (f : α → α)
    (h : ∀ n, x (n+1) = f (x n)) (hinj : ∀ a b, f a = f b → a = b)
    (a p : Nat) (hab : x a = x (a+p)) : x 0 = x p := by
  induction a with
  | zero => simpa using hab
  | succ a ih =>
    apply ih
    apply hinj
    have he : a+1+p = a+p+1 := by omega
    rw [he, h, h] at hab
    exact hab

#print axioms bounded_gap
#print axioms deterministic_collision
#print axioms invertible_collision
