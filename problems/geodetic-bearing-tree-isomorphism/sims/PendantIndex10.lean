import Std

namespace PendantIndex10

-- All weights are cleared by a common denominator D.  A bare arm
-- of length k has weight D/(2*k+2).  The proofs below take exact
-- quotients as hypotheses, so no truncating division enters the argument.
theorem cycle_capacity (k c w D : Nat)
    (hc : c ≤ 2*k+2) (hw : (2*k+2)*w = D) : c*w ≤ D := by
  have h := Nat.mul_le_mul_right w hc
  omega

theorem cycle_strict_missing (k c w D : Nat)
    (hc : c < 2*k+2) (hp : 0 < w) (hw : (2*k+2)*w = D) : c*w < D := by
  have h := Nat.mul_lt_mul_of_pos_right hc hp
  omega

theorem cycle_strict_long (k h w v D : Nat)
    (hk : k < h) (hp : 0 < w)
    (hw : (2*k+2)*w = D) (hv : (2*h+2)*v = D) : v < w := by
  apply Nat.lt_of_not_ge
  intro hle
  have h1 := Nat.mul_le_mul_left (2*h+2) hle
  have h2 := Nat.mul_lt_mul_of_pos_right (show 2*k+2 < 2*h+2 by omega) hp
  omega

theorem noncycle_capacity (d3 beta c w D : Nat)
    (hb : 2*beta = d3+2) (hc : c ≤ 3*d3) (hw : 6*w = D) :
    c*w+D ≤ beta*D := by
  have h := Nat.mul_le_mul_right w hc
  calc
    c*w+D ≤ (3*d3)*w+D := Nat.add_le_add_right h D
    _ = beta*D := by
      have hh := congrArg (fun x : Nat => 3*x*w) hb
      calc
        (3*d3)*w+D = 3*(d3+2)*w := by rw [← hw]; simp only [Nat.mul_add, Nat.add_mul]
        _ = 3*(2*beta)*w := hh.symm
        _ = beta*D := by rw [← hw]; ac_rfl

-- Handshake for a 2-connected subcubic block: all degrees 2 or 3.
theorem branch_rank (n e beta d2 d3 : Nat)
    (hn : n = d2+d3) (he : 2*e = 2*d2+3*d3)
    (hr : beta+n = e+1) : 2*beta = d3+2 := by omega

-- Absolute-distance sum on a length-2k path. For a site at position
-- k+j, the two tails have lengths k+j and k-j. Twice the sum
-- is (k+j)(k+j+1)+(k-j)(k-j+1).
theorem midpoint_distance (k j b : Nat) (hj : j ≤ k) (hb : b+j=k) :
    (k+j)*(k+j+1)+b*(b+1) = 2*k*(k+1)+2*j*j := by
  have he : k = b+j := by omega
  subst k
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

-- Sum of odd terms, in the useful recurrence form.
theorem odd_sum_step (j : Nat) : j*j+(2*j+1) = (j+1)*(j+1) := by
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem strict_wiener (n L j : Nat) (hn : L<n) (hj : 0<j) :
    0 < (n-L)*j*j := by
  exact Nat.mul_pos (Nat.mul_pos (by omega) hj) hj

-- Degree-sum packing of sites in the residual tree.
theorem site_packing (n nR s h removed d1 d2 d3 : Nat)
    (_hs : 2 ≤ s) (h1 : s ≤ d1)
    (hdeg : d1 = d3+2) (hR : nR = d1+d2+d3)
    (hr : 2*h*s ≤ removed) (hn : n = nR+removed) :
    (2*h+2)*s ≤ n+2 := by
  simp only [Nat.add_mul]
  omega

theorem first_collision (n s h : Nat) (hs : 4 ≤ s)
    (hp : (2*h+2)*s ≤ n+2) : 8*h+6 ≤ n := by
  have hh := Nat.mul_le_mul_left (2*h+2) hs
  simp only [Nat.add_mul] at hh hp
  omega

theorem at_first_two_orders (n s h : Nat) (_hh : 1 ≤ h) (hs : 4 ≤ s)
    (hn : n ≤ 8*h+7) (hp : (2*h+2)*s ≤ n+2) : s = 4 := by
  apply Classical.byContradiction
  intro he
  have hs5 : 5 ≤ s := by omega
  have hl := Nat.mul_le_mul_left (2*h+2) hs5
  simp only [Nat.add_mul] at hl hp
  omega

#print axioms cycle_capacity
#print axioms cycle_strict_missing
#print axioms cycle_strict_long
#print axioms noncycle_capacity
#print axioms branch_rank
#print axioms midpoint_distance
#print axioms odd_sum_step
#print axioms strict_wiener
#print axioms site_packing
#print axioms first_collision
#print axioms at_first_two_orders
end PendantIndex10
