import Std

namespace CoarsenedSeries113

-- The literal exponent in the total-degree specialization of the parabola.
def tri (m : Int) : Int := m * (m + 1)

theorem tri_reflection (m : Int) : tri (-m-1) = tri m := by
  unfold tri
  grind

theorem tri_period_delta (m h : Int) :
    tri (m+4*h) - tri m = 4*h*(2*m+4*h+1) := by
  unfold tri
  grind

theorem tri_half_period_delta (m h : Int) :
    tri (m+2*h) - tri m = 4*h*(m+h)+2*h := by
  unfold tri
  grind

theorem tri_period_residue (m h : Int) :
    tri (m+4*h) % (4*h) = tri m % (4*h) := by
  have he : tri (m+4*h) = tri m + 4*h*(2*m+4*h+1) := by
    have := tri_period_delta m h
    omega
  rw [he, Int.add_emod, Int.mul_emod_right]
  simp

theorem tri_half_delta_residue (m h : Int) (hh : 0 < h) :
    (tri (m+2*h)-tri m) % (4*h) = 2*h := by
  rw [tri_half_period_delta, Int.add_emod, Int.mul_emod_right]
  have he : (2*h) % (4*h) = 2*h := Int.emod_eq_of_lt (by omega) (by omega)
  rw [he]
  simp [he]

-- A formal group-ring exponent pair: the two monomials differ by the
-- half-period in Z/(4h), so evaluation at a primitive 4h-root cancels.
theorem tri_half_pair (m h : Int) :
    tri (m+2*h) % (4*h) = (tri m + 2*h) % (4*h) := by
  have he : tri (m+2*h) = tri m + 2*h + 4*h*(m+h) := by
    have := tri_half_period_delta m h
    omega
  rw [he, Int.add_emod, Int.mul_emod_right]
  simp

-- In the signed exponent representation modulo the half-period,
-- a full period has the same exponent and a half-period flips the sign.
theorem pair_same_reduced_exponent (m h : Int) :
    tri (m+2*h) % (2*h) = tri m % (2*h) := by
  have he : tri (m+2*h) = tri m + (2*h)*(2*(m+h)+1) := by
    have := tri_half_period_delta m h
    grind
  rw [he, Int.add_emod, Int.mul_emod_right]
  simp

-- Finite pairing is independent of the number of phase terms. This
-- integer specialization checks the sum identity; the complex root
-- evaluation and Poisson summation are supplied by the analytic proof.
theorem anti_pair_sum (xs : List Int) (f : Int -> Int) (h : Int)
    (hp : forall m, f (m+2*h) = -f m) :
    (xs.map f).sum + (xs.map (fun m => f (m+2*h))).sum = 0 := by
  induction xs with
  | nil => simp
  | cons m xs ih =>
    simp only [List.map_cons, List.sum_cons, hp m]
    omega

-- Every positive weight bounds each corresponding coordinate by the
-- total degree, justifying coefficientwise formal coarsening.
theorem positive_weight_bound (w x n : Nat) (hw : 1 <= w)
    (hx : w*x <= n) : x <= n := by
  have h := Nat.mul_le_mul_right x hw
  omega

theorem triangular_index_bound (m n : Nat) (h : m*(m+1) <= n) : m <= n := by
  have h' := Nat.mul_le_mul_left m (show 1 <= m+1 by omega)
  omega

-- Uniform nonzero first layer for the fixed divisor W. Here e=H.W,
-- s=a+b, W^2=-(N-s)e, K.W=(N-4)e. The dimension is one half of
-- (2N-3s+4)e, as follows from curve RR and the exact restriction.
theorem doubled_layer_rr (N s e : Int) :
    -3 * (-(N-s)*e) - (N-4)*e = (2*N-3*s+4)*e := by
  grind

theorem positive_layer_rr (N s e : Int) (hs : 3 <= s)
    (hN : 2*s-4 < N) (he : 0 < e) :
    0 < (2*N-3*s+4)*e := by
  exact Int.mul_pos (by omega) he

-- A homogeneous word of degree greater than the largest generator
-- degree cannot be empty or a single generator.
theorem word_length_two (ds : List Nat) (B : Nat)
    (hB : forall d, d ∈ ds -> d <= B) (h : B < ds.sum) :
    2 <= ds.length := by
  cases ds with
  | nil => simp at h
  | cons d ds =>
    cases ds with
    | nil =>
      have hd := hB d (by simp)
      simp at h
      omega
    | cons e es => simp

-- Each positive-degree generator vanishes along W once. A product
-- of at least two such generators lies in the second layer.
theorem sum_ge_length (vs : List Nat)
    (h : forall v, v ∈ vs -> 1 <= v) : vs.length <= vs.sum := by
  induction vs with
  | nil => simp
  | cons v vs ih =>
    have hv := h v (by simp)
    have hv' : forall x, x ∈ vs -> 1 <= x := by
      intro x hx
      exact h x (by simp [hx])
    have hi := ih hv'
    simp only [List.length_cons, List.sum_cons]
    omega

#print axioms tri_reflection
#print axioms tri_period_delta
#print axioms tri_half_period_delta
#print axioms tri_period_residue
#print axioms tri_half_delta_residue
#print axioms tri_half_pair
#print axioms pair_same_reduced_exponent
#print axioms anti_pair_sum
#print axioms positive_weight_bound
#print axioms triangular_index_bound
#print axioms doubled_layer_rr
#print axioms positive_layer_rr
#print axioms word_length_two
#print axioms sum_ge_length

end CoarsenedSeries113
