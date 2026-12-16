import Std

set_option warningAsError true

namespace ExactTubeCount45

abbrev Point := Int × Int

def add (p q : Point) : Point := (p.1 + q.1, p.2 + q.2)
def smul (k : Int) (p : Point) : Point := (k * p.1, k * p.2)
def X (tau p : Point) : Int := tau.1 * p.1 + tau.2 * p.2
def Y (tau p : Point) : Int := tau.1 * p.2 - tau.2 * p.1

/-- Twice the integral of -Y dX along a straight edge in integer coordinates. -/
def edgeIntegral (tau p q : Point) : Int :=
  -(Y tau p + Y tau q) * (X tau q - X tau p)

/-- Sum of these edge integrals along a lifted path, including its initial vertex. -/
def pathIntegral (tau p : Point) : List Point → Int
  | [] => 0
  | q :: qs => edgeIntegral tau p q + pathIntegral tau q qs

def endpoint (p : Point) : List Point → Point
  | [] => p
  | q :: qs => endpoint q qs

theorem X_add (tau p q : Point) : X tau (add p q) = X tau p + X tau q := by
  simp [X, add, Int.mul_add]
  omega

theorem Y_add (tau p q : Point) : Y tau (add p q) = Y tau p + Y tau q := by
  simp [Y, add, Int.mul_add]
  omega

theorem Y_smul (tau q : Point) (k : Int) : Y tau (smul k q) = k * Y tau q := by
  simp only [Y, smul]
  rw [Int.mul_left_comm tau.1 k, Int.mul_left_comm tau.2 k, Int.mul_sub]

theorem endpoint_translate (p s : Point) (qs : List Point) :
    endpoint (add p s) (qs.map (fun q => add q s)) = add (endpoint p qs) s := by
  induction qs generalizing p with
  | nil => rfl
  | cons q qs ih => exact ih q

theorem edge_translate (tau p q s : Point) :
    edgeIntegral tau (add p s) (add q s) =
      edgeIntegral tau p q - 2 * Y tau s * (X tau q - X tau p) := by
  simp only [edgeIntegral, X_add, Y_add]
  rw [show X tau q + X tau s - (X tau p + X tau s) = X tau q - X tau p by omega]
  rw [show -(Y tau p + Y tau s + (Y tau q + Y tau s)) = -(Y tau p + Y tau q) - 2 * Y tau s by omega]
  rw [Int.sub_mul]

/-- Translation change of the lifted boundary integral, proved by telescoping. -/
theorem path_translate (tau p s : Point) (qs : List Point) :
    pathIntegral tau (add p s) (qs.map (fun q => add q s)) =
      pathIntegral tau p qs - 2 * Y tau s * (X tau (endpoint p qs) - X tau p) := by
  induction qs generalizing p with
  | nil => simp [pathIntegral, endpoint]
  | cons q qs ih =>
    simp only [List.map_cons, pathIntegral, endpoint, edge_translate, ih]
    rw [Int.mul_sub, Int.mul_sub, Int.mul_sub]
    omega

/-- A positively oriented essential simple cycle lifts from p to p+tau.
    Its boundary integral changes by a nonzero constant per axial translation. -/
theorem winding_one_translate (tau p sigma : Point) (qs : List Point)
    (hwind : endpoint p qs = add p tau) (k : Int) :
    pathIntegral tau (add p (smul k sigma)) (qs.map (fun q => add q (smul k sigma))) =
      pathIntegral tau p qs - k * (2 * Y tau sigma * X tau tau) := by
  rw [path_translate, hwind, X_add, Y_smul]
  rw [show X tau p + X tau tau - X tau p = X tau tau by omega]
  rw [← Int.mul_assoc, Int.mul_comm 2 k, Int.mul_assoc k 2, Int.mul_assoc k (2 * Y tau sigma)]

/-- The two possible signs of the oriented area each determine at most one
    integer displacement when the axial slope is nonzero. -/
