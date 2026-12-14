import Lean

/-! Arbitrary-length quaternion word obstruction, over any infinite field.
The real-to-complex polynomial identity and source operations are supplied in
accompanying mathematical proof. This file checks the rank-one cone proof,
including simultaneous nonvanishing of every contraction, without assuming
algebraic independence or any unproved polynomial-ring lemma. -/
namespace QuaternionWords115
open Lean.Grind
set_option linter.unusedSectionVars false
variable {K : Type} [Field K]

structure V (K : Type) where
  x : K
  y : K
structure M (K : Type) where
  a : K
  b : K
  c : K
  d : K

@[ext] theorem V.ext' {v w : V K} (h1 : v.x = w.x) (h2 : v.y = w.y) : v = w := by
  cases v; cases w; simp_all
@[ext] theorem M.ext' {v w : M K} (h1 : v.a = w.a) (h2 : v.b = w.b)
    (h3 : v.c = w.c) (h4 : v.d = w.d) : v = w := by
  cases v; cases w; simp_all

def zeroV : V K := ⟨0,0⟩
def zeroM : M K := ⟨0,0,0,0⟩
def idM : M K := ⟨1,0,0,1⟩
def perp (v : V K) : V K := ⟨-v.y,v.x⟩
def chart (t : K) : V K := ⟨1,t⟩
def dot (v w : V K) : K := v.x*w.x+v.y*w.y
def scale (s : K) (v : V K) : V K := ⟨s*v.x,s*v.y⟩
def outer (v w : V K) : M K := ⟨v.x*w.x,v.x*w.y,v.y*w.x,v.y*w.y⟩
def mv (A : M K) (v : V K) : V K := ⟨A.a*v.x+A.b*v.y,A.c*v.x+A.d*v.y⟩
def tr (A : M K) : M K := ⟨A.a,A.c,A.b,A.d⟩
def mm (A B : M K) : M K := ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def adj (A : M K) : M K := ⟨A.d,-A.b,-A.c,A.a⟩
def det (A : M K) : K := A.a*A.d-A.b*A.c
def scalar (A : M K) : Prop := A.b = 0 ∧ A.c = 0 ∧ A.a = A.d

theorem one_ne_zero : (1:K) ≠ 0 := Ne.symm Field.zero_ne_one

theorem product_ne_zero {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) : x*y ≠ 0 := by
  intro h
  cases Field.of_mul_eq_zero h with
  | inl h => exact hx h
  | inr h => exact hy h

theorem adj_outer (u v : V K) : adj (outer u v) = outer (perp v) (perp u) := by
  ext <;> simp [adj,outer,perp] <;> grind

theorem left_outer (A : M K) (u v : V K) : mm A (outer u v) = outer (mv A u) v := by
  ext <;> simp [mm,outer,mv] <;> grind

theorem right_outer (A : M K) (u v : V K) : mm (outer u v) A = outer u (mv (tr A) v) := by
  ext <;> simp [mm,outer,mv,tr] <;> grind

theorem middle_outer (A : M K) (u v w z : V K) :
    mm (mm (outer u v) A) (outer w z) = outer u (scale (dot v (mv A w)) z) := by
  ext <;> simp [mm,outer,mv,dot,scale] <;> grind

theorem mm_assoc (A B C : M K) : mm (mm A B) C = mm A (mm B C) := by
  ext <;> simp [mm] <;> grind

theorem adj_mv (A : M K) (v : V K) : mv (adj A) (mv A v) = scale (det A) v := by
  ext <;> simp [mv,adj,scale,det] <;> grind

theorem mv_zero (A : M K) : mv A zeroV = zeroV := by
  ext <;> simp [mv,zeroV] <;> grind

theorem scale_ne_zero (s : K) (v : V K) (hs : s ≠ 0) (hv : v ≠ zeroV) : scale s v ≠ zeroV := by
  intro h
  apply hv
  have h1 := congrArg V.x h
  have h2 := congrArg V.y h
  simp [scale,zeroV] at h1 h2
  apply V.ext'
  · cases Field.of_mul_eq_zero h1 with
    | inl h => exact False.elim (hs h)
    | inr h => exact h
  · cases Field.of_mul_eq_zero h2 with
    | inl h => exact False.elim (hs h)
    | inr h => exact h

