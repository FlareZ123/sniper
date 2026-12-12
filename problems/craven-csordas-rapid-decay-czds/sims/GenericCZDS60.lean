import Std

namespace GenericCZDS60

def elem (xs : List Rat) (k : Nat) : Rat :=
  match xs, k with
  | _, 0 => 1
  | [], _+1 => 0
  | x :: xs, k+1 => elem xs (k+1) + x * elem xs k

def massProd : List Rat → Rat
  | [] => 1
  | x :: xs => (1+x) * massProd xs

def Nonneg (xs : List Rat) : Prop := ∀ x ∈ xs, 0 ≤ x

theorem nonneg_tail {x : Rat} {xs : List Rat} (h : Nonneg (x::xs)) : Nonneg xs := by
  intro y hy
  exact h y (by simp [hy])

theorem nonneg_head {x : Rat} {xs : List Rat} (h : Nonneg (x::xs)) : 0 ≤ x := h x (by simp)

theorem elem_nonneg (xs : List Rat) (k : Nat) (h : Nonneg xs) : 0 ≤ elem xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [elem] <;> grind
  | cons x xs ih =>
    cases k with
    | zero => simp [elem] <;> grind
    | succ k =>
      simp only [elem]
      have ha := ih (k+1) (nonneg_tail h)
      have hb := Rat.mul_nonneg (nonneg_head h) (ih k (nonneg_tail h))
      grind

theorem massProd_ge_one (xs : List Rat) (h : Nonneg xs) : 1 ≤ massProd xs := by
  induction xs with
  | nil => simp [massProd] <;> grind
  | cons x xs ih =>
    have hx := nonneg_head h
    have ht := ih (nonneg_tail h)
    have hp := Rat.mul_nonneg hx (show 0 ≤ massProd xs by grind)
    simp only [massProd]
    grind

theorem elem_le_prod (xs : List Rat) (k : Nat) (h : Nonneg xs) : elem xs k ≤ massProd xs := by
  induction xs generalizing k with
  | nil => cases k <;> simp [elem, massProd] <;> grind
  | cons x xs ih =>
    cases k with
    | zero => exact massProd_ge_one _ h
    | succ k =>
      have hx := nonneg_head h
      have ht := nonneg_tail h
      have ha := ih (k+1) ht
      have hb := ih k ht
      have hp := Rat.mul_nonneg hx (show 0 ≤ massProd xs - elem xs k by grind)
      simp only [elem, massProd]
      grind

theorem positive_degree_le_prod_minus_one (xs : List Rat) (k : Nat) (h : Nonneg xs) :
    elem xs (k+1) ≤ massProd xs - 1 := by
  induction xs generalizing k with
  | nil => simp [elem, massProd] <;> grind
  | cons x xs ih =>
    have hx := nonneg_head h
    have ht := nonneg_tail h
    have ha := ih k ht
    have hb := elem_le_prod xs k ht
    have hp := Rat.mul_nonneg hx (show 0 ≤ massProd xs - elem xs k by grind)
    simp only [elem, massProd]
    grind

theorem elem_append_bound (xs ys : List Rat) (k : Nat) (h : Nonneg xs) (hy : Nonneg ys)
    (hk : xs.length < k) : elem (xs ++ ys) k ≤ massProd xs * (massProd ys - 1) := by
  induction xs generalizing k with
  | nil =>
    cases k with
    | zero => simp at hk
    | succ k => simpa [massProd] using positive_degree_le_prod_minus_one ys k hy
  | cons x xs ih =>
    cases k with
    | zero => simp at hk
    | succ k =>
      have hlen : xs.length < k := by simp at hk; omega
      have hlen' : xs.length < k+1 := by omega
      have ht := nonneg_tail h
      have ha := ih (k+1) ht hlen'
      have hb := ih k ht hlen
      have hp := Rat.mul_nonneg (nonneg_head h) (show 0 ≤ massProd xs * (massProd ys - 1) - elem (xs ++ ys) k by grind)
      simp only [List.cons_append, elem, massProd]
      grind

