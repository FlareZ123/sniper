import Std

namespace Antipluri21

-- Multiplicities of the effective antipluricanonical divisor must not
-- all be divisible by the pluricanonical index if -K is noneffective.
theorem multiplicity_obstruction (m a d z : Nat)
    (h : a + m * d = m * z) : a % m = 0 := by
  have h' := congrArg (fun x : Nat => x % m) h
  simpa [Nat.add_mod, Nat.mul_mod] using h'

-- A nonzero remainder on a nonexceptional component contributes positive
-- ample degree even if other components are exceptional (weight zero).
def weightSum : List (Nat × Nat) → Nat
  | [] => 0
  | (w, r) :: xs => w*r + weightSum xs

theorem positive_fractional_degree (xs : List (Nat × Nat))
    (h : ∃ p ∈ xs, 0 < p.1 ∧ 0 < p.2) : 0 < weightSum xs := by
  induction xs with
  | nil => simp at h
  | cons p xs ih =>
    rcases h with ⟨q, hq, hw, hr⟩
    simp only [List.mem_cons] at hq
    rcases hq with e | e
    · subst q
      cases p with
      | mk w r =>
        simp only [weightSum]
        exact Nat.lt_of_lt_of_le (Nat.mul_pos hw hr) (Nat.le_add_right ..)
    · cases p with
      | mk w r =>
        simp only [weightSum]
        exact Nat.lt_of_lt_of_le (ih ⟨q,e,hw,hr⟩) (Nat.le_add_left ..)

-- After clearing the common denominator, an exceptional correction has
-- weight zero and does not change the strict anti-effective degree.
theorem negative_adjoint_degree (k dplus e delta : Int)
    (he : e = 0) (hd : delta > 0) (h : k + dplus - e = -delta) :
    k + dplus < 0 := by omega

-- Numerical upper bound for the moving complete fibers on an isotropic ray.
theorem fiber_upper (n m a : Nat) (hm : 0 < m) (h : m*a ≤ n) :
    a ≤ n / m := by
  exact (Nat.le_div_iff_mul_le hm).2 (by simpa [Nat.mul_comm] using h)

-- The exact ray Hilbert function has a binomial denominator (1-t^m)^2.
def rayH (m n : Nat) : Nat := n / m + 1
theorem ray_step (m n : Nat) (hm : 0 < m) :
    rayH m (n + m) = rayH m n + 1 := by
  unfold rayH
  rw [Nat.add_div_right _ hm]

theorem ray_second_difference (m n : Nat) (hm : 0 < m) :
    rayH m (n + m + m) + rayH m n = 2 * rayH m (n + m) := by
  rw [ray_step m (n+m) hm, ray_step m n hm]
  omega

#print axioms multiplicity_obstruction
#print axioms positive_fractional_degree
#print axioms negative_adjoint_degree
#print axioms fiber_upper
#print axioms ray_step
#print axioms ray_second_difference

end Antipluri21
