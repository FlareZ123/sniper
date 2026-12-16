import Std

namespace CapDefect109

-- The all-edge-root positive sphere chain loses the two distinct endpoints.
theorem positive_order (n : Nat -> Nat) (h0 : 2 <= n 0)
    (hs : forall k, n k + 2 <= n (k+1)) :
    forall k, 2*k+2 <= n k := by
  intro k
  induction k with
  | zero => omega
  | succ k ih => have h := hs k; omega

-- At rank j the first vertex sphere has at most j+s vertices.
theorem vertex_far (j s v : Nat) (hj : s+7 <= j)
    (hv : 2*j <= v+6) : j+s < v := by omega

-- From rank s+6 onwards the chosen deep-core root costs at least k+1
-- vertices in the transition from s+6+k to s+7+k.
theorem quadratic_order (n : Nat -> Nat)
    (hs : forall k, n k+(k+1) <= n (k+1)) :
    forall k, k*(k+1) <= 2*n k := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    have h := hs k
    have he : (k+1)*(k+1+1) = k*(k+1)+2*(k+1) := by
      simp [Nat.add_mul, Nat.mul_add]; omega
    rw [he]
    omega

-- Two vertex-far descent steps already make every edge sphere too small.
-- At rank s+6 the positive-order lower bound is 2s+8; the next
-- two increments are s+6 and s+7.  Later increments exceed two.
theorem edge_far_base (s v0 v1 v2 : Nat)
    (h0 : 2*s+8 <= v0) (h1 : v0+s+6 <= v1)
    (h2 : v1+s+7 <= v2) : 2*((s+9)+s) < v2 := by omega

theorem edge_far_propagation (j s v w : Nat)
    (hj : s+9 <= j) (hv : 2*(j+s) < v)
    (hw : v+j <= w) : 2*((j+1)+s) < w := by omega

-- Reindex the far game starting at b=s+9; the defect becomes 2s+6.
theorem shifted_cap (a s r : Nat) (ha : a = r+s+6) :
    a+s = r+(2*s+6) := by omega

-- Under the claimed near-optimal range and for a>=36, r>=a/3.
theorem shifted_rank (a s r : Nat) (ha : a = r+s+6)
    (hs : 2*s <= a) (hlarge : 36 <= a) : a <= 3*r := by omega

-- Each final vertex has lost one distinct neighbor per earlier descent.
-- Thus with slack shift s the exponent in the old normalized weight is
-- bounded by s+2 (the final rank-three degree is at least one).
theorem terminal_slack (j s d : Nat) (hd : j <= d+2)
    (hc : d <= j+s) : j+s-d <= s+2 := by omega

-- Retention at a child does not decrease slack; a second lost neighbor
-- increases slack by at least one, independent of cap defect.
theorem slack_loss (j s old new : Nat) (hj : 1 <= j)
    (ho : old <= j+s) (hn : new <= j-1+s) (hl : new+1 <= old) :
    j+s-old <= j-1+s-new := by omega

theorem extra_loss (j s old new : Nat) (hj : 1 <= j)
    (ho : old <= j+s) (hn : new <= j-1+s) (hl : new+2 <= old) :
    j+s-old+1 <= j-1+s-new := by omega

#print axioms positive_order
#print axioms vertex_far
#print axioms quadratic_order
#print axioms edge_far_base
#print axioms edge_far_propagation
#print axioms shifted_cap
#print axioms shifted_rank
#print axioms terminal_slack
#print axioms slack_loss
#print axioms extra_loss

end CapDefect109
