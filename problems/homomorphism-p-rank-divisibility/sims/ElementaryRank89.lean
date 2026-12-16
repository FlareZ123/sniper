import Std

namespace ElementaryRank89

-- The triangular number C(k,2), without division.
def tri : Nat → Nat
  | 0 => 0
  | k+1 => tri k + k

theorem tri_succ (k : Nat) : tri (k+1) = tri k + k := rfl

theorem tri_ge_sub_one (k : Nat) : k ≤ tri k + 1 := by
  induction k with
  | zero => simp [tri]
  | succ k ih =>
    rw [tri_succ]
    cases k <;> simp [tri] at * <;> omega

theorem tri_ge_sub_two (k : Nat) (hk : 3 ≤ k) : k ≤ tri k := by
  cases k with
  | zero => omega
  | succ k =>
    rw [tri_succ]
    have h := tri_ge_sub_one k
    omega

-- If t>0 and s is the invariant dimension, the regular-module bound
-- supplies floor(t/n) <= s. The following is the source-kernel correction.
theorem kernel_correction (d k s f z t : Nat)
    (hk : k < d) (hs : 1 ≤ s) (hf : f ≤ s)
    (hz : t + (d-k)*s ≤ z + f) :
    t + (d-k-1) ≤ z := by
  have h : d-k = (d-k-1)+1 := by omega
  rw [h, Nat.add_mul, Nat.one_mul] at hz
  have hm : d-k-1 ≤ (d-k-1)*s := by
    simpa using Nat.mul_le_mul_left (d-k-1) hs
  omega

theorem nonfaithful_plateau (d k s f z t r : Nat)
    (hd : 2 ≤ d) (hk : k < d) (hs : 1 ≤ s) (hf : f ≤ s)
    (hz : t + (d-k)*s ≤ z + f) (ht : t ≤ r) :
    r + d-2 ≤ (r-t) + z + tri k := by
  have h := kernel_correction d k s f z t hk hs hf hz
  have htri := tri_ge_sub_one k
  omega

theorem faithful_correction (r t z f F c : Nat)
    (ht : t ≤ r) (hf : f ≤ F) (hz : t ≤ z+f) :
    r+c ≤ (r-t)+z+c+F := by omega

-- Scalar threshold: L = floor(r / p^d) at least C(d,2)-d+2.
theorem transition_threshold (d L : Nat) (hd : 2 ≤ d)
    (hL : tri d + 2 ≤ L+d) : tri d ≤ L + (d-2) := by omega

theorem strict_boundary_higher (d : Nat) (hd : 4 ≤ d) :
    d-2 < tri (d-1) := by
  have h : d-1 = (d-2)+1 := by omega
  rw [h, tri_succ]
  have h1 : 1 ≤ tri (d-2) := by
    have h2 : d-2 ≤ tri (d-2)+1 := tri_ge_sub_one (d-2)
    omega
  omega

-- L = C(d,2)-d+2 is always large enough to use the d-generated
-- proper-ideal residue module: L+1 >= d, for d>=2.
theorem boundary_generator_budget (d L : Nat) (hd : 2 ≤ d)
    (hL : tri d + 2 ≤ L+d) : d ≤ L+1 := by
  have h : d = (d-1)+1 := by omega
  have htri : tri d = tri (d-1)+(d-1) := by
    calc
      tri d = tri ((d-1)+1) := congrArg tri h
      _ = tri (d-1)+(d-1) := tri_succ (d-1)
  have htri2 := tri_ge_sub_one (d-1)
  omega

-- If there is a positive division remainder, ceil > floor gives one
-- extra unit of valuation in the codimension-one source-image stratum.
theorem remainder_gain (t z s f : Nat)
    (hs : f+1 ≤ s) (hz : t+s ≤ z+f) : t+1 ≤ z := by omega

-- Difference between consecutive rank-j terms in the regular module
-- count, with C(j+1,2)=C(j,2)+j.
theorem regular_term_drop (r L a b j : Nat) (p : Nat)
    (hb : b + 1 = a) (hp : 1 ≤ p)
    (hgap : j < L*((p-1)*a+1)) :
    r + L*b + tri (j+1) < r + L*(p*a) + tri j := by
  rw [tri_succ]
  have hh : p*a = b + ((p-1)*a+1) := by
    have hp' : p = (p-1)+1 := by omega
    calc
      p*a = ((p-1)+1)*a := by rw [←hp']
      _ = (p-1)*a+a := by rw [Nat.add_mul, Nat.one_mul]
      _ = b+((p-1)*a+1) := by omega
  rw [hh, Nat.mul_add]
  omega

#print axioms tri_ge_sub_one
#print axioms tri_ge_sub_two
#print axioms kernel_correction
#print axioms nonfaithful_plateau
#print axioms faithful_correction
#print axioms transition_threshold
#print axioms strict_boundary_higher
#print axioms boundary_generator_budget
#print axioms remainder_gain
#print axioms regular_term_drop

end ElementaryRank89
