import Std

namespace ClusterCap24

-- The descending retention step when the removed weight is a multiple of
-- the largest denomination.  All lower denominations divide that weight.
-- The lower remainder to remove is again a multiple of w.
theorem retain_step (a c w L R b : Nat) (hw : 0 < w)
    (hr : R+c*w = a*w+L) (hkeep : b = min a (R/w)) :
    exists t : Nat, b <= a /\ b*w <= R /\
      t*w <= L /\ R-b*w = L-t*w := by
  have hb : b <= a := by rw [hkeep]; exact Nat.min_le_left ..
  have hbdiv : b <= R/w := by rw [hkeep]; exact Nat.min_le_right ..
  have hbR : b*w <= R := (Nat.le_div_iff_mul_le hw).mp hbdiv
  have hneed : a <= c+b := by
    by_cases hac : a <= c
    · omega
    have hmul : (a-c)*w <= R := by rw [Nat.sub_mul]; omega
    have hd := (Nat.le_div_iff_mul_le hw).mpr hmul
    have hb' : a-c <= b := by
      rw [hkeep]
      exact Nat.le_min.mpr ⟨Nat.sub_le ..,hd⟩
    omega
  let t := c+b-a
  have hmul : a*w <= (c+b)*w := Nat.mul_le_mul_right w hneed
  rw [Nat.add_mul] at hmul
  have ht : t*w = c*w+b*w-a*w := by
    dsimp [t]
    rw [Nat.sub_mul, Nat.add_mul]
  have htL : t*w <= L := by omega
  have hret : R-b*w = L-t*w := by omega
  exact ⟨t,hb,hbR,htL,hret⟩

-- If the weight removed in a row is c*2^(r-1), every leaf has
-- weight at least one in these units.  Thus its count is at most that mass.
theorem rank_cap_count (ws : List Nat) (h : forall x, x ∈ ws -> 1 <= x) :
    ws.length <= ws.sum := by
  induction ws with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : forall y, y ∈ xs -> 1 <= y := by
      intro y hy
      exact h y (by simp [hy])
    simp only [List.length_cons, List.sum_cons]
    have hh := ih hxs
    omega

-- Cleared-denominator monotonicity of the cluster identity
-- w=(1-lambda)*(lambda^(ell-1)+w*rho), lambda<=1.
-- If the exact scaled denominator is <= the uniform upper denominator,
-- the latter gives a valid lower bound on 1-lambda.
theorem cluster_lower_bound (d w z zmax : Nat)
    (heq : w = d*z) (h : z <= zmax) : w <= d*zmax := by
  rw [heq]
  exact Nat.mul_le_mul_left d h

-- Post-marker one-b positions never need more than the remaining source
-- count: earlier one-b leaves use at most one position per demand unit.
theorem marker_tail (H used prior total later : Nat)
    (hused : used <= prior) (htotal : total <= H)
    (hpart : prior+later <= total) : later <= H-used := by omega

#print axioms retain_step
#print axioms rank_cap_count
#print axioms cluster_lower_bound
#print axioms marker_tail
end ClusterCap24
