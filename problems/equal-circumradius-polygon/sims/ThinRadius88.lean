import Lean

/- Finite arithmetic core of the thin convex polygon obstruction.
The geometric limit yields a finite ordered set of base abscissae, including
0 and 1, each interior member being the midpoint of two other members.
This file checks the maximum principle and uniqueness of that midpoint
system over any linearly ordered commutative ring, as well as scalar
geometric reductions. The manuscript
proves rationality and the determinant bound by finite rational elimination,
and proves the real compactness and planar matching steps in prose. -/
namespace ThinRadius88
open Lean.Grind Std
variable {K : Type} [CommRing K] [LE K] [LT K] [Std.IsLinearOrder K]
  [Std.LawfulOrderLT K] [OrderedRing K]

-- A finite real/ordered-ring sequence has a rightmost maximum.
theorem rightmost_max (z : Nat → K) (n : Nat) :
    ∃ i : Nat, i ≤ n ∧ (∀ j, j ≤ n → z j ≤ z i) ∧
      (∀ j, j ≤ n → z j = z i → j ≤ i) := by
  induction n with
  | zero =>
    refine ⟨0, by omega, ?_, ?_⟩
    · intro j hj
      have he : j = 0 := by omega
      grind
    · intro j hj _
      omega
  | succ n ih =>
    obtain ⟨i, hi, hmax, hright⟩ := ih
    by_cases h : z i ≤ z (n+1)
    · refine ⟨n+1, by omega, ?_, ?_⟩
      · intro j hj
        by_cases hj' : j = n+1
        · grind
        · have hjn : j ≤ n := by omega
          have hm := hmax j hjn
          grind
      · intro j hj _
        omega
    · refine ⟨i, by omega, ?_, ?_⟩
      · intro j hj
        by_cases hj' : j = n+1
        · grind
        · exact hmax j (by omega)
      · intro j hj he
        by_cases hj' : j = n+1
        · grind
        · exact hright j (by omega) he

-- The rightward successor at an interior point forces a maximum to reach
-- one of the boundary points. No symmetry of the graph is required.
theorem midpoint_max_principle (z : Nat → K) (n : Nat)
    (l r : Nat → Nat) (h0 : z 0 ≤ 0) (hn : z n ≤ 0)
    (hl : ∀ i, 0 < i → i < n → l i < i)
    (hr : ∀ i, 0 < i → i < n → i < r i ∧ r i ≤ n)
    (hm : ∀ i, 0 < i → i < n → 2*z i = z (l i) + z (r i)) :
    ∀ i, i ≤ n → z i ≤ 0 := by
  obtain ⟨m, hm0, hmax, hright⟩ := rightmost_max z n
  have hnon : z m ≤ 0 := by
    by_cases hp : z m ≤ 0
    · exact hp
    have hm1 : 0 < m := by
      by_cases h : m = 0
      · grind
      · omega
    have hm2 : m < n := by
      by_cases h : m = n
      · grind
      · omega
    have hml := hl m hm1 hm2
    obtain ⟨hmr, hmrn⟩ := hr m hm1 hm2
    have hleft := hmax (l m) (by omega)
    have hrightval := hmax (r m) hmrn
    have he := hm m hm1 hm2
    have hr_eq : z (r m) = z m := by grind
    have hrle := hright (r m) hmrn hr_eq
    omega
  intro i hi
  have hh := hmax i hi
  grind