theorem sum_nonneg (xs : List Rat) (h : Nonneg xs) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := nonneg_head h
    have ht := ih (nonneg_tail h)
    simp only [List.sum_cons]
    grind

theorem product_mass_bound (xs : List Rat) (h : Nonneg xs) (hs : xs.sum ≤ 1) :
    (1-xs.sum) * massProd xs ≤ 1 := by
  induction xs with
  | nil => simp [massProd] <;> grind
  | cons x xs ih =>
    have hx := nonneg_head h
    have ht := nonneg_tail h
    have hn := sum_nonneg xs ht
    simp only [List.sum_cons] at hs
    have hs' : xs.sum ≤ 1 := by grind
    have hrec := ih ht hs'
    have hfac := Rat.mul_nonneg hx (show 0 ≤ x + xs.sum by grind)
    have hp := Rat.mul_nonneg (show 0 ≤ massProd xs by have := massProd_ge_one xs ht; grind)
      (show 0 ≤ (1 - xs.sum) - (1 - (x + xs.sum)) * (1+x) by grind)
    simp only [List.sum_cons, massProd]
    grind

theorem prod_le_two (xs : List Rat) (h : Nonneg xs) (hs : xs.sum ≤ 1/2) : massProd xs ≤ 2 := by
  have ha := product_mass_bound xs h (by grind)
  have hb := massProd_ge_one xs h
  have hp := Rat.mul_nonneg (show 0 ≤ 1/2-xs.sum by grind) (show 0 ≤ massProd xs by grind)
  grind

theorem prod_minus_one_le_two_sum (xs : List Rat) (h : Nonneg xs) (hs : xs.sum ≤ 1/2) :
    massProd xs - 1 ≤ 2 * xs.sum := by
  have ha := product_mass_bound xs h (by grind)
  have hb := prod_le_two xs h hs
  have hp := Rat.mul_nonneg (sum_nonneg xs h) (show 0 ≤ 2-massProd xs by grind)
  grind

theorem tail_coefficient_envelope (xs ys : List Rat) (k : Nat)
    (hx : Nonneg xs) (hy : Nonneg ys) (hk : xs.length < k)
    (hsx : xs.sum ≤ 1/2) (hsy : ys.sum ≤ 1/2) :
    elem (xs ++ ys) k ≤ 4 * ys.sum := by
  have ha := elem_append_bound xs ys k hx hy hk
  have hb := prod_le_two xs hx hsx
  have hc := prod_minus_one_le_two_sum ys hy hsy
  have hnn := massProd_ge_one ys hy
  have hp := Rat.mul_nonneg (show 0 ≤ 2-massProd xs by grind) (show 0 ≤ massProd ys - 1 by grind)
  grind

-- Quantitative Newton-scale amplification: a uniform strictly log-convex
-- window in the factorial-weighted coefficients of (1+x/N)^N(1+v*x^2).
def quad (u v k : Rat) : Rat := (1-(k-2)*u)*(1-(k-1)*u)+v*k*(k-1)
def qa (u v : Rat) : Rat := v+u*u
def qb (u v : Rat) : Rat := -v-2*u-3*u*u

theorem quad_expansion (u v k : Rat) :
    quad u v k = qa u v * k*k + qb u v * k + (1+3*u+2*u*u) := by
  unfold quad qa qb
  grind

theorem quad_discrete_gap (u v k : Rat) :
    quad u v (k-1)*quad u v (k+1)-quad u v k*quad u v k =
      2*qa u v*quad u v k+qa u v*qa u v-(2*qa u v*k+qb u v)*(2*qa u v*k+qb u v) := by
  unfold quad qa qb
  grind