theorem mv_ne_zero (A : M K) (v : V K) (hA : det A ≠ 0) (hv : v ≠ zeroV) : mv A v ≠ zeroV := by
  intro h
  have hh := adj_mv A v
  rw [h,mv_zero] at hh
  exact scale_ne_zero _ _ hA hv hh.symm

theorem det_tr (A : M K) : det (tr A) = det A := by simp [det,tr]; grind

theorem chart_ne_zero (t : K) : chart t ≠ zeroV := by
  intro h
  exact one_ne_zero (congrArg V.x h)

theorem perp_chart_ne_zero (t : K) : perp (chart t) ≠ zeroV := by
  intro h
  exact one_ne_zero (congrArg V.y h)

theorem outer_ne_zero (u v : V K) (hu : u ≠ zeroV) (hv : v ≠ zeroV) : outer u v ≠ zeroM := by
  intro h
  have hvx := congrArg M.a h
  have hvy := congrArg M.b h
  have hux := congrArg M.c h
  have huy := congrArg M.d h
  simp [outer,zeroM] at hvx hvy hux huy
  by_cases hx : u.x = 0
  · have hy : u.y ≠ 0 := by intro hh; exact hu (V.ext' hx hh)
    apply hv
    apply V.ext'
    · exact (Field.of_mul_eq_zero hux).resolve_left hy
    · exact (Field.of_mul_eq_zero huy).resolve_left hy
  · apply hv
    apply V.ext'
    · exact (Field.of_mul_eq_zero hvx).resolve_left hx
    · exact (Field.of_mul_eq_zero hvy).resolve_left hx

-- A predicate holding away from a finite (possibly empty) list.
def Cofinite (p : K → Prop) : Prop := ∃ xs : List K, ∀ x, x ∉ xs → p x

theorem cof_all (p : K → Prop) (h : ∀ x, p x) : Cofinite p := ⟨[], fun x _ => h x⟩
theorem cof_mono {p q : K → Prop} (hp : Cofinite p) (h : ∀ x, p x → q x) : Cofinite q := by
  obtain ⟨xs,hxs⟩ := hp
  exact ⟨xs,fun x hx => h x (hxs x hx)⟩
theorem cof_and {p q : K → Prop} (hp : Cofinite p) (hq : Cofinite q) : Cofinite (fun x => p x ∧ q x) := by
  obtain ⟨xs,hxs⟩ := hp
  obtain ⟨ys,hys⟩ := hq
  refine ⟨xs++ys,?_⟩
  intro x hx
  simp only [List.mem_append,_root_.not_or] at hx
  exact ⟨hxs x hx.1,hys x hx.2⟩
theorem cof_exists (infinite : ∀ xs : List K, ∃ x, x ∉ xs) {p : K → Prop} (hp : Cofinite p) : ∃ x, p x := by
  obtain ⟨xs,hxs⟩ := hp
  obtain ⟨x,hx⟩ := infinite xs
  exact ⟨x,hxs x hx⟩

theorem linear_nonzero (a b : K) (h : a ≠ 0 ∨ b ≠ 0) : Cofinite (fun x => a*x+b ≠ 0) := by
  by_cases ha : a = 0
  · have hb := h.resolve_left (by simp [ha])
    apply cof_all
    intro x
    simpa [ha,Semiring.zero_mul,Semiring.add_comm,Semiring.add_zero] using hb
  · refine ⟨[-b*a⁻¹],?_⟩
    intro x hx hz
    have hi := Field.mul_inv_cancel ha
    have hxeq : x = -b*a⁻¹ := by
      have hh := congrArg (fun t => t*a⁻¹) hz
      grind
    exact hx (by simp [hxeq])

theorem quadratic_nonzero (a b c : K) (h : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    Cofinite (fun x => a*x*x+b*x+c ≠ 0) := by
  by_cases ha : a = 0
  · have hb := h.resolve_left (by simp [ha])
    have hh := linear_nonzero b c hb
    apply cof_mono hh
    intro x hx
    simpa [ha,Semiring.zero_mul,Semiring.add_comm,Semiring.add_zero] using hx
  · classical
    by_cases hr : ∃ r, a*r*r+b*r+c = 0
    · obtain ⟨r,hr⟩ := hr
      have hf := linear_nonzero a (a*r+b) (Or.inl ha)
      have hn : Cofinite (fun x => x-r ≠ 0) := by
        refine ⟨[r],?_⟩
        intro x hx hz
        have : x = r := by grind
        exact hx (by simp [this])
      apply cof_mono (cof_and hn hf)
      intro x hx
      have fact : a*x*x+b*x+c = (x-r)*(a*x+(a*r+b)) := by grind
      rw [fact]
      exact product_ne_zero hx.1 hx.2
    · exact cof_all _ (fun x hx => hr ⟨x,hx⟩)

-- Bool true is X, Bool false is adj(X).
def L (s : Bool) (u v : V K) : V K := if s then u else perp v
def R (s : Bool) (u v : V K) : V K := if s then v else perp u
def letter (s : Bool) (X : M K) : M K := if s then X else adj X

theorem letter_outer (s : Bool) (u v : V K) : letter s (outer u v) = outer (L s u v) (R s u v) := by
  cases s <;> simp [letter,L,R,adj_outer]

def contraction (s t : Bool) (A : M K) (u v : V K) : K := dot (R s u v) (mv A (L t u v))

theorem mixed_plus_minus (A : M K) (v : V K) :
    dot v (mv A (perp v)) = -A.c*v.y*v.y+(A.d-A.a)*v.y*v.x+A.b*v.x*v.x := by
  simp [dot,mv,perp]; grind

theorem mixed_minus_plus (A : M K) (u : V K) :
    dot (perp u) (mv A u) = -A.b*u.y*u.y+(A.d-A.a)*u.y*u.x+A.c*u.x*u.x := by
  simp [dot,mv,perp]; grind

theorem mixed_plus_minus_cof (A : M K) (h : ¬ scalar A) :
    Cofinite (fun t => dot (chart t) (mv A (perp (chart t))) ≠ 0) := by
  have hcoeff : -A.c ≠ 0 ∨ A.d-A.a ≠ 0 ∨ A.b ≠ 0 := by
    apply Classical.byContradiction; intro hn
    simp only [_root_.not_or,Lean.Grind.not_not] at hn
    apply h
    unfold scalar
    grind
  apply cof_mono (quadratic_nonzero _ _ _ hcoeff)
  intro t ht
  rw [mixed_plus_minus]
  simpa [chart,Semiring.mul_one] using ht

theorem mixed_minus_plus_cof (A : M K) (h : ¬ scalar A) :
    Cofinite (fun t => dot (perp (chart t)) (mv A (chart t)) ≠ 0) := by
  have hcoeff : -A.b ≠ 0 ∨ A.d-A.a ≠ 0 ∨ A.c ≠ 0 := by
    apply Classical.byContradiction; intro hn
    simp only [_root_.not_or,Lean.Grind.not_not] at hn
    apply h
    unfold scalar
    grind
  apply cof_mono (quadratic_nonzero _ _ _ hcoeff)
  intro t ht
  rw [mixed_minus_plus]
  simpa [chart,Semiring.mul_one] using ht

theorem linear_dot_chart (v : V K) (hv : v ≠ zeroV) : Cofinite (fun t => dot (chart t) v ≠ 0) := by
  have hcoeff : v.y ≠ 0 ∨ v.x ≠ 0 := by
    apply Classical.byContradiction; intro h
    simp only [_root_.not_or,Lean.Grind.not_not] at h
    exact hv (V.ext' h.2 h.1)
  apply cof_mono (linear_nonzero _ _ hcoeff)
  intro t ht hz
  apply ht
  simp [dot,chart] at hz
  grind

theorem linear_perp_chart (v : V K) (hv : v ≠ zeroV) : Cofinite (fun t => dot v (perp (chart t)) ≠ 0) := by
  have hcoeff : -v.x ≠ 0 ∨ v.y ≠ 0 := by
    apply Classical.byContradiction; intro h
    simp only [_root_.not_or,Lean.Grind.not_not] at h
    apply hv
    apply V.ext' <;> simp [zeroV] <;> grind
  apply cof_mono (linear_nonzero _ _ hcoeff)
  intro t ht hz
  apply ht
  simp [dot,chart,perp] at hz
  grind

theorem dot_mv_transpose (u v : V K) (A : M K) : dot u (mv A v) = dot (mv (tr A) u) v := by
  simp [dot,mv,tr]; grind

theorem contraction_cof (s t : Bool) (A : M K) (hA : det A ≠ 0)
    (h : s ≠ t → ¬ scalar A) :
    Cofinite (fun x => Cofinite (fun y => contraction s t A (chart x) (chart y) ≠ 0)) := by
  cases s <;> cases t
  · -- --
    apply cof_all
    intro x
    have hnon := mv_ne_zero (tr A) (perp (chart x)) (by rwa [det_tr]) (perp_chart_ne_zero x)
    apply cof_mono (linear_perp_chart _ hnon)
    intro y hy
    simpa [contraction,L,R,dot_mv_transpose] using hy
  · -- -+
    apply cof_mono (mixed_minus_plus_cof A (h (by decide)))
    intro x hx
    apply cof_all
    intro y
    simpa [contraction,L,R] using hx
  · -- +-
    apply cof_all
    intro x
    simpa [contraction,L,R] using mixed_plus_minus_cof A (h (by decide))
  · -- ++
    apply cof_all
    intro x
    have hnon := mv_ne_zero A (chart x) hA (chart_ne_zero x)
    simpa [contraction,L,R] using linear_dot_chart _ hnon

inductive Word (K : Type) where
  | last : Bool → M K → Word K
  | next : Bool → M K → Word K → Word K

def first : Word K → Bool
  | .last s _ => s
  | .next s _ _ => s

def eval (X : M K) : Word K → M K
  | .last s A => mm (letter s X) A
  | .next s A w => mm (mm (letter s X) A) (eval X w)

def reduced : Word K → Prop
  | .last _ A => det A ≠ 0
  | .next s A w => det A ≠ 0 ∧ (s ≠ first w → ¬ scalar A) ∧ reduced w

def good (u v : V K) : Word K → Prop
  | .last _ _ => True
  | .next s A w => contraction s (first w) A u v ≠ 0 ∧ good u v w

def tailrow (u v : V K) : Word K → V K
  | .last s A => mv (tr A) (R s u v)
  | .next s A w => scale (contraction s (first w) A u v) (tailrow u v w)

theorem cone_factor (u v : V K) (w : Word K) :
    eval (outer u v) w = outer (L (first w) u v) (tailrow u v w) := by
  induction w with
  | last s A => simp [eval,first,tailrow,letter_outer,right_outer]
  | next s A w ih => simp [eval,first,tailrow,letter_outer,ih,middle_outer,contraction]

theorem good_cof (w : Word K) (h : reduced w) :
    Cofinite (fun x => Cofinite (fun y => good (chart x) (chart y) w)) := by
  induction w with
  | last s A => exact cof_all _ (fun _ => cof_all _ (fun _ => True.intro))
  | next s A w ih =>
    obtain ⟨hA,hs,hw⟩ := h
    have hc := contraction_cof s (first w) A hA hs
    have hg := ih hw
    apply cof_mono (cof_and hc hg)
    intro x hx
    exact cof_and hx.1 hx.2

theorem L_chart_nonzero (s : Bool) (x y : K) : L s (chart x) (chart y) ≠ zeroV := by
  cases s <;> simp [L,chart_ne_zero,perp_chart_ne_zero]

theorem R_chart_nonzero (s : Bool) (x y : K) : R s (chart x) (chart y) ≠ zeroV := by
  cases s <;> simp [R,chart_ne_zero,perp_chart_ne_zero]

theorem tail_nonzero (w : Word K) (x y : K) (h : reduced w) (hg : good (chart x) (chart y) w) :
    tailrow (chart x) (chart y) w ≠ zeroV := by
  induction w with
  | last s A =>
    exact mv_ne_zero _ _ (by simpa [det_tr,reduced] using h) (R_chart_nonzero s x y)
  | next s A w ih =>
    exact scale_ne_zero _ _ hg.1 (ih h.2.2 hg.2)

-- This is the arbitrary-length primitivity theorem. No bound on w.
theorem reduced_word_nonzero_on_cone (infinite : ∀ xs : List K, ∃ x, x ∉ xs)
    (A : M K) (hA : det A ≠ 0) (w : Word K) (hw : reduced w) :
    ∃ x y : K, mm A (eval (outer (chart x) (chart y)) w) ≠ zeroM := by
  obtain ⟨x,hx⟩ := cof_exists infinite (good_cof w hw)
  obtain ⟨y,hy⟩ := cof_exists infinite hx
  refine ⟨x,y,?_⟩
  rw [cone_factor,left_outer]
  exact outer_ne_zero _ _ (mv_ne_zero _ _ hA (L_chart_nonzero _ _ _)) (tail_nonzero w x y hw hy)

def cubic (X : M K) : M K := ⟨X.a^3,X.b*X.a*X.d,X.c*X.a*X.d,X.d^3⟩
def e1 : V K := ⟨1,0⟩
def e2 : V K := ⟨0,1⟩
def ones : V K := ⟨1,1⟩
def E11 : M K := ⟨1,0,0,0⟩
def E22 : M K := ⟨0,0,0,1⟩

theorem four_witnesses : cubic (outer (ones : V K) e1) = E11 ∧
    cubic (outer (ones : V K) e2) = E22 ∧
    cubic (outer (e1 : V K) ones) = E11 ∧
    cubic (outer (e2 : V K) ones) = E22 := by
  simp [cubic,outer,ones,e1,e2,E11,E22]
  grind

theorem no_common_left (l r s : V K) (h1 : outer l r = E11) (h2 : outer l s = E22) : False := by
  have h11 := congrArg M.a h1
  have h21 := congrArg M.c h1
  have h12 := congrArg M.b h2
  have h22 := congrArg M.d h2
  simp [outer,E11,E22] at h11 h21 h12 h22
  have hzero : (1:K) = 0 := by grind
  exact one_ne_zero hzero

-- Stronger than length three: no nonempty word at all can equal this
-- cone matrix. This part does not even need reducedness or invertibility.
theorem no_word_on_cone (A : M K) (w : Word K) :
    ¬ (∀ u v : V K, mm A (eval (outer u v) w) = cubic (outer u v)) := by
  intro h
  have hw := four_witnesses (K:=K)
  cases hs : first w
  · have h1 := h e1 ones
    have h2 := h e2 ones
    rw [cone_factor,left_outer,hs] at h1 h2
    simp only [L,Bool.false_eq_true,ite_false] at h1 h2
    rw [hw.2.2.1] at h1
    rw [hw.2.2.2] at h2
    exact no_common_left _ _ _ h1 h2
  · have h1 := h ones e1
    have h2 := h ones e2
    rw [cone_factor,left_outer,hs] at h1 h2
    simp only [L,ite_true] at h1 h2
    rw [hw.1] at h1
    rw [hw.2.1] at h2
    exact no_common_left _ _ _ h1 h2

#print axioms reduced_word_nonzero_on_cone
#print axioms no_word_on_cone
#print axioms good_cof
#print axioms cone_factor
#print axioms four_witnesses
#print axioms quadratic_nonzero
end QuaternionWords115
