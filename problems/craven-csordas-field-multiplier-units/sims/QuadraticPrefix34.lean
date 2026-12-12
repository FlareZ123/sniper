import Std

/-! Degree-local obstructions for multiplier sequences in quadratic-defect fields.
The first theorem uses actual field elements and existential Artin--Schreier
roots, not an abstract trace pairing. No finiteness or perfectness is assumed.
-/
namespace QuadraticPrefix34
open Lean.Grind
universe u
variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

def AS (x : K) : K := x*x+x

def InAS (a : K) : Prop := ∃ x : K, AS x = a

theorem as_self (x : K) : InAS (AS x) := ⟨x,rfl⟩

theorem as_zero : InAS (0:K) := ⟨0, by unfold AS; grind⟩

theorem as_add (h2 : (1:K)+1=0) {a b : K} (ha : InAS a) (hb : InAS b) : InAS (a+b) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  refine ⟨x+y,?_⟩
  unfold AS at *
  grind

-- A proper Artin--Schreier image has no scalar stabilizers except 0 and 1.
theorem as_stabilizer (h2 : (1:K)+1=0) (hproper : ∃ z : K, ¬ InAS z)
    (t : K) (hstable : ∀ a : K, InAS a → InAS (t*a)) : t=0 ∨ t=1 := by
  classical
  by_cases h : t=0 ∨ t=1
  · exact h
  exfalso
  have ht0 : t≠0 := by intro e; exact h (Or.inl e)
  have ht1 : t≠1 := by intro e; exact h (Or.inr e)
  have ht : t*t+t≠0 := by
    intro e
    have e' : t*(t+1)=0 := by grind
    have he := Field.of_mul_eq_zero e'
    rcases he with he | he
    · exact ht0 he
    · apply ht1; grind
  obtain ⟨z,hz⟩ := hproper
  let x := z*(t*t+t)⁻¹
  have inv := Field.mul_inv_cancel ht
  have hx := hstable (AS x) (as_self x)
  have hx' := hstable (t*AS x) hx
  have hs := as_add h2 hx' (as_self (t*x))
  have e : t*(t*AS x)+AS (t*x)=z := by
    unfold AS
    dsimp [x]
    grind
  exact hz (e ▸ hs)

-- A quadratic root provides the normalized Artin--Schreier constant.
theorem normalized_root (h2 : (1:K)+1=0) (D C y t : K)
    (ht : D*t=1) (hy : y*y+D*y+C=0) : InAS (C*t*t) := by
  refine ⟨y*t,?_⟩
  unfold AS
  grind

-- Multipliers on consecutive quadratic coefficients: no trace-space hypothesis.
theorem normalized_quadratic_weights (h2 : (1:K)+1=0)
    (hproper : ∃ z : K, ¬ InAS z) (h : K) (hnz : h≠0)
    (htest : ∀ b : K, ∃ y : K, y*y+(b+1)*y+h*b=0) : h=1 := by
  have stable : ∀ a : K, InAS a → InAS (h*a) := by
    intro a ha
    obtain ⟨z,hz⟩ := ha
    by_cases hz0 : z=0
    · have hza : a=0 := by unfold AS at hz; grind
      rw [hza,Semiring.mul_zero]
      exact as_zero
    · let b := z⁻¹+1
      obtain ⟨y,hy⟩ := htest b
      have zi := Field.mul_inv_cancel hz0
      have hb : (b+1)*z=1 := by dsimp [b]; grind
      have hr := normalized_root h2 (b+1) (h*b) y z hb hy
      have he : h*b*z*z=h*a := by
        unfold AS at hz
        dsimp [b]
        grind
      exact he ▸ hr
  exact (as_stabilizer h2 hproper h stable).resolve_left hnz

