import Std

/- Exact scalar and polynomial-product core of the independent BHC proof.
   All statements quantify over arbitrary ordered fields and list lengths.
   Euclidean norm estimates, differentiation, Bezout, and Putinar are analytic
   bridges established or cited in the companion manuscript. -/
namespace BHCSeparation40
open Lean.Grind Std
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Norm decomposition: the Lagrangian Hessian is positive on the tangent
-- block, and all other blocks have absolute operator bound H.
theorem tangent_normal (b H r u v Q : R)
    (hb : 0 ≤ b) (hH : 0 ≤ H) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hur : u ≤ r) (hvr : v ≤ r)
    (hpy : u*u+v*v=r*r)
    (hQ : Q ≥ b*u*u-2*H*u*v-H*v*v) :
    Q ≥ b*r*r-(b+3*H)*r*v := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hur hv
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hvr hv
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left h1 hH
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 hH
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left h2 hb
  have he : b*(u*u+v*v)=b*(r*r) := congrArg (fun x => b*x) hpy
  have he' : b*u*u+b*v*v=b*r*r := by grind
  grind

-- Direct quadratic growth: g is the Euclidean vector norm of the selected
-- nonnegative constraint values, v the normal displacement, r the full
-- displacement. The two last inequalities encode the radius selection.
theorem local_growth (b D C T r g v f : R)
    (hb : 0 < b) (hD : 0 ≤ D) (hC : 0 ≤ C) (hT : 0 ≤ T)
    (hr : 0 ≤ r) (hg : 0 ≤ g)
    (hn : b*v ≤ g+C*r*r)
    (hf : f ≥ b*g+(b/2)*r*r-(D/2)*r*v-(T/6)*r*r*r)
    (hrad1 : D*r ≤ b*b)
    (hrad2 : (D*C/2+b*T/6)*r ≤ b*b/4) :
    f ≥ (b/2)*g+(b/4)*r*r := by
  have hDr : 0 ≤ D*r := OrderedRing.mul_nonneg hD hr
  have hrr : 0 ≤ r*r := OrderedRing.mul_nonneg hr hr
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hn hDr
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hrad1 hg
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hrad2 hrr
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left hf (show 0 ≤ b by grind)
  have he : b*f ≥ b*((b/2)*g+(b/4)*r*r) := by grind
  by_cases h : f ≥ (b/2)*g+(b/4)*r*r
  · exact h
  · have h' : f < (b/2)*g+(b/4)*r*r := by grind
    have h'' := OrderedRing.mul_lt_mul_of_pos_left h' hb
    grind

-- A zero in this uniform radius must be the same point.
theorem positive_off_zero (b r g f : R) (hb : 0 < b) (hr : 0 < r)
    (hg : 0 ≤ g) (hf : f ≥ (b/2)*g+(b/4)*r*r) : 0 < f := by
  have h1 : 0 < b/4 := by grind
  have h2 := OrderedRing.mul_pos (OrderedRing.mul_pos h1 hr) hr
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ b/2 by grind) hg
  grind

-- The triangular coordinate map q=(P(t), y-Y(t)) has a nonsingular
-- linearization when P'(t) is nonzero. This is the exact scalar elimination
-- step, for an arbitrary number of remaining coordinates.
theorem triangular_kernel (p a : R) (h : p ≠ 0) (h0 : p*a=0)
    (rows : List (R × R)) (hrows : ∀ w ∈ rows, w.1-w.2*a=0) :
    a=0 ∧ ∀ w ∈ rows, w.1=0 := by
  have ha : a=0 := by grind
  refine ⟨ha, ?_⟩
  intro w hw
  have hh := hrows w hw
  grind

-- Coordinatewise product/first derivative. We only need first jets for
-- proving the divisibility of the constant and linear-in-y coefficients.
structure J1 (R : Type) where
  val : R
  der : R

