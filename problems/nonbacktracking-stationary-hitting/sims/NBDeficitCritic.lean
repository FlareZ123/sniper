import Lean

/- Scalar checks for an alternative global-kernel square-root deficit proof.
The graph, tree and electrical reductions are proved in the manuscript. -/
namespace NBDeficitCritic

private theorem sq_nonneg (a : Rat) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg (show 0 <= -a by grind) (show 0 <= -a by grind)
    grind

/-- A direct nonparallel path with a cubic endpoint: the global kernel has
    R+W=1-S/3, W>=1/6 and S>=1/2. -/
theorem direct_cubic_margin (p W S : Rat)
    (hp0 : 0 <= p) (hW : 1/6 <= W) (hS : 1/2 <= S)
    (hp : W <= p*(1-S/3)) : 1/36 <= p-W := by
  have hps := Rat.mul_nonneg hp0 (show 0 <= S by grind)
  have hpW : W <= p := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hpW (show 0 <= S by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hW (show 0 <= S by grind)
  grind

/-- Finite margins separated by the number of cubic endpoints. -/
def w (k : Nat) : Rat := (2*(k : Rat)-3)/(3*(k : Rat)*((k : Rat)-1))
theorem parallel_margin_checks :
    4*w 7+1/360 <= 3/8 ∧
    4*w 6-3/8+1/360 <= 1/11 ∧
    4*w 5-3/8+1/360 <= 1/9 ∧
    2*(w 4+w 5)-3/8+1/360 <= 1/7 ∧
    2*(w 4+w 4)-3/8+1/360 <= 1/4 ∧
    2*(w 3+w 5)-3/8+3/360 <= 1/5 ∧
    2*(w 3+w 4)-3/8+3/360 <= 1/4 ∧
    2*(w 3+w 3)-3/8+5/360 <= 1/3 := by grind [w]

/-- A parallel group has one direct and t subdivided paths; all have
    the same omission probability q. c is the number of cubic endpoints. -/
theorem parallel_group_slack (p W q t c : Rat)
    (hq : 0 <= q) (ht : 1 <= t) (hc0 : 0 <= c) (hc : c <= 2)
    (hW : W <= 1/3) (hp : 2*W-3/8+(1+2*c)/360 <= p) :
    (t+c*(t+1))*q/360 <= q*(p-W+t*(3/8-W)) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left (show (1+c)/360 <= 3/8-W by grind) (show 0 <= t-1 by grind)
  have h2 : (t+c*(t+1))/360 <= p-W+t*(3/8-W) := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 hq
  grind

/-- Count high and cubic kernel vertices from expected tree degrees and
    two extra path slack terms. -/
theorem branch_slack (H L y Qs Ql : Rat)
    (hy : 0 <= y) (hs : 0 <= Qs) (hl : 0 <= Ql)
    (hH : H <= 6*y+Qs/2+(H+y+Ql)/4)
    (hL : L <= Ql+H) :
    (H+L)/600 <= y/36+(Qs+Ql)/360 := by grind

/-- Translation of the starting point of the arithmetic chain gives a
    nonnegative overlap excess for every permitted starting point. -/
theorem chain_overlap_shift (r z t : Rat)
    (hr : 0 <= r) (hz : 0 <= z) (hzt : z+t <= 1) :
    0 <= r*z*(1-t-z) :=
  Rat.mul_nonneg (Rat.mul_nonneg hr hz) (by grind)

/-- Cleared-denominator lower bound on twice the sum of j/m*(1-j/m)
    for j=0,...,r-1, using r<=m. -/
theorem chain_overlap_lower (r m : Rat)
    (hr : 1 <= r) (hrm : r <= m) :
    r*(r-1)*m/3 <= r*(r-1)*m-r*(r-1)*(2*r-1)/3 := by
  have h1 := Rat.mul_nonneg (show 0 <= r by grind) (show 0 <= r-1 by grind)
  have h2 := Rat.mul_nonneg h1 (show 0 <= 2*m-2*r+1 by grind)
  grind

theorem global_path_count (D b Qs h : Rat)
    (hD : 0 <= D) (hb : b <= 600*D) (hQs : Qs <= 360*D)
    (hh : h <= b+Qs) : h <= 960*D := by grind

/-- Final explicit constant, with n=s^2 and s>=24. This assumes
    the already-derived inequalities n2>=n/2, m<=2n, h<=2s and S<=F. -/
theorem deficit_contradiction (s n n2 m h S F : Rat)
    (hs : 24 <= s) (hn : n=s*s) (hn2 : n/2 <= n2)
    (hm0 : 0 <= m) (hm : m <= 2*n) (hh0 : 0 <= h) (hh : h <= 2*s)
    (hS0 : 0 <= S) (hSF : S <= F) (hF : F < s/500)
    (hchain : n2*n2-3*n2*h <= 3*m*h*S) : False := by
  have hn0 : 0 <= n := by rw [hn]; exact sq_nonneg s
  have hn20 : 0 <= n2 := by grind
  have hspos : 0 <= s := by grind
  have hsn : 24*s <= n := by
    have hp := Rat.mul_le_mul_of_nonneg_right hs hspos
    grind
  have h6 : 6*h <= n2 := by grind
  have h6n := Rat.mul_le_mul_of_nonneg_right h6 hn20
  have hsq1 := Rat.mul_le_mul_of_nonneg_right hn2 hn20
  have hsq2 := Rat.mul_le_mul_of_nonneg_left hn2 (show 0 <= n/2 by grind)
  have hlow : n*n/8 <= 3*m*h*S := by grind
  have hmh := Rat.mul_le_mul_of_nonneg_right hm hh0
  have hnh := Rat.mul_le_mul_of_nonneg_left hh hn0
  have hmhs : m*h <= 4*n*s := by grind
  have hmhS := Rat.mul_le_mul_of_nonneg_right hmhs hS0
  have hSs : S <= s/500 := by grind
  have hnsp : 0 <= 4*n*s := Rat.mul_nonneg (by grind) hspos
  have hSs' := Rat.mul_le_mul_of_nonneg_left hSs hnsp
  have hrewrite : 4*n*s*(s/500) = 4*n*n/500 := by
    calc
      4*n*s*(s/500) = 4*n*(s*s)/500 := by grind
      _ = 4*n*n/500 := by rw [← hn]
  rw [hrewrite] at hSs'
  have hupper : 3*m*h*S <= 12*n*n/500 := by grind
  have hnp : 0 < n := by
    have hp := Rat.mul_pos (show 0 < s by grind) (show 0 < s by grind)
    grind
  have hnnp := Rat.mul_pos hnp hnp
  grind

#print axioms direct_cubic_margin
#print axioms parallel_margin_checks
#print axioms parallel_group_slack
#print axioms branch_slack
#print axioms chain_overlap_shift
#print axioms chain_overlap_lower
#print axioms global_path_count
#print axioms deficit_contradiction
end NBDeficitCritic
