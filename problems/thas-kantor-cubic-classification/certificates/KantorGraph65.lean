import Lean
open Lean.Grind

/-! Literal eight-coordinate graph geometry and the all-field Thas–Kantor
noncollinearity theorem. No finite-field size, cubic classification, or
projective counting theorem is assumed in the main certificate. -/
namespace KantorGraph65

structure V3 (K : Type) where
  x : K
  y : K
  z : K
  deriving DecidableEq

structure V8 (K : Type) where
  s : K
  u : V3 K
  v : V3 K
  t : K
  deriving DecidableEq

section FiniteEnumeration

/-- Finite enumeration data, kept explicit to avoid importing an unaudited
finite-field library or taking injectivity/surjectivity as an axiom. -/
structure Enumeration (K : Type) where
  values : List K
  nodup : values.Nodup
  complete : ∀ x : K, x∈values

theorem finite_injective_surjective {K : Type} (E : Enumeration K)
    (f : K → K) (hf : Function.Injective f) : Function.Surjective f := by
  intro y
  apply Classical.byContradiction
  intro hnone
  have hy : y∉E.values.map f := by
    intro hmem
    have ⟨x,_,he⟩ := List.mem_map.1 hmem
    exact hnone ⟨x,he⟩
  have hn : (E.values.map f).Nodup := by
    apply List.Pairwise.map f _ E.nodup
    intro a b hab he
    exact hab (hf he)
  have hc : (y::E.values.map f).Nodup := List.nodup_cons.2 ⟨hy,hn⟩
  have hs : y::E.values.map f ⊆ E.values := by
    intro z _
    exact E.complete z
  have hlen := hc.length_le_of_subset hs
  simp only [List.length_cons,List.length_map] at hlen
  omega

def productList {A B : Type} (xs : List A) (ys : List B) : List (A×B) :=
  xs.flatMap (fun x => ys.map (fun y => (x,y)))

theorem productList_nodup {A B : Type} (xs : List A) (ys : List B)
    (hx : xs.Nodup) (hy : ys.Nodup) : (productList xs ys).Nodup := by
  unfold productList
  apply List.pairwise_flatMap.2
  constructor
  · intro x _
    apply List.Pairwise.map (fun y => (x,y)) _ hy
    intro a b hab he
    exact hab (congrArg Prod.snd he)
  · apply List.Pairwise.imp _ hx
    intro a b hab x hxmem y hymem he
    have ⟨v,_,hv⟩ := List.mem_map.1 hxmem
    have ⟨w,_,hw⟩ := List.mem_map.1 hymem
    have hab' : a=b := by
      have he' := congrArg Prod.fst he
      rw [←hv,←hw] at he'
      exact he'
    exact hab hab'

theorem productList_length {A B : Type} (xs : List A) (ys : List B) :
    (productList xs ys).length=xs.length*ys.length := by
  induction xs with
  | nil => simp [productList]
  | cons x xs ih =>
    simp only [productList,List.flatMap_cons,List.length_append,List.length_map,
      List.length_cons] at *
    simp only [Nat.add_mul,Nat.one_mul]
    omega

def triples {K : Type} (xs : List K) : List (V3 K) :=
  (productList xs (productList xs xs)).map (fun p => ⟨p.1,p.2.1,p.2.2⟩)

def graphLabels {K : Type} (xs : List K) : List (Option (V3 K)) :=
  none::(triples xs).map some

theorem graphLabels_length {K : Type} (xs : List K) :
    (graphLabels xs).length=xs.length^3+1 := by
  simp only [graphLabels,triples,List.length_cons,List.length_map,productList_length]
  simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.mul_assoc]

theorem graphLabels_nodup {K : Type} (xs : List K) (hx : xs.Nodup) :
    (graphLabels xs).Nodup := by
  have ht : (triples xs).Nodup := by
    unfold triples
    apply List.Pairwise.map _ _ (productList_nodup xs (productList xs xs) hx
      (productList_nodup xs xs hx hx))
    intro a b hab he
    have h1 := congrArg V3.x he
    have h2 := congrArg V3.y he
    have h3 := congrArg V3.z he
    apply hab
    cases a with | mk ax ayz =>
    cases b with | mk bx byz =>
    cases ayz; cases byz
    simp only [Prod.mk.injEq]
    exact ⟨h1,h2,h3⟩
  apply List.nodup_cons.2
  constructor
  · intro hm
    have ⟨_,_,he⟩ := List.mem_map.1 hm
    cases he
  · exact List.Pairwise.map some (fun _ _ h e => h (Option.some.inj e)) ht