theorem quantitative_parameters (m u v : Rat) (hm : 2 ≤ m) (hu : 0 < u)
    (hv : v = 32*u) (hs : m*m*v = 1/32) :
    0 < v ∧ m*u ≤ 1/8 ∧ u ≤ 1/16 ∧
    v ≤ qa u v ∧ qa u v ≤ (3/2)*v ∧ -2*v ≤ qb u v ∧ qb u v ≤ 0 := by
  have hm0 : 0 ≤ m := by grind
  have hmu := Rat.mul_nonneg hm0 (show 0 ≤ u by grind)
  have h1 := Rat.mul_nonneg (show 0 ≤ m-2 by grind) hmu
  have h2 := Rat.mul_nonneg (show 0 ≤ m-2 by grind) (show 0 ≤ u by grind)
  have h3 : m*m*u = 1/1024 := by grind
  have h1' : 0 ≤ m*m*u - 2*(m*u) := by grind
  rw [h3] at h1'
  have h4 : m*u ≤ 1/8 := by grind
  have h5 : u ≤ 1/16 := by grind
  have h6 := Rat.mul_nonneg (show 0 ≤ u by grind) (show 0 ≤ 1-u by grind)
  have h7 := Rat.mul_nonneg (show 0 ≤ u by grind) (show 0 ≤ u by grind)
  unfold qa qb
  grind

theorem quad_window_bounds (m u v k : Rat) (hm : 2 ≤ m) (hu : 0 < u)
    (hv : v = 32*u) (hs : m*m*v = 1/32) (hk : 1 ≤ k) (hkm : k ≤ m) :
    3/4 ≤ quad u v k ∧ quad u v k ≤ 2 := by
  obtain ⟨hv0,hmu,hu16,_,_,_,_⟩ := quantitative_parameters m u v hm hu hv hs
  have h1 := Rat.mul_nonneg (show 0 ≤ m-k by grind) (show 0 ≤ u by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ k by grind) (show 0 ≤ u by grind)
  have h3 : 7/8 ≤ 1-(k-2)*u := by grind
  have h4 : 7/8 ≤ 1-(k-1)*u := by grind
  have h5 : 1-(k-2)*u ≤ 9/8 := by grind
  have h6 : 1-(k-1)*u ≤ 9/8 := by grind
  have h7 := Rat.mul_nonneg (show 0 ≤ 1-(k-2)*u-7/8 by grind) (show 0 ≤ 1-(k-1)*u by grind)
  have h8 := Rat.mul_nonneg (show 0 ≤ (7/8 : Rat) by grind) (show 0 ≤ 1-(k-1)*u-7/8 by grind)
  have h9 := Rat.mul_nonneg (show 0 ≤ 9/8-(1-(k-2)*u) by grind) (show 0 ≤ 1-(k-1)*u by grind)
  have h10 := Rat.mul_nonneg (show 0 ≤ (9/8 : Rat) by grind) (show 0 ≤ 9/8-(1-(k-1)*u) by grind)
  have h11 := Rat.mul_nonneg (show 0 ≤ v by grind) (show 0 ≤ k by grind)
  have h12 := Rat.mul_nonneg h11 (show 0 ≤ k-1 by grind)
  have h13 := Rat.mul_nonneg h11 (show 0 ≤ m-k+1 by grind)
  have h14 := Rat.mul_nonneg (show 0 ≤ v*m by
    exact Rat.mul_nonneg (by grind) (by grind)) (show 0 ≤ m-k by grind)
  have h15 : 0 ≤ m*m*v - v*k*(k-1) := by grind
  rw [hs] at h15
  unfold quad
  grind

theorem quad_slope_bound (m u v k : Rat) (hm : 2 ≤ m) (hu : 0 < u)
    (hv : v = 32*u) (hs : m*m*v = 1/32) (hk : 1 ≤ k) (hkm : k ≤ m) :
    (2*qa u v*k+qb u v)*(2*qa u v*k+qb u v) ≤ v/2 := by
  obtain ⟨hv0,_,_,ha0,ha1,hb0,hb1⟩ := quantitative_parameters m u v hm hu hv hs
  have h1 := Rat.mul_nonneg (show 0 ≤ qa u v by grind) (show 0 ≤ k by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ (3/2)*v-qa u v by grind) (show 0 ≤ k by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ v by grind) (show 0 ≤ m-k by grind)
  have h4 := Rat.mul_nonneg (show 0 ≤ v by grind) (show 0 ≤ m-2 by grind)
  have hlo : -4*m*v ≤ 2*qa u v*k+qb u v := by grind
  have hhi : 2*qa u v*k+qb u v ≤ 4*m*v := by grind
  have hprod := Rat.mul_nonneg (show 0 ≤ 4*m*v-(2*qa u v*k+qb u v) by grind)
    (show 0 ≤ 4*m*v+(2*qa u v*k+qb u v) by grind)
  have hsquare : (4*m*v)*(4*m*v) = v/2 := by
    have he := congrArg (fun z : Rat => z*v*16) hs
    grind
  grind

