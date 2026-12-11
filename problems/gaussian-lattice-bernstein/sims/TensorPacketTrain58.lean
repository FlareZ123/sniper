import Std

namespace TensorPacketTrain58

/-! The finite-dimensional optimization behind tensorizing coordinate packets.
    For at most d active directions with 1 <= r_i <= kappa, put
      R^2 = sum_i r_i^2 and P = product_i r_i.
    This theorem is the squared, denominator-cleared form of
      R / P^(1/d) <= sqrt(d) * kappa^((d-1)/d).
    The Fourier/norm construction is proved analytically in the companion note;
    this file kernel-checks the arithmetic optimization only. -/

def maxWithOne : List Nat → Nat
  | [] => 1
  | x :: xs => max x (maxWithOne xs)

def sumSq (xs : List Nat) : Nat := (xs.map (fun x => x * x)).sum

theorem one_le_prod (xs : List Nat) (h : ∀ x ∈ xs, 1 ≤ x) : 1 ≤ xs.prod := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : 1 ≤ x := h x (by simp)
      have hs : ∀ y ∈ xs, 1 ≤ y := fun y hy => h y (by simp [hy])
      have hp := ih hs
      simp only [List.prod_cons]
      calc
        1 = 1 * 1 := by simp
        _ ≤ x * xs.prod := Nat.mul_le_mul hx hp

theorem mem_le_maxWithOne (xs : List Nat) (x : Nat) (h : x ∈ xs) :
    x ≤ maxWithOne xs := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
      simp only [List.mem_cons] at h
      simp only [maxWithOne]
      rcases h with rfl | hy
      · exact Nat.le_max_left _ _
      · exact Nat.le_trans (ih hy) (Nat.le_max_right _ _)

theorem max_le_prod (xs : List Nat) (h : ∀ x ∈ xs, 1 ≤ x) : maxWithOne xs ≤ xs.prod := by
  induction xs with
  | nil => simp [maxWithOne]
  | cons x xs ih =>
      have hx : 1 ≤ x := h x (by simp)
      have hs : ∀ y ∈ xs, 1 ≤ y := fun y hy => h y (by simp [hy])
      have hp := ih hs
      have hp1 := one_le_prod xs hs
      simp only [maxWithOne, List.prod_cons]
      apply Nat.max_le.mpr
      constructor
      · calc
          x = x * 1 := by simp
          _ ≤ x * xs.prod := Nat.mul_le_mul_left x hp1
      · calc
          maxWithOne xs ≤ xs.prod := hp
          _ = 1 * xs.prod := by simp
          _ ≤ x * xs.prod := Nat.mul_le_mul_right xs.prod hx

theorem max_le_of_all_le (xs : List Nat) (k : Nat) (hk : 1 ≤ k)
    (h : ∀ x ∈ xs, x ≤ k) : maxWithOne xs ≤ k := by
  induction xs with
  | nil => simp [maxWithOne]; exact hk
  | cons x xs ih =>
      have hx : x ≤ k := h x (by simp)
      have hs : ∀ y ∈ xs, y ≤ k := fun y hy => h y (by simp [hy])
      have ht := ih hs
      simp [maxWithOne, Nat.max_le, hx, ht]

theorem sum_sq_le_len_mul (xs : List Nat) (M : Nat)
    (h : ∀ x ∈ xs, x ≤ M) : sumSq xs ≤ xs.length * (M * M) := by
  induction xs with
  | nil => simp [sumSq]
  | cons x xs ih =>
      have hx : x ≤ M := h x (by simp)
      have hs : ∀ y ∈ xs, y ≤ M := fun y hy => h y (by simp [hy])
      have ht := ih hs
      simp only [sumSq, List.map_cons, List.sum_cons, List.length_cons]
      calc
        x * x + (xs.map (fun y => y * y)).sum ≤ M * M + xs.length * (M * M) := by
          exact Nat.add_le_add (Nat.mul_le_mul hx hx) ht
        _ = (xs.length + 1) * (M * M) := by
          rw [Nat.add_mul]
          simp [Nat.add_comm]

/-- If the active coordinate frequencies are bounded by kappa, their
    isotropic tensor frequency cannot beat the one-axis exponent. -/
theorem tensor_density_core (d kappa : Nat) (hd : 1 ≤ d) (xs : List Nat)
    (hlen : xs.length ≤ d) (hkappa : 1 ≤ kappa)
    (hlo : ∀ x ∈ xs, 1 ≤ x)
    (hhi : ∀ x ∈ xs, x ≤ kappa) :
    (sumSq xs) ^ d ≤ d ^ d * kappa ^ (2*d-2) * (xs.prod) ^ 2 := by
  let M := maxWithOne xs
  have hMhi : M ≤ kappa := max_le_of_all_le xs kappa hkappa hhi
  have hMprod : M ≤ xs.prod := max_le_prod xs hlo
  have hsum : sumSq xs ≤ d * (M * M) := by
    calc
      sumSq xs ≤ xs.length * (M * M) := sum_sq_le_len_mul xs M (by
        intro x hx
        exact mem_le_maxWithOne xs x hx)
      _ ≤ d * (M * M) := Nat.mul_le_mul_right (M*M) hlen
  have hsumPow := Nat.pow_le_pow_left hsum d
  have hMpow1 : M ^ (2*d-2) ≤ kappa ^ (2*d-2) := Nat.pow_le_pow_left hMhi _
  have hMpow2 : M ^ 2 ≤ (xs.prod) ^ 2 := Nat.pow_le_pow_left hMprod 2
  have hMsplit : M ^ (2*d) = M ^ (2*d-2) * M ^ 2 := by
    rw [← Nat.pow_add]
    congr 1
    omega
  have hMbound : M ^ (2*d) ≤ kappa ^ (2*d-2) * (xs.prod)^2 := by
    rw [hMsplit]
    exact Nat.mul_le_mul hMpow1 hMpow2
  have hscale : (d * (M*M))^d = d^d * M^(2*d) := by
    calc
      (d * (M*M))^d = d^d * (M*M)^d := by rw [Nat.mul_pow]
      _ = d^d * (M^d * M^d) := by rw [Nat.mul_pow]
      _ = d^d * M^(d+d) := by rw [← Nat.pow_add]
      _ = d^d * M^(2*d) := by simp [Nat.two_mul]
  calc
    (sumSq xs)^d ≤ (d * (M*M))^d := hsumPow
    _ = d^d * M^(2*d) := hscale
    _ ≤ d^d * (kappa^(2*d-2) * (xs.prod)^2) := Nat.mul_le_mul_left (d^d) hMbound
    _ = d^d * kappa^(2*d-2) * (xs.prod)^2 := by ac_rfl

end TensorPacketTrain58

#print axioms TensorPacketTrain58.tensor_density_core