def jm (p q : J1 R) : J1 R := ⟨p.val*q.val,p.der*q.val+p.val*q.der⟩
def one : J1 R := ⟨1,0⟩
def lin (x t : R) : J1 R := ⟨x-t,1⟩
def jp (x : R) : List R → J1 R
  | [] => one
  | t::ts => jm (lin x t) (jp x ts)

theorem jp_nonzero (x : R) (ts : List R) (h : ∀ t ∈ ts, x ≠ t) :
    (jp x ts).val ≠ 0 := by
  induction ts with
  | nil => simp [jp,one]; grind
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs := ih (fun s hs => h s (by simp [hs]))
    simp [jp,jm,lin]
    grind

theorem simple_root_jet (x : R) (ts : List R) (h : ∀ t ∈ ts, x ≠ t) :
    (jp x (x::ts)).val=0 ∧ (jp x (x::ts)).der ≠ 0 := by
  have hv := jp_nonzero x ts h
  simp [jp,jm,lin]
  grind

-- When a factor has a simple zero, a double zero of the product forces
-- the quotient also to vanish there, so a second division is possible.
theorem double_root_quotient (p q : J1 R)
    (hp : p.val=0) (hd : p.der ≠ 0) (h : (jm p q).der=0) : q.val=0 := by
  simp [jm,hp] at h
  grind

-- Dividing out a factor nonzero at another node preserves both zero jets.
theorem preserve_double_root (p q : J1 R) (hp : p.val ≠ 0)
    (h0 : (jm p q).val=0) (h1 : (jm p q).der=0) : q.val=0 ∧ q.der=0 := by
  simp [jm] at h0 h1
  grind

-- An actual univariate coefficient-list model, with synthetic division.
-- The quotient is explicit and is defined even if the input has leading
-- zero coefficients. Both value and derivative identities are checked.
def ev (x : R) : List R → R
  | [] => 0
  | a::as => a+x*ev x as

def dv (x : R) : List R → R
  | [] => 0
  | _::as => ev x as+x*dv x as

def quotAt (t : R) : List R → List R
  | [] => []
  | _::as => ev t as :: quotAt t as

theorem synthetic_value (t x : R) (p : List R) :
    ev x p=ev t p+(x-t)*ev x (quotAt t p) := by
  induction p with
  | nil => simp [ev,quotAt]; grind
  | cons a ps ih =>
    simp only [ev,quotAt]
    grind

theorem synthetic_derivative (t x : R) (p : List R) :
    dv x p=ev x (quotAt t p)+(x-t)*dv x (quotAt t p) := by
  induction p with
  | nil => simp [ev,dv,quotAt]; grind
  | cons a ps ih =>
    have he := synthetic_value t x ps
    simp only [dv,ev,quotAt]
    grind

theorem synthetic_double (t x : R) (p : List R)
    (h0 : ev t p=0) (h1 : dv t p=0) :
    ev x p=(x-t)*(x-t)*ev x (quotAt t (quotAt t p)) := by
  have hq := synthetic_derivative t t p
  have hq0 : ev t (quotAt t p)=0 := by grind
  have ha := synthetic_value t x p
  have hb := synthetic_value t x (quotAt t p)
  grind

theorem preserve_value_at_distinct (t x : R) (p : List R)
    (htx : x ≠ t) (ht : ev t p=0) (hx : ev x p=0) :
    ev x (quotAt t p)=0 := by
  have h := synthetic_value t x p
  grind

theorem preserve_jet_at_distinct (t x : R) (p : List R)
    (htx : x ≠ t) (ht : ev t p=0) (hx : ev x p=0) (hd : dv x p=0) :
    ev x (quotAt t p)=0 ∧ dv x (quotAt t p)=0 := by
  have hv := preserve_value_at_distinct t x p htx ht hx
  have h := synthetic_derivative t x p
  refine ⟨hv, ?_⟩
  grind

def prodRoots (x : R) : List R → R
  | [] => 1
  | t::ts => (x-t)*prodRoots x ts

def quotAll (p : List R) : List R → List R
  | [] => p
  | t::ts => quotAll (quotAt t p) ts

