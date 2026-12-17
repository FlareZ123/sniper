import Std

namespace DiameterBulk41

abbrev Point := Rat × Rat

def det (p q : Point) : Rat := p.1*q.2-p.2*q.1

def sub (p q : Point) : Point := (p.1-q.1,p.2-q.2)

def add (p q : Point) : Point := (p.1+q.1,p.2+q.2)

def scale (t : Rat) (p : Point) : Point := (t*p.1,t*p.2)

-- Shoelace, with actual cyclic polygon coordinates: twice signed area
-- is the determinant of its two directed diagonals.
theorem diagonal_area (A B C D : Point) :
    det A B+det B C+det C D+det D A=det (sub C A) (sub D B) := by
  rcases A with ⟨ax,ay⟩
  rcases B with ⟨bx,byy⟩
  rcases C with ⟨cx,cy⟩
  rcases D with ⟨dx,dy⟩
  simp [det,sub]
  grind

-- The maximal-determinant pair are diagonals of a grid parallelogram.
theorem parallelogram_diagonals (a b : Point) :
    add (scale (1/2) (add a b)) (scale (1/2) (sub a b))=a ∧
    sub (scale (1/2) (add a b)) (scale (1/2) (sub a b))=b := by
  rcases a with ⟨ax,ay⟩
  rcases b with ⟨bx,byy⟩
  simp [add,sub,scale]
  grind

theorem parallelogram_det (a b : Point) :
    2*det (scale (1/2) (add a b)) (scale (1/2) (sub a b))= -det a b := by
  rcases a with ⟨ax,ay⟩
  rcases b with ⟨bx,byy⟩
  simp [det,add,sub,scale]
  grind

-- Exact horizontal-row partition. The two boundary lines are affine;
-- endpoints at both levels are the only required geometric parameters.
def interp (a b t : Rat) : Rat := (1-t)*a+t*b

theorem affine_between (a b c t : Rat) (ht : 0≤t ∧ t≤1)
    (ha : a≤c) (hb : b≤c) : interp a b t≤c := by
  have h1 := Rat.mul_nonneg (show 0≤1-t by grind) (show 0≤c-a by grind)
  have h2 := Rat.mul_nonneg ht.1 (show 0≤c-b by grind)
  unfold interp
  grind

theorem affine_between_lower (a b c t : Rat) (ht : 0≤t ∧ t≤1)
    (ha : c≤a) (hb : c≤b) : c≤interp a b t := by
  have h1 := Rat.mul_nonneg (show 0≤1-t by grind) (show 0≤a-c by grind)
  have h2 := Rat.mul_nonneg ht.1 (show 0≤b-c by grind)
  unfold interp
  grind

