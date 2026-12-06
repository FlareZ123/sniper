import Std

namespace Agent58SimWidth

-- The first edge-root sphere has size at most 2(a-1).
theorem far_of_rank_ge_five (a v : Nat) (ha : 5 ≤ a)
    (hv : a * (a-1) ≤ 2*v) : 2*(a-1) < v := by
  have hmul := Nat.mul_le_mul_right (a-1) ha
  have hpos : 0 < a-1 := by omega
  omega

-- At rank four a near child must have six A-vertices and nine
-- projected edges. The root and child would form a closed 8-set.
theorem rank_four_near_saturation (v e u w : Nat)
    (hv : 6 ≤ v) (hnear : v ≤ 6) (he : 9 ≤ e)
    (hdeg : 2*e ≤ 3*v) (hcov : v ≤ u+w)
    (hu : u ≤ 3) (hw : w ≤ 3) :
    v = 6 ∧ e = 9 ∧ u = 3 ∧ w = 3 ∧ v+2 < 10 := by
  omega

-- Every selected crossing edge uses exactly two centroid branches.
theorem three_cut_charge (s m01 m02 m12 : Nat)
    (h0 : m01+m02 ≤ s) (h1 : m01+m12 ≤ s)
    (h2 : m02+m12 ≤ s) :
    m01+m02+m12 ≤ (3*s)/2 := by
  omega

theorem two_cut_charge (s m01 : Nat) (h : m01 ≤ s) :
    m01 ≤ (3*s)/2 := by omega

-- At most one crossing edge can be selected at width one.
theorem width_one_charge (m01 m02 m12 : Nat)
    (h0 : m01+m02 ≤ 1) (h1 : m01+m12 ≤ 1)
    (h2 : m02+m12 ≤ 1) : m01+m02+m12 ≤ 1 := by omega

theorem repeated_halving (w : Nat → Nat) (q : Nat)
    (h : ∀ i, i < q → 2*w (i+1) ≤ w i) :
    2^q * w q ≤ w 0 := by
  induction q with
  | zero => simp
  | succ q ih =>
    have hh : ∀ i, i < q → 2*w (i+1) ≤ w i := by
      intro i hi
      exact h i (by omega)
    have hq : 2*w (q+1) ≤ w q := h q (by omega)
    calc
      2^(q+1) * w (q+1) = 2^q * (2*w (q+1)) := by
        rw [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ 2^q * w q := Nat.mul_le_mul_left _ hq
      _ ≤ w 0 := ih hh

theorem projected_order_from_pure (a v e t n : Nat)
    (hv : t ≤ v) (he : a*t ≤ 2*e) (hn : v+e ≤ n) :
    (a+2)*t ≤ 2*n := by
  rw [Nat.add_mul]
  omega

theorem pure_halving_order (a r q t v e n : Nat)
    (hr : 3 ≤ r) (ht : 2^q * (2*(r-1)) ≤ t)
    (hv : t ≤ v) (he : a*t ≤ 2*e) (hn : v+e ≤ n) :
    2^q * (a+2)*(r-1) ≤ n := by
  have h1 := projected_order_from_pure a v e t n hv he hn
  have h2 := Nat.mul_le_mul_left (a+2) ht
  have h3 : (a+2) * (2^q * (2*(r-1))) =
      2*(2^q * (a+2)*(r-1)) := by
    ac_rfl
  rw [h3] at h2
  omega

-- The short-cycle upper lengths in the edge-root metric argument.
theorem short_odd_cycle (D d : Nat) (hd : d < D) :
    2*d+1 < 2*D := by omega

theorem short_cross_cycle (D d : Nat) (hd : d < D) :
    2*d+2 ≤ 2*D := by omega

theorem unique_predecessor_tie_cycle (D d : Nat)
    (hd : d ≤ D) (hp : 1 ≤ d) :
    2*(d-1)+1 < 2*D := by omega

#print axioms far_of_rank_ge_five
#print axioms rank_four_near_saturation
#print axioms three_cut_charge
#print axioms two_cut_charge
#print axioms width_one_charge
#print axioms repeated_halving
#print axioms projected_order_from_pure
#print axioms pure_halving_order
#print axioms short_odd_cycle
#print axioms short_cross_cycle
#print axioms unique_predecessor_tie_cycle

end Agent58SimWidth