theorem graphLabels_complete {K : Type} (E : Enumeration K) :
    ∀ a : Option (V3 K), a∈graphLabels E.values := by
  intro a
  cases a with
  | none => exact List.mem_cons_self
  | some u =>
    apply List.mem_cons_of_mem
    apply List.mem_map.2
    refine ⟨u,?_,rfl⟩
    unfold triples
    apply List.mem_map.2
    refine ⟨(u.x,(u.y,u.z)),?_,?_⟩
    · unfold productList
      apply List.mem_flatMap.2
      refine ⟨u.x,E.complete u.x,?_⟩
      apply List.mem_map.2
      refine ⟨(u.y,u.z),?_,rfl⟩
      apply List.mem_flatMap.2
      refine ⟨u.y,E.complete u.y,?_⟩
      exact List.mem_map.2 ⟨u.z,E.complete u.z,rfl⟩
    · cases u; rfl

end FiniteEnumeration

section Ring
variable {K : Type} [CommRing K]

def zero3 : V3 K := ⟨0,0,0⟩
def add3 (u v : V3 K) : V3 K := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def sub3 (u v : V3 K) : V3 K := ⟨u.x-v.x,u.y-v.y,u.z-v.z⟩
def scale3 (a : K) (u : V3 K) : V3 K := ⟨a*u.x,a*u.y,a*u.z⟩
def dot (u v : V3 K) : K := u.x*v.x+u.y*v.y+u.z*v.z

def zero8 : V8 K := ⟨0,zero3,zero3,0⟩
def add8 (p q : V8 K) : V8 K :=
  ⟨p.s+q.s,add3 p.u q.u,add3 p.v q.v,p.t+q.t⟩
def scale8 (a : K) (p : V8 K) : V8 K :=
  ⟨a*p.s,scale3 a p.u,scale3 a p.v,a*p.t⟩

/-- The actual hyperbolic quadratic form in the source coordinates. -/
def quad (p : V8 K) : K := p.s*p.t+dot p.u p.v
/-- Its polar form; this is also proved to be Q(p+q)-Q(p)-Q(q). -/
def polar (p q : V8 K) : K := p.s*q.t+q.s*p.t+dot p.u q.v+dot q.u p.v

def graph (F : V3 K → V3 K) (u : V3 K) : V8 K := ⟨1,u,F u,-dot u (F u)⟩
def infinity : V8 K := ⟨0,zero3,zero3,1⟩

def graphPoint (F : V3 K → V3 K) : Option (V3 K) → V8 K
  | none => infinity
  | some u => graph F u

def secantKernel (F : V3 K → V3 K) (u d : V3 K) : K :=
  dot d (sub3 (F (add3 u d)) (F u))

/-- The projective line spanned by representatives p,q is totally singular
exactly when every linear combination has Q=0. -/
def totallySingularSpan (p q : V8 K) : Prop :=
  ∀ a b : K, quad (add8 (scale8 a p) (scale8 b q))=0

/-- Explicit representatives are singular and pairwise noncollinear.
For finite K these are q^3+1 graph representatives, including infinity.
No ovoid cardinality or maximal-generator theorem is built into this definition. -/
def graphGeometry (F : V3 K → V3 K) : Prop :=
  (∀ a, quad (graphPoint F a)=0 ∧ graphPoint F a≠zero8) ∧
  (∀ a b, a≠b → ¬totallySingularSpan (graphPoint F a) (graphPoint F b))

theorem polar_is_polarization (p q : V8 K) :
    polar p q = quad (add8 p q)-quad p-quad q := by
  cases p with | mk ps pu pv pt =>
  cases q with | mk qs qu qv qt =>
  cases pu; cases pv; cases qu; cases qv
  unfold polar quad add8 add3 dot; grind

theorem quad_linear_combination (p q : V8 K) (a b : K) :
    quad (add8 (scale8 a p) (scale8 b q)) =
      a^2*quad p+b^2*quad q+a*b*polar p q := by
  cases p with | mk ps pu pv pt =>
  cases q with | mk qs qu qv qt =>
  cases pu; cases pv; cases qu; cases qv
  unfold polar quad add8 scale8 scale3 add3 dot; grind

theorem span_iff_polar (p q : V8 K) (hp : quad p=0) (hq : quad q=0) :
    totallySingularSpan p q ↔ polar p q=0 := by
  constructor
  · intro h
    have hs := h 1 1
    rw [quad_linear_combination] at hs
    grind
  · intro h a b
    rw [quad_linear_combination]
    grind

