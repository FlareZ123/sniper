import Std

namespace NBGap72

-- All matrices and vectors here have arbitrary finite list index sets.
-- The sum lemmas prove the bilinear manipulation, not just fixed-size tests.
def sumOn {I : Type} (s : List I) (f : I → Rat) : Rat := (s.map f).sum

theorem sum_add {I : Type} (s : List I) (f g : I → Rat) :
    sumOn s (fun i => f i + g i) = sumOn s f + sumOn s g := by
  induction s with
  | nil => simp [sumOn] <;> grind
  | cons i s ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sum_mul {I : Type} (s : List I) (a : Rat) (f : I → Rat) :
    sumOn s (fun i => a*f i) = a*sumOn s f := by
  induction s with
  | nil => simp [sumOn] <;> grind
  | cons i s ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sum_sub {I : Type} (s : List I) (f g : I → Rat) :
    sumOn s (fun i => f i - g i) = sumOn s f - sumOn s g := by
  induction s with
  | nil => simp [sumOn] <;> grind
  | cons i s ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sum_congr {I : Type} (s : List I) (f g : I → Rat)
    (h : ∀ i, i ∈ s → f i = g i) : sumOn s f = sumOn s g := by
  induction s with
  | nil => rfl
  | cons i s ih =>
    have hi := h i (by simp)
    have hs := ih (fun j hj => h j (by simp [hj]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    rw [hi,hs]

theorem sum_zero {I : Type} (s : List I) : sumOn s (fun _ => 0) = 0 := by
  induction s with
  | nil => rfl
  | cons i s ih => simp [sumOn] at *; rw [ih]; grind

theorem sum_swap {I J : Type} (s : List I) (t : List J) (f : I → J → Rat) :
    sumOn s (fun i => sumOn t (f i)) = sumOn t (fun j => sumOn s (fun i => f i j)) := by
  induction s with
  | nil =>
    change 0 = sumOn t (fun _ => 0)
    rw [sum_zero]
  | cons i s ih =>
    have h : (fun j => sumOn (i::s) (fun k => f k j)) =
        (fun j => f i j + sumOn s (fun k => f k j)) := by funext j; rfl
    rw [h,sum_add,←ih]
    rfl

def dot {I : Type} (s : List I) (f g : I → Rat) : Rat := sumOn s (fun i => f i*g i)
def mv {I : Type} (s : List I) (A : I → I → Rat) (f : I → Rat) (i : I) : Rat :=
  sumOn s (fun j => A i j*f j)
def tr {I : Type} (A : I → I → Rat) : I → I → Rat := fun i j => A j i

theorem dot_mv_transpose {I : Type} (s : List I) (A : I → I → Rat) (x y : I → Rat) :
    dot s x (mv s A y) = dot s (mv s (tr A) x) y := by
  unfold dot mv tr
  have h1 : (fun i => x i * sumOn s (fun j => A i j*y j)) =
      (fun i => sumOn s (fun j => x i*(A i j*y j))) := by
    funext i; rw [sum_mul]
  rw [h1,sum_swap]
  apply sum_congr
  intro j hj
  rw [Rat.mul_comm (sumOn s _) (y j),←sum_mul]
  apply sum_congr
  intro i hi
  grind

theorem mv_add {I : Type} (s : List I) (A : I → I → Rat) (x y : I → Rat) (i : I) :
    mv s A (fun j => x j+y j) i = mv s A x i+mv s A y i := by
  unfold mv
  rw [←sum_add]
  apply sum_congr
  intro j hj
  exact Rat.mul_add ..

theorem mv_scale {I : Type} (s : List I) (A : I → I → Rat) (x : I → Rat) (c : Rat) (i : I) :
    mv s A (fun j => c*x j) i = c*mv s A x i := by
  unfold mv
  rw [←sum_mul]
  apply sum_congr
  intro j hj
  grind

theorem dot_add {I : Type} (s : List I) (x y z : I → Rat) :
    dot s x (fun i => y i+z i) = dot s x y+dot s x z := by
  unfold dot; rw [←sum_add]
  apply sum_congr
  intro i hi; exact Rat.mul_add ..

theorem dot_scale {I : Type} (s : List I) (x y : I → Rat) (a : Rat) :
    dot s x (fun i => a*y i) = a*dot s x y := by
  unfold dot; rw [←sum_mul]
  apply sum_congr
  intro i hi; grind

-- Exact centered quadratic identity on arbitrary finite target-port sets.
-- Hypotheses are the actual return Poisson equation and reversal/column-sum
-- identity derived in the manuscript. No symmetry of G is assumed.
theorem gap_identity {I : Type} (s : List I) (G : I → I → Rat)
    (delta : I → Rat) (rbar dminus c b : Rat)
    (hcenter : sumOn s delta = 0)
    (hreturn : ∀ i ∈ s, mv s G (fun j => rbar+delta j) i = c)
    (hreverse : ∀ i ∈ s,
      dminus*mv s (tr G) (fun _ => 1) i + mv s G (fun _ => 1) i = b) :
    dot s delta (mv s G delta) =
      rbar*dminus*dot s (fun _ => 1) (mv s G delta) := by
  let one : I → Rat := fun _ => 1
  have hc : dot s delta (fun _ => c) = 0 := by
    unfold dot
    have he : (fun i => delta i*c) = (fun i => c*delta i) := by funext i; rw [Rat.mul_comm]
    rw [he,sum_mul,hcenter,Rat.mul_zero]
  have hb : dot s delta (fun _ => b) = 0 := by
    unfold dot
    have he : (fun i => delta i*b) = (fun i => b*delta i) := by funext i; rw [Rat.mul_comm]
    rw [he,sum_mul,hcenter,Rat.mul_zero]
  have h1 : dot s delta (fun i => rbar*mv s G one i + mv s G delta i) = 0 := by
    rw [←hc]
    unfold dot
    apply sum_congr
    intro i hi
    have hh := hreturn i hi
    have he : (fun j => rbar+delta j) = (fun j => rbar*one j+delta j) := by
      funext j; simp [one,Rat.mul_one]
    rw [he,mv_add,mv_scale] at hh
    change delta i * (rbar*mv s G one i + mv s G delta i) = delta i*c
    rw [hh]
  rw [dot_add,dot_scale] at h1
  have h2 : dot s delta (fun i => dminus*mv s (tr G) one i+mv s G one i) = 0 := by
    rw [←hb]
    unfold dot
    apply sum_congr
    intro i hi
    change delta i*(dminus*mv s (tr G) (fun _ => 1) i + mv s G (fun _ => 1) i) = delta i*b
    rw [hreverse i hi]
  rw [dot_add,dot_scale] at h2
  have h3 := dot_mv_transpose s G one delta
  have h4 : dot s (mv s (tr G) one) delta = dot s delta (mv s (tr G) one) := by
    unfold dot; apply sum_congr; intro i hi; exact Rat.mul_comm ..
  rw [h4] at h3
  change dot s delta (mv s G delta) = rbar*dminus*dot s one (mv s G delta)
  grind

-- Scalar factors in the spectral proof of the sharp per-target bound.
theorem spectral_half_sum (d l : Rat) (hd : 2 ≤ d) (hl : -1 ≤ l) (hu : l ≤ 1) :
    d*(1+l)*(1+l) ≤ 4*(d-1+l) := by
  have h1 : 0 ≤ 1-l := (Rat.le_iff_sub_nonneg l 1).1 hu
  have h2 : 0 ≤ l+1 := by
    have h := (Rat.le_iff_sub_nonneg (-1) l).1 hl
    grind
  have h3 : 0 ≤ d-2 := (Rat.le_iff_sub_nonneg 2 d).1 hd
  have hd0 : 0 ≤ d := Rat.le_trans (by decide : (0:Rat) ≤ 2) hd
  have h4 := Rat.mul_nonneg hd0 h2
  have h5 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 2) h3
  have h6 : 0 ≤ d*l+3*d-4 := by
    have he : d*l+3*d-4 = d*(l+1)+2*(d-2) := by grind
    rw [he]
    exact Rat.add_nonneg h4 h5
  have h7 := Rat.mul_nonneg h1 h6
  apply (Rat.le_iff_sub_nonneg ..).2
  have he : 4*(d-1+l)-d*(1+l)*(1+l) = (1-l)*(d*l+3*d-4) := by grind
  rwa [he]

theorem spectral_branch (d l : Rat) (hd : 2 ≤ d) (hl : -(1/2) ≤ l) (hu : l ≤ 1) :
    d*l*l ≤ d-1+l := by
  have h1 : 0 ≤ 1-l := (Rat.le_iff_sub_nonneg l 1).1 hu
  have h2 : 0 ≤ l+1/2 := by
    have h := (Rat.le_iff_sub_nonneg (-(1/2)) l).1 hl
    grind
  have h3 : 0 ≤ d-2 := (Rat.le_iff_sub_nonneg 2 d).1 hd
  have hd0 : 0 ≤ d := Rat.le_trans (by decide : (0:Rat) ≤ 2) hd
  have h4 := Rat.mul_nonneg hd0 h2
  have h5 := Rat.mul_nonneg (by grind : (0:Rat) ≤ 1/2) h3
  have h6 : 0 ≤ d*l+d-1 := by
    have he : d*l+d-1 = d*(l+1/2)+(1/2)*(d-2) := by grind
    rw [he]
    exact Rat.add_nonneg h4 h5
  have h7 := Rat.mul_nonneg h1 h6
  apply (Rat.le_iff_sub_nonneg ..).2
  have he : d-1+l-d*l*l = (1-l)*(d*l+d-1) := by grind
  rwa [he]

-- Local scattering gives the exact voltage/flux relation on a suppressed
-- internal edge, and its pair average is a convex voltage interpolation.
theorem edge_flux (a b ix iy mux muy : Rat)
    (hx : mux = b+(a-b)*ix) (hy : muy = a-(a-b)*iy) :
    muy-mux = (a-b)*(1-ix-iy) := by grind

theorem edge_average (a b ix iy mux muy : Rat)
    (hx : mux = b+(a-b)*ix) (hy : muy = a-(a-b)*iy) :
    (1-ix-iy)*(a+b) = (1-2*iy)*mux + (1-2*ix)*muy := by grind

theorem resistance_positive (ix iy : Rat) (_hx : 0 ≤ ix) (_hy : 0 ≤ iy)
    (hx' : ix ≤ 1/3) (hy' : iy ≤ 1/3) :
    0 < 1-ix-iy ∧ 0 ≤ 1-2*ix ∧ 0 ≤ 1-2*iy := by
  grind

#print axioms dot_mv_transpose
#print axioms gap_identity
#print axioms spectral_half_sum
#print axioms spectral_branch
#print axioms edge_flux
#print axioms edge_average
#print axioms resistance_positive
end NBGap72