theorem quad_gap_ge_v (m u v k : Rat) (hm : 2 ≤ m) (hu : 0 < u)
    (hv : v = 32*u) (hs : m*m*v = 1/32) (hk : 1 ≤ k) (hkm : k ≤ m) :
    v ≤ quad u v (k-1)*quad u v (k+1)-quad u v k*quad u v k := by
  obtain ⟨hv0,_,_,ha0,_,_,_⟩ := quantitative_parameters m u v hm hu hv hs
  obtain ⟨hp0,_⟩ := quad_window_bounds m u v k hm hu hv hs hk hkm
  have h1 := Rat.mul_nonneg (show 0 ≤ qa u v-v by grind) (show 0 ≤ quad u v k by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ v by grind) (show 0 ≤ quad u v k-3/4 by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ qa u v by grind) (show 0 ≤ qa u v by grind)
  have h4 := quad_slope_bound m u v k hm hu hv hs hk hkm
  rw [quad_discrete_gap]
  grind

theorem logconvex_window_cleared (m u v k : Rat) (hm : 2 ≤ m) (hu : 0 < u)
    (hv : v = 32*u) (hs : m*m*v = 1/32) (hk : 1 ≤ k) (hkm : k ≤ m) :
    (1-(k-2)*u)*quad u v (k-1)*quad u v (k+1) >
      (1-(k-3)*u)*quad u v k*quad u v k := by
  obtain ⟨hv0,hmu,_,_,_,_,_⟩ := quantitative_parameters m u v hm hu hv hs
  obtain ⟨hp0,hp1⟩ := quad_window_bounds m u v k hm hu hv hs hk hkm
  have h1 := Rat.mul_nonneg (show 0 ≤ m-k by grind) (show 0 ≤ u by grind)
  have hden : 1/2 ≤ 1-(k-2)*u := by grind
  have hgap := quad_gap_ge_v m u v k hm hu hv hs hk hkm
  have h2 := Rat.mul_nonneg (show 0 ≤ 1-(k-2)*u by grind)
    (show 0 ≤ quad u v (k-1)*quad u v (k+1)-quad u v k*quad u v k-v by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ v by grind) (show 0 ≤ 1-(k-2)*u-1/2 by grind)
  have h4 := Rat.mul_nonneg (show 0 ≤ 2-quad u v k by grind) (show 0 ≤ 2+quad u v k by grind)
  have h5 := Rat.mul_nonneg (show 0 ≤ u by grind) (show 0 ≤ 4-quad u v k*quad u v k by grind)
  grind

