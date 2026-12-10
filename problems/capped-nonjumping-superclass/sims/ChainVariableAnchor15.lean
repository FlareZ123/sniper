import Std

namespace ChainVariableAnchor15

-- M is a common unit for exact scaled weights, not a row-dependent constant.
theorem loss_bound (M r b matched lost : Nat)
    (hr : M + matched + lost <= r) (hc : M <= b + matched) :
    2 * M + lost <= r + b := by omega

theorem variable_anchor (M r bij bill matched lost prefA prefB : Nat)
    (hr : M + matched + lost <= r) (hc : M <= bij + matched)
    (hp : prefA <= prefB + lost) (he : M <= bill + prefA) :
    3 * M <= r + bill + prefB + bij := by
  have h := loss_bound M r bij matched lost hr hc
  omega

theorem fixed_floor_anchor (M r rho bij bill matched lost prefA prefB : Nat)
    (hr : M + matched + lost <= r) (hc : M <= bij + matched)
    (hp : prefA <= prefB + lost) (he : M <= bill + prefA)
    (hcap : r + rho <= 2 * M) :
    M + rho <= bill + prefB + bij := by
  have h := variable_anchor M r bij bill matched lost prefA prefB hr hc hp he
  omega

theorem diagonal_floor (M r bij matched : Nat)
    (hr : M + matched <= r) (hc : M <= bij + matched) :
    2 * M - r <= bij := by omega

def deficit (M r : Nat) := min M (3 * M - r)

theorem deficit_signed (M r : Nat) :
    3 * M - r <= deficit M r + (2 * M - r) := by
  unfold deficit
  rcases Nat.le_total M (3 * M - r) with h | h
  · rw [Nat.min_eq_left h]
    omega
  · rw [Nat.min_eq_right h]
    omega

theorem deficit_excess (M r : Nat) :
    M <= deficit M r + (r - 2 * M) := by
  unfold deficit
  rcases Nat.le_total M (3 * M - r) with h | h
  · rw [Nat.min_eq_left h]
    omega
  · rw [Nat.min_eq_right h]
    omega

theorem sum_cap (xs : List Nat) (M : Nat) (h : ∀ x ∈ xs, x <= M) :
    xs.sum <= M * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_one]
    omega

theorem prefix_deficit (xs : List Nat) (M t : Nat)
    (h : ∀ x ∈ xs, x <= M) :
    xs.sum <= (xs.take t).sum + M * (xs.length - t) := by
  have hd := sum_cap (xs.drop t) M (fun x hx => h x (List.mem_of_mem_drop hx))
  have he : (xs.take t).sum + (xs.drop t).sum = xs.sum := by
    rw [← List.sum_append, List.take_append_drop]
  rw [List.length_drop] at hd
  omega

-- A weighted terminal diagonal lower bound for arbitrary nonnegative
-- scaled deficits bounded by M. This is stronger than E^2 <= 2 M W.
def weighted : List Nat -> Nat
  | [] => 0
  | x :: xs => (xs.length + 1) * x + weighted xs

theorem terminal_deficit_square (xs : List Nat) (M : Nat)
    (h : ∀ x ∈ xs, x <= M) :
    xs.sum * xs.sum + M * xs.sum <= 2 * M * weighted xs := by
  induction xs with
  | nil => simp [weighted]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs : ∀ y ∈ xs, y <= M := fun y hy => h y (by simp [hy])
    have hi := ih hs
    have hb := sum_cap xs M hs
    have hcross := Nat.mul_le_mul_right x hb
    have hsq := Nat.mul_le_mul_right x hx
    simp only [List.sum_cons, weighted]
    calc
      (x + xs.sum) * (x + xs.sum) + M * (x + xs.sum)
          = (xs.sum * xs.sum + M * xs.sum) +
              (xs.sum * x + xs.sum * x + x * x + M * x) := by
                simp only [Nat.add_mul, Nat.mul_add]
                rw [Nat.mul_comm x xs.sum]
                omega
      _ <= 2 * M * weighted xs +
              ((M * xs.length) * x + (M * xs.length) * x + M * x + M * x) := by
                omega
      _ = 2 * M * ((xs.length + 1) * x + weighted xs) := by
            simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
            omega

-- Moving a unit of deficit from a larger weight to a smaller weight cannot
-- increase the cost; this is the finite exchange behind tail concentration.
theorem tail_transfer (a b x y z : Nat) (hab : a <= b) (hzy : z <= y) :
    a * (x + z) + b * (y - z) <= a * x + b * y := by
  have hz : a * z <= b * z := Nat.mul_le_mul_right z hab
  have hy : y - z + z = y := by omega
  have hy' : b * (y - z) + b * z = b * y := by rw [← Nat.mul_add, hy]
  rw [Nat.mul_add]
  omega

theorem square_error (W A : Nat) :
    W * W + 2 * W * A <= (W + A) * (W + A) := by
  simp only [Nat.add_mul, Nat.mul_add]
  rw [Nat.mul_comm A W, Nat.mul_assoc 2 W A, Nat.mul_comm 2 (W*A)]
  simp only [Nat.mul_succ, Nat.mul_one]
  omega

#print axioms loss_bound
#print axioms variable_anchor
#print axioms fixed_floor_anchor
#print axioms diagonal_floor
#print axioms deficit_signed
#print axioms deficit_excess
#print axioms prefix_deficit
#print axioms terminal_deficit_square
#print axioms tail_transfer
#print axioms square_error

end ChainVariableAnchor15
