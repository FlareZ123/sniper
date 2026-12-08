import Std

/-! Algebraic cores for clean active-zero stability of SOS certificates.
The manifold, compactness, IFT and Putinar arguments are analytic. -/
namespace BHCClean109
open Lean.Grind Std
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def sumR : List R → R
  | [] => 0
  | a::as => a + sumR as

theorem sum_nonneg (xs : List R) (h : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ sumR xs := by
  induction xs with
  | nil => simp [sumR]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [sumR]; grind

theorem mixture_margin (a b t : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ht : 0 ≤ t) (ht' : t ≤ 1/2) :
    t*(a+b) ≤ (1-t)*a+t*b := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 1-2*t by grind) ha
  grind

theorem transport_error (a b b' d' t : R) :
    b'+(1-t)*d' - ((1-t)*a+t*b) = (b'-b)+(1-t)*(d'-(a-b)) := by
  grind

theorem transport_positive (a b b' d' t : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hs : 0 < a+b) (ht : 0 < t) (ht' : t ≤ 1/2)
    (he : -(t*(a+b))/2 ≤ (b'-b)+(1-t)*(d'-(a-b))) :
    0 < b'+(1-t)*d' := by
  have h := mixture_margin a b t ha hb (show 0 ≤ t by grind) ht'
  have hpos := OrderedRing.mul_pos ht hs
  have hid := transport_error a b b' d' t
  grind

structure Transport (R : Type) where
  a : R
  b : R
  bp : R
  dp : R
  v : R

def currentDot (xs : List (Transport R)) : R := sumR (xs.map fun x => x.bp*x.v)
def kernelDot (xs : List (Transport R)) : R := sumR (xs.map fun x => x.dp*x.v)
def transportedDot (xs : List (Transport R)) (t : R) : R :=
  sumR (xs.map fun x => (x.bp+(1-t)*x.dp)*x.v)

theorem transported_dot (xs : List (Transport R)) (t : R) :
    transportedDot xs t = currentDot xs+(1-t)*kernelDot xs := by
  induction xs with
  | nil => simp [transportedDot,currentDot,kernelDot,sumR]; grind
  | cons x xs ih =>
    simp only [transportedDot,currentDot,kernelDot,List.map_cons,sumR] at ih ⊢
    grind

theorem transport_stationary (xs : List (Transport R)) (t G : R)
    (h : currentDot xs=G) (hk : kernelDot xs=0) : transportedDot xs t=G := by
  rw [transported_dot,h,hk]; grind

theorem transport_all_nonneg (xs : List (Transport R)) (t : R)
    (ht : 0 < t) (ht' : t ≤ 1/2)
    (h : ∀ x ∈ xs, 0 ≤ x.a ∧ 0 ≤ x.b ∧ 0 ≤ x.bp ∧
      (0 < x.a+x.b → -(t*(x.a+x.b))/2 ≤ (x.bp-x.b)+(1-t)*(x.dp-(x.a-x.b))) ∧
      (x.a+x.b=0 → x.dp=0)) :
    ∀ x ∈ xs, 0 ≤ x.bp+(1-t)*x.dp := by
  intro x hx
  obtain ⟨ha,hb,hbp,he,hz⟩ := h x hx
  by_cases hp : 0 < x.a+x.b
  · have := transport_positive x.a x.b x.bp x.dp t ha hb hp ht ht' (he hp)
    grind
  · have hz' : x.a+x.b=0 := by grind
    have hd := hz hz'
    grind

structure Triple (R : Type) where
  a : R
  b : R
  c : R

def sqA (xs : List (Triple R)) : R := sumR (xs.map fun x => (x.a-x.c)^2)
def sqB (xs : List (Triple R)) : R := sumR (xs.map fun x => (x.b-x.c)^2)
def sqAB (xs : List (Triple R)) : R := sumR (xs.map fun x => (x.a-x.b)^2)
def sqMid (xs : List (Triple R)) : R := sumR (xs.map fun x => ((x.a+x.b)/2-x.c)^2)

theorem midpoint_identity (xs : List (Triple R)) :
    sqMid xs=(sqA xs+sqB xs)/2-sqAB xs/4 := by
  induction xs with
  | nil => simp [sqMid,sqA,sqB,sqAB,sumR]; grind
  | cons x xs ih =>
    simp only [sqMid,sqA,sqB,sqAB,List.map_cons,sumR] at ih ⊢
    grind

theorem sqAB_nonneg (xs : List (Triple R)) : 0 ≤ sqAB xs := by
  apply sum_nonneg
  intro a ha
  simp only [List.mem_map] at ha
  obtain ⟨p,hp,rfl⟩ := ha
  exact OrderedRing.sq_nonneg

theorem sqAB_zero (xs : List (Triple R)) (h : sqAB xs=0) : ∀ x ∈ xs, x.a=x.b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have htail := sqAB_nonneg xs
    have hs : 0 ≤ (x.a-x.b)^2 := OrderedRing.sq_nonneg
    simp only [sqAB,List.map_cons,sumR] at h
    unfold sqAB at htail
    have hz : (x.a-x.b)^2=0 := by grind
    have ht : sqAB xs=0 := by unfold sqAB; grind
    intro p hp
    simp only [List.mem_cons] at hp
    rcases hp with rfl | hp
    · grind
    · exact ih ht p hp

theorem projection_unique (xs : List (Triple R))
    (he : sqA xs=sqB xs) (hm : sqA xs ≤ sqMid xs) :
    ∀ x ∈ xs, x.a=x.b := by
  have h := midpoint_identity xs
  have hn := sqAB_nonneg xs
  have hz : sqAB xs=0 := by grind
  exact sqAB_zero xs hz

def cross (xs : List (Triple R)) : R := sumR (xs.map fun x => (x.a-x.b)*(x.b-x.c))

theorem pythagoras (xs : List (Triple R)) : sqA xs=sqAB xs+sqB xs+2*cross xs := by
  induction xs with
  | nil => simp [sqA,sqB,sqAB,cross,sumR]; grind
  | cons x xs ih =>
    simp only [sqA,sqB,sqAB,cross,List.map_cons,sumR] at ih ⊢
    grind

theorem affine_projection (xs : List (Triple R)) (ho : cross xs=0) :
    sqB xs ≤ sqA xs ∧ (sqA xs=sqB xs → ∀ x ∈ xs, x.a=x.b) := by
  have h := pythagoras xs
  have hn := sqAB_nonneg xs
  constructor
  · grind
  · intro he
    apply sqAB_zero
    grind

theorem growth_unique (c d fx fy : R) (hc : 0 < c) (hd : 0 ≤ d)
    (hg : fx+c*d^2 ≤ fy) (hm : fy ≤ fx) : d=0 := by
  have hsq : 0 ≤ d^2 := OrderedRing.sq_nonneg
  by_cases hz : d=0
  · exact hz
  · have hp : 0 < d*d := OrderedRing.mul_pos (show 0 < d by grind) (show 0 < d by grind)
    have hc' := OrderedRing.mul_pos hc hp
    grind

theorem growth_lipschitz (c d L δ fx fy gx gy : R)
    (hc : 0 < c) (hd : 0 ≤ d) (hL : 0 ≤ L) (hδ : 0 ≤ δ)
    (hf : fx+c*d^2 ≤ fy) (hg : gy+c*d^2 ≤ gx)
    (he : (fy-gy)-(fx-gx) ≤ L*δ*d) : 2*c*d ≤ L*δ := by
  by_cases hz : d=0
  · have hp := OrderedRing.mul_nonneg hL hδ
    grind
  · by_cases hh : 2*c*d ≤ L*δ
    · exact hh
    · have hp := OrderedRing.mul_pos (show 0 < 2*c*d-L*δ by grind) (show 0 < d by grind)
      grind

theorem clean_line (a x y : R) (hy : -1 < y)
    (h1 : 0 ≤ x-a) (h2 : 0 ≤ -(x-a)*(1+y)) : x=a := by
  by_cases hh : x=a
  · exact hh
  · have hp := OrderedRing.mul_pos (show 0 < x-a by grind) (show 0 < 1+y by grind)
    grind

theorem clean_determinant (a x y : R) : 1*(-(x-a))-0*(-(1+y)) = -(x-a) := by grind

theorem clean_rank_jump (a x : R) (h : x≠a) : -(x-a)≠0 := by grind

theorem clean_tangent_hessian (u v : R) (hu : u=0) (hn : u≠0 ∨ v≠0) :
    0 < 2*v^2 := by
  have hv : v≠0 := by grind
  have hs : 0 ≤ v^2 := OrderedRing.sq_nonneg
  have hne : v^2≠0 := by grind
  grind

theorem clean_objective (a x y : R) (h : x=a) :
    0 ≤ x-a+y^2 ∧ (x-a+y^2=0 ↔ y=0) := by
  have hs : 0 ≤ y^2 := OrderedRing.sq_nonneg
  grind

#print axioms mixture_margin
#print axioms transport_error
#print axioms transport_positive
#print axioms transported_dot
#print axioms transport_stationary
#print axioms transport_all_nonneg
#print axioms midpoint_identity
#print axioms sqAB_zero
#print axioms projection_unique
#print axioms pythagoras
#print axioms affine_projection
#print axioms growth_unique
#print axioms growth_lipschitz
#print axioms clean_line
#print axioms clean_determinant
#print axioms clean_rank_jump
#print axioms clean_tangent_hessian
#print axioms clean_objective
end BHCClean109
