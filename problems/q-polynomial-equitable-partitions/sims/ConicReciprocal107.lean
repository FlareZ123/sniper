import Std

namespace ConicReciprocal107

/-- The nonzero reciprocal coefficient at s bounds e_k by
    [1-k+s-l, k-s-u].  Multiplication by the next coefficient at t
    gives the enlarged interval [1-k+s-l-t, k-s-u+t-1].
    It contains the entire possible support of e_(k-t) and has
    exactly the width used in the gap bootstrap. -/
theorem bootstrap_interval
    (k s t l u : Int)
    (hs : 0 <= s) (hst : s < t) (ht : t <= k)
    (hl : -s <= l) (hu : u <= s) (hlu : l <= u) :
    let L := 1-k+s-l-t
    let U := k-s-u+t-1
    L <= 1-k+t ∧ k-t <= U ∧ L <= 0 ∧ 0 <= U ∧
      U-L = 2*k + 2*(t-s-1) - (u-l) := by
  dsimp
  omega

/-- The bootstrap condition also gives the strict node root count. -/
theorem gap_root_gate
    (n k s t l u g : Int)
    (hst : s < t) (hgap : t-s-1 <= g) (hlu : l <= u)
    (hn : 2*k+2*g < n) :
    (k-s-u+t-1) - (1-k+s-l-t) < n := by omega

/-- In a maximally dense graph, an isolated zero coefficient can only
    block the root count if the preceding coefficient is very narrow. -/
theorem isolated_gap_obstruction
    (n k s t l u : Int)
    (hn : 2*k+1 <= n) (hgap : t-s-1 <= 1)
    (hlu : l <= u)
    (hfail : n <= (k-s-u+t-1) - (1-k+s-l-t)) :
    n <= 2*k+2 ∧ u-l <= 2*k+2-n := by omega

/-- The original support and the reciprocal support squeeze the
    exponents into one global interval of width at most k-1. -/
theorem unit_support_squeeze
    (k h r a b : Int)
    (hr : 1 <= r) (hrk : r < k)
    (ha : 1-r <= a) (ha' : h-k+r <= a)
    (hb : b <= r) (hb' : b <= h+k-r-1) :
    h-k+1 <= 2*a ∧ 2*b <= h+k-1 := by omega

/-- The endpoint coefficients e_0 and e_k also fit that interval,
    unless the allowed unit exponent is exactly k. -/
theorem unit_endpoint_squeeze
    (k h : Int) (hl : 1-k <= h) (hu : h <= k-1) :
    h-k+1 <= 0 ∧ 0 <= h+k-1 ∧
    h-k+1 <= 2*h ∧ 2*h <= h+k-1 := by omega

theorem squeezed_width
    (k h a b : Int) (ha : h-k+1 <= 2*a)
    (hb : 2*b <= h+k-1) : b-a <= k-1 := by omega

/-- Once h=k, the positive and reciprocal exponent bounds force the
    homogeneous coefficient, including possible zero coefficients. -/
theorem homogeneous_support
    (k r a : Int) (ha : a <= r) (ha' : k-(k-r) <= a) :
    a = r := by omega

/-- If the first and penultimate coefficient are nonzero, every gap
    between successive nonzero coefficients has length at most k-3
    for k>=3. For k=2 all coefficients are nonzero. -/
theorem central_gap_bound
    (k s t : Int) (hk : 3 <= k) (hs : 0 <= s)
    (hst : s < t) (ht : t <= k)
    (hfirst : s < 1 → t <= 1)
    (hlast : s < k-1 → t <= k-1) :
    t-s-1 <= k-3 := by omega

end ConicReciprocal107

#print axioms ConicReciprocal107.bootstrap_interval
#print axioms ConicReciprocal107.gap_root_gate
#print axioms ConicReciprocal107.isolated_gap_obstruction
#print axioms ConicReciprocal107.unit_support_squeeze
#print axioms ConicReciprocal107.unit_endpoint_squeeze
#print axioms ConicReciprocal107.squeezed_width
#print axioms ConicReciprocal107.homogeneous_support
#print axioms ConicReciprocal107.central_gap_bound
