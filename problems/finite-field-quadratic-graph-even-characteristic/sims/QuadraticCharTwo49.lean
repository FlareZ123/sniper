import Std
open Lean.Grind

namespace QuadraticCharTwo49

def Q {K : Type} [CommRing K] (b x y : K) : K := x*x + b*x*y + y*y

def Edge {K : Type} [CommRing K] (V : K → Prop) (b x y : K) : Prop :=
  x ≠ y ∧ V (Q b x y)

def Adj {K : Type} [CommRing K] (V : K → Prop) (b x y : K) : Prop := V (Q b x y)

def Ann {K : Type} [CommRing K] (T : K → K) (V : K → Prop) (u : K) : Prop :=
  ∀ v, V v → T (u*v)=0

-- In the paper T is the absolute trace, viewed in the prime subfield.
-- The AS image criterion is proved from kernel size two and trace surjectivity.
def TraceLike {K : Type} [Field K] (T : K → K) : Prop :=
  (∀ a b, T (a+b)=T a+T b) ∧ (∀ a, T (a*a)=T a) ∧
  (∀ a, T a=0 ∨ T a=1) ∧ (∃ a, T a=1)

theorem add_self_zero {K : Type} [CommRing K] (h2 : (2 : K)=0) (x : K) : x+x=0 := by
  have h : x+x=2*x := by grind
  rw [h,h2]
  grind

theorem square_add {K : Type} [CommRing K] (h2 : (2 : K)=0) (x y : K) :
    (x+y)*(x+y)=x*x+y*y := by
  have h : (x+y)*(x+y)=x*x+2*x*y+y*y := by grind
  rw [h,h2]
  grind

theorem q_difference {K : Type} [CommRing K] (h2 : (2 : K)=0) (b x y z : K) :
    Q b x z+Q b y z=(x+y)*(x+y)+b*(x+y)*z := by
  have hh := add_self_zero h2 (z*z)
  have hs := square_add h2 x y
  unfold Q
  grind

theorem q_loop {K : Type} [CommRing K] (h2 : (2 : K)=0) (b x : K) :
    Q b x x=b*x*x := by
  unfold Q
  have hh := add_self_zero h2 (x*x)
  grind

theorem q_zero {K : Type} [CommRing K] (b y : K) : Q b 0 y=y*y := by
  unfold Q
  grind

theorem q_symmetric {K : Type} [CommRing K] (b x y : K) : Q b x y=Q b y x := by
  unfold Q
  grind

theorem artin_schreier_normalize {K : Type} [Field K] (b x t : K) :
    Q b x (b*x*t)=x*x+(b*x)*(b*x)*(t*t+t) := by
  unfold Q
  grind

theorem artin_schreier_kernel {K : Type} [Field K] (t : K) :
    t*t+t=0 ↔ t=0 ∨ t= -1 := by
  constructor
  · intro h
    have hh : t*(t+1)=0 := by grind
    have hp : t=0 ∨ t+1=0 := by grind
    grind
  · intro h
    rcases h with h | h <;> rw [h] <;> grind

theorem artin_schreier_trace_zero {K : Type} [Field K] (h2 : (2 : K)=0)
    (T : K → K) (hT : TraceLike T) (t : K) : T (t*t+t)=0 := by
  rw [hT.1,hT.2.1]
  exact add_self_zero h2 _

