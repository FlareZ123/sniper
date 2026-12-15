import Std

/-! Universal rational scalar lemmas for the equiperimetric quadrilateral
partition construction. Euclidean norm/convexity, compactness, IVT, and
real Archimedean scaling are established analytically in the manuscript.
The real existence theorem is not a declaration in this module. -/
namespace EquiperiQuads110

/-- The longer of the sides adjacent to the longest base exceeds half the base. -/
theorem adjacent_gt_half (a b c : Rat) (hab : a <= b) (htri : c < a+b) :
    c < 2*b := by grind

/-- Star balance strictly increases as the base point moves right, with
    an explicit lower slope; the two norm differences obey reverse triangle bounds. -/
theorem star_slope (t c dr dy dx : Rat) (ht : t < 1)
    (hc : 0 < c) (hdr : 0 < dr)
    (hy : -(1-(1-t)/2)*c*dr <= dy)
    (hx : dx <= (1-(1-t)/2)*c*dr) :
    (1-t)*c*dr <= 2*c*dr+dy-dx ∧ 0 < 2*c*dr+dy-dx := by
  have hpos := Rat.mul_pos (Rat.mul_pos (show 0 < 1-t by grind) hc) hdr
  grind

/-- At the base-point endpoints the corner collapsed into a side has
    strictly smaller perimeter than the opposite corner containing the base. -/
theorem star_endpoint (t b c q : Rat) (ht : 0 < t) (ht1 : t < 1)
    (hc : 0 < c) (hbc : b <= c) (hq : 2*c <= q) :
    2*(1-t)*b < q := by
  have hle := Rat.mul_le_mul_of_nonneg_left hbc (show 0 <= 2*(1-t) by grind)
  have hp := Rat.mul_pos ht hc
  grind

/-- The limiting balance at t=1 is attained only by the midpoint. -/
theorem star_limit_one (r c : Rat) (hc : 0 < c)
    (h : (2*r-1)*c+r*c-(1-r)*c = 0) : r = 1/2 := by
  grind

/-- At t=0 the collapsed third-corner perimeter is strictly less than the
    perimeter of the balanced first corner. -/
theorem star_limit_zero (b c r D : Rat) (hb : 0 < b) (hc : 0 <= c)
    (hr : 0 <= r) : D < b+r*c+D := by
  have hp := Rat.mul_nonneg hr hc
  grind

/-- Strip perimeter with two straight sweep sides of combined length D,
    and cross-section length L at each parameter. -/
def strip (D : Rat) (L : Rat → Rat) (u v : Rat) : Rat :=
  D*(v-u)+L u+L v

/-- A strict Lipschitz bound on cross-section length gives strict monotonicity
    in the right endpoint. -/
theorem strip_right (D K : Rat) (L : Rat → Rat) (hKD : K < D)
    (hL : ∀ u v : Rat, u < v → -K*(v-u) <= L v-L u)
    (u v w : Rat) (hvw : v < w) : strip D L u v < strip D L u w := by
  have hb := hL v w hvw
  have hp := Rat.mul_pos (show 0 < D-K by grind) (show 0 < w-v by grind)
  simp only [strip]
  grind

/-- A strict Lipschitz bound also gives strict decrease in the left endpoint. -/
theorem strip_left (D K : Rat) (L : Rat → Rat) (hKD : K < D)
    (hL : ∀ u v : Rat, u < v → L v-L u <= K*(v-u))
    (u v w : Rat) (huv : u < v) : strip D L v w < strip D L u w := by
  have hb := hL u v huv
  have hp := Rat.mul_pos (show 0 < D-K by grind) (show 0 < v-u by grind)
  simp only [strip]
  grind

/-- A noncollapsed strip has perimeter greater than twice either end section. -/
theorem strip_ends (D K : Rat) (L : Rat → Rat) (hKD : K < D)
    (hlo : ∀ u v : Rat, u < v → -K*(v-u) <= L v-L u)
    (hhi : ∀ u v : Rat, u < v → L v-L u <= K*(v-u))
    (u v : Rat) (huv : u < v) : 2*L u < strip D L u v ∧ 2*L v < strip D L u v := by
  have h1 := strip_right D K L hKD hlo u u v huv
  have h2 := strip_left D K L hKD hhi u v v huv
  simp only [strip] at *
  grind

/-- If the common perimeter is strictly above twice both endpoint lengths,
    a convex length function (bounded by the larger endpoint) precludes collapse. -/