-- Quantitative relative log-convexity, allowing *distinct* near-pairs.
theorem logconvex_window_relative_margin (m u v k : Rat) (hm : 2 ≤ m) (hu : 0 < u)
    (hv : v = 32*u) (hs : m*m*v = 1/32) (hk : 1 ≤ k) (hkm : k ≤ m) :
    (1-(k-2)*u)*quad u v (k-1)*quad u v (k+1) ≥
      (1+v/16)*(1-(k-3)*u)*quad u v k*quad u v k := by
  obtain ⟨hv0,hmu,hu16,_,_,_,_⟩ := quantitative_parameters m u v hm hu hv hs
  obtain ⟨hp0,hp1⟩ := quad_window_bounds m u v k hm hu hv hs hk hkm
  have h1 := Rat.mul_nonneg (show 0 ≤ m-k by grind) (show 0 ≤ u by grind)
  have hden : 1/2 ≤ 1-(k-2)*u := by grind
  have hgap := quad_gap_ge_v m u v k hm hu hv hs hk hkm
  have h2 := Rat.mul_nonneg (show 0 ≤ 1-(k-2)*u by grind)
    (show 0 ≤ quad u v (k-1)*quad u v (k+1)-quad u v k*quad u v k-v by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ v by grind) (show 0 ≤ 1-(k-2)*u-1/2 by grind)
  have h4 := Rat.mul_nonneg (show 0 ≤ 2-quad u v k by grind) (show 0 ≤ 2+quad u v k by grind)
  have h5 := Rat.mul_nonneg (show 0 ≤ u by grind) (show 0 ≤ 4-quad u v k*quad u v k by grind)
  have h6 := Rat.mul_nonneg (show 0 ≤ k-1 by grind) (show 0 ≤ u by grind)
  have hnum : 1-(k-3)*u ≤ 3/2 := by grind
  have hsq := Rat.mul_nonneg (show 0 ≤ quad u v k by grind) (show 0 ≤ quad u v k by grind)
  have h7 := Rat.mul_nonneg (show 0 ≤ 3/2-(1-(k-3)*u) by grind) hsq
  have h8 := Rat.mul_nonneg (show 0 ≤ (3/2 : Rat) by grind)
    (show 0 ≤ 4-quad u v k*quad u v k by grind)
  have h9 := Rat.mul_nonneg (show 0 ≤ v/16 by grind)
    (show 0 ≤ 6-(1-(k-3)*u)*quad u v k*quad u v k by grind)
  grind

theorem distinct_pair_negative_discriminant (m v q b0 b1 b2 : Rat)
    (_hm : 2 ≤ m) (hv : 0 < v) (hs : m*m*v = 1/32)
    (hq : 16*m*(q-1)=1) (hq1 : 1 ≤ q) (hb : 0 < b1)
    (hgap : (1+v/16)*b1*b1 ≤ b0*b2) :
    (1+q)*b1*((1+q)*b1) < 4*q*b0*b2 := by
  have he : (q-1)*(q-1) = v/8 := by
    have he1 := congrArg (fun z : Rat => z*z) hq
    have he2 := congrArg (fun z : Rat => z*(q-1)*(q-1)*256) hs
    grind
  have hpos := Rat.mul_pos hb hb
  have h1 := Rat.mul_nonneg (show 0 ≤ 4*q by grind)
    (show 0 ≤ b0*b2-(1+v/16)*b1*b1 by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ q-1 by grind) (show 0 ≤ v by grind)
  have h3 := Rat.mul_pos (show 0 < q*v/4-v/8 by grind) hpos
  have h4 := congrArg (fun z : Rat => z*b1*b1) he
  grind

-- A tail perturbation certificate, valid at every degree, not only beyond
-- the degree of the retained prefix.
theorem elem_append_diff_nonneg (xs ys : List Rat) (k : Nat) (hx : Nonneg xs) (hy : Nonneg ys) :
    0 ≤ elem (xs ++ ys) k - elem xs k := by
  induction xs generalizing k with
  | nil =>
    cases k with
    | zero => simp [elem] <;> grind
    | succ k =>
      have h := elem_nonneg ys (k+1) hy
      simp [elem]
      grind
  | cons x xs ih =>
    cases k with
    | zero => simp [elem] <;> grind
    | succ k =>
      have ht := nonneg_tail hx
      have ha := ih (k+1) ht
      have hb := ih k ht
      have hc := Rat.mul_nonneg (nonneg_head hx) hb
      simp only [List.cons_append, elem]
      grind

theorem elem_append_diff_bound (xs ys : List Rat) (k : Nat) (hx : Nonneg xs) (hy : Nonneg ys) :
    elem (xs ++ ys) k - elem xs k ≤ massProd xs * (massProd ys - 1) := by
  induction xs generalizing k with
  | nil =>
    cases k with
    | zero =>
      have h := massProd_ge_one ys hy
      simp [elem, massProd]
      grind
    | succ k =>
      have h := positive_degree_le_prod_minus_one ys k hy
      simp [elem, massProd]
      grind
  | cons x xs ih =>
    cases k with
    | zero =>
      have h1 := massProd_ge_one (x::xs) hx
      have h2 := massProd_ge_one ys hy
      have h3 := Rat.mul_nonneg (show 0 ≤ massProd (x::xs) by grind)
        (show 0 ≤ massProd ys - 1 by grind)
      simp only [elem]
      grind
    | succ k =>
      have ht := nonneg_tail hx
      have ha := ih (k+1) ht
      have hb := ih k ht
      have hp := Rat.mul_nonneg (nonneg_head hx)
        (show 0 ≤ massProd xs*(massProd ys-1)-(elem (xs++ys) k-elem xs k) by grind)
      simp only [List.cons_append, elem, massProd]
      grind

