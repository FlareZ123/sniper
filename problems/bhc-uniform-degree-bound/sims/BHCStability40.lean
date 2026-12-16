import Std

/- The exact coefficient obstruction for the Motzkin form, and the moving
   minimum subtraction core. Analytic local-leading-form and KKT arguments
   are in the manuscript. All fields are ordered; all lists are arbitrary. -/
namespace BHCStability40
open Lean.Grind Std
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

abbrev Exp := Nat × Nat × Nat

def addExp (e f : Exp) : Exp := (e.1+f.1,e.2.1+f.2.1,e.2.2+f.2.2)

structure Cubic (R : Type) where
  a : R -- x^3
  b : R -- y^3
  c : R -- z^3
  d : R -- x^2 y
  e : R -- x^2 z
  f : R -- x y^2
  g : R -- y^2 z
  h : R -- x z^2
  i : R -- y z^2
  j : R -- x y z

def mons (q : Cubic R) : List (Exp × R) :=
  [((3,0,0),q.a),((0,3,0),q.b),((0,0,3),q.c),
   ((2,1,0),q.d),((2,0,1),q.e),((1,2,0),q.f),
   ((0,2,1),q.g),((1,0,2),q.h),((0,1,2),q.i),((1,1,1),q.j)]

def sumR : List R → R
  | [] => 0
  | x::xs => x + sumR xs

def coeffSq (q : Cubic R) (k : Exp) : R :=
  sumR ((mons q).map fun (e,a) =>
    sumR ((mons q).map fun (f,b) => if addExp e f = k then a*b else 0))

-- All required coefficients are computed from the actual 10-monomial
-- convolution, not stipulated separately as assumptions.
theorem coeff600 (q : Cubic R) : coeffSq q (6,0,0)=q.a*q.a := by
  simp [coeffSq,mons,addExp,sumR]; grind

theorem coeff060 (q : Cubic R) : coeffSq q (0,6,0)=q.b*q.b := by
  simp [coeffSq,mons,addExp,sumR]; grind

theorem coeff402 (q : Cubic R) : coeffSq q (4,0,2)=q.e*q.e+2*q.a*q.h := by
  simp [coeffSq,mons,addExp,sumR]; grind

theorem coeff042 (q : Cubic R) : coeffSq q (0,4,2)=q.g*q.g+2*q.b*q.i := by
  simp [coeffSq,mons,addExp,sumR]; grind

theorem coeff204 (q : Cubic R) : coeffSq q (2,0,4)=q.h*q.h+2*q.c*q.e := by
  simp [coeffSq,mons,addExp,sumR]; grind

theorem coeff024 (q : Cubic R) : coeffSq q (0,2,4)=q.i*q.i+2*q.c*q.g := by
  simp [coeffSq,mons,addExp,sumR]; grind

theorem coeff222 (q : Cubic R) : coeffSq q (2,2,2)=q.j*q.j+2*q.d*q.i+2*q.e*q.g+2*q.f*q.h := by
  simp [coeffSq,mons,addExp,sumR]; grind

def coeffSOS (qs : List (Cubic R)) (k : Exp) : R :=
  sumR (qs.map fun q => coeffSq q k)