theorem strip_no_collapse (D : Rat) (L : Rat → Rat) (p u : Rat)
    (h0 : 2*L 0 < p) (h1 : 2*L 1 < p)
    (hL : L u <= L 0 ∨ L u <= L 1) : strip D L u u < p := by
  simp only [strip]
  grind

/-- First/last endpoints of a partition fix its common perimeter uniquely.
    Abstract strict strip monotonicity is enough; no continuity assumed here. -/
theorem strip_unique_common (P : Rat → Rat → Rat) (k : Nat) (hk : 0 < k)
    (x y : Nat → Rat) (p q : Rat)
    (hx0 : x 0 = y 0) (hxk : x k = y k)
    (hleft : ∀ u v w : Rat, u < v → P v w < P u w)
    (hright : ∀ u v w : Rat, v < w → P u v < P u w)
    (hx : ∀ i : Nat, i < k → P (x i) (x (i+1)) = p)
    (hy : ∀ i : Nat, i < k → P (y i) (y (i+1)) = q) : p = q := by
  have aux (a b : Nat → Rat) (s t : Rat)
      (ha0 : a 0 = b 0) (hak : a k = b k)
      (ha : ∀ i : Nat, i < k → P (a i) (a (i+1)) = s)
      (hb : ∀ i : Nat, i < k → P (b i) (b (i+1)) = t)
      (hst : s < t) : False := by
    have H : ∀ i : Nat, i <= k → a i <= b i := by
      intro i
      induction i with
      | zero => intro _; grind
      | succ i ih =>
        intro hi
        have hik : i < k := by omega
        have hab := ih (by omega)
        have h1 := ha i hik
        have h2 := hb i hik
        by_cases hend : a (i+1) < b (i+1)
        · exact Rat.le_of_lt hend
        · have hl : P (b i) (b (i+1)) <= P (a i) (b (i+1)) := by
            by_cases hlt : a i < b i
            · exact Rat.le_of_lt (hleft (a i) (b i) (b (i+1)) hlt)
            · have heq : a i = b i := by grind
              rw [heq]
              exact Rat.le_refl
          have hr : P (a i) (b (i+1)) <= P (a i) (a (i+1)) := by
            by_cases hlt : b (i+1) < a (i+1)
            · exact Rat.le_of_lt (hright (a i) (b (i+1)) (a (i+1)) hlt)
            · have heq : b (i+1) = a (i+1) := by grind
              rw [heq]
              exact Rat.le_refl
          grind
    have hi : k-1 < k := by omega
    have h := H (k-1) (by omega)
    have he : k-1+1 = k := by omega
    have h1 := ha (k-1) hi
    have h2 := hb (k-1) hi
    rw [he] at h1 h2
    have hl : P (b (k-1)) (b k) <= P (a (k-1)) (b k) := by
      by_cases hlt : a (k-1) < b (k-1)
      · exact Rat.le_of_lt (hleft (a (k-1)) (b (k-1)) (b k) hlt)
      · have heq : a (k-1) = b (k-1) := by grind
        rw [heq]
        exact Rat.le_refl
    rw [hak] at h1
    grind
  by_cases hp : p = q
  · exact hp
  · by_cases hpq : p < q
    · exact False.elim (aux x y p q hx0 hxk hx hy hpq)
    · have hqp : q < p := by grind
      exact False.elim (aux y x q p hx0.symm hxk.symm hy hx hqp)

/-- Algebraic strictness witness for the convexity of distance to a point
    off the boundary line. The determinant is a positive square product. -/
theorem distance_cauchy_gap (x y h : Rat) :
    (x^2+h^2)*(y^2+h^2)-(x*y+h^2)^2=h^2*(x-y)^2 := by grind

/-- Strict midpoint convexity for any rational realization of the three
    positive distance values (the real square-root version is analytic). -/