-- The actual quadratic retained from the product of two split quadratics
-- X^2+X+AS x and X^2+X+AS y has no root for some x,y.
theorem char2_quartic_obstruction (h2 : (1:K)+1=0)
    (hproper : ∃ z : K, ¬ InAS z)
    (hsize : ∃ c : K, InAS c ∧ c≠0 ∧ c≠1) :
    ∃ x y : K, ∀ w : K, w*w+(AS x+AS y+1)*w+AS x*AS y ≠ 0 := by
  classical
  by_cases he : ∃ x y : K, ∀ w : K, w*w+(AS x+AS y+1)*w+AS x*AS y ≠ 0
  · exact he
  exfalso
  have allroot : ∀ x y : K, ∃ w : K, w*w+(AS x+AS y+1)*w+AS x*AS y = 0 := by
    intro x y
    by_cases hr : ∃ w : K, w*w+(AS x+AS y+1)*w+AS x*AS y = 0
    · exact hr
    exfalso
    apply he
    refine ⟨x,y,?_⟩
    intro w hw
    exact hr ⟨w,hw⟩
  obtain ⟨c,hc,hc0,hc1⟩ := hsize
  have hd : c+1≠0 := by intro h; apply hc1; grind
  let t := (c+1)⁻¹
  have ht : (c+1)*t=1 := Field.mul_inv_cancel hd
  have ht0 : t*t≠0 := by intro h; have h' := Field.of_mul_eq_zero h; grind
  have ht1 : t*t≠1 := by
    intro h
    have hh : (t+1)*(t+1)=0 := by grind
    have hh' := Field.of_mul_eq_zero hh
    apply hc0
    grind
  have stable : ∀ a : K, InAS a → InAS ((t*t)*a) := by
    intro a ha
    have hab := as_add h2 ha hc
    obtain ⟨x,hx⟩ := ha
    obtain ⟨y,hy⟩ := hab
    obtain ⟨w,hw⟩ := allroot x y
    rw [hx,hy] at hw
    have hw' : w*w+(c+1)*w+a*(a+c)=0 := by grind
    have hn := normalized_root h2 (c+1) (a*(a+c)) w t ht hw'
    have hs := as_add h2 hn (as_self (a*t))
    have hid : a*(a+c)*t*t+AS (a*t)=(t*t)*a := by unfold AS; grind
    exact hid ▸ hs
  exact (as_stabilizer h2 hproper (t*t) stable).elim ht0 ht1

-- Literal evaluation of the split quartic and its even part. This identity
-- identifies the exact polynomial whose roots the preceding theorem excludes.
theorem char2_quartic_expansion (h2 : (1:K)+1=0) (x y X : K) :
    (X+x)*(X+x+1)*(X+y)*(X+y+1) =
      X*X*X*X + (AS x+AS y+1)*(X*X) + AS x*AS y + (AS x+AS y)*X := by
  unfold AS
  grind

theorem char2_even_quartic_no_root (h2 : (1:K)+1=0)
    (hproper : ∃ z : K, ¬ InAS z)
    (hsize : ∃ c : K, InAS c ∧ c≠0 ∧ c≠1) :
    ∃ x y : K, ∀ X : K,
      X*X*X*X + (AS x+AS y+1)*(X*X) + AS x*AS y ≠ 0 := by
  obtain ⟨x,y,h⟩ := char2_quartic_obstruction h2 hproper hsize
  refine ⟨x,y,?_⟩
  intro X hx
  apply h (X*X)
  grind

-- One-root replacements of a split binomial X^d-r^d. The geometric
-- convolution has exactly the inner contributions given by this recurrence.
def geom : Nat → K → K
  | 0, _ => 0
  | n+1, s => geom n s+s^n

def inner : Nat → K → K → K → K
  | 0, _, _, _ => 0
  | n+1, s, u, v => inner n s u v+(1-u)*(s-v)*s^n

theorem inner_geometric (n : Nat) (s u v : K) :
    inner n s u v=(1-u)*(s-v)*geom n s := by
  induction n with
  | zero => simp [inner,geom,Semiring.mul_zero]
  | succ n ih => simp only [inner,geom,ih]; grind

theorem geom_shift (n : Nat) (s : K) : geom (n+1) s=1+s*geom n s := by
  induction n with
  | zero => simp only [geom,Semiring.pow_zero]; grind
  | succ n ih =>
    simp only [geom,Semiring.pow_succ] at ih ⊢
    grind

def middle (s L S u v : K) : K := -u-v*S+(1-u)*(s-v)*L

def constant (S u v : K) : K := u*v*S

-- All possible constants with one fixed middle coefficient; neither
-- characteristic nor a finite-field trace is used.
theorem fixed_middle_all_constants (s L S : K) (hL : L≠0) (hS : S≠0)
    (hv : s+L⁻¹≠0) (C : K) :
    ∃ u : K, middle s L S u (s+L⁻¹)= -1-(s+L⁻¹)*S ∧
      constant S u (s+L⁻¹)=C := by
  have hLinv := Field.mul_inv_cancel hL
  have hvs : (s+L⁻¹)*S≠0 := by
    intro h; exact (Field.of_mul_eq_zero h).elim hv hS
  have hi := Field.mul_inv_cancel hvs
  refine ⟨C*((s+L⁻¹)*S)⁻¹,?_⟩
  unfold middle constant
  constructor <;> grind

