import Std

namespace CloitreTangent55

/-- The second convolution uses a complete base-r grid.  Extending an
    index k by one radix digit gives its distinct refined index. -/
theorem digit_grid_injective (r k l j i : Nat)
    (hr : 0 < r)
    (hj : j < r) (hi : i < r) (h : r*k+j = r*l+i) :
    k = l ∧ j = i := by
  have hq : (r*k+j)/r = (r*l+i)/r := congrArg (fun z => z/r) h
  have hm : (r*k+j)%r = (r*l+i)%r := congrArg (fun z => z%r) h
  simp [Nat.add_comm (r*k) j, Nat.add_comm (r*l) i, Nat.add_mul_div_left, hr, Nat.div_eq_of_lt hj, Nat.div_eq_of_lt hi] at hq
  simp [Nat.add_comm (r*k) j, Nat.add_comm (r*l) i, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hi] at hm
  omega

/-- Every index of the refined grid arises by the quotient and remainder. -/
theorem digit_grid_surjective (r M n : Nat) (hr : 0 < r) (hn : n < r*M) :
    ∃ k j : Nat, k < M ∧ j < r ∧ n = r*k+j := by
  refine ⟨n/r,n%r,?_,Nat.mod_lt n hr,?_⟩
  · exact (Nat.div_lt_iff_lt_mul hr).2 (by simpa [Nat.mul_comm] using hn)
  · have h := Nat.mod_add_div n r
    omega

/-- The scaling and anti-scaling identities imply that the derivative at
    zero of a putative differentiable limiting convolution is zero. -/
theorem antislope (p q : Rat) (h : p = q) (hneg : p = -q) : p = 0 := by
  grind

/-- Exact averaging in the monotone graph metric.  Here X and Y are the
    two nonnegative coordinate gaps, and A and B the averaged new gaps. -/
theorem metric_balance (alpha r X Y A B : Rat)
    (ha : alpha ≠ 0) (hr : r = alpha*alpha)
    (hA : A = Y) (hB : r*B = X) :
    alpha*(A+alpha*B) = X+alpha*Y := by
  subst A
  subst r
  grind

/-- The Fourier recurrence preserves the index-weighted amplitude. -/
theorem amplitude_balance (s m a b : Nat) (h : a = s*b) :
    m*a = (s*m)*b := by
  subst a
  rw [← Nat.mul_assoc, Nat.mul_comm m s]

#print axioms digit_grid_injective
#print axioms digit_grid_surjective
#print axioms antislope
#print axioms metric_balance
#print axioms amplitude_balance
end CloitreTangent55