theorem distance_midpoint_strict (x y h a b m : Rat)
    (hh : h ≠ 0) (hxy : x ≠ y) (ha : 0 < a) (hb : 0 < b) (_hm : 0 <= m)
    (ha2 : a^2=x^2+h^2) (hb2 : b^2=y^2+h^2)
    (hm2 : m^2=((x+y)/2)^2+h^2) : 2*m < a+b := by
  have hsqpos (z : Rat) (hz : z ≠ 0) : 0 < z^2 := by
    by_cases hpos : 0 < z
    · exact Rat.pow_pos hpos
    · have hneg : 0 < -z := by grind
      have hp := Rat.pow_pos (n:=2) hneg
      grind
  have hpos := Rat.mul_pos (hsqpos h hh) (hsqpos (x-y) (by grind))
  have hdet := distance_cauchy_gap x y h
  have hstrict : x*y+h^2 < a*b := by
    by_cases hc : x*y+h^2 < a*b
    · exact hc
    · have h1 : 0 < a*b := Rat.mul_pos ha hb
      have h2 : 0 <= (x*y+h^2-a*b)*(x*y+h^2+a*b) :=
        Rat.mul_nonneg (by grind) (by grind)
      grind
  have hdiff : 0 < (a+b)^2-(2*m)^2 := by grind
  by_cases hlt : 2*m < a+b
  · exact hlt
  · have hn : 0 <= (2*m-a-b)*(2*m+a+b) := Rat.mul_nonneg (by grind) (by grind)
    grind

/-- Moving cut points cyclically at fixed O cannot produce a locally flat
    equal-perimeter branch: the midpoint of two distinct equal solutions
    has three strict inequalities, incompatible with another equal solution
    at the same first coordinate. This is the ordered scalar core. -/
theorem no_flat_midpoint (g1 g2 h1 h2 : Rat → Rat)
    (hg1 : ∀ a b : Rat, a < b → g1 a < g1 b)
    (hg2 : ∀ a b : Rat, a < b → g2 a < g2 b)
    (hh1 : ∀ a b : Rat, a < b → h1 a < h1 b)
    (hh2 : ∀ a b : Rat, a < b → h2 a < h2 b)
    (u v w z C0 C1 C2 p : Rat)
    (e1 : C1+g1 w=p) (e2 : C2-h1 w+g2 z=p) (e0 : C0-h2 z=p)
    (l1 : C1+g1 u<p) (l2 : C2-h1 u+g2 v<p) (l0 : C0-h2 v<p) : False := by
  have hu : u < w := by
    by_cases hh : u < w
    · exact hh
    · by_cases hw : w < u
      · have h := hg1 w u hw
        grind
      · have he : w=u := by grind
        rw [he] at e1
        grind
  have hhu := hh1 u w hu
  have hv : v < z := by
    by_cases hh : v < z
    · exact hh
    · by_cases hz : z < v
      · have h := hg2 z v hz
        grind
      · have he : z=v := by grind
        rw [he] at e2
        grind
  have h := hh2 v z hv
  grind

/-- Archimedean interval selection for the rational shadow of scaling. -/
theorem scale_selector (u v p : Rat) (hu : 0 < u) (hp : 0 < p)
    (hgap : p < v-u) : ∃ n : Int, 0 < n ∧ u < (n : Rat)*p ∧ (n : Rat)*p < v := by
  let n := (u/p).floor+1
  have h1 := Rat.floor_le (u/p)
  have h2 := Rat.lt_floor_add_one (u/p)
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hp)
  have h4 := Rat.mul_lt_mul_of_pos_right h2 hp
  have hc : u/p*p=u := Rat.div_mul_cancel (show p ≠ 0 by grind)
  have hn : 0 < n := by
    by_cases hh : 0 < n
    · exact hh
    · have he : (n : Rat) <= 0 := by exact_mod_cast (show n <= 0 by omega)
      have hn' : (n : Rat)*p <= 0 := by
        have h := Rat.mul_le_mul_of_nonneg_right he (Rat.le_of_lt hp)
        grind
      dsimp [n] at hn'
      grind
  refine ⟨n, hn, ?_, ?_⟩ <;> dsimp [n] <;> grind

end EquiperiQuads110

#print axioms EquiperiQuads110.adjacent_gt_half
#print axioms EquiperiQuads110.star_slope
#print axioms EquiperiQuads110.star_endpoint
#print axioms EquiperiQuads110.star_limit_one
#print axioms EquiperiQuads110.star_limit_zero
#print axioms EquiperiQuads110.strip_right
#print axioms EquiperiQuads110.strip_left
#print axioms EquiperiQuads110.strip_ends
#print axioms EquiperiQuads110.strip_no_collapse
#print axioms EquiperiQuads110.strip_unique_common
#print axioms EquiperiQuads110.distance_cauchy_gap
#print axioms EquiperiQuads110.distance_midpoint_strict
#print axioms EquiperiQuads110.no_flat_midpoint
#print axioms EquiperiQuads110.scale_selector