theorem graph_singular (F : V3 K → V3 K) (u : V3 K) : quad (graph F u)=0 := by
  unfold graph quad; grind

theorem infinity_singular : quad (infinity (K:=K))=0 := by
  unfold quad infinity dot zero3; grind

theorem graph_infinity_pair (F : V3 K → V3 K) (u : V3 K) :
    polar (graph F u) infinity=1 ∧ polar infinity (graph F u)=1 := by
  unfold polar graph infinity zero3 dot; grind

theorem graph_pair (F : V3 K → V3 K) (u v : V3 K) :
    polar (graph F u) (graph F v) = -dot (sub3 u v) (sub3 (F u) (F v)) := by
  unfold polar graph sub3 dot; grind

theorem graph_step_pair (F : V3 K → V3 K) (u d : V3 K) :
    polar (graph F (add3 u d)) (graph F u) = -secantKernel F u d := by
  rw [graph_pair]
  unfold secantKernel sub3 add3 dot; grind

theorem sub3_eq_zero_iff (u v : V3 K) : sub3 u v=zero3 ↔ u=v := by
  cases u; cases v
  simp only [sub3,zero3,V3.mk.injEq]
  grind

theorem add_sub_cancel3 (u v : V3 K) : add3 v (sub3 u v)=u := by
  cases u; cases v
  simp only [add3,sub3,V3.mk.injEq]
  grind

end Ring

section Field
variable {K : Type} [Field K]

theorem graph_nonzero (F : V3 K → V3 K) (u : V3 K) : graph F u≠zero8 := by
  intro h
  have h1 := congrArg V8.s h
  have hz := Field.zero_ne_one (α:=K)
  simp only [graph,zero8] at h1
  exact hz h1.symm

theorem infinity_nonzero : infinity (K:=K)≠zero8 := by
  intro h
  have h1 := congrArg V8.t h
  have hz := Field.zero_ne_one (α:=K)
  simp only [infinity,zero8] at h1
  exact hz h1.symm

theorem exact_graph_criterion (F : V3 K → V3 K) :
    graphGeometry F ↔ (∀ u d, d≠zero3 → secantKernel F u d≠0) := by
  constructor
  · intro hg u d hd hk
    have hne : (some (add3 u d) : Option (V3 K))≠some u := by
      intro h
      have hs : add3 u d=u := Option.some.inj h
      have hzero : d=zero3 := by
        cases u; cases d
        simp only [add3,V3.mk.injEq] at hs
        simp only [zero3,V3.mk.injEq]
        grind
      exact hd hzero
    have hn := hg.2 (some (add3 u d)) (some u) hne
    apply hn
    apply (span_iff_polar _ _ (graph_singular _ _) (graph_singular _ _)).2
    rw [graph_step_pair]
    grind
  · intro hk
    constructor
    · intro a
      cases a with
      | none => exact ⟨infinity_singular,infinity_nonzero⟩
      | some u => exact ⟨graph_singular F u,graph_nonzero F u⟩
    · intro a b hab hs
      cases a with
      | none =>
        cases b with
        | none => exact hab rfl
        | some v =>
          have he := (span_iff_polar _ _ infinity_singular (graph_singular F v)).1 hs
          have h1 := (graph_infinity_pair F v).2
          exact Field.zero_ne_one (h1.symm.trans he).symm
      | some u =>
        cases b with
        | none =>
          have he := (span_iff_polar _ _ (graph_singular F u) infinity_singular).1 hs
          have h1 := (graph_infinity_pair F u).1
          exact Field.zero_ne_one (h1.symm.trans he).symm
        | some v =>
          have huv : u≠v := by intro h; exact hab (congrArg some h)
          have hd : sub3 u v≠zero3 := by
            intro h; exact huv ((sub3_eq_zero_iff u v).1 h)
          have hn := hk v (sub3 u v) hd
          have he := (span_iff_polar _ _ (graph_singular F u) (graph_singular F v)).1 hs
          have hp := graph_step_pair F v (sub3 u v)
          rw [add_sub_cancel3] at hp
          exact hn (by grind)

/-- A nonsquare includes the exclusion of zero, since 0=0². -/
def nonsquare (mu : K) : Prop := ∀ r : K, r^2≠mu

theorem nonsquare_ne_zero (mu : K) (h : nonsquare mu) : mu≠0 := by
  have h0 := h 0
  grind

