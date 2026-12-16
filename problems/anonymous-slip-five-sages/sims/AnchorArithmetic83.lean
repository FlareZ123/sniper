import Std

namespace AnchorArithmetic83

-- A block has a fixed colour quota.  x and y count the chosen part
-- and its complement; fx/ux and fy/uy are sound domain bounds.
theorem block_bounds (q x y fx ux fy uy : Int)
    (hq : x + y = q) (hlx : fx ≤ x) (hux : x ≤ ux)
    (hly : fy ≤ y) (huy : y ≤ uy) :
    max fx (q - uy) ≤ x ∧ x ≤ min ux (q - fy) := by
  constructor
  · omega
  · omega

-- The cached totals are permitted to be stale: narrowing domains can
-- only increase fixed counts and decrease possible counts.
theorem cached_block_bounds (q x y fx ux f u : Int)
    (hq : x + y = q) (hlx : fx ≤ x) (hux : x ≤ ux)
    (hf : f - fx ≤ y) (hu : y ≤ u - ux) :
    max fx (q-u+ux) ≤ x ∧ x ≤ min ux (q-f+fx) := by
  constructor
  · omega
  · omega

-- Partition a colour class into the four membership regions of two
-- packing complements.  Intersection lies between Frechet bounds.
theorem hole_overlap (m d e both left right neither : Int)
    (hm : m = both + left + right + neither)
    (hd : d = both + left) (he : e = both + right)
    (hb : 0 ≤ both) (hl : 0 ≤ left) (hr : 0 ≤ right)
    (hn : 0 ≤ neither) :
    max 0 (d+e-m) ≤ both ∧ both ≤ min d e := by
  constructor
  · omega
  · omega

-- The exact coverage inside a hole set follows by subtracting overlap.
theorem coverage_in_anchor (h lo hi x cov : Int)
    (hx : lo ≤ x ∧ x ≤ hi) (hc : cov + x = h) :
    h-hi ≤ cov ∧ cov ≤ h-lo := by omega

-- Soundness of exact count propagation from lower/upper indicator totals.
theorem force_when_upper (target possible actual other : Nat)
    (ht : target = possible) (ha : target = actual + other)
    (hp : actual ≤ possible - 1) (ho : other = 0) (hn : 0 < possible) : False := by omega

theorem force_when_lower (target fixed chosen : Nat)
    (ht : target = fixed) (ha : fixed + chosen ≤ target) : chosen = 0 := by omega

-- For true threshold bits, every totalizer implication is valid.
theorem threshold_forward (a b i j : Nat) (ha : i ≤ a) (hb : j ≤ b) :
    i+j ≤ a+b := by omega

theorem threshold_reverse (a b i j : Nat) (ha : a ≤ i) (hb : b ≤ j) :
    ¬ i+j+1 ≤ a+b := by omega

#print axioms block_bounds
#print axioms cached_block_bounds
#print axioms hole_overlap
#print axioms coverage_in_anchor
#print axioms force_when_upper
#print axioms force_when_lower
#print axioms threshold_forward
#print axioms threshold_reverse
end AnchorArithmetic83
