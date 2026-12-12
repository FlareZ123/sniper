import Std

namespace DistanceSignless60
set_option maxHeartbeats 0
set_option maxRecDepth 10000

structure Blocks where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def Blocks.order (g : Blocks) : Nat := g.a+g.b+g.c+g.d

-- The shifted quotient is D^Q - (n-2)I = quotient of J + Q(complement).
def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det4 (a b c d e f g h i j k l m n o p : Int) : Int :=
  a*det3 f g h j k l n o p-b*det3 e g h i k l m o p+
  c*det3 e f h i j l m n p-d*det3 e f g i j k m n o

def q1 (a b c d : Int) := -4*a-2*b-5*c-d+4
def q2 (a b c d : Int) := 3*a^2+6*a*b+10*a*c+3*a*d-8*a+b^2+2*b*c+b*d-6*b+7*c^2+4*c*d-12*c-4*d+4
def q3 (a b c d : Int) := -2*a^2*b-3*a^2*c-2*a^2*d-2*a*b^2-2*a*b*c-2*a*b*d+6*a*b-6*a*c^2-7*a*c*d+8*a*c+6*a*d-b^2*c+2*b^2-b*c*d+2*b*c+2*b*d-4*b-3*c^3-5*c^2*d+8*c^2+10*c*d-4*c-4*d
def q4 (a _b c d : Int) := 2*c*d*(a+c-2)*(a+c-1)
def qpoly (a b c d t : Int) := t^4+q1 a b c d*t^3+q2 a b c d*t^2+q3 a b c d*t+q4 a b c d

theorem quotient_det (a b c d t : Int) :
  qpoly a b c d t =
  det4 (t-(3*a+c-2)) (-b) (-2*c) (-d)
       (-a) (t-(b+c)) (-2*c) (-d)
       (-2*a) (-2*b) (t-(a+b+3*c-2)) (-d)
       (-a) (-b) (-c) (t-d) := by
  simp [qpoly,q1,q2,q3,q4,det4,det3]
  grind (splits := 0)

-- Fixed shifted quotient polynomial and order give exact trace/endpoint recovery.
theorem inverse_reduction (a b c d n T A E : Int)
    (hn : n=a+b+c+d) (hT : T=8*a+6*b+9*c+5*d-12)
    (hA : A=a+c) (hE : E=T-5*n+12) :
    b=E-3*A-c ∧ d=n+2*A-E+c ∧
    qpoly a b c d 0=2*c*(c+n+2*A-E)*(A-2)*(A-1) := by
  simp [qpoly,q4]
  grind

-- Infinite genuine four-block family a=5,b=1,d=2c-4, c>=3.
theorem linear_family (c t : Int) :
    qpoly 5 1 c (2*c-4) t=(t-(c-2))*(t-c)*(t-(c+4))*(t-(4*c+12)) := by
  simp [qpoly,q1,q2,q3,q4]
  grind (splits := 0)

theorem small_core (b d t : Int) :
    qpoly 1 b 1 d t=t*(t-1)*(t^2-(2*b+d+4)*t+b^2+b*d+2*d) := by
  simp [qpoly,q1,q2,q3,q4]
  grind (splits := 0)

def coeffs (g : Blocks) : Int × Int × Int × Int :=
  (q1 g.a g.b g.c g.d,q2 g.a g.b g.c g.d,q3 g.a g.b g.c g.d,q4 g.a g.b g.c g.d)

def invariants (g : Blocks) (x y z w : Int) : Prop :=
  coeffs g = (-(x+y+z+w), x*y+x*z+x*w+y*z+y*w+z*w,
    -(x*y*z+x*y*w+x*z*w+y*z*w),x*y*z*w)
instance (g : Blocks) (x y z w : Int) : Decidable (invariants g x y z w) := by unfold invariants; infer_instance

theorem invariants_suffice (g : Blocks) (x y z w t : Int) (h : invariants g x y z w) :
    qpoly g.a g.b g.c g.d t=(t-x)*(t-y)*(t-z)*(t-w) := by
  unfold invariants coeffs at h
  simp only [Prod.mk.injEq] at h
  rcases h with ⟨h1,h2,h3,h4⟩
  unfold qpoly
  rw [h1,h2,h3,h4]
  grind (splits := 0)

-- Multiplicity-safe exact factor test; each accepted synthetic division is exact.
def split4 (g : Blocks) : Bool :=
  let (A,B,C,D) := coeffs g
  let rs := (List.range (3*g.order-3)).map Int.ofNat
  rs.any fun x =>
    let A1 := A+x
    let B1 := B+x*A1
    let C1 := C+x*B1
    (D+x*C1==0) && rs.any fun y =>
      let A2 := A1+y
      let B2 := B1+y*A2
      (C1+y*B2==0) && rs.any fun z =>
        let w := -(A2+z)
        (B2+z*(A2+z)==0) && decide (0≤w ∧ w≤3*(g.order:Int)-4)

theorem root_mem (g : Blocks) (x : Int) (h : 0≤x ∧ x≤3*(g.order:Int)-4) :
    x ∈ (List.range (3*g.order-3)).map Int.ofNat := by
  apply List.mem_map.mpr
  refine ⟨x.toNat,List.mem_range.mpr ?_,Int.toNat_of_nonneg h.1⟩
  omega

