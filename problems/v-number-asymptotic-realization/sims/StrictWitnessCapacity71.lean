import Std.Tactic

/-! Scalar arithmetic behind the graph-theoretic witness-capacity reductions.
The graph and double-counting arguments are in the accompanying manuscript. -/
namespace StrictWitnessCapacity71

-- A forest on three vertices has an edgeless, one-edge, or path shape.
theorem c3_edgeless (w a b c : Nat)
    (ha : a <= 3) (hb : b <= 3) (hc : c <= 3)
    (hw : 2*w <= a+b+c) : w <= 4 := by omega

theorem c3_one_edge (w isolated : Nat)
    (hc : isolated <= 3) (hw : w <= isolated) : w <= 3 := by omega

theorem c3_path (w leaf : Nat)
    (hc : leaf <= 4) (hw : w <= leaf) : w <= 4 := by omega

-- Equivalent form of the partition identity: n = 2+du+dv-c+w.
theorem small_common_neighborhood (n du dv c w : Nat)
    (hw : w <= c+1)
    (hcount : n+c = 2+du+dv+w) : n <= du+dv+3 := by
  omega

-- For a fixed vertex of degree d, every nonneighbor has >=4 common
-- neighbors, and a link of minimum degree 2 with cap Delta=9 gives <=6d.
theorem degree_from_four (n d q : Nat)
    (hq : n = 1+d+q) (hl : 4*q <= 6*d) : 2*(n-1) <= 5*d := by omega

theorem order20_no_seven (d q : Nat)
    (hq : 20 = 1+d+q) (hl : 4*q <= 6*d) : 8 <= d := by omega

theorem order21_no_seven (d q : Nat)
    (hq : 21 = 1+d+q) (hl : 4*q <= 6*d) : 8 <= d := by omega

theorem order22_regular (d q : Nat)
    (hq : 22 = 1+d+q) (hl : 4*q <= 6*d) (hd : d <= 9) : d = 9 := by omega

-- At n=21 and d=8 both nonneighbor and link estimates are tight.
theorem order21_degree8_tight (s l deficits : Nat)
    (hs : 48 <= s) (h : s+2*l+deficits = 64) (hl : 8 <= l) :
    s = 48 ∧ l = 8 ∧ deficits = 0 := by omega

-- At n=22 all degrees equal 9, so the exact row sum has this slack.
theorem order22_row_slack (s l excess : Nat)
    (hs : 48 <= s) (hl : 9 <= l) (h : s+2*l = 72)
    (he : excess = s-48) : l <= 12 ∧ excess+2*(l-9)=6 := by omega

-- 24 times the link-polynomial penalty is a nonnegative integer for
-- d>=7, 2<=k<=d-2. The bracket is proved nonnegative here without
-- nonlinear tactics by an exact substitution for the range k>=5.
theorem penalty_bracket_large (d k : Int)
    (hk : 5 <= k) (hd : k+2 <= d) :
    0 <= (k-5)*(k+4)+12*(d-k-2) := by
  have hz : 0 <= (k-5)*(k+4) := Int.mul_nonneg (by omega) (by omega)
  omega

theorem penalty_bracket_small (d k : Int)
    (hd : 7 <= d) (_hk : 2 <= k ∧ k <= 4) :
    0 <= k*k-13*k+12*d-44 := by
  have hk' : k=2 ∨ k=3 ∨ k=4 := by omega
  rcases hk' with h|h|h <;> subst k <;> omega

end StrictWitnessCapacity71
