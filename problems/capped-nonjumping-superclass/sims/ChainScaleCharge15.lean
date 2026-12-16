import Std

namespace ChainScaleCharge15

-- All weights and band fractions can be scaled to natural numbers.
def vmax : List Nat -> Nat
  | [] => 0
  | x :: xs => max x (vmax xs)

def pairCharge : List Nat -> Nat
  | [] => 0
  | x :: xs => (xs.map (min x)).sum + pairCharge xs

-- The maximum is realized, in the sense required for the charging bound.
theorem min_max_le_sum (x : Nat) (xs : List Nat) :
    min x (vmax xs) <= (xs.map (min x)).sum := by
  induction xs with
  | nil => simp [vmax]
  | cons y ys ih =>
    simp only [vmax, List.map_cons, List.sum_cons]
    rcases Nat.le_total y (vmax ys) with h | h
    · rw [Nat.max_eq_right h]
      omega
    · rw [Nat.max_eq_left h]
      omega

-- The sum of pairwise minima pays for all but the largest component.
theorem sum_le_max_add_charge (xs : List Nat) :
    xs.sum <= vmax xs + pairCharge xs := by
  induction xs with
  | nil => simp [vmax, pairCharge]
  | cons x xs ih =>
    simp only [List.sum_cons, vmax, pairCharge]
    have h := min_max_le_sum x xs
    rcases Nat.le_total x (vmax xs) with hx | hx
    · rw [Nat.max_eq_right hx] at *
      rw [Nat.min_eq_left hx] at h
      omega
    · rw [Nat.max_eq_left hx] at *
      rw [Nat.min_eq_right hx] at h
      omega

theorem vmax_le (xs : List Nat) (M : Nat) (h : ∀ x ∈ xs, x <= M) :
    vmax xs <= M := by
  induction xs with
  | nil => simp [vmax]
  | cons x xs ih =>
    have h1 := h x (by simp)
    have h2 := ih (fun y hy => h y (by simp [hy]))
    simp only [vmax]
    exact Nat.max_le.mpr ⟨h1,h2⟩

-- This is the exact scaled form of sum_l p_l - 1 <= sum_{l<m} min(p_l,p_m).
theorem scale_overlap (xs : List Nat) (M : Nat) (h : ∀ x ∈ xs, x <= M) :
    xs.sum <= M + pairCharge xs := by
  have h1 := sum_le_max_add_charge xs
  have h2 := vmax_le xs M h
  omega

-- Finite weighted aggregation of the preceding inequality.
def dot : List (Nat × List Nat) -> (List Nat -> Nat) -> Nat
  | [], _ => 0
  | (w, xs) :: rs, f => w * f xs + dot rs f

def totalWeight : List (Nat × List Nat) -> Nat
  | [] => 0
  | (w, _) :: rs => w + totalWeight rs

theorem weighted_scale_overlap (rs : List (Nat × List Nat)) (M : Nat)
    (h : ∀ q ∈ rs, ∀ x ∈ q.2, x <= M) :
    dot rs List.sum <= M * totalWeight rs + dot rs pairCharge := by
  induction rs with
  | nil => simp [dot, totalWeight]
  | cons q rs ih =>
    obtain ⟨w, xs⟩ := q
    have h1 := scale_overlap xs M (h (w,xs) (by simp))
    have h2 := ih (fun q hq => h q (by simp [hq]))
    have h3 := Nat.mul_le_mul_left w h1
    simp only [dot, totalWeight, Nat.mul_add] at *
    rw [Nat.mul_comm w M] at h3
    omega

-- No thresholding on band occupancy is needed: the scaled coverage deficit
-- is bounded by the scaled pair charge, even if individual row deficits vary.
theorem coverage_deficit (rs : List (Nat × List Nat)) (M K R Q : Nat)
    (h : ∀ q ∈ rs, ∀ x ∈ q.2, x <= M)
    (hc : K <= dot rs List.sum) (hr : M * totalWeight rs <= R)
    (hd : Q + R <= K) : Q <= dot rs pairCharge := by
  have z := weighted_scale_overlap rs M h
  omega

-- Exact size bound for the eligible row interval, for the pair of bands l<m.
theorem eligible_interval (i c D : Nat) (_h1 : i <= c)
    (h2 : c <= i + 2 * D - 2) (hD : 0 < D) :
    c + 1 - (2 * D - 1) <= i := by omega

-- Integer geometric-series bound, avoiding floating point and division.
def geom (s : Nat) : Nat -> Nat
  | 0 => 0
  | k+1 => s * geom s k + 1

theorem geom_identity (s k : Nat) (hs : 1 <= s) :
    (s - 1) * geom s k + 1 = s ^ k := by
  induction k with
  | zero => simp [geom]
  | succ k ih =>
    rw [geom, Nat.pow_succ]
    have hs' : s - 1 + 1 = s := by omega
    calc
      (s - 1) * (s * geom s k + 1) + 1
          = s * ((s - 1) * geom s k + 1) := by
            rw [Nat.mul_add, Nat.mul_one, Nat.mul_add, Nat.mul_one]
            rw [← Nat.mul_assoc, Nat.mul_comm (s - 1) s, Nat.mul_assoc]
            omega
      _ = s ^ k * s := by rw [ih, Nat.mul_comm]

#print axioms min_max_le_sum
#print axioms sum_le_max_add_charge
#print axioms scale_overlap
#print axioms weighted_scale_overlap
#print axioms coverage_deficit
#print axioms eligible_interval
#print axioms geom_identity

end ChainScaleCharge15