theorem split_complete (g : Blocks) (x y z w : Int) (h : invariants g x y z w)
    (hx : 0≤x ∧ x≤3*(g.order:Int)-4) (hy : 0≤y ∧ y≤3*(g.order:Int)-4)
    (hz : 0≤z ∧ z≤3*(g.order:Int)-4) (hw : 0≤w ∧ w≤3*(g.order:Int)-4) : split4 g=true := by
  unfold invariants at h
  unfold split4
  rw [h]
  simp only
  apply List.any_eq_true.mpr
  refine ⟨x,root_mem g x hx,?_⟩
  have hA : -(x+y+z+w)+x = -(y+z+w) := by omega
  rw [hA]
  have hB : x*y+x*z+x*w+y*z+y*w+z*w+x* (-(y+z+w))=y*z+y*w+z*w := by grind
  rw [hB]
  have hC : -(x*y*z+x*y*w+x*z*w+y*z*w)+x*(y*z+y*w+z*w)=-(y*z*w) := by grind
  rw [hC]
  have hD : x*y*z*w+x*(-(y*z*w))=0 := by grind
  rw [hD]
  simp only [beq_self_eq_true, Bool.true_and]
  apply List.any_eq_true.mpr
  refine ⟨y,root_mem g y hy,?_⟩
  have hA2 : -(y+z+w)+y=-(z+w) := by omega
  rw [hA2]
  have hB2 : y*z+y*w+z*w+y*(-(z+w))=z*w := by grind
  rw [hB2]
  have hC2 : -(y*z*w)+y*(z*w)=0 := by grind
  rw [hC2]
  simp only [beq_self_eq_true,Bool.true_and]
  apply List.any_eq_true.mpr
  refine ⟨z,root_mem g z hz,?_⟩
  have hA3 : -(z+w)+z = -w := by omega
  rw [hA3]
  have hB3 : z*w+z*(-w)=0 := by grind
  rw [hB3]
  simpa using hw

-- All positive words of given order.
def words (n : Nat) : List Blocks :=
  (List.range (n-3)).flatMap fun a0 =>
  let a := a0+1
  (List.range (n-a-2)).flatMap fun b0 =>
  let b := b0+1
  (List.range (n-a-b-1)).map fun c0 =>
  let c := c0+1
  ⟨a,b,c,n-a-b-c⟩

theorem words_complete (g : Blocks) (ha : 1≤g.a) (hb : 1≤g.b) (hc : 1≤g.c) (hd : 1≤g.d) : g ∈ words g.order := by
  rcases g with ⟨a,b,c,d⟩
  simp [Blocks.order] at *
  unfold words
  apply List.mem_flatMap.mpr
  refine ⟨a-1,List.mem_range.mpr (by omega),?_⟩
  have ha' : a-1+1=a := by omega
  rw [ha']
  apply List.mem_flatMap.mpr
  refine ⟨b-1,List.mem_range.mpr (by omega),?_⟩
  have hb' : b-1+1=b := by omega
  rw [hb']
  apply List.mem_map.mpr
  refine ⟨c-1,List.mem_range.mpr (by omega),?_⟩
  have hc' : c-1+1=c := by omega
  simp [hc']
  omega

def minwords : List Blocks := [⟨1,1,1,2⟩,⟨1,2,1,1⟩]
def genuine : List Blocks := [⟨5,1,3,2⟩]
def bound (g : Blocks) : Prop :=
  5≤g.order ∧ (g.order=5 → g∈minwords) ∧
  (2≤g.a → 11≤g.order) ∧ (2≤g.a ∧ g.order=11 → g∈genuine)
instance (g : Blocks) : Decidable (bound g) := by unfold bound; infer_instance

def ok (g : Blocks) : Bool := decide (bound g) || !split4 g

set_option maxRecDepth 100000 in
theorem check4 : (words 4).all ok = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem check5 : (words 5).all ok = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem check6 : (words 6).all ok = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem check7 : (words 7).all ok = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem check8 : (words 8).all ok = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem check9 : (words 9).all ok = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem check10 : (words 10).all ok = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem check11 : (words 11).all ok = true := by decide +kernel

theorem all_checks (n : Nat) (hn : n≤11) (hl : 4≤n) : (words n).all ok = true := by
  by_cases h4 : n=4
  · subst n; exact check4
  by_cases h5 : n=5
  · subst n; exact check5
  by_cases h6 : n=6
  · subst n; exact check6
  by_cases h7 : n=7
  · subst n; exact check7
  by_cases h8 : n=8
  · subst n; exact check8
  by_cases h9 : n=9
  · subst n; exact check9
  by_cases h10 : n=10
  · subst n; exact check10
  by_cases h11 : n=11
  · subst n; exact check11
  omega

theorem min_and_fibers (g : Blocks) (x y z w : Int)
    (ha : 1≤g.a) (hb : 1≤g.b) (hc : 1≤g.c) (hd : 1≤g.d)
    (h : invariants g x y z w)
    (hx : 0≤x ∧ x≤3*(g.order:Int)-4) (hy : 0≤y ∧ y≤3*(g.order:Int)-4)
    (hz : 0≤z ∧ z≤3*(g.order:Int)-4) (hw : 0≤w ∧ w≤3*(g.order:Int)-4) : bound g := by
  by_cases H : g.order≤11
  · have hl : 4≤g.order := by unfold Blocks.order; omega
    have H1 := List.all_eq_true.mp (all_checks g.order H hl) g (words_complete g ha hb hc hd)
    have hs := split_complete g x y z w h hx hy hz hw
    simp [ok,hs] at H1
    exact H1
  · unfold bound
    omega

theorem witnesses5 : invariants ⟨1,1,1,2⟩ 0 1 1 7 ∧ invariants ⟨1,2,1,1⟩ 0 1 1 8 := by decide

theorem witness11 : invariants ⟨5,1,3,2⟩ 1 3 7 24 := by decide

#print axioms quotient_det
#print axioms inverse_reduction
#print axioms linear_family
#print axioms small_core
#print axioms invariants_suffice
#print axioms root_mem
#print axioms split_complete
#print axioms words_complete
#print axioms all_checks
#print axioms min_and_fibers
#print axioms witnesses5
#print axioms witness11
end DistanceSignless60
