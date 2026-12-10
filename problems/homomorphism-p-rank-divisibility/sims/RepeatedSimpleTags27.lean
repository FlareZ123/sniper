import Lean

/-! Numerical interfaces for repeated-prime simple tags. The module embeddings,
monomial radical estimate, orbit counts and group representation arguments are
proved analytically in the manuscript. This file checks their integer consequences. -/
namespace RepeatedSimpleTags27

theorem mobius_line_or_plane (l : Nat) :
    (l : Int) - 1 <= (l : Int) * ((l : Int) - 1) / 2 := by
  have h : (0 : Int) <= (l : Int) := by omega
  by_cases h0 : l = 0
  · subst l; decide
  by_cases h1 : l = 1
  · subst l; decide
  have h2 : (2 : Int) <= (l : Int) := by omega
  have hp := Int.mul_nonneg (by omega : 0 <= (l : Int) - 2) (by omega : 0 <= (l : Int) - 1)
  have he : ((l : Int) - 2) * ((l : Int) - 1) = (l : Int) * ((l : Int) - 1) - 2 * ((l : Int) - 1) := by
    rw [Int.sub_mul]
  rw [he] at hp
  omega

/-- Integer-floor bound when the only residual label dimension is one. -/
theorem mobius_h0_one (n w l : Int) (q : Int)
    (hn : 0 < n) (hl : 0 <= l) (hw : l <= w)
    (hq : n * (w-l) + l - 1 <= q+w) :
    w <= (q+w)/n + 1 + l*(l-1)/2 := by
  by_cases hz : l = 0
  · subst l
    have hb : w-1 <= (q+w)/n := by
      apply (Int.le_ediv_iff_mul_le hn).2
      rw [Int.mul_comm (w-1) n, Int.mul_sub, Int.mul_one]
      simp at hq
      omega
    simp at *; omega
  · have hb : w-l <= (q+w)/n := by
      apply (Int.le_ediv_iff_mul_le hn).2
      rw [Int.mul_comm (w-l) n]
      omega
    have hbin := mobius_line_or_plane l.toNat
    have hcast : ((l.toNat : Nat) : Int) = l := by omega
    rw [hcast] at hbin
    omega

/-- The strict radical-length bound for h0>=2 improves the basic Mobius budget
by one, including when w-l-h0 is negative. -/
theorem mobius_h0_many (n w l h0 q F : Int)
    (hn : 0 < n) (hl : 0 <= l) (hh : 2 <= h0)
    (hF : F < n*(h0-1)) (hq : n*(w-l)+l-F <= q+w) :
    w <= (q+w)/n + h0 + l*(l-1)/2 := by
  have hb : w-l-h0+1 <= (q+w)/n := by
    apply (Int.le_ediv_iff_mul_le hn).2
    rw [Int.mul_comm (w-l-h0+1) n, Int.mul_add, Int.mul_sub, Int.mul_one]
    rw [Int.mul_sub, Int.mul_one] at hF
    omega
  have hbin := mobius_line_or_plane l.toNat
  have hcast : ((l.toNat : Nat) : Int) = l := by omega
  rw [hcast] at hbin
  omega

/-- Invariant lifts themselves give the extra valuation when j>=3. -/
theorem invariant_lifts (j w0 : Int)
    (hj : 3 <= j) (hw : 1 <= w0) (hle : w0 <= j) :
    w0 <= w0*(j-w0)+w0*(w0-1)/2 := by
  by_cases he : w0 = j
  · subst j
    have hp := Int.mul_nonneg (by omega : 0 <= w0-3) (by omega : 0 <= w0)
    rw [Int.sub_mul] at hp
    have hr : w0*(w0-1) = w0*w0-w0 := by rw [Int.mul_sub, Int.mul_one]
    rw [hr]
    simp
    omega
  · have hm := Int.mul_le_mul_of_nonneg_left (by omega : 1 <= j-w0) (by omega : 0 <= w0)
    simp at hm
    have hp := Int.mul_nonneg (by omega : 0 <= w0) (by omega : 0 <= w0-1)
    omega

theorem orbit_full_c (r L c b h w delta v : Int)
    (hcost : c <= b-h) (hbudget : w+delta-v <= L) :
    r-L+c <= r-h-w-delta+b+v := by omega

theorem orbit_no_perm_full_c (r L c b w delta v : Int)
    (hcost : c+1 <= b) (hbudget : w+delta-v <= L+1) :
    r-L+c <= r-w-delta+b+v := by omega

theorem binary_two_rows (w h v delta L : Int)
    (hh : 1 <= h) (hr : w+h <= 2) (hv : h <= v)
    (hd : delta <= L) : w+delta-v <= L := by omega

/-- Dropping the floor by one cannot compensate more than one extra unit of
normalizer permutation rank. Signed arithmetic permits r < h. -/
theorem permutation_branch_step (r h n b : Int) (hn : 0 < n) :
    r-(r-(h+1))/n+b-(h+1) <= r-(r-h)/n+b-h := by
  have hd1 := Int.mul_ediv_add_emod (r-h-1) n
  have hr1 := Int.emod_lt_of_pos (r-h-1) hn
  have hb : (r-h)/n <= (r-h-1)/n+1 := by
    apply (Int.ediv_le_iff_le_mul hn).2
    rw [Int.add_mul, Int.one_mul, Int.mul_comm ((r-h-1)/n) n]
    omega
  have he : r-(h+1)=r-h-1 := by omega
  rw [he]
  omega

/-- For the binary three-tag same-prime case the factorial adds one, and
normalizer permutations can remove at most one without a residue saving. -/
theorem three_tag_full_c (r L c cost h w delta v : Int)
    (hc : c+1 <= cost) (hh0 : 0 <= h) (hh1 : h <= 1)
    (ha : h = 0 -> w+delta-v <= L+1)
    (hb : h ≠ 0 -> w+delta-v <= L) :
    r-L+c <= r-h-w-delta+cost+v := by
  by_cases he : h = 0
  · have ht := ha he; omega
  · have ht := hb he; omega

#print axioms mobius_line_or_plane
#print axioms mobius_h0_one
#print axioms mobius_h0_many
#print axioms invariant_lifts
#print axioms orbit_full_c
#print axioms orbit_no_perm_full_c
#print axioms binary_two_rows
#print axioms permutation_branch_step
#print axioms three_tag_full_c
end RepeatedSimpleTags27