theorem affine_same (a b k l : Int) (hb : b ≠ 0)
    (h : a - k * b = a - l * b) : k = l := by
  have hkl : (k-l)*b = 0 := by
    rw [Int.sub_mul]
    omega
  rcases Int.mul_eq_zero.mp hkl with h' | h'
  · omega
  · exact False.elim (hb h')

/-- Three distinct displacements cannot have the same unsigned annular area. -/
theorem unsigned_area_at_most_two (a b c k l m : Int) (hb : b ≠ 0)
    (hk : a-k*b = c ∨ a-k*b = -c)
    (hl : a-l*b = c ∨ a-l*b = -c)
    (hm : a-m*b = c ∨ a-m*b = -c) : k=l ∨ k=m ∨ l=m := by
  rcases hk with hk | hk <;> rcases hl with hl | hl <;> rcases hm with hm | hm
  all_goals first
    | exact Or.inl (affine_same a b k l hb (hk.trans hl.symm))
    | exact Or.inr (Or.inl (affine_same a b k m hb (hk.trans hm.symm)))
    | exact Or.inr (Or.inr (affine_same a b l m hb (hl.trans hm.symm)))

/-- The lift of a cycle may be changed by any deck translation without
    changing its boundary integral: Y(tau, n*tau)=0. -/
theorem deck_invariant (tau p : Point) (qs : List Point) (n : Int) :
    pathIntegral tau (add p (smul n tau)) (qs.map (fun q => add q (smul n tau))) =
      pathIntegral tau p qs := by
  rw [path_translate, Y_smul]
  simp [Y, Int.mul_comm]

/-- Signed difference of boundary integrals for a fixed first boundary and
    a second, winding-one boundary translated axially. -/
def areaDiff (tau p sigma : Point) (qs : List Point) (first k : Int) : Int :=
  first - pathIntegral tau (add p (smul k sigma)) (qs.map (fun q => add q (smul k sigma)))

theorem areaDiff_affine (tau p sigma : Point) (qs : List Point)
    (hwind : endpoint p qs = add p tau) (first k : Int) :
    areaDiff tau p sigma qs first k =
      (first - pathIntegral tau p qs) - k * (-(2 * Y tau sigma * X tau tau)) := by
  unfold areaDiff
  rw [winding_one_translate tau p sigma qs hwind]
  rw [Int.mul_neg]
  omega

/-- For any exact unsigned area, a fixed pair of winding-one boundaries
    and torsion offset permit at most two axial translations. The hypotheses
    are the nonparallel axial direction and nonzero circumferential period. -/
theorem exact_shift_bound (tau p sigma : Point) (qs : List Point)
    (hwind : endpoint p qs = add p tau)
    (hdet : Y tau sigma ≠ 0) (hperiod : X tau tau ≠ 0)
    (first c k l m : Int)
    (hk : areaDiff tau p sigma qs first k = c ∨ areaDiff tau p sigma qs first k = -c)
    (hl : areaDiff tau p sigma qs first l = c ∨ areaDiff tau p sigma qs first l = -c)
    (hm : areaDiff tau p sigma qs first m = c ∨ areaDiff tau p sigma qs first m = -c) :
    k=l ∨ k=m ∨ l=m := by
  have hb : -(2 * Y tau sigma * X tau tau) ≠ 0 := by
    exact Int.neg_ne_zero.mpr (Int.mul_ne_zero (Int.mul_ne_zero (by decide) hdet) hperiod)
  rw [areaDiff_affine tau p sigma qs hwind first k] at hk
  rw [areaDiff_affine tau p sigma qs hwind first l] at hl
  rw [areaDiff_affine tau p sigma qs hwind first m] at hm
  exact unsigned_area_at_most_two _ _ c k l m hb hk hl hm

/-- Euler characteristic zero and face-edge incidence of an annulus with
    2*b boundary edges imply vertex count = 2*faces+b. -/
theorem annulus_size (v e f b : Nat) (heuler : v + f = e)
    (hfaces : 6*f + 2*b = 2*e) : v = 2*f+b := by omega

theorem annulus_faces_fixed (v e f e' f' b : Nat)
    (he : v + f = e) (hf : 6*f + 2*b = 2*e)
    (he' : v + f' = e') (hf' : 6*f' + 2*b = 2*e') : f=f' := by omega

#print axioms X_add
#print axioms Y_add
#print axioms Y_smul
#print axioms endpoint_translate
#print axioms edge_translate
#print axioms path_translate
#print axioms winding_one_translate
#print axioms affine_same
#print axioms unsigned_area_at_most_two
#print axioms deck_invariant
#print axioms areaDiff_affine
#print axioms exact_shift_bound
#print axioms annulus_size
#print axioms annulus_faces_fixed

end ExactTubeCount45
