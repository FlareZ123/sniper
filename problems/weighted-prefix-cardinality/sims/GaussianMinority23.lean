import Std

namespace GaussianMinority23

-- Algebraic core of a comparison with an independent letter distribution.
-- The probability and Gaussian covariance estimates are analytic.
-- If a ratio is bounded by u/v >= 1, any minority exponent <= d
-- is dominated by the d-th power of the bound, after clearing denominators.
theorem minority_ratio (u v r d : Nat) (hv : v ≤ u) (hr : r ≤ d) :
    u^r * v^d ≤ u^d * v^r := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hr
  simp only [Nat.pow_add]
  have hp : v^k ≤ u^k := Nat.pow_le_pow_left hv _
  calc
    u^r * (v^r * v^k) = (u^r*v^r)*v^k := by ac_rfl
    _ ≤ (u^r*v^r)*u^k := Nat.mul_le_mul_left _ hp
    _ = u^r*u^k*v^r := by ac_rfl

-- Nonnegative cap convolution and bottom trimming preserve an additive
-- upper-tail comparison.  Integer-scaled versions of the mass proof.
theorem trim_gap (a b A B eps : Nat) (h1 : a ≤ b+eps) (h2 : A ≤ B+eps) :
    min a A ≤ min b B + eps := by omega

theorem trim_lipschitz (a b A B eps eta : Nat)
    (h1 : a ≤ b+eps) (h2 : A ≤ B+eta) :
    min a A ≤ min b B + max eps eta := by omega

theorem weighted_sum_gap (xs : List (Nat × Nat × Nat)) (eps : Nat)
    (h : ∀ t ∈ xs, t.1 ≤ t.2.1+eps) :
    (xs.map (fun t => t.1*t.2.2)).sum ≤
      (xs.map (fun t => t.2.1*t.2.2)).sum + eps*(xs.map (fun t => t.2.2)).sum := by
  induction xs with
  | nil => simp
  | cons t xs ih =>
    have ht : t.1 ≤ t.2.1+eps := h t (by simp)
    have hx : ∀ a ∈ xs, a.1 ≤ a.2.1+eps := by
      intro a ha; exact h a (by simp [ha])
    have hh := Nat.mul_le_mul_right t.2.2 ht
    have hi := ih hx
    simp only [List.map_cons,List.sum_cons,Nat.mul_add,Nat.add_mul] at *
    omega

theorem final_gap (total removed target scaled residual extra den num : Nat)
    (h1 : den*scaled ≤ num*target) (h2 : num*target ≤ den*scaled)
    (h3 : scaled ≤ residual+extra)
    (h4 : den*extra ≤ (den-num)*removed)
    (h5 : target+removed ≤ total) (h6 : num ≤ den) :
    den*target ≤ den*residual+(den-num)*total := by
  have h7 := Nat.mul_le_mul_left den h3
  have h8 := Nat.mul_le_mul_left (den-num) h5
  have hs : den = num+(den-num) := by omega
  have h9 : den*target = num*target+(den-num)*target := by
    exact (congrArg (fun x : Nat => x*target) hs).trans (Nat.add_mul _ _ _)
  simp only [Nat.mul_add] at h7 h8
  omega

#print axioms minority_ratio
#print axioms trim_gap
#print axioms trim_lipschitz
#print axioms weighted_sum_gap
#print axioms final_gap
end GaussianMinority23