-- Existence of a loop-permitted neighbor is exactly the AS compatibility
-- condition on an element of V, given the literal trace-kernel image theorem.
theorem neighborhood_compatibility {K : Type} [Field K] (h2 : (2 : K)=0)
    (T : K → K) (hT : TraceLike T)
    (hAS : ∀ a, T a=0 ↔ ∃ t, t*t+t=a)
    (V : K → Prop) (b x : K) (hb : b≠0) (hx : x≠0) :
    (∃ y, Adj V b x y) ↔ ∃ v, V v ∧ T (v/((b*x)*(b*x)))=T (1/(b*b)) := by
  have hbx : b*x≠0 := by grind
  have hden : (b*x)*(b*x)≠0 := by grind
  have hbb : b*b≠0 := by grind
  have hnorm : x*x/((b*x)*(b*x))=1/(b*b) := by grind
  constructor
  · rintro ⟨y,hy⟩
    let t := y/(b*x)
    have heq : y=b*x*t := by dsimp [t]; grind
    let v := Q b x y
    have hv : V v := hy
    have hn : v=x*x+(b*x)*(b*x)*(t*t+t) := by
      dsimp [v]
      rw [heq,artin_schreier_normalize]
    have hdiv : v/((b*x)*(b*x))=1/(b*b)+(t*t+t) := by
      rw [hn]
      grind
    refine ⟨v,hv,?_⟩
    rw [hdiv,hT.1,artin_schreier_trace_zero h2 T hT]
    grind
  · rintro ⟨v,hv,ht⟩
    let c := (v+x*x)/((b*x)*(b*x))
    have hc : c=v/((b*x)*(b*x))+1/(b*b) := by dsimp [c]; grind
    have hz : T c=0 := by
      rw [hc,hT.1,ht]
      exact add_self_zero h2 _
    obtain ⟨t,ht'⟩ := (hAS c).mp hz
    refine ⟨b*x*t,?_⟩
    unfold Adj
    rw [artin_schreier_normalize,ht']
    have heq : x*x+(b*x)*(b*x)*c=v := by
      dsimp [c]
      have hh := add_self_zero h2 (x*x)
      grind
    rw [heq]
    exact hv

-- The zero-neighborhood certificate in the trace-one case is exact:
-- the trace functional at 1/(b*x)^2 annihilates V.
theorem isolation_certificate {K : Type} [Field K] (h2 : (2 : K)=0)
    (T : K → K) (hT : TraceLike T)
    (hAS : ∀ a, T a=0 ↔ ∃ t, t*t+t=a)
    (V : K → Prop) (b x : K) (hb : b≠0) (hx : x≠0)
    (htr : T (1/(b*b))=1) :
    (¬ ∃ y, Adj V b x y) ↔ Ann T V (1/((b*x)*(b*x))) := by
  rw [neighborhood_compatibility h2 T hT hAS V b x hb hx]
  rw [htr]
  unfold Ann
  constructor
  · intro hn v hv
    rcases hT.2.2.1 (v/((b*x)*(b*x))) with hz|ho
    · have he : (1/((b*x)*(b*x)))*v=v/((b*x)*(b*x)) := by grind
      rw [he]
      exact hz
    · exact False.elim (hn ⟨v,hv,ho⟩)
  · intro ha he
    obtain ⟨v,hv,ht⟩ := he
    have h := ha v hv
    have heq : (1/((b*x)*(b*x)))*v=v/((b*x)*(b*x)) := by grind
    rw [heq,ht] at h
    grind

-- In the trace-zero case the zero element of V always satisfies compatibility.
theorem trace_zero_has_neighbor {K : Type} [Field K] (h2 : (2 : K)=0)
    (T : K → K) (hT : TraceLike T)
    (hAS : ∀ a, T a=0 ↔ ∃ t, t*t+t=a)
    (V : K → Prop) (hV : V 0) (b x : K) (hb : b≠0) (hx : x≠0)
    (htr : T (1/(b*b))=0) : ∃ y, Adj V b x y := by
  apply (neighborhood_compatibility h2 T hT hAS V b x hb hx).mpr
  refine ⟨0,hV,?_⟩
  have h0 : T 0=0 := by
    have h := hT.1 0 0
    grind
  have he : (0 : K)/((b*x)*(b*x))=0 := by grind
  rw [he,h0,htr]

-- Exact multiplier witness for the incompatibility of the two neighborhood
-- affine systems.  If s^2=u+v and s=b(ux+vy), all z-dependent terms cancel.
theorem common_neighbor_trace {K : Type} [Field K] (h2 : (2 : K)=0)
    (T : K → K) (hT : TraceLike T) (b x y z u v s : K)
    (hs : s*s=u+v) (hc : s=b*(u*x+v*y)) :
    T (u*Q b x z)+T (v*Q b y z)=T (u*x*x+v*y*y) := by
  rw [← hT.1]
  have he : u*Q b x z+v*Q b y z=(u*x*x+v*y*y)+(s*z)*(s*z)+s*z := by
    unfold Q
    grind
  rw [he,hT.1,hT.1,hT.2.1]
  have h := add_self_zero h2 (T (s*z))
  grind

theorem no_common_neighbor {K : Type} [Field K] (h2 : (2 : K)=0)
    (T : K → K) (hT : TraceLike T) (V : K → Prop)
    (b x y u v s : K) (hu : Ann T V u) (hv : Ann T V v)
    (hs : s*s=u+v) (hc : s=b*(u*x+v*y))
    (hbad : T (u*x*x+v*y*y)=1) : ¬ ∃ z, Adj V b x z ∧ Adj V b y z := by
  rintro ⟨z,hx,hy⟩
  have h := common_neighbor_trace h2 T hT b x y z u v s hs hc
  have h1 := hu (Q b x z) hx
  have h2' := hv (Q b y z) hy
  rw [h1,h2',hbad] at h
  grind

-- For v nonzero, a possible multiplier witness determines at most one y.
theorem multiplier_unique_target {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x y u v s : K) (hb : b≠0) (hv : v≠0)
    (hc : s=b*(u*x+v*y)) : y=(s/b+u*x)/v := by
  have hh := add_self_zero h2 (u*x)
  grind

-- Witness with v=0 corresponds exactly to the single-neighborhood obstruction.
theorem single_multiplier {K : Type} [Field K] (b x u s : K)
    (hb : b≠0) (hu : u≠0) (hs : s*s=u) (hc : s=b*(u*x)) :
    x≠0 ∧ u=1/((b*x)*(b*x)) := by
  constructor
  · intro hh
    rw [hh] at hc
    grind
  · have hx : x≠0 := by intro hh; rw [hh] at hc; grind
    grind

-- Actual lower-diameter construction: v∈U, u=c v, δ²=(1+c)/(b²v),
-- and y=c x+δ.  The common-neighbor and edge trace witnesses reduce to
-- independent linear functionals of x², with the same constant.
theorem lower_pair_multiplier {K : Type} [Field K] (h2 : (2 : K)=0)
    (b c v x delta : K) (hb : b≠0) (hv : v≠0)
    (hd : delta*delta=(1+c)/(b*b*v)) :
    (b*v*delta)*(b*v*delta)=c*v+v ∧
    b*v*delta=b*((c*v)*x+v*(c*x+delta)) := by
  constructor
  · rw [show (b*v*delta)*(b*v*delta)=b*b*v*v*(delta*delta) by grind,hd]
    grind
  · have h := add_self_zero h2 (c*v*x)
    grind

theorem lower_pair_phase {K : Type} [Field K] (h2 : (2 : K)=0)
    (b c v x delta : K) (hb : b≠0) (hv : v≠0)
    (hd : delta*delta=(1+c)/(b*b*v)) :
    (c*v)*x*x+v*(c*x+delta)*(c*x+delta)=v*c*(c+1)*x*x+(1+c)/(b*b) := by
  have hs := square_add h2 (c*x) delta
  grind

theorem lower_pair_edge_phase {K : Type} [Field K] (h2 : (2 : K)=0)
    (T : K → K) (hT : TraceLike T)
    (b c v x delta : K) (hb : b≠0) (hv : v≠0)
    (hd : delta*delta=(1+c)/(b*b*v)) :
    T (v*Q b x (c*x+delta))=T (v*c*(b+c+1)*x*x+(1+c)/(b*b)) := by
  have hh : v*Q b x (c*x+delta)=v*(1+b*c+c*c)*x*x+v*b*delta*x+v*delta*delta := by
    unfold Q
    have hs := square_add h2 (c*x) delta
    grind
  have hbbv : b*b*v≠0 := by grind
  have hbb : b*b≠0 := by grind
  have hbase : (b*b*v)*(delta*delta)=1+c := by rw [hd]; grind
  have hc : (v*b*delta*x)*(v*b*delta*x)=v*(1+c)*x*x := by
    calc
      _ = v*((b*b*v)*(delta*delta))*x*x := by grind
      _ = _ := by rw [hbase]
  have hk : v*delta*delta=(1+c)/(b*b) := by
    calc
      _ = ((b*b*v)*(delta*delta))/(b*b) := by grind
      _ = _ := by rw [hbase]
  have he : v*(1+b*c+c*c)*x*x+v*(1+c)*x*x=v*c*(b+c+1)*x*x := by
    have h := add_self_zero h2 (v*x*x)
    grind
  rw [hh,hk,hT.1,hT.1,← hT.2.1 (v*b*delta*x),hc,← hT.1,he,← hT.1]

theorem lower_pair_distinct_coefficients {K : Type} [Field K]
    (b c v : K) (hb : b≠0) (hv : v≠0) (hc : c≠0) (hc1 : c+1≠0)
    (hcb : b+c+1≠0) :
    v*c*(c+1)≠0 ∧ v*c*(b+c+1)≠0 ∧ v*c*(c+1)≠v*c*(b+c+1) := by grind

-- The cardinal inequalities used in the diameter bound; Q0=q^n, S=q^d,
-- R=q^(n-d), with Q0=S*R.  No finite-field assumptions are hidden here.
theorem diameter_four_count (Q0 S R : Nat) (h : Q0=S*R) (hr : 0<R)
    (hs : 2*R≤S) : 2*((R-1)*R)<Q0 := by
  have h1 : (R-1)*R+R=R*R := by
    have h2 : (R-1)+1=R := by omega
    grind
  have h2 : 2*R*R≤S*R := Nat.mul_le_mul_right R hs
  grind

theorem diameter_three_count (S R : Nat) (hr : 0<R) (hs : R*R≤S) :
    (R-1)*R<S := by
  have h1 : (R-1)*R+R=R*R := by
    have h2 : (R-1)+1=R := by omega
    grind
  omega

#print axioms add_self_zero
#print axioms square_add
#print axioms q_difference
#print axioms q_loop
#print axioms q_zero
#print axioms q_symmetric
#print axioms artin_schreier_normalize
#print axioms artin_schreier_kernel
#print axioms artin_schreier_trace_zero
#print axioms neighborhood_compatibility
#print axioms isolation_certificate
#print axioms trace_zero_has_neighbor
#print axioms common_neighbor_trace
#print axioms no_common_neighbor
#print axioms multiplier_unique_target
#print axioms single_multiplier
#print axioms lower_pair_multiplier
#print axioms lower_pair_phase
#print axioms lower_pair_edge_phase
#print axioms lower_pair_distinct_coefficients
#print axioms diameter_four_count
#print axioms diameter_three_count
end QuadraticCharTwo49