-- Full slice coverage for the left patch, filled rectangle, right patch.
theorem row_cover (l0 l1 r0 r1 x0 x1 x t : Rat)
    (ht : 0≤t ∧ t≤1) (hl : l0≤x0 ∧ l1≤x0)
    (hr : x1≤r0 ∧ x1≤r1) (_hx : x0≤x1)
    (hp : interp l0 l1 t≤x ∧ x≤interp r0 r1 t) :
    (interp l0 l1 t≤x ∧ x≤x0) ∨ (x0≤x ∧ x≤x1) ∨
    (x1≤x ∧ x≤interp r0 r1 t) := by
  have h1 := affine_between l0 l1 x0 t ht hl.1 hl.2
  have h2 := affine_between_lower r0 r1 x1 t ht hr.1 hr.2
  by_cases h : x≤x0
  · exact Or.inl ⟨hp.1,h⟩
  · by_cases h' : x≤x1
    · exact Or.inr (Or.inl ⟨by grind,h'⟩)
    · exact Or.inr (Or.inr ⟨by grind,hp.2⟩)

-- Positive horizontal widths and row height ensure that the two triangles
-- obtained from a trapezoid diagonal are nondegenerate, and each spans h.
theorem trapezoid_triangles (l0 l1 r0 r1 h : Rat)
    (h0 : l0<r0) (h1 : l1<r1) (hh : 0<h) :
    0<det (sub (r0,0) (l0,0)) (sub (r1,h) (l0,0)) ∧
    0<det (sub (r1,h) (l0,0)) (sub (l1,h) (l0,0)) := by
  have a := Rat.mul_pos (show 0<r0-l0 by grind) hh
  have b := Rat.mul_pos (show 0<r1-l1 by grind) hh
  simp [det,sub]
  grind

-- Twice-area budget of each nonempty filled row, including both patches.
theorem row_area_budget (l0 l1 r0 r1 x0 x1 h : Rat) :
    h*((r0-l0)+(r1-l1)) =
      h*((x0-l0)+(x0-l1))+2*h*(x1-x0)+h*((r0-x1)+(r1-x1)) := by grind

-- If the rounded, margined fill interval is empty, both row widths
-- remain bounded by the rounding margin plus total side variation.
theorem empty_row_bound (lmax rmin l r L R K d C : Rat)
    (hL : L≤lmax+(K+1)*d) (hR : rmin-(K+1)*d≤R)
    (hempty : R≤L) (hl : lmax-l≤C) (hr : r-rmin≤C) :
    r-l≤2*(K+1)*d+2*C := by grind

-- For any finite list of quadrilateral areas, the determinant extremal
-- bound on each area gives the complete count lower bound.
theorem sum_area_bound (xs : List Rat) (cap : Rat)
    (h : ∀ a ∈ xs, a≤cap) : xs.sum≤(xs.length : Rat)*cap := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hxs := ih (fun x hx=> h x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons]
    grind

-- Lower bound for every common diameter, cross-multiplied:
-- physical area <= count * extremal unit area * diameter squared.
theorem diameter_lower (area unitArea d : Rat) (xs : List Rat)
    (harea : area=xs.sum) (hcap : ∀ a ∈ xs, a≤unitArea*d*d) :
    area≤(xs.length : Rat)*unitArea*d*d := by
  have h := sum_area_bound xs (unitArea*d*d) hcap
  grind

-- From an upper construction N(d)<=A/d^2+B/d, choosing d=sqrt(A)/x,
-- x=sqrt(n)-c and c sufficiently large guarantees N(d)<=n.
-- The geometric boundary interval theorem then adds arbitrary counts.
theorem chosen_count_budget (N n x c k : Rat)
    (hx : 0≤x) (hc : 0≤c) (hk : k≤2*c)
    (hn : n=(x+c)*(x+c)) (hN : N≤x*x+k*x) : N≤n := by
  have h1 := Rat.mul_nonneg (show 0≤2*c-k by grind) hx
  have h2 := Rat.mul_nonneg hc hc
  grind

-- This is the exact O(1/n) error numerator after writing d_n=L/(r-c)
-- and d_opt=L/r, with r>=2c>0.
theorem diameter_gap (L r c : Rat) (hL : 0≤L) (hc : 0≤c)
    (hr : 0<r) (hbig : 2*c≤r) :
    0≤L*c ∧ L*c*r*r≤2*L*c*r*(r-c) := by
  have h1 := Rat.mul_nonneg hL hc
  have h2 := Rat.mul_nonneg h1 (show 0≤r by grind)
  have h3 := Rat.mul_nonneg h2 (show 0≤r-2*c by grind)
  grind

end DiameterBulk41

#print axioms DiameterBulk41.diagonal_area
#print axioms DiameterBulk41.parallelogram_diagonals
#print axioms DiameterBulk41.parallelogram_det
#print axioms DiameterBulk41.affine_between
#print axioms DiameterBulk41.affine_between_lower
#print axioms DiameterBulk41.row_cover
#print axioms DiameterBulk41.trapezoid_triangles
#print axioms DiameterBulk41.row_area_budget
#print axioms DiameterBulk41.empty_row_bound
#print axioms DiameterBulk41.sum_area_bound
#print axioms DiameterBulk41.diameter_lower
#print axioms DiameterBulk41.chosen_count_budget
#print axioms DiameterBulk41.diameter_gap
