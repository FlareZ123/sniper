import Std

/-! Agent 9: kernel-checked scalar and action core for the KW tangent-cone
Poincare/Golod proof. This abstracts the two commuting actions U,V on the
square-zero ideal; it is not a formalization of Koszul homology or Shamash. -/
namespace KWGolod9

theorem half_boundary (p b R : Nat) (hb : p <= 2*b) (hR : p <= 2*R)
    (h : b+R <= p) : b=R ∧ 2*R=p := by omega

theorem exception_only_first (p R b1 bi i : Nat)
    (hb1 : p <= 2*b1) (hR : p <= 2*R) (hbi : p <= 2*bi)
    (hi : 1 <= i) (hstrict : 1 < i → b1 < bi)
    (hfirst : i=1 → bi=b1) (hnonwrap : bi+R <= p) :
    i=1 ∧ b1=R ∧ 2*R=p := by
  have h := half_boundary p bi R hbi hR hnonwrap
  have hidx : i=1 := by
    by_cases h0 : i=1
    · exact h0
    · have hh := hstrict (by omega)
      omega
  have hh := hfirst hidx
  omega

theorem later_link_bounds (p R bj : Nat) (hp : p=2*R)
    (hl : R<bj) (hr : bj<p) :
    0<bj-R ∧ bj-R<R ∧ R-1-(bj-R)+1=R-(bj-R) := by omega

theorem equal_level_step (x1 xj b1 bj : Nat)
    (h : (x1 : Int)+1-b1=(xj : Int)+1-bj)
    (hxb : x1<xj) (_hbb : b1<bj) : xj-x1=bj-b1 := by omega

theorem first_zero_exponent (x R : Nat) (h : (x : Int)+1-R=0)
    (hR : 2<=R) : x=R-1 ∧ x-1=R-2 := by omega

theorem strictly_shorter_span (p R bfirst bright : Nat)
    (hp : p=2*R) (hl : R<bfirst) (hr : bright<=p)
    (horder : bfirst<bright) : 0<bright-bfirst ∧ bright-bfirst<R := by omega

-- No algebraic structure beyond commuting endomorphisms fixing zero is
-- needed for the nonzero equal-link primitive.
def actPow {A : Type u} (f : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => f (actPow f n x)

theorem actPow_add {A : Type u} (f : A → A) (n m : Nat) (x : A) :
    actPow f (n+m) x = actPow f n (actPow f m x) := by
  induction n with
  | zero => simp [actPow]
  | succ n ih => rw [Nat.succ_add]; simp [actPow, ih]

theorem actPow_zero {A : Type u} [Zero A] (f : A → A) (hf : f 0=0) (n : Nat) :
    actPow f n 0=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [actPow, ih, hf]

theorem actPow_comm_single {A : Type u} (u v : A → A)
    (h : ∀ x, u (v x)=v (u x)) (n : Nat) (x : A) :
    actPow v n (u x)=u (actPow v n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [actPow, ih]; exact (h _).symm

theorem actPow_comm {A : Type u} (u v : A → A)
    (h : ∀ x, u (v x)=v (u x)) (n m : Nat) (x : A) :
    actPow v n (actPow u m x)=actPow u m (actPow v n x) := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [actPow]; rw [actPow_comm_single u v h, ih]

theorem strict_later_kill {A : Type u} [Zero A] (v : A → A) (hv : v 0=0)
    (f : A) (R s : Nat) (hs : s<R) (hk : actPow v s f=0) :
    actPow v (R-1) f=0 := by
  have he : R-1=(R-1-s)+s := by omega
  rw [he, actPow_add, hk, actPow_zero v hv]

-- If V^s f=U^s g and V^(R-s)g=0, the exact primitive a has
-- Ua=V^(R-1)f and Va=0. Thus d(a e_U∧e_V)=V^(R-1)f e_V.
theorem equal_link_primitive {A : Type u} [Zero A] (u v : A → A)
    (hu : u 0=0) (hcomm : ∀ x, u (v x)=v (u x))
    (f g : A) (R s : Nat) (hs0 : 0<s) (hsR : s<R)
    (hlink : actPow v s f=actPow u s g)
    (hwrap : actPow v (R-s) g=0) :
    let a := actPow u (s-1) (actPow v (R-1-s) g)
    u a=actPow v (R-1) f ∧ v a=0 := by
  dsimp
  constructor
  · have he : R-1=(R-1-s)+s := by omega
    calc
      u (actPow u (s-1) (actPow v (R-1-s) g)) =
          actPow u (s-1+1) (actPow v (R-1-s) g) := rfl
      _ = actPow u s (actPow v (R-1-s) g) := by
            rw [show s-1+1=s by omega]
      _ = actPow v (R-1-s) (actPow u s g) := (actPow_comm u v hcomm _ _ _).symm
      _ = actPow v (R-1-s) (actPow v s f) := by rw [hlink]
      _ = actPow v (R-1) f := by rw [← actPow_add, ← he]
  · have hc : ∀ x, v (u x)=u (v x) := fun x => (hcomm x).symm
    calc
      v (actPow u (s-1) (actPow v (R-1-s) g)) =
          actPow u (s-1) (v (actPow v (R-1-s) g)) := by
            exact actPow_comm_single v u hc (s-1) _ |>.symm
      _ = actPow u (s-1) (actPow v (R-1-s+1) g) := rfl
      _ = actPow u (s-1) (actPow v (R-s) g) := by
            rw [show R-1-s+1=R-s by omega]
      _ = 0 := by rw [hwrap, actPow_zero u hu]

-- Exact coordinate differential, with the conventional e_U,e_V order.
theorem koszul_primitive {A : Type u} [Zero A] [Neg A]
    (u v : A → A) (a target : A) (hn : -(0:A)=0)
    (hu : u a=target) (hv : v a=0) :
    (-(v a),u a)=(0,target) := by simp [hv, hu, hn]

-- First differing coefficient between two formal quotients with common
-- numerator and denominator through degree two, and cubic denominators
-- differing by e. All integer coefficients, not floating evaluation.
def coeff3 (d1 d2 d3 : Int) : Int :=
  let c1 := 2-d1
  let c2 := 1-d1*c1-d2
  0-d1*c2-d2*c1-d3

theorem cubic_serre_gap (d1 d2 d3 e : Int) :
    coeff3 d1 d2 d3 - coeff3 d1 d2 (d3+e)=e := by
  simp only [coeff3]
  omega

#print axioms half_boundary
#print axioms exception_only_first
#print axioms later_link_bounds
#print axioms equal_level_step
#print axioms first_zero_exponent
#print axioms strictly_shorter_span
#print axioms actPow_add
#print axioms actPow_zero
#print axioms actPow_comm_single
#print axioms actPow_comm
#print axioms strict_later_kill
#print axioms equal_link_primitive
#print axioms koszul_primitive
#print axioms cubic_serre_gap
end KWGolod9