-- Square subfield arithmetic in characteristic two.
def Sq (a : K) : Prop := ∃ b : K, b*b=a

theorem sq_add (h2 : (1:K)+1=0) {a b : K} (ha : Sq a) (hb : Sq b) : Sq (a+b) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨x+y,by grind⟩

theorem sq_mul {a b : K} (ha : Sq a) (hb : Sq b) : Sq (a*b) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨x*y,by grind⟩

theorem square_linear_independent (h2 : (1:K)+1=0) (u a b : K) (hu : ¬ Sq u)
    (ha : Sq a) (hb : Sq b) (h : a+b*u=0) : a=0 ∧ b=0 := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  have hb0 : b=0 := by
    by_cases hz : b=0
    · exact hz
    exfalso
    have hy0 : y≠0 := by intro e; apply hz; grind
    have hi := Field.mul_inv_cancel hy0
    exact hu ⟨x*y⁻¹,by grind⟩
  grind
theorem inseparable_middle_zero (h2 : (1:K)+1=0) (s L S u v A : K)
    (hA1 : A=1+s*L) (hA2 : A=S+L)
    (hv : v*(L*u+A)=A*u+s*L) : middle s L S u v=0 := by
  unfold middle
  grind

theorem inseparable_projection (h2 : (1:K)+1=0) (s L S A u : K)
    (hs : ∃ z : K, s=(z*z)*(z*z)) (hLsq : Sq L) (hAsq : Sq A) (hSsq : Sq S)
    (hA1 : A=1+s*L) (hA2 : A=S+L)
    (hL0 : L≠0) (hA0 : A≠0) (hS0 : S≠0) (hu : ¬ Sq u) :
    ∃ v : K, middle s L S u v=0 ∧ ∀ Y : K, Y*Y+constant S u v≠0 := by
  have hsquare : Sq s := by
    obtain ⟨z,hz⟩ := hs
    exact ⟨z*z,hz.symm⟩
  have hd : L*u+A≠0 := by
    intro h
    have h' : A+L*u=0 := by grind
    exact hA0 (square_linear_independent h2 u A L hu hAsq hLsq h').1
  let v := (A*u+s*L)*(L*u+A)⁻¹
  have hi := Field.mul_inv_cancel hd
  have hv : v*(L*u+A)=A*u+s*L := by dsimp [v]; grind
  refine ⟨v,inseparable_middle_zero h2 s L S u v A hA1 hA2 hv,?_⟩
  have huv : ¬ Sq (u*v) := by
    intro hk
    let k := u*v
    have he : A*(u*u+k)+(s*L+k*L)*u=0 := by dsimp [k]; grind
    have hks : Sq k := hk
    have h1 : Sq (A*(u*u+k)) := sq_mul hAsq (sq_add h2 ⟨u,rfl⟩ hks)
    have h2' : Sq (s*L+k*L) := sq_add h2 (sq_mul hsquare hLsq) (sq_mul hks hLsq)
    obtain ⟨hz1,hz2⟩ := square_linear_independent h2 u _ _ hu h1 h2' he
    have hk1 : k=u*u := by
      have hz := (Field.of_mul_eq_zero hz1).resolve_left hA0
      grind
    have hk2 : k=s := by
      have hz : (s+k)*L=0 := by grind
      have h := (Field.of_mul_eq_zero hz).resolve_right hL0
      grind
    obtain ⟨z,hz⟩ := hs
    have hh : (u+z*z)*(u+z*z)=0 := by grind
    have h := (Field.of_mul_eq_zero hh).elim id id
    exact hu ⟨z,by grind⟩
  intro Y hY
  obtain ⟨t,ht⟩ := hSsq
  have ht0 : t≠0 := by intro h; apply hS0; grind
  have hti := Field.mul_inv_cancel ht0
  apply huv
  refine ⟨Y*t⁻¹,?_⟩
  unfold constant at hY
  grind

#print axioms inner_geometric
#print axioms geom_shift
#print axioms fixed_middle_all_constants
#print axioms sq_add
#print axioms sq_mul
#print axioms square_linear_independent
#print axioms inseparable_middle_zero
#print axioms inseparable_projection
#print axioms as_add
#print axioms as_stabilizer
#print axioms normalized_root
#print axioms normalized_quadratic_weights
#print axioms char2_quartic_obstruction
#print axioms char2_quartic_expansion
#print axioms char2_even_quartic_no_root
end QuadraticPrefix34