theorem sumR_nonneg (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ sumR xs := by
  induction xs with
  | nil => simp [sumR]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [sumR]; grind

theorem sum_squares_nonneg (qs : List (Cubic R)) (p : Cubic R → R) :
    0 ≤ sumR (qs.map fun q => p q*p q) := by
  apply sumR_nonneg
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨q,hq,rfl⟩ := hx
  have hs : 0 ≤ (p q)^2 := OrderedRing.sq_nonneg
  grind

theorem sum_squares_zero (qs : List (Cubic R)) (p : Cubic R → R)
    (h : sumR (qs.map fun q => p q*p q)=0) : ∀ q ∈ qs, p q=0 := by
  induction qs with
  | nil => simp
  | cons q qs ih =>
    have htail := sum_squares_nonneg qs p
    have hq : 0 ≤ (p q)^2 := OrderedRing.sq_nonneg
    simp only [List.map_cons,sumR] at h
    have hz : p q=0 := by grind
    have ht : sumR (qs.map fun q => p q*p q)=0 := by grind
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hz
    · exact ih ht x hx

theorem coeffSOS_as_squares (qs : List (Cubic R)) (k : Exp) (p : Cubic R → R)
    (h : ∀ q ∈ qs, coeffSq q k = p q*p q) :
    coeffSOS qs k = sumR (qs.map fun q => p q*p q) := by
  induction qs with
  | nil => rfl
  | cons q qs ih =>
    have hq := h q (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [coeffSOS,List.map_cons,sumR] at ht ⊢
    rw [hq,ht]

-- Motzkin has zero coefficients at the first six listed exponents and
-- negative coefficient at (2,2,2). No finite sum of homogeneous cubic
-- squares can match even these seven coefficients.
theorem motzkin_obstruction (qs : List (Cubic R))
    (h600 : coeffSOS qs (6,0,0)=0)
    (h060 : coeffSOS qs (0,6,0)=0)
    (h402 : coeffSOS qs (4,0,2)=0)
    (h042 : coeffSOS qs (0,4,2)=0)
    (h204 : coeffSOS qs (2,0,4)=0)
    (h024 : coeffSOS qs (0,2,4)=0) : 0 ≤ coeffSOS qs (2,2,2) := by
  have ha := coeffSOS_as_squares qs (6,0,0) Cubic.a (fun q _ => coeff600 q)
  have hb := coeffSOS_as_squares qs (0,6,0) Cubic.b (fun q _ => coeff060 q)
  have haz : ∀ q ∈ qs, q.a=0 := sum_squares_zero qs Cubic.a (by rw [←ha,h600])
  have hbz : ∀ q ∈ qs, q.b=0 := sum_squares_zero qs Cubic.b (by rw [←hb,h060])
  have he := coeffSOS_as_squares qs (4,0,2) Cubic.e (by
    intro q hq; rw [coeff402,haz q hq]; grind)
  have hg := coeffSOS_as_squares qs (0,4,2) Cubic.g (by
    intro q hq; rw [coeff042,hbz q hq]; grind)
  have hez : ∀ q ∈ qs, q.e=0 := sum_squares_zero qs Cubic.e (by rw [←he,h402])
  have hgz : ∀ q ∈ qs, q.g=0 := sum_squares_zero qs Cubic.g (by rw [←hg,h042])
  have hh := coeffSOS_as_squares qs (2,0,4) Cubic.h (by
    intro q hq; rw [coeff204,hez q hq]; grind)
  have hi := coeffSOS_as_squares qs (0,2,4) Cubic.i (by
    intro q hq; rw [coeff024,hgz q hq]; grind)
  have hhz : ∀ q ∈ qs, q.h=0 := sum_squares_zero qs Cubic.h (by rw [←hh,h204])
  have hiz : ∀ q ∈ qs, q.i=0 := sum_squares_zero qs Cubic.i (by rw [←hi,h024])
  rw [coeffSOS_as_squares qs (2,2,2) Cubic.j (by
    intro q hq; rw [coeff222,hiz q hq,hez q hq,hgz q hq,hhz q hq]; grind)]
  exact sum_squares_nonneg qs Cubic.j

-- Explicit non-SOS statement, with the coefficient -3 of the actual form.
theorem motzkin_not_sos (qs : List (Cubic R))
    (h600 : coeffSOS qs (6,0,0)=0) (h060 : coeffSOS qs (0,6,0)=0)
    (h402 : coeffSOS qs (4,0,2)=0) (h042 : coeffSOS qs (0,4,2)=0)
    (h204 : coeffSOS qs (2,0,4)=0) (h024 : coeffSOS qs (0,2,4)=0) :
    coeffSOS qs (2,2,2) ≠ -3 := by
  have h := motzkin_obstruction qs h600 h060 h402 h042 h204 h024
  grind

-- Three-term AM-GM in the precise form used for the nonnegative Motzkin
-- form follows from an elementary cubic factorization for nonnegative
-- cube roots a,b,c (the real cube roots are the analytic instantiation).
theorem amgm_cubic (a b c : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    0 ≤ a*a*a+b*b*b+c*c*c-3*a*b*c := by
  have h1 : 0 ≤ (a-b)^2 := OrderedRing.sq_nonneg
  have h2 : 0 ≤ (b-c)^2 := OrderedRing.sq_nonneg
  have h3 : 0 ≤ (c-a)^2 := OrderedRing.sq_nonneg
  have hp := OrderedRing.mul_nonneg (show 0 ≤ a+b+c by grind)
    (show 0 ≤ (a-b)^2+(b-c)^2+(c-a)^2 by grind)
  have he : (a+b+c)*((a-b)^2+(b-c)^2+(c-a)^2) =
    2*(a*a*a+b*b*b+c*c*c-3*a*b*c) := by grind
  grind

-- At a moving constrained minimum, a nonnegative constant square and
-- nonnegative multiplier weighted squares preserve exact zero first jets.
structure Jet (R : Type) where
  val : R
  der : R
  sec : R

def jmul (p q : Jet R) : Jet R :=
  ⟨p.val*q.val,p.der*q.val+p.val*q.der,
   p.sec*q.val+2*p.der*q.der+p.val*q.sec⟩

theorem localizer_own (w : Jet R) (h0 : w.val=1) (h1 : w.der=0) (c : R) :
    (jmul ⟨c,0,0⟩ (jmul w w)).val=c ∧
    (jmul ⟨c,0,0⟩ (jmul w w)).der=0 ∧
    (jmul ⟨c,0,0⟩ (jmul w w)).sec=2*c*w.sec := by
  simp [jmul,h0,h1]; grind

theorem localizer_other (w t : Jet R) (h0 : w.val=0) (h1 : w.der=0) :
    (jmul t (jmul w w)).val=0 ∧ (jmul t (jmul w w)).der=0 ∧
    (jmul t (jmul w w)).sec=0 := by
  simp [jmul,h0,h1]; grind

theorem damping_selected_jet (g w a : Jet R) (h0 : g.val=0)
    (hw : w.val=1) (hwd : w.der=0) (ha : a.val=1) (c : R) :
    (jmul ⟨c,0,0⟩ (jmul g (jmul (jmul w w) a))).val=0 ∧
    (jmul ⟨c,0,0⟩ (jmul g (jmul (jmul w w) a))).der=c*g.der ∧
    (jmul ⟨c,0,0⟩ (jmul g (jmul (jmul w w) a))).sec =
      c*g.sec+2*c*g.der*a.der := by
  simp [jmul,h0,hw,hwd,ha]; grind

-- Two-variable jets for the smaller quadratic corner obstruction. The
-- `dir2` field is the second derivative in direction (1,-1), not a
-- mixed derivative. The first-derivative fields are coordinate derivatives.
structure BiJet (R : Type) where
  val : R
  dx : R
  dy : R
  dir2 : R

def bmul (p q : BiJet R) : BiJet R :=
  ⟨p.val*q.val,p.dx*q.val+p.val*q.dx,p.dy*q.val+p.val*q.dy,
   p.dir2*q.val+2*(p.dx-p.dy)*(q.dx-q.dy)+p.val*q.dir2⟩

def weighted (w q : BiJet R) : BiJet R := bmul w (bmul q q)

def xj : BiJet R := ⟨0,1,0,0⟩
def yj : BiJet R := ⟨0,0,1,0⟩

def posTerms (qs : List (BiJet R × BiJet R)) (p : BiJet R → R) : R :=
  sumR (qs.map fun (w,q) => p (weighted w q))

def xTerms (qs : List (BiJet R)) (p : BiJet R → R) : R :=
  sumR (qs.map fun q => p (weighted xj q))

def yTerms (qs : List (BiJet R)) (p : BiJet R → R) : R :=
  sumR (qs.map fun q => p (weighted yj q))

theorem pos_constant_nonneg (qs : List (BiJet R × BiJet R))
    (hw : ∀ a ∈ qs, 0 < a.1.val) : 0 ≤ posTerms qs BiJet.val := by
  apply sumR_nonneg
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨a,ha,rfl⟩ := hx
  have h := hw a ha
  have hs : 0 ≤ a.2.val^2 := OrderedRing.sq_nonneg
  have hm := OrderedRing.mul_nonneg (show 0 ≤ a.1.val by grind) hs
  simp only [weighted,bmul]
  grind

theorem pos_constant_zero (qs : List (BiJet R × BiJet R))
    (hw : ∀ a ∈ qs, 0 < a.1.val) (hz : posTerms qs BiJet.val=0) :
    ∀ a ∈ qs, a.2.val=0 := by
  induction qs with
  | nil => simp
  | cons a qs ih =>
    have hp := hw a (by simp)
    have htail : ∀ b ∈ qs, 0 < b.1.val := fun b hb => hw b (by simp [hb])
    have hn := pos_constant_nonneg qs htail
    have hs : 0 ≤ a.2.val^2 := OrderedRing.sq_nonneg
    have hm := OrderedRing.mul_nonneg (show 0 ≤ a.1.val by grind) hs
    change a.1.val*(a.2.val*a.2.val)+posTerms qs BiJet.val=0 at hz
    have hm' : 0 ≤ a.1.val*(a.2.val*a.2.val) := by grind
    have hprod : a.1.val*(a.2.val*a.2.val)=0 := by grind
    have ha : a.2.val=0 := by grind
    have hzero : posTerms qs BiJet.val=0 := by grind
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact ha
    · exact ih htail hzero b hb

theorem pos_first_zero (qs : List (BiJet R × BiJet R))
    (hz : ∀ a ∈ qs, a.2.val=0) :
    posTerms qs BiJet.dx=0 ∧ posTerms qs BiJet.dy=0 := by
  induction qs with
  | nil => simp [posTerms,sumR]
  | cons a qs ih =>
    have ha := hz a (by simp)
    have ht := ih (fun b hb => hz b (by simp [hb]))
    simp only [posTerms,List.map_cons,sumR,weighted,bmul] at ht ⊢
    grind

theorem pos_second_nonneg (qs : List (BiJet R × BiJet R))
    (hw : ∀ a ∈ qs, 0 < a.1.val) (hz : ∀ a ∈ qs, a.2.val=0) :
    0 ≤ posTerms qs BiJet.dir2 := by
  apply sumR_nonneg
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨a,ha,rfl⟩ := hx
  have h := hw a ha
  have h0 := hz a ha
  have hs : 0 ≤ (a.2.dx-a.2.dy)^2 := OrderedRing.sq_nonneg
  have hm := OrderedRing.mul_nonneg (show 0 ≤ a.1.val by grind) hs
  have hh : (weighted a.1 a.2).dir2=2*(a.1.val*(a.2.dx-a.2.dy)^2) := by
    simp [weighted,bmul,h0]
    grind
  rw [hh]
  exact OrderedRing.mul_nonneg (by grind) hm

theorem squares_zero_bi (qs : List (BiJet R))
    (hz : sumR (qs.map fun q => q.val*q.val)=0) : ∀ q ∈ qs, q.val=0 := by
  induction qs with
  | nil => simp
  | cons q qs ih =>
    have hn : 0 ≤ sumR (qs.map fun q => q.val*q.val) := by
      apply sumR_nonneg
      intro x hx
      simp only [List.mem_map] at hx
      obtain ⟨q,hq,rfl⟩ := hx
      have hs : 0 ≤ q.val^2 := OrderedRing.sq_nonneg
      grind
    have hs : 0 ≤ q.val^2 := OrderedRing.sq_nonneg
    simp only [List.map_cons,sumR] at hz
    have hq : q.val=0 := by grind
    have ht : sumR (qs.map fun q => q.val*q.val)=0 := by grind
    intro p hp
    simp only [List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact hq
    · exact ih ht p hp

theorem x_first (qs : List (BiJet R)) :
    xTerms qs BiJet.dx=sumR (qs.map fun q => q.val*q.val) ∧
    xTerms qs BiJet.dy=0 := by
  induction qs with
  | nil => simp [xTerms,sumR]
  | cons q qs ih =>
    simp only [xTerms,List.map_cons,sumR,weighted,bmul,xj] at ih ⊢
    grind

theorem y_first (qs : List (BiJet R)) :
    yTerms qs BiJet.dy=sumR (qs.map fun q => q.val*q.val) ∧
    yTerms qs BiJet.dx=0 := by
  induction qs with
  | nil => simp [yTerms,sumR]
  | cons q qs ih =>
    simp only [yTerms,List.map_cons,sumR,weighted,bmul,yj] at ih ⊢
    grind

theorem xy_second_zero (qs : List (BiJet R)) (hz : ∀ q ∈ qs, q.val=0) :
    xTerms qs BiJet.dir2=0 ∧ yTerms qs BiJet.dir2=0 := by
  induction qs with
  | nil => simp [xTerms,yTerms,sumR]
  | cons q qs ih =>
    have hq := hz q (by simp)
    have ht := ih (fun p hp => hz p (by simp [hp]))
    simp only [xTerms,yTerms,List.map_cons,sumR,weighted,bmul,xj,yj] at ht ⊢
    grind

-- Literal jet obstruction: positive-weight squares plus x-weighted and
-- y-weighted squares cannot have zero constant/first jets and negative
-- second derivative in the (1,-1) direction. Quantifies over all finite
-- lists and all jets, without any bound on square degrees.
theorem corner_obstruction (ps : List (BiJet R × BiJet R)) (xs ys : List (BiJet R))
    (hw : ∀ a ∈ ps, 0 < a.1.val) (h0 : posTerms ps BiJet.val=0)
    (hx : posTerms ps BiJet.dx+xTerms xs BiJet.dx+yTerms ys BiJet.dx=0)
    (hy : posTerms ps BiJet.dy+xTerms xs BiJet.dy+yTerms ys BiJet.dy=0) :
    0 ≤ posTerms ps BiJet.dir2+xTerms xs BiJet.dir2+yTerms ys BiJet.dir2 := by
  have hp := pos_constant_zero ps hw h0
  have hf := pos_first_zero ps hp
  have hxx := x_first xs
  have hyy := y_first ys
  have hxs : sumR (xs.map fun q => q.val*q.val)=0 := by grind
  have hys : sumR (ys.map fun q => q.val*q.val)=0 := by grind
  have hzx := (xy_second_zero xs (squares_zero_bi xs hxs)).1
  have hzy := (xy_second_zero ys (squares_zero_bi ys hys)).2
  have hn := pos_second_nonneg ps hw hp
  grind

theorem corner_target (a : R) (ha : 0 < a) :
    let target := bmul ⟨a,0,0,0⟩ (bmul xj yj)
    target.val=0 ∧ target.dx=0 ∧ target.dy=0 ∧ target.dir2<0 := by
  simp [bmul,xj,yj]
  grind

-- Literal polynomial family in four ambient coordinates. The inequalities
-- used here are exactly those imposed by its fixed generators.
def gOne (x y z w : R) : R := w-x*x-y*y+z*z
def objective (e x y z w : R) : R := w+2*(z-e)*(z-e)+x*y

theorem objective_nonneg (e x y z w : R) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hw : 0 ≤ w) : 0 ≤ objective e x y z w := by
  have hs : 0 ≤ (z-e)^2 := OrderedRing.sq_nonneg
  have hm := OrderedRing.mul_nonneg hx hy
  unfold objective
  grind

theorem limiting_unique_zero (x y z w : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hw : 0 ≤ w)
    (hg : 0 ≤ gOne x y z w) (hz : objective 0 x y z w=0) :
    x=0 ∧ y=0 ∧ z=0 ∧ w=0 := by
  have hzz : 0 ≤ z^2 := OrderedRing.sq_nonneg
  have hxx : 0 ≤ x^2 := OrderedRing.sq_nonneg
  have hyy : 0 ≤ y^2 := OrderedRing.sq_nonneg
  have hxy := OrderedRing.mul_nonneg hx hy
  unfold objective at hz
  unfold gOne at hg
  have hz' : w+2*(z^2)+x*y=0 := by grind
  have hzero : z^2=0 ∧ w=0 := by grind
  have hz0 : z=0 := by grind
  have hsum : x^2+y^2 ≤ 0 := by grind
  have hxy0 : x^2=0 ∧ y^2=0 := by grind
  grind

theorem limiting_lagrangian (x y z w : R) :
    objective 0 x y z w-gOne x y z w=x*x+y*y+z*z+x*y := by
  unfold objective gOne
  grind

theorem tangent_positive (x y z : R) (h : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    0 < x*x+y*y+z*z+x*y := by
  have hx : 0 ≤ x^2 := OrderedRing.sq_nonneg
  have hy : 0 ≤ y^2 := OrderedRing.sq_nonneg
  have hz : 0 ≤ z^2 := OrderedRing.sq_nonneg
  have hxy : 0 ≤ (x+y)^2 := OrderedRing.sq_nonneg
  have he : 2*(x*x+y*y+z*z+x*y)=x^2+y^2+2*z^2+(x+y)^2 := by grind
  have hp : 0 < x^2+y^2+2*z^2 := by
    rcases h with hn | hn | hn
    · have hnx : x^2 ≠ 0 := by grind
      grind
    · have hny : y^2 ≠ 0 := by grind
      grind
    · have hnz : z^2 ≠ 0 := by grind
      grind
  grind

theorem slice_identity (e u v : R) :
    objective e (e*u) (e*v) e 0=e*e*u*v ∧
    gOne (e*u) (e*v) e 0=e*e*(1-u*u-v*v) := by
  unfold objective gOne
  grind

-- The scaled objective on the bad face is a strictly positive smooth
-- factor times uv, plus a small constant times that same factor.
theorem weighted_corner_target (d : BiJet R) (h : 0 < d.val) :
    let target := bmul d (bmul xj yj)
    target.val=0 ∧ target.dx=0 ∧ target.dy=0 ∧ target.dir2<0 := by
  simp [bmul,xj,yj]
  grind

#print axioms coeff600
#print axioms coeff060
#print axioms coeff402
#print axioms coeff042
#print axioms coeff204
#print axioms coeff024
#print axioms coeff222
#print axioms sumR_nonneg
#print axioms sum_squares_nonneg
#print axioms sum_squares_zero
#print axioms coeffSOS_as_squares
#print axioms motzkin_obstruction
#print axioms motzkin_not_sos
#print axioms amgm_cubic
#print axioms localizer_own
#print axioms localizer_other
#print axioms damping_selected_jet
#print axioms pos_constant_nonneg
#print axioms pos_constant_zero
#print axioms pos_first_zero
#print axioms pos_second_nonneg
#print axioms squares_zero_bi
#print axioms x_first
#print axioms y_first
#print axioms xy_second_zero
#print axioms corner_obstruction
#print axioms corner_target
#print axioms objective_nonneg
#print axioms limiting_unique_zero
#print axioms limiting_lagrangian
#print axioms tangent_positive
#print axioms slice_identity
#print axioms weighted_corner_target
end BHCStability40
