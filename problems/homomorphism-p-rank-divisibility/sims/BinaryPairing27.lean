import Lean

/-! Numerical interfaces for the forced diagonal translation-code proof.
The module and group arguments are in binary-pairing-agent27.md. -/
namespace BinaryPairing27

theorem mobius_line_or_plane (l : Nat) :
    (l : Int) - 1 <= (l : Int) * ((l : Int) - 1) / 2 := by
  by_cases h0 : l = 0
  · subst l; decide
  by_cases h1 : l = 1
  · subst l; decide
  have hp := Int.mul_nonneg (by omega : 0 <= (l : Int) - 2) (by omega : 0 <= (l : Int) - 1)
  have he : ((l : Int) - 2) * ((l : Int) - 1) = (l : Int) * ((l : Int) - 1) - 2 * ((l : Int) - 1) := by
    rw [Int.sub_mul]
  rw [he] at hp
  omega

/-- Diagonal code: the radical length is at most h, not exponential in h. -/
theorem mobius_diagonal (n q w h l D : Int) (hn : 0 < n)
    (hl : 0 <= l) (hD : D <= h)
    (hq : n*(w-l)+l+h-D <= q+w+h) :
    w+h-1 <= (q+w+h)/n+h+l*(l-1)/2 := by
  have hb : w-l <= (q+w+h)/n := by
    apply (Int.le_ediv_iff_mul_le hn).2
    rw [Int.mul_comm (w-l) n]
    omega
  have hx := mobius_line_or_plane l.toNat
  have hc : (l.toNat : Int) = l := by omega
  rw [hc] at hx
  omega

/-- The off-code case uses the ordinary radical length estimate with a gap. -/
theorem mobius_off_code (n q w h l h0 D : Int) (hn : 0 < n)
    (hl : 0 <= l) (hh : 0 <= h) (hD : D < n*(h0-h))
    (hq : n*(w-l)+l+h-D <= q+w+h) :
    w+h-1 <= (q+w+h)/n+h0+l*(l-1)/2 := by
  have hb : w-l-(h0-h) <= (q+w+h)/n := by
    apply (Int.le_ediv_iff_mul_le hn).2
    rw [Int.mul_comm (w-l-(h0-h)) n, Int.mul_sub n (w-l) (h0-h)]
    omega
  have hx := mobius_line_or_plane l.toNat
  have hc : (l.toNat : Int) = l := by omega
  rw [hc] at hx
  omega

/-- When nonzero residual rows remain, the invariant lifts pay all h extra units. -/
theorem invariant_split (j w0 w1 h : Int) (h0 : 1 <= w0)
    (h1 : 1 <= w1) (hh : 0 <= h) (hj : w0+w1+h <= j) :
    w0+h <= w0*(j-w0)+w0*(w0-1)/2 := by
  have ha := Int.mul_le_mul_of_nonneg_left (by omega : h+1 <= j-w0) (by omega : 0 <= w0)
  rw [Int.mul_add, Int.mul_one] at ha
  have hb := Int.mul_le_mul_of_nonneg_right (by omega : 1 <= w0) hh
  rw [Int.one_mul] at hb
  have hc := Int.mul_nonneg (by omega : 0 <= w0) (by omega : 0 <= w0-1)
  omega

theorem invariant_all (j w h : Int) (hh : 1 <= h)
    (hw : h <= w) (hj : w+h <= j) :
    w+h-1 <= w*(j-w)+w*(w-1)/2 := by
  have ha := Int.mul_le_mul_of_nonneg_left (by omega : h <= j-w) (by omega : 0 <= w)
  have hb := Int.mul_nonneg (by omega : 0 <= w-1) (by omega : 0 <= h-1)
  rw [Int.sub_mul, Int.one_mul, Int.mul_sub, Int.mul_one] at hb
  have hc := Int.mul_nonneg (by omega : 0 <= w) (by omega : 0 <= w-1)
  omega

theorem orbit_transfer (r L B h w delta v : Int)
    (hbudget : h+w+delta-v <= L+1) :
    r-L+B-1 <= r-h-w-delta+B+v := by omega

theorem full_c_transfer (r L B c h w delta v : Int)
    (hbudget : h+w+delta-v <= L+1) (hcost : c+1 <= B) :
    r-L+c <= r-h-w-delta+B+v := by omega

theorem paired_valuation (r L b h z v : Int)
    (hz : z=r-L-h-1) (hv : v=b+h) : z+v=r-L+b-1 := by omega

theorem prior_symmetric_gt_pair (x j : Int) :
    x+j-3 > x+j-4 := by omega

theorem four_tag_costs (a c : Int) (ha : 1 <= a) :
    c < c+a+2 ∧ c < c-1+2*a+2 ∧ c < c-3+3*a+3 ∧ c < c-6+4*a+3 := by omega

example : (15 : Nat)*64-16=944 := by decide
example : (7 : Nat)*16=112 := by decide

#print axioms mobius_diagonal
#print axioms mobius_off_code
#print axioms invariant_split
#print axioms invariant_all
#print axioms orbit_transfer
#print axioms full_c_transfer
#print axioms paired_valuation
#print axioms prior_symmetric_gt_pair
#print axioms four_tag_costs
end BinaryPairing27
