import Std
set_option autoImplicit false

theorem affine_capacity (a d n k l : Int)
    (ha : 0 < a) (hd : 0 ≤ d) (hk : 1 ≤ k)
    (hkn : k ≤ n-1) (_hl : 0 ≤ l) (hlk : l ≤ k) :
    0 < d*(k-1)+a ∧ d*(k-1)+a+a*l ≤ (a+d)*n-2*d := by
  have h0 : 0 ≤ d*(k-1) := Int.mul_nonneg hd (by omega)
  have h1 : 0 ≤ (a+d)*(n-1-k) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ a*(k-l) := Int.mul_nonneg (by omega) (by omega)
  constructor
  · omega
  · have h : (a+d)*n-2*d - (d*(k-1)+a+a*l) =
        (a+d)*(n-1-k)+a*(k-l) := by grind
    omega

-- Finite weighted square estimate used after nonnegative stochastic propagation:
-- w*x^2 <= B*w*x when 0 <= x <= B and w >= 0.
theorem weighted_square (x w B : Rat)
    (hx : 0 ≤ x) (hw : 0 ≤ w) (hb : x ≤ B) :
    w*x*x ≤ B*(w*x) := by
  have h := Rat.mul_le_mul_of_nonneg_left hb (Rat.mul_nonneg hw hx)
  grind

theorem weighted_square_sum (xs : List (Rat × Rat)) (B : Rat)
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 ≤ B) :
    (xs.map (fun p => p.2*p.1*p.1)).sum ≤
      B*(xs.map (fun p => p.2*p.1)).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ q ∈ ps, 0 ≤ q.1 ∧ 0 ≤ q.2 ∧ q.1 ≤ B := by
      intro q hq
      exact h q (by simp [hq])
    have htail := ih hps
    have hhead := weighted_square p.1 p.2 B hp.1 hp.2.1 hp.2.2
    simp only [List.map_cons, List.sum_cons]
    grind

#print axioms affine_capacity
#print axioms weighted_square
#print axioms weighted_square_sum
