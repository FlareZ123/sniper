import Std

/-! Independent field-algebra and graph-retraction bridge for the finite
nonassociative ring construction, with the quadratic row-count improvement.
The field is abstract (`Lean.Grind.Field`), not specialized to Rat. -/
namespace RetractionBridge12
open Lean.Grind

section Quadratic
variable {K : Type} [Field K]

/-- The nonzero off-diagonal entry of a symmetric form produces a nonisotropic
vector among the two coordinate vectors and their sum in odd characteristic. -/
theorem nonisotropic (a b c : K) (hb : b ≠ 0) (h2 : (2 : K) ≠ 0) :
    a ≠ 0 ∨ c ≠ 0 ∨ a + 2*b + c ≠ 0 := by
  by_cases ha : a = 0
  · by_cases hc : c = 0
    · right; right
      intro h
      rw [ha,hc,Semiring.add_zero,Semiring.add_comm,Semiring.add_zero] at h
      exact (Field.of_mul_eq_zero h).elim h2 hb
    · exact Or.inr (Or.inl hc)
  · exact Or.inl ha

/-- A nonzero leading coefficient allows at most two distinct roots over ANY
field, including all odd finite fields used in the theorem. -/
theorem quadratic_two_roots (a b c x y z : K) (ha : a ≠ 0)
    (hx : a*x*x+b*x+c = 0) (hy : a*y*y+b*y+c = 0)
    (hz : a*z*z+b*z+c = 0) : x = y ∨ x = z ∨ y = z := by
  by_cases hxy : x = y
  · exact Or.inl hxy
  by_cases hxz : x = z
  · exact Or.inr (Or.inl hxz)
  have hxy' : (x-y)*(a*(x+y)+b) = 0 := by grind
  have hxz' : (x-z)*(a*(x+z)+b) = 0 := by grind
  have hnxy : x-y ≠ 0 := by intro h; apply hxy; grind
  have hnxz : x-z ≠ 0 := by intro h; apply hxz; grind
  have lxy := (Field.of_mul_eq_zero hxy').resolve_left hnxy
  have lxz := (Field.of_mul_eq_zero hxz').resolve_left hnxz
  have hprod : a*(y-z) = 0 := by grind
  have hdiff := (Field.of_mul_eq_zero hprod).resolve_left ha
  right; right; grind

/-- The finite root-count lemma uses a duplicate-free enumeration, so counts
actual points rather than a probabilistic or numerical surrogate. -/
theorem quadratic_list_count (a b c : K) (ha : a ≠ 0) (xs : List K)
    (hn : xs.Nodup) (hroots : ∀ x ∈ xs, a*x*x+b*x+c = 0) : xs.length ≤ 2 := by
  cases xs with
  | nil => simp
  | cons x xs =>
    cases xs with
    | nil => simp
    | cons y ys =>
      cases ys with
      | nil => simp
      | cons z zs =>
        have hxy : x ≠ y := by intro h; subst y; simp at hn
        have hxz : x ≠ z := by intro h; subst z; simp at hn
        have hyz : y ≠ z := by intro h; subst z; simp at hn
        have hx := hroots x (by simp)
        have hy := hroots y (by simp)
        have hz := hroots z (by simp)
        exact False.elim ((quadratic_two_roots a b c x y z ha hx hy hz).elim hxy
          (fun h => h.elim hxz hyz))

variable [DecidableEq K]

def rowCount {B : Type} (base : List B) (field : List K) (a : K)
    (b c : B → K) : Nat :=
  (base.map (fun v => (field.filter (fun t => a*t*t+b v*t+c v == 0)).length)).sum

/-- Every affine line parallel to a nonisotropic direction has at most two
solutions. Summing the disjoint coordinate slices gives the row bound. -/
theorem quadratic_slice_count {B : Type} (base : List B) (field : List K)
    (a : K) (ha : a ≠ 0) (b c : B → K) (hn : field.Nodup) :
    rowCount base field a b c ≤ 2*base.length := by
  induction base with
  | nil => simp [rowCount]
  | cons v vs ih =>
    let roots := field.filter (fun t => a*t*t+b v*t+c v == 0)
    have hnd : roots.Nodup := hn.filter _
    have hroots : ∀ t ∈ roots, a*t*t+b v*t+c v = 0 := by
      intro t ht
      exact of_decide_eq_true (by simpa [roots,List.mem_filter] using (List.mem_filter.mp ht).2)
    have hb := quadratic_list_count a (b v) (c v) ha roots hnd hroots
    simp only [rowCount,List.map_cons,List.sum_cons,List.length_cons] at ih ⊢
    change roots.length + (vs.map _).sum ≤ 2*(vs.length+1)
    omega

omit [DecidableEq K] in
/-- A symmetric bilinear form expands along an affine coordinate line as a
quadratic with the same leading coefficient in every parallel slice. -/
theorem quadratic_line {V : Type} [Add V] [SMul K V]
    (B : V → V → K)
    (hadd : ∀ x y z, B (x+y) z = B x z+B y z)
    (hscale : ∀ (t : K) x y, B (t • x) y = t*B x y)
    (hsym : ∀ x y, B x y = B y x) (t : K) (w v : V) :
    B (w+t • v) (w+t • v) = B v v*t*t+(2*B w v)*t+B w w := by
  have h1 := hadd w (t • v) (w+t • v)
  have h2 := hadd w (t • v) w
  have h3 := hadd w (t • v) v
  have h4 := hscale t v w
  have h5 := hscale t v v
  have h6 := hscale t v (w+t • v)
  have h7 := hsym w (w+t • v)
  have h8 := hsym v (w+t • v)
  have h9 := hsym w v
  grind

end Quadratic

section Core
variable {K : Type} [Field K] {n : Nat}

/-- Coefficients of x⊙y lie in the planted edge-monomial space exactly when
all diagonal products and all off-edge symmetric coefficients vanish. -/
def Planted (G : Fin n → Fin n → Prop) (x y : Fin n → K) : Prop :=
  (∀ i, x i * y i = 0) ∧
  (∀ i j, i ≠ j → ¬ G i j → x i*y j+x j*y i = 0)

/-- EVERY pair of nonzero support coordinates is a graph edge. Thus taking
least support, or any support choice, is a genuine graph homomorphism. -/
theorem planted_support (G : Fin n → Fin n → Prop) (x y : Fin n → K)
    (h : Planted G x y) (i j : Fin n) (hi : x i ≠ 0) (hj : y j ≠ 0) :
    i ≠ j ∧ G i j := by
  have hyi := (Field.of_mul_eq_zero (h.1 i)).resolve_left hi
  have hxj := (Field.of_mul_eq_zero (h.1 j)).resolve_right hj
  have hij : i ≠ j := by intro e; subst j; exact hj hyi
  refine ⟨hij,?_⟩
  apply Classical.byContradiction
  intro hng
  have h0 := h.2 i j hij hng
  rw [hyi,hxj,Semiring.zero_mul,Semiring.add_zero] at h0
  exact hj ((Field.of_mul_eq_zero h0).resolve_left hi)

end Core

section Projection
variable {K A P : Type} [Field K]

/-- Only the bilinear and nonzero-scaling laws are required for projection;
associativity of the algebra product is deliberately NOT assumed. -/
structure RingLineData (K A P : Type) [Field K] where
  zero : A
  mul : A → A → A
  smul : K → A → A
  proj : A → P
  comm : ∀ x y, mul x y = mul y x
  smul_right : ∀ c x y, mul x (smul c y) = smul c (mul x y)
  scale_nonzero : ∀ c x, c ≠ 0 → x ≠ zero → smul c x ≠ zero
  same_line : ∀ x y, x ≠ zero → y ≠ zero → proj x = proj y →
    ∃ c : K, c ≠ 0 ∧ y = smul c x
  no_square : ∀ x, x ≠ zero → mul x x ≠ zero

namespace RingLineData
variable (D : RingLineData K A P)

def vertex (x : A) : Prop := x ≠ D.zero ∧ ∃ y, y ≠ D.zero ∧ D.mul x y = D.zero

def edge (x y : A) : Prop := x ≠ y ∧ D.vertex x ∧ D.vertex y ∧ D.mul x y = D.zero

def projectiveEdge (p q : P) : Prop := p ≠ q ∧ ∃ x y,
  x ≠ D.zero ∧ y ≠ D.zero ∧ D.proj x = p ∧ D.proj y = q ∧ D.mul x y = D.zero

/-- The literal vertex definition and ordinary nonassociative ring edge agree
with nonzero distinct zero products. -/
theorem edge_iff (x y : A) : D.edge x y ↔
    x ≠ y ∧ x ≠ D.zero ∧ y ≠ D.zero ∧ D.mul x y = D.zero := by
  constructor
  · intro h; exact ⟨h.1,h.2.1.1,h.2.2.1.1,h.2.2.2⟩
  · intro h
    exact ⟨h.1,⟨h.2.1,y,h.2.2.1,h.2.2.2⟩,
      ⟨h.2.2.1,x,h.2.1,by rw [D.comm]; exact h.2.2.2⟩,h.2.2.2⟩

/-- No-square-zero is exactly what rules out a collapsed edge under the
projection from nonzero elements to projective lines. -/
theorem projection_hom (x y : A) (h : D.edge x y) :
    D.projectiveEdge (D.proj x) (D.proj y) := by
  obtain ⟨hne,hx,hy,hxy⟩ := (D.edge_iff x y).mp h
  have hp : D.proj x ≠ D.proj y := by
    intro he
    obtain ⟨c,hc,hyc⟩ := D.same_line x y hx hy he
    rw [hyc,D.smul_right] at hxy
    exact (D.scale_nonzero c (D.mul x x) hc (D.no_square x hx)) hxy
  exact ⟨hp,x,y,hx,hy,rfl,rfl,hxy⟩

/-- Compose a projective retraction with projection. The resulting map is a
homomorphism of the ORIGINAL ring zero-divisor graph and fixes every planted
basis vertex. -/
theorem retract_original {V : Type} (G : V → V → Prop)
    (embed : V → A) (map : P → V)
    (hfix : ∀ v, map (D.proj (embed v)) = v)
    (hhom : ∀ p q, D.projectiveEdge p q → G (map p) (map q)) :
    (∀ v, map (D.proj (embed v)) = v) ∧
    (∀ x y, D.edge x y → G (map (D.proj x)) (map (D.proj y))) :=
  ⟨hfix, fun x y h => hhom _ _ (D.projection_hom x y h)⟩

end RingLineData
end Projection

section Exponents

/-- After imposing n independent zero-diagonal conditions, the exponent in
the deficient case with N=2n−1 is (n−1)(1−r)+m. -/
theorem improved_exponent (n m r : Int) :
    (2*n-1)+m-r*((2*n-1)-n)-n = (n-1)*(1-r)+m := by grind

theorem rank_two_bound (n m k : Int) (hm : m ≤ k-2) :
    (n-1)*(1-2)+m-(k-2) ≤ 1-n := by grind

theorem higher_small_bound (n m r : Int) (hn : 1 ≤ n) (hm : m ≤ 2) (hr : 3 ≤ r) :
    (n-1)*(1-r)+m ≤ 4-2*n := by
  have h := Int.mul_le_mul_of_nonneg_left (show 1-r ≤ -2 by omega) (show 0 ≤ n-1 by omega)
  grind

theorem higher_large_bound (n m r : Int) (hn : 1 ≤ n) (hr : m ≤ r) :
    (n-1)*(1-r)+m ≤ 5-2*n-(m-3)*(n-2) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 1-r ≤ 1-m by omega) (show 0 ≤ n-1 by omega)
  grind

/-- The conservative final union bound is strictly less than one for
q ≥ 16N. Denominators are cleared using q > 0. -/
theorem final_scaled_bound (q N : Rat) (hN : 7 ≤ N) (hq : 16*N ≤ q) :
    (4*N+4)*q*q*q + 544*N*N*N*q + 96*N*N*N < q*q*q*q := by
  have hq0 : 1 ≤ q := by grind
  have hn0 : 0 ≤ N := by grind
  have hqpos : 0 ≤ q := by grind
  have h16 : 0 ≤ 16*N := by grind
  have h2a := Rat.mul_le_mul_of_nonneg_right hq h16
  have h2b := Rat.mul_le_mul_of_nonneg_left hq hqpos
  have h2 : (16*N)*(16*N) ≤ q*q := by grind
  have h3a := Rat.mul_le_mul_of_nonneg_right h2 h16
  have h3b := Rat.mul_le_mul_of_nonneg_left hq (Rat.mul_nonneg hqpos hqpos)
  have h3 : 4096*N*N*N ≤ q*q*q := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hqpos
  have hQ2 := Rat.mul_nonneg hqpos hqpos
  have hQ3 := Rat.mul_nonneg hQ2 hqpos
  have hQ4 := Rat.mul_nonneg hQ3 hqpos
  have hfirst := Rat.mul_le_mul_of_nonneg_right (show 16*(4*N+4) ≤ 5*q by grind) hQ3
  have hlast := Rat.mul_le_mul_of_nonneg_left hq0 hQ3
  have hpos : 0 < q*q*q*q := by
    have hQ1 : 0 < q := by grind
    exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hQ1 hQ1) hQ1) hQ1
  grind

end Exponents

#print axioms nonisotropic
#print axioms quadratic_two_roots
#print axioms quadratic_list_count
#print axioms quadratic_slice_count
#print axioms quadratic_line
#print axioms planted_support
#print axioms RingLineData.edge_iff
#print axioms RingLineData.projection_hom
#print axioms RingLineData.retract_original
#print axioms improved_exponent
#print axioms rank_two_bound
#print axioms higher_small_bound
#print axioms higher_large_bound
#print axioms final_scaled_bound
end RetractionBridge12