-- Consequently a finite midpoint system has at most one solution for
-- specified boundary values, over any linearly ordered commutative ring.
theorem midpoint_unique (x y : Nat → K) (n : Nat) (l r : Nat → Nat)
    (h0 : x 0 = y 0) (hn : x n = y n)
    (hl : ∀ i, 0 < i → i < n → l i < i)
    (hr : ∀ i, 0 < i → i < n → i < r i ∧ r i ≤ n)
    (hx : ∀ i, 0 < i → i < n → 2*x i = x (l i) + x (r i))
    (hy : ∀ i, 0 < i → i < n → 2*y i = y (l i) + y (r i)) :
    ∀ i, i ≤ n → x i = y i := by
  have hxy : ∀ i, i ≤ n → x i - y i ≤ 0 := by
    apply midpoint_max_principle (fun i => x i - y i) n l r
    · grind
    · grind
    · exact hl
    · exact hr
    · intro i hi hj
      have h1 := hx i hi hj
      have h2 := hy i hi hj
      grind
  have hyx : ∀ i, i ≤ n → y i - x i ≤ 0 := by
    apply midpoint_max_principle (fun i => y i - x i) n l r
    · grind
    · grind
    · exact hl
    · exact hr
    · intro i hi hj
      have h1 := hx i hi hj
      have h2 := hy i hi hj
      grind
  intro i hi
  have h1 := hxy i hi
  have h2 := hyx i hi
  grind

-- If all tip jumps are nonnegative, an uncancelled positive tip or a
-- strictly negative width jump requires the presence of a center.
theorem tip_needs_center (tip center : K)
    (htip : 0 < tip) (hconcave : tip-center ≤ 0) : 0 < center := by grind

theorem kink_needs_center (tip center : K)
    (htip : 0 ≤ tip) (hkink : tip-center < 0) : 0 < center := by grind

-- Exact orientation tests for the four vertices (0,0),(1,0),(a,h),
-- (0,h/2). Each is the positive determinant of consecutive edge vectors,
-- with harmless factor 2 to remove divisions.
theorem quadrilateral_turns (a h : K) (ha : 0 < a) (_ha' : a < 1)
    (hh : 0 < h) :
    0 < 2*h ∧ 0 < (1+a)*h ∧ 0 < a*h ∧ 0 < h := by
  have h1 := OrderedRing.mul_pos (show 0 < (1:K)+a by grind) hh
  have h2 := OrderedRing.mul_pos ha hh
  grind

-- Nonpositive off-diagonal entries and nonnegative row sums are
-- preserved by a positive-pivot Schur complement. We express the
-- multiplier as a nonpositive scalar k=a_i1/a_11.
theorem schur_offdiag (a b k : K) (ha : a ≤ 0) (hb : b ≤ 0)
    (hk : k ≤ 0) : a - k*b ≤ 0 := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ -k by grind) (show 0 ≤ -b by grind)
  grind

theorem schur_diagonal_upper (a b k : K) (ha : a ≤ 2) (hb : b ≤ 0)
    (hk : k ≤ 0) : a - k*b ≤ 2 := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ -k by grind) (show 0 ≤ -b by grind)
  grind

theorem schur_rowsum (u v k : K) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hk : k ≤ 0) : 0 ≤ u-k*v := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ -k by grind) hv
  grind

-- A right trapezoid with c=p/q, k=q-p, is partitioned into p*k
-- rectangular cells (two right triangles each) and k^2 triangles in
-- the right triangular cap. Count without division or rounding.
theorem trapezoid_grid_count (p k : Nat) :
    2*p*k+k*k+p*p = (p+k)*(p+k) := by grind

-- The right triangle cap's subdivision has the same squared
-- hypotenuse as each rectangular cell.
omit [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K] in
theorem grid_hypotenuse (u v x y : K) (hx : x = u) (hy : y = v) :
    x*x+y*y = u*u+v*v := by grind

-- Abstract count of tiles if each interior base position consumes two
-- distinct positive triangles and at least one base lies at the boundary.
theorem center_tile_bound (m s : Nat) (h : 2*s+1 ≤ m) :
    s ≤ (m-1)/2 := by omega

#print axioms schur_offdiag
#print axioms schur_diagonal_upper
#print axioms schur_rowsum
#print axioms trapezoid_grid_count
#print axioms grid_hypotenuse
#print axioms center_tile_bound
#print axioms rightmost_max
#print axioms midpoint_max_principle
#print axioms midpoint_unique
#print axioms tip_needs_center
#print axioms kink_needs_center
#print axioms quadrilateral_turns
end ThinRadius88