theorem tail_perturbation_bound (xs ys : List Rat) (k : Nat)
    (hx : Nonneg xs) (hy : Nonneg ys) (hsx : xs.sum ≤ 1/2) (hsy : ys.sum ≤ 1/2) :
    0 ≤ elem (xs ++ ys) k - elem xs k ∧ elem (xs ++ ys) k - elem xs k ≤ 4*ys.sum := by
  refine ⟨elem_append_diff_nonneg xs ys k hx hy, ?_⟩
  have ha := elem_append_diff_bound xs ys k hx hy
  have hb := prod_le_two xs hx hsx
  have hc := prod_minus_one_le_two_sum ys hy hsy
  have hnn := massProd_ge_one ys hy
  have hp := Rat.mul_nonneg (show 0 ≤ 2-massProd xs by grind) (show 0 ≤ massProd ys - 1 by grind)
  grind

-- Exact limiting log-curvature floor r/4 after clearing the denominator.
theorem asymptotic_curvature_factor (x : Rat) :
    2/3*(1-x*x/3)-(1/4)*(1+x*x/3)*(1+x*x/3) =
      (1-x*x)*(15+x*x)/36 := by grind

theorem asymptotic_curvature_floor (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    (1/4)*(1+x*x/3)*(1+x*x/3) ≤ 2/3*(1-x*x/3) := by
  have hsq := Rat.mul_nonneg h0 h0
  have hgap := Rat.mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 1+x by grind)
  have hprod := Rat.mul_nonneg (show 0 ≤ 1-x*x by grind) (show 0 ≤ 15+x*x by grind)
  have he := asymptotic_curvature_factor x
  grind

theorem asymptotic_positive_gap (r c x : Rat) (_hr : 0 < r) (hc : 4 < r*c)
    (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    (1+x*x/3)*(1+x*x/3) < c*r*(2/3*(1-x*x/3)) := by
  have hrc : 0 < c*r := by grind
  have hsq := Rat.mul_nonneg h0 h0
  have hsq2 := Rat.mul_pos (show 0 < 1+x*x/3 by grind) (show 0 < 1+x*x/3 by grind)
  have hprod := Rat.mul_nonneg (show 0 ≤ c*r by grind)
    (show 0 ≤ 2/3*(1-x*x/3)-(1/4)*(1+x*x/3)*(1+x*x/3) by
      have := asymptotic_curvature_floor x h0 h1; grind)
  have hpos := Rat.mul_pos (show 0 < c*r/4-1 by grind) hsq2
  grind

#print axioms asymptotic_curvature_factor
#print axioms asymptotic_curvature_floor
#print axioms asymptotic_positive_gap

#print axioms logconvex_window_relative_margin
#print axioms distinct_pair_negative_discriminant
#print axioms elem_append_diff_nonneg
#print axioms elem_append_diff_bound
#print axioms tail_perturbation_bound

#print axioms quad_expansion
#print axioms quad_discrete_gap
#print axioms quantitative_parameters
#print axioms quad_window_bounds
#print axioms quad_slope_bound
#print axioms quad_gap_ge_v
#print axioms logconvex_window_cleared

#print axioms elem_nonneg
#print axioms massProd_ge_one
#print axioms elem_le_prod
#print axioms positive_degree_le_prod_minus_one
#print axioms elem_append_bound
#print axioms sum_nonneg
#print axioms product_mass_bound
#print axioms prod_le_two
#print axioms prod_minus_one_le_two_sum
#print axioms tail_coefficient_envelope

end GenericCZDS60