theorem nonsquare_binary_anisotropic (mu x y : K) (h : nonsquare mu)
    (he : x^2-mu*y^2=0) : x=0 ∧ y=0 := by
  by_cases hy : y=0
  · have hx : x^2=0 := by grind
    exact ⟨Field.of_pow_eq_zero x 2 hx,hy⟩
  · have hi := Field.mul_inv_cancel hy
    have hn := h (x*y⁻¹)
    have heq : (x*y⁻¹)^2=mu := by grind
    exact False.elim (hn heq)

theorem nonsquare_inverse_anisotropic (mu l n : K) (h : nonsquare mu)
    (he : l^2-mu⁻¹*n^2=0) : l=0 ∧ n=0 := by
  have hm := nonsquare_ne_zero mu h
  have hi := Field.mul_inv_cancel hm
  by_cases hl : l=0
  · have hn : n^2=0 := by grind
    exact ⟨hl,Field.of_pow_eq_zero n 2 hn⟩
  · have hil := Field.mul_inv_cancel hl
    have hs := h (n*l⁻¹)
    have heq : (n*l⁻¹)^2=mu := by grind
    exact False.elim (hs heq)

/-- The nonzero-vector condition is preserved by a nonzero scalar. -/
theorem scale3_nonzero (a : K) (u : V3 K) (ha : a≠0) (hu : u≠zero3) :
    scale3 a u≠zero3 := by
  intro h
  have hi := Field.mul_inv_cancel ha
  have hx := congrArg V3.x h
  have hy := congrArg V3.y h
  have hz := congrArg V3.z h
  have he : u=zero3 := by
    cases u
    simp only [scale3,zero3] at hx hy hz
    simp only [zero3,V3.mk.injEq]
    grind
  exact hu he

/-- The precise affine-line formulation used in the classification proof. -/
theorem exact_line_injective_criterion (F : V3 K → V3 K) :
    (∀ u d, d≠zero3 → secantKernel F u d≠0) ↔
    (∀ u d, d≠zero3 → Function.Injective
      (fun t : K => dot d (F (add3 u (scale3 t d))))) := by
  constructor
  · intro hk u d hd t s hts
    apply Classical.byContradiction
    intro heq
    have hts0 : t-s≠0 := by grind
    have hdir := scale3_nonzero (t-s) d hts0 hd
    have hn := hk (add3 u (scale3 s d)) (scale3 (t-s) d) hdir
    have hbase : add3 (add3 u (scale3 s d)) (scale3 (t-s) d) =
        add3 u (scale3 t d) := by
      cases u; cases d
      simp only [add3,scale3,V3.mk.injEq]
      grind
    apply hn
    unfold secantKernel
    rw [hbase]
    unfold dot scale3 sub3 at *
    grind
  · intro hl u d hd hz
    have hinj := hl u d hd
    have h1 : add3 u (scale3 1 d)=add3 u d := by
      cases u; cases d
      simp only [add3,scale3,V3.mk.injEq]
      grind
    have h0 : add3 u (scale3 0 d)=u := by
      cases u; cases d
      simp only [add3,scale3,V3.mk.injEq]
      grind
    have he : dot d (F (add3 u (scale3 1 d)))=
        dot d (F (add3 u (scale3 0 d))) := by
      rw [h1,h0]
      unfold secantKernel dot sub3 at hz
      unfold dot
      grind
    have hone := hinj he
    exact Field.zero_ne_one hone.symm

/-- Literal representatives of distinct labels represent distinct projective
points: no scalar multiple identifies them. -/
theorem graph_projective_distinct (F : V3 K → V3 K)
    (h : graphGeometry F) (a b : Option (V3 K)) (hab : a≠b)
    (r : K) : graphPoint F a≠scale8 r (graphPoint F b) := by
  intro he
  have hp := (h.1 a).1
  have hq := (h.1 b).1
  have hn := h.2 a b hab
  apply hn
  apply (span_iff_polar _ _ hp hq).2
  rw [he]
  generalize graphPoint F b=q at *
  cases q with | mk qs qu qv qt =>
  cases qu; cases qv
  simp only [polar,scale8,scale3,dot,quad] at *
  grind

end Field

section Canonical
variable {K : Type} [Field K] [IsCharP K 3]

/-- The ten coefficients of a homogeneous ternary cubic. -/
def homogeneousCubic (a b c d e f g h i j x y z : K) : K :=
  a*x^3+b*y^3+c*z^3+d*x^2*y+e*x^2*z+f*x*y^2+g*y^2*z+h*x*z^2+i*y*z^2+j*x*y*z