def quotAllDouble (p : List R) : List R → List R
  | [] => p
  | t::ts => quotAllDouble (quotAt t (quotAt t p)) ts

-- All distinct prescribed simple roots divide the polynomial.
theorem all_simple_divide (x : R) (ts p : List R) (hn : ts.Nodup)
    (hz : ∀ t ∈ ts, ev t p=0) :
    ev x p=prodRoots x ts*ev x (quotAll p ts) := by
  induction ts generalizing p with
  | nil => simp [prodRoots,quotAll]; grind
  | cons t ts ih =>
    have ht := hz t (by simp)
    have hnot : t ∉ ts := (List.nodup_cons.mp hn).1
    have hnt : ts.Nodup := (List.nodup_cons.mp hn).2
    have hzq : ∀ s ∈ ts, ev s (quotAt t p)=0 := by
      intro s hs
      have hd : s ≠ t := by
        intro he; subst s; exact hnot hs
      exact preserve_value_at_distinct t s p hd ht (hz s (by simp [hs]))
    have he := ih (quotAt t p) hnt hzq
    have h := synthetic_value t x p
    simp only [prodRoots,quotAll]
    grind

-- All distinct prescribed double roots divide the polynomial with their
-- full multiplicities, not merely pointwise at a bounded test set.
theorem all_double_divide (x : R) (ts p : List R) (hn : ts.Nodup)
    (hz : ∀ t ∈ ts, ev t p=0 ∧ dv t p=0) :
    ev x p=prodRoots x ts*prodRoots x ts*ev x (quotAllDouble p ts) := by
  induction ts generalizing p with
  | nil => simp [prodRoots,quotAllDouble]; grind
  | cons t ts ih =>
    have ht := hz t (by simp)
    have hnot : t ∉ ts := (List.nodup_cons.mp hn).1
    have hnt : ts.Nodup := (List.nodup_cons.mp hn).2
    have hdq := synthetic_derivative t t p
    have htq : ev t (quotAt t p)=0 := by grind
    have hzq : ∀ s ∈ ts, ev s (quotAt t (quotAt t p))=0 ∧ dv s (quotAt t (quotAt t p))=0 := by
      intro s hs
      have hd : s ≠ t := by
        intro he; subst s; exact hnot hs
      have hs0 := hz s (by simp [hs])
      have hs1 := preserve_jet_at_distinct t s p hd ht.1 hs0.1 hs0.2
      exact preserve_jet_at_distinct t s (quotAt t p) hd htq hs1.1 hs1.2
    have he := ih (quotAt t (quotAt t p)) hnt hzq
    have h := synthetic_double t x p ht.1 ht.2
    simp only [prodRoots,quotAllDouble]
    grind

-- Evaluation of p^T H p for the small Gram representation in one transverse
-- coordinate. The general identity sums exactly these terms (one for each
-- linear term); all remaining terms are quadratic in the transverse variables.
theorem mixed_gram (P B w : R) : P*(B/2)*w+w*(B/2)*P=P*B*w := by grind

-- Invertibility of the saddle-point KKT Jacobian: if the tangent Hessian
-- form is positive on every nonzero tangent vector, a kernel vector is zero.
-- The analytic bridge establishes the dot-product equalities and injectivity.
theorem kkt_kernel_scalar (h : R) (uZero : Prop)
    (hpos : ¬uZero → 0 < h) (hzero : h=0) : uZero := by
  by_cases hu : uZero
  · exact hu
  · have := hpos hu
    grind

#print axioms tangent_normal
#print axioms local_growth
#print axioms positive_off_zero
#print axioms triangular_kernel
#print axioms jp_nonzero
#print axioms simple_root_jet
#print axioms double_root_quotient
#print axioms preserve_double_root
#print axioms synthetic_value
#print axioms synthetic_derivative
#print axioms synthetic_double
#print axioms preserve_value_at_distinct
#print axioms preserve_jet_at_distinct
#print axioms all_simple_divide
#print axioms all_double_divide
#print axioms mixed_gram
#print axioms kkt_kernel_scalar
end BHCSeparation40
