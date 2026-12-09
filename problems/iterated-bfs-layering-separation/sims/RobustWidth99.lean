import Std

namespace RobustWidth99

-- A boundary bound with one unit of scaled expansion slack charges all
-- previously pruned vertices to the actual deletion set.
theorem charge (k b d r : Nat)
    (h : (b + 1) * r <= k * d + b * r) : r <= k * d := by
  rw [Nat.add_mul, Nat.one_mul] at h
  omega

-- The exact same charge applies to the next small bad set, or to a large
-- bad set whose original-minus-target expansion slack is at least 1/k.
theorem nextCharge (k b d r s : Nat)
    (h : (b + 1) * s <= k * (d + r) + b * s) : s <= k * (d + r) := by
  exact charge k b (d+r) s h

-- The first-crossing argument uses only these two linear charges and the
-- chosen quadratic deletion budget. No assumptions about the graph order.
theorem noCross (k d r s m : Nat) (hk : 1 <= k)
    (hr : r <= k*d) (hs : s <= k*(d+r)) (hb : 8*(k*k*d) <= m) :
    r+s <= m := by
  have hkd : k*d <= (k*k)*d := by
    calc
      k*d = (k*1)*d := by simp
      _ <= (k*k)*d := Nat.mul_le_mul_right d (Nat.mul_le_mul_left k hk)
  have hS : s <= k*d+(k*k)*d := by
    calc
      s <= k*(d+r) := hs
      _ <= k*(d+k*d) := Nat.mul_le_mul_left k (Nat.add_le_add_left hr d)
      _ = k*d+(k*k)*d := by rw [Nat.mul_add, Nat.mul_assoc]
  omega

-- Bound the sum of removed and pruned vertices by the scaled budget.
theorem retained (k d r m : Nat) (hk : 1 <= k)
    (hr : r <= k*d) (hb : 8*(k*k*d) <= m) : 2*(d+r) <= m := by
  have hkd : d <= k*d := by
    calc
      d = 1*d := by simp
      _ <= k*d := Nat.mul_le_mul_right d hk
  have hk2d : k*d <= (k*k)*d := by
    calc
      k*d = (k*1)*d := by simp
      _ <= (k*k)*d := Nat.mul_le_mul_right d (Nat.mul_le_mul_left k hk)
  omega

-- Near-tree sparsity on a set and its closed neighbourhood yields the
-- claimed multiplicative growth, using denominator k for epsilon=1/k.
theorem closedGrowth (k d s t e : Nat)
    (hcount : k*(d*s) <= k*e+(k+1)*t)
    (hsparse : k*e <= (k+1)*s) :
    k*(d*s) <= (k+1)*(s+t) := by
  rw [Nat.mul_add]
  omega

-- A rational multiplicative growth inequality can be iterated for an
-- arbitrary sequence of balls, with no numerical approximation.
theorem iterateGrowth (q p : Nat) (f : Nat -> Nat) (t : Nat)
    (h : forall i, i<t -> q*f i <= p*f (i+1)) :
    q^t*f 0 <= p^t*f t := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hp : q^t*f 0 <= p^t*f t := ih (fun i hi => h i (by omega))
    have hstep : q*f t <= p*f (t+1) := h t (by omega)
    calc
      q^(t+1)*f 0 = q*(q^t*f 0) := by rw [Nat.pow_succ]; ac_rfl
      _ <= q*(p^t*f t) := Nat.mul_le_mul_left q hp
      _ = p^t*(q*f t) := by ac_rfl
      _ <= p^t*(p*f (t+1)) := Nat.mul_le_mul_left _ hstep
      _ = p^(t+1)*f (t+1) := by rw [Nat.pow_succ, Nat.mul_assoc]

-- If each ball has more than half of the same ambient vertex set, they
-- cannot be disjoint; this is the arithmetic core of the two-ball diameter
-- argument. The graph-theoretic ball and path semantics remain analytic.
theorem halfBalls (n x y : Nat) (hx : n < 2*x) (hy : n < 2*y) : n < x+y := by
  omega

#print axioms charge
#print axioms nextCharge
#print axioms noCross
#print axioms retained
#print axioms closedGrowth
#print axioms iterateGrowth
#print axioms halfBalls

end RobustWidth99