/-- Ten evaluations identify every homogeneous cubic over EVERY field of
characteristic three. In particular there is no exceptional q=3 polynomial-
versus-function gap in the first step of the classification argument. -/
theorem homogeneous_cubic_ten_point_test (a b c d e f g h i j : K)
    (h100 : homogeneousCubic a b c d e f g h i j 1 0 0=0)
    (h010 : homogeneousCubic a b c d e f g h i j 0 1 0=0)
    (h001 : homogeneousCubic a b c d e f g h i j 0 0 1=0)
    (h110 : homogeneousCubic a b c d e f g h i j 1 1 0=0)
    (h1m0 : homogeneousCubic a b c d e f g h i j 1 (-1) 0=0)
    (h101 : homogeneousCubic a b c d e f g h i j 1 0 1=0)
    (h10m : homogeneousCubic a b c d e f g h i j 1 0 (-1)=0)
    (h011 : homogeneousCubic a b c d e f g h i j 0 1 1=0)
    (h01m : homogeneousCubic a b c d e f g h i j 0 1 (-1)=0)
    (h111 : homogeneousCubic a b c d e f g h i j 1 1 1=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 ∧ j=0 := by
  unfold homogeneousCubic at *
  grind

theorem homogeneous_cubic_function_zero_coefficients (a b c d e f g h i j : K)
    (hz : ∀ x y z : K, homogeneousCubic a b c d e f g h i j x y z=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 ∧ j=0 := by
  exact homogeneous_cubic_ten_point_test a b c d e f g h i j
    (hz 1 0 0) (hz 0 1 0) (hz 0 0 1) (hz 1 1 0) (hz 1 (-1) 0)
    (hz 1 0 1) (hz 1 0 (-1)) (hz 0 1 1) (hz 0 1 (-1)) (hz 1 1 1)

/-- Literal canonical map in the source's reversed f-coordinate order. -/
def kantor (mu : K) (u : V3 K) : V3 K :=
  ⟨-mu⁻¹*u.x^3+u.x*u.y^2+u.y*u.z,
   -mu*u.y^3+u.x^2*u.y-u.x*u.z,u.z⟩

set_option maxHeartbeats 6000000 in
theorem kantor_secant_identity (mu : K) (hm : mu≠0) (u d : V3 K) :
    secantKernel (kantor mu) u d =
      (d.z+d.y*u.x-d.x*u.y)^2-mu⁻¹*(d.x^2-mu*d.y^2)^2 := by
  have hi := Field.mul_inv_cancel hm
  have h2 : mu⁻¹*mu^2=mu := by grind
  cases u; cases d
  unfold secantKernel kantor add3 sub3 dot
  grind

theorem kantor_secant_nonzero (mu : K) (h : nonsquare mu)
    (u d : V3 K) (hd : d≠zero3) : secantKernel (kantor mu) u d≠0 := by
  intro he
  rw [kantor_secant_identity mu (nonsquare_ne_zero mu h)] at he
  have hh := nonsquare_inverse_anisotropic mu
    (d.z+d.y*u.x-d.x*u.y) (d.x^2-mu*d.y^2) h he
  have hxy := nonsquare_binary_anisotropic mu d.x d.y h hh.2
  have hz : d.z=0 := by grind
  have heq : d=zero3 := by
    cases d
    simp only [zero3,V3.mk.injEq]
    exact ⟨hxy.1,hxy.2,hz⟩
  exact hd heq

/-- Actual singularity and noncollinearity of every pair of explicit graph
points (including infinity), over EVERY characteristic-three field. -/
theorem kantor_graph_geometry (mu : K) (h : nonsquare mu) :
    graphGeometry (kantor mu) := by
  apply (exact_graph_criterion (kantor mu)).2
  exact kantor_secant_nonzero mu h

/-- An affine cubic's quadratic coefficient must vanish if its function is
injective in characteristic three. This proves the obstruction, rather than
only its step-one polynomial identity. -/
theorem cubic_injective_quadratic_zero (a b c e : K)
    (h : Function.Injective (fun t : K => a*t^3+b*t^2+c*t+e)) : b=0 := by
  apply Classical.byContradiction
  intro hb
  have h2b : 2*b≠0 := by grind
  have hi := Field.mul_inv_cancel h2b
  let r : K := -(a+b+c)*(2*b)⁻¹
  have he : a*(r+1)^3+b*(r+1)^2+c*(r+1)+e = a*r^3+b*r^2+c*r+e := by
    dsimp [r]
    grind
  have hr := h he
  have hone : (0:K)=1 := by grind
  exact Field.zero_ne_one hone

/-- Exact all-field cubic injectivity criterion. Over a finite field,
injectivity is the permutation condition. -/
theorem cubic_injective_iff (a b c e : K) :
    Function.Injective (fun t : K => a*t^3+b*t^2+c*t+e) ↔
      b=0 ∧ (∀ t : K, t≠0 → a*t^2+c≠0) := by
  constructor
  · intro hi
    have hb := cubic_injective_quadratic_zero a b c e hi
    refine ⟨hb,?_⟩
    intro t ht he
    have hf : a*t^3+b*t^2+c*t+e=a*0^3+b*0^2+c*0+e := by grind
    exact ht (hi hf)
  · intro hh x y he
    apply Classical.byContradiction
    intro hxy
    have hd : x-y≠0 := by grind
    have hf : (x-y)*(a*(x-y)^2+c)=0 := by grind
    have hor := Field.of_mul_eq_zero hf
    rcases hor with hz | hz
    · exact hd hz
    · exact hh.2 (x-y) hd hz

/-- The square-class test in the proof, with zero explicitly permitted:
-a⁻¹c must not be a NONZERO square. -/
theorem cubic_nonzero_leading_injective_iff (a c e : K) (ha : a≠0) :
    Function.Injective (fun t : K => a*t^3+c*t+e) ↔
      (∀ t : K, t≠0 → t^2≠ -c*a⁻¹) := by
  have hi := Field.mul_inv_cancel ha
  have hc := cubic_injective_iff a 0 c e
  constructor
  · intro h t ht he
    have hp : Function.Injective (fun t : K => a*t^3+0*t^2+c*t+e) := by
      intro x y heq
      apply h
      grind
    have hn := (hc.1 hp).2 t ht
    exact hn (by grind)
  · intro h x y he
    have hh : ∀ t : K, t≠0 → a*t^2+c≠0 := by
      intro t ht heq
      exact h t ht (by grind)
    apply hc.2 ⟨rfl,hh⟩
    grind

/-- The source's actual permutation criterion over an explicitly enumerated
finite field, now including surjectivity rather than only injectivity. -/
theorem cubic_permutation_iff (E : Enumeration K) (a b c e : K) :
    (Function.Injective (fun t : K => a*t^3+b*t^2+c*t+e) ∧
      Function.Surjective (fun t : K => a*t^3+b*t^2+c*t+e)) ↔
      b=0 ∧ (∀ t : K, t≠0 → a*t^2+c≠0) := by
  constructor
  · intro h
    exact (cubic_injective_iff a b c e).1 h.1
  · intro h
    have hi := (cubic_injective_iff a b c e).2 h
    exact ⟨hi,finite_injective_surjective E _ hi⟩

/-- The literal q³+1 representatives, with no duplicated labels, exhaust the
canonical graph and infinity. Every two distinct labels represent distinct
projective points and span a line which is not totally singular. -/
theorem finite_kantor_graph (E : Enumeration K) (mu : K) (h : nonsquare mu) :
    (graphLabels E.values).length=E.values.length^3+1 ∧
    (graphLabels E.values).Nodup ∧
    (∀ a, a∈graphLabels E.values) ∧
    graphGeometry (kantor mu) ∧
    (∀ a b, a≠b → ∀ r : K,
      graphPoint (kantor mu) a≠scale8 r (graphPoint (kantor mu) b)) := by
  have hg := kantor_graph_geometry mu h
  exact ⟨graphLabels_length _,graphLabels_nodup _ E.nodup,graphLabels_complete E,
    hg,graph_projective_distinct _ hg⟩

#print axioms homogeneous_cubic_ten_point_test
#print axioms homogeneous_cubic_function_zero_coefficients
#print axioms finite_injective_surjective
#print axioms graphLabels_length
#print axioms graphLabels_nodup
#print axioms graphLabels_complete
#print axioms cubic_permutation_iff
#print axioms finite_kantor_graph
#print axioms graph_projective_distinct
#print axioms exact_line_injective_criterion
#print axioms cubic_injective_quadratic_zero
#print axioms cubic_injective_iff
#print axioms cubic_nonzero_leading_injective_iff
#print axioms exact_graph_criterion
#print axioms nonsquare_binary_anisotropic
#print axioms nonsquare_inverse_anisotropic
#print axioms kantor_secant_identity
#print axioms kantor_secant_nonzero
#print axioms kantor_graph_geometry

end Canonical
end KantorGraph65
