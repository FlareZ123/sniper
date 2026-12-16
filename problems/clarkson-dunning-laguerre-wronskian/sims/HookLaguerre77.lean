import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1500000
open Lean.Grind Std
namespace HookLaguerre77

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast
abbrev Poly (R : Type) := Nat → R

def binom : Nat → Nat → R
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => binom n k + binom n (k+1)

theorem binom_zero (n : Nat) : binom (R:=R) n 0 = 1 := by cases n <;> rfl

theorem binom_above (n k : Nat) (h : n < k) : binom (R:=R) n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [binom]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp only [binom]; rw [ih k (by omega),ih (k+1) (by omega)]; grind

theorem binom_diag (n : Nat) : binom (R:=R) n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [binom]; rw [ih,binom_above n (n+1) (by omega)]; grind

theorem binom_adj (n k : Nat) : ((k:R)+1) * binom n (k+1) = ((n:R)-(k:R)) * binom (R:=R) n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [binom,Semiring.natCast_zero] <;> grind
  | succ n ih =>
    cases k with
    | zero =>
      have h := ih 0
      simp [binom,binom_zero,Semiring.natCast_zero,Semiring.natCast_succ] at h ⊢
      grind
    | succ k =>
      have h := ih k
      have h' := ih (k+1)
      simp only [binom,Semiring.natCast_succ] at ⊢
      simp only [Semiring.natCast_succ] at h'
      grind

-- Literal generalized Laguerre coefficients, with reflection sign s=+1
-- or ordinary monic sign s=-1.
def prodTail (s b : R) : Nat → Nat → R
  | 0,_ => 1
  | n+1,k => if k<n+1 then s*(b+((n:R)+1))*prodTail s b n k else 1

theorem prod_diag (s b : R) (n : Nat) : prodTail s b n n=1 := by
  cases n <;> simp [prodTail]

theorem prod_factor (s b : R) (n k : Nat) (hk : k<n) :
    prodTail s b n k=s*(b+((k:R)+1))*prodTail s b n (k+1) := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    by_cases h : k<n
    · simp [prodTail,show k<n+1 by omega,show k+1<n+1 by omega,ih k h]
      grind
    · have h' : k=n := by omega
      subst k
      simp [prodTail,prod_diag]

def lag (s b : R) (n : Nat) : Poly R := fun k => binom n k*prodTail s b n k

theorem lag_coeff (s b : R) (n k : Nat) :
    ((n:R)-(k:R))*lag s b n k = s*(b+((k:R)+1))*((k:R)+1)*lag s b n (k+1) := by
  by_cases hk : k<n
  · have hp := prod_factor s b n k hk
    have hb := binom_adj (R:=R) n k
    simp only [lag]
    rw [hp]
    grind
  · have hz := binom_above (R:=R) n (k+1) (by omega)
    simp only [lag,hz]
    by_cases h : k=n
    · subst k; grind
    · rw [binom_above (R:=R) n k (by omega)]; grind

def tail (p : Poly R) : Poly R := fun k => p (k+1)
def plus (p q : Poly R) : Poly R := fun k => p k+q k
def scale (a : R) (p : Poly R) : Poly R := fun k => a*p k
def sub (p q : Poly R) : Poly R := plus p (scale (-1) q)
def deriv (p : Poly R) : Poly R := fun k => ((k:R)+1)*p (k+1)
def xMul (p : Poly R) : Poly R
  | 0 => 0
  | k+1 => p k

-- Exact coefficient convolution, no finiteness hypothesis needed.
def mul : Nat → Poly R → Poly R → R
  | 0,p,q => p 0*q 0
  | k+1,p,q => p 0*q (k+1)+mul k (tail p) q

def times (p q : Poly R) : Poly R := fun k => mul k p q

theorem mul_plus_left (k : Nat) (p q r : Poly R) :
    mul k (plus p q) r=mul k p r+mul k q r := by
  induction k generalizing p q with
  | zero => simp [mul,plus]; grind
  | succ k ih =>
    simp only [mul,plus,show tail (plus p q)=plus (tail p) (tail q) by rfl,ih]
    grind

theorem mul_scale_left (k : Nat) (a : R) (p q : Poly R) :
    mul k (scale a p) q=a*mul k p q := by
  induction k generalizing p with
  | zero => simp [mul,scale]; grind
  | succ k ih =>
    simp only [mul,scale,show tail (scale a p)=scale a (tail p) by rfl,ih]
    grind

theorem mul_plus_right (k : Nat) (p q r : Poly R) :
    mul k p (plus q r)=mul k p q+mul k p r := by
  induction k generalizing p with
  | zero => simp [mul,plus]; grind
  | succ k ih => simp only [mul,plus,ih]; grind

theorem mul_scale_right (k : Nat) (a : R) (p q : Poly R) :
    mul k p (scale a q)=a*mul k p q := by
  induction k generalizing p with
  | zero => simp [mul,scale]; grind
  | succ k ih => simp only [mul,scale,ih]; grind

theorem mul_x_left (k : Nat) (p q : Poly R) :
    mul k (xMul p) q=xMul (times p q) k := by
  cases k with
  | zero => simp [mul,xMul]; grind
  | succ k => simp [mul,xMul,show tail (xMul p)=p by rfl,times]; grind

theorem mul_x_right (k : Nat) (p q : Poly R) :
    mul k p (xMul q)=xMul (times p q) k := by
  induction k generalizing p with
  | zero => simp [mul,xMul]; grind
  | succ k ih =>
    cases k with
    | zero => simp [mul,xMul,times]; grind
    | succ k =>
      change p 0*q (k+1)+mul (k+1) (tail p) (xMul q)=p 0*q (k+1)+mul k (tail p) q
      rw [ih]
      rfl

theorem deriv_times (p q : Poly R) :
    deriv (times p q)=plus (times (deriv p) q) (times p (deriv q)) := by
  funext k
  induction k generalizing p q with
  | zero => simp [deriv,times,mul,plus,tail,Semiring.natCast_zero,Semiring.natCast_one]; grind
  | succ k ih =>
    have ht : tail (deriv p)=plus (deriv (tail p)) (tail (tail p)) := by
      funext j
      simp [tail,deriv,plus,Semiring.natCast_succ]; grind
    have hh := ih (tail p) q
    simp only [deriv,times,plus] at hh
    simp only [deriv,times,plus,mul,Semiring.natCast_succ,ht,mul_plus_left]
    -- Unfold exactly one convolution on the remaining shifted first term.
    have he : mul (k+1) (tail p) q=p 1*q (k+1)+mul k (tail (tail p)) q := rfl
    simp only [tail,deriv] at hh he ⊢
    grind

theorem deriv_plus (p q : Poly R) : deriv (plus p q)=plus (deriv p) (deriv q) := by
  funext k; simp [deriv,plus]; grind

theorem deriv_scale (a : R) (p : Poly R) : deriv (scale a p)=scale a (deriv p) := by
  funext k; simp [deriv,scale]; grind

theorem deriv_x (p : Poly R) : deriv (xMul p)=plus p (xMul (deriv p)) := by
  funext k
  cases k <;> simp [deriv,xMul,plus,Semiring.natCast_zero,Semiring.natCast_succ] <;> grind

-- The ODEs hold for the literal coefficient products, for all a,b,k.
def uPoly (beta : R) (a : Nat) : Poly R := lag 1 (-beta) a
def vPoly (beta : R) (b : Nat) : Poly R := lag (-1) beta b

theorem u_ode (beta : R) (a : Nat) :
    plus (xMul (deriv (deriv (uPoly beta a))))
      (plus (xMul (deriv (uPoly beta a))) (scale (1-beta) (deriv (uPoly beta a))))
    = scale (a:R) (uPoly beta a) := by
  funext k
  have h := lag_coeff (R:=R) 1 (-beta) a k
  cases k with
  | zero => simp [uPoly,xMul,deriv,plus,scale,Semiring.natCast_zero] at h ⊢; grind
  | succ k => simp [uPoly,xMul,deriv,plus,scale,Semiring.natCast_succ] at h ⊢; grind

theorem v_ode (beta : R) (b : Nat) :
    plus (xMul (deriv (deriv (vPoly beta b))))
      (plus (scale (-1) (xMul (deriv (vPoly beta b)))) (scale (1+beta) (deriv (vPoly beta b))))
    = scale (-(b:R)) (vPoly beta b) := by
  funext k
  have h := lag_coeff (R:=R) (-1) beta b k
  cases k with
  | zero => simp [vPoly,xMul,deriv,plus,scale,Semiring.natCast_zero] at h ⊢; grind
  | succ k => simp [vPoly,xMul,deriv,plus,scale,Semiring.natCast_succ] at h ⊢; grind

-- Literal coefficient expression for the monic hook antiderivative.
def hookExpr (beta : R) (u v : Poly R) : Poly R :=
    plus (xMul (sub (times (deriv u) v) (times u (deriv v))))
      (plus (xMul (times u v)) (scale (-beta) (times u v)))

theorem hook_deriv (beta : R) (a b : Nat) :
    deriv (hookExpr beta (uPoly beta a) (vPoly beta b)) =
      scale ((a:R)+(b:R)+1) (times (uPoly beta a) (vPoly beta b)) := by
  let u := uPoly beta a
  let v := vPoly beta b
  change deriv (hookExpr beta u v)=scale ((a:R)+(b:R)+1) (times u v)
  funext k
  have hu := congrArg (fun p => mul k p v) (u_ode beta a)
  have hv := congrArg (fun q => mul k u q) (v_ode beta b)
  change mul k (plus (xMul (deriv (deriv u))) (plus (xMul (deriv u)) (scale (1-beta) (deriv u)))) v =
    mul k (scale (a:R) u) v at hu
  change mul k u (plus (xMul (deriv (deriv v))) (plus (scale (-1) (xMul (deriv v))) (scale (1+beta) (deriv v)))) =
    mul k u (scale (-(b:R)) v) at hv
  simp only [mul_plus_left,mul_scale_left,mul_x_left] at hu
  simp only [mul_plus_right,mul_scale_right,mul_x_right] at hv
  simp only [hookExpr,sub,deriv_plus,deriv_x,deriv_scale,deriv_times]
  cases k <;> simp only [plus,scale,xMul,times] at hu hv ⊢ <;> grind

-- The pointwise jet identity is the exact scalar ODE cancellation used in
-- the antiderivative formula, with no numerical specialization.
theorem hook_jet_deriv (x beta a b u v u1 v1 u2 v2 : R)
    (hu : x*u2+(x+1-beta)*u1=a*u)
    (hv : x*v2+(1+beta-x)*v1= -b*v) :
    (u1*v-u*v1)+x*(u2*v-u*v2)+u*v+(x-beta)*(u1*v+u*v1)=(a+b+1)*u*v := by
  have h1 := congrArg (fun z => z*v) hu
  have h2 := congrArg (fun z => u*z) hv
  grind

theorem nonzero_collision (x beta n u v u1 v1 : R)
    (hx : x≠0) (hn : n≠0) (hu : u=0 → u1≠0) (hv : v=0 → v1≠0) :
    (x*(u1*v-u*v1)+(x-beta)*u*v=0 ∧ n*u*v=0) ↔ (u=0 ∧ v=0) := by
  constructor
  · rintro ⟨h,h'⟩
    by_cases hz : u=0
    · have hh := hu hz; grind
    · have hvz : v=0 := by grind
      have hh := hv hvz
      grind
  · rintro ⟨rfl,rfl⟩; grind

theorem triple_jet (n u v u1 v1 u2 v2 : R) (hn : n≠0) (hu : u=0) (hv : v=0)
    (hu1 : u1≠0) (hv1 : v1≠0) :
    n*u*v=0 ∧ n*(u1*v+u*v1)=0 ∧ n*(u2*v+2*u1*v1+u*v2)≠0 := by grind

-- Exact residual resultant for a=b=2, computed by the Sylvester determinant
-- or Euclidean elimination: u=x^2+(4-2β)x+(2-β)(1-β),
-- v=x^2-(4+2β)x+(2+β)(1+β).
theorem quadratic_difference (x beta : R) :
    (x^2+(4-2*beta)*x+(2-beta)*(1-beta))-
      (x^2-(4+2*beta)*x+(2+beta)*(1+beta))=8*x-6*beta := by grind

theorem hook22_residual (beta : R) :
    64*((3*beta/4)^2+(4-2*beta)*(3*beta/4)+(2-beta)*(1-beta))=4*(beta^2+32) := by grind

theorem hook22_no_real_collision (x beta : R)
    (hu : x^2+(4-2*beta)*x+(2-beta)*(1-beta)=0)
    (hv : x^2-(4+2*beta)*x+(2+beta)*(1+beta)=0) : False := by
  have h := quadratic_difference x beta
  have hh : x=3*beta/4 := by grind
  have hR := hook22_residual beta
  rw [hh] at hu
  have hs : 0≤beta^2 := OrderedRing.sq_nonneg
  grind

-- First Hermite correction in the large-parameter Laguerre recurrence.
theorem hermite_correction_coeff (n : R) :
    n^2+2*n+1=(n+1)^2 ∧
    n^2*(n-1)+n*(n-1)*(n-2)/3-n*(n-1)^2=(n+1)*n*(n-1)/3 ∧
    n*(n-1)*(n-2)*(n-3)/3=n*((n-1)*(n-2)*(n-3)/3) := by grind

theorem hermite_center_offset (n h g : R) (hn : n≠0) (hh : h≠0)
    (hr : h= -(n-2)*g) :
    (n^2*h+n*(n-1)*(n-2)*g/3)/(n*h)=(2*n+1)/3 := by grind

#print axioms lag_coeff
#print axioms deriv_times
#print axioms u_ode
#print axioms v_ode
#print axioms hook_deriv
#print axioms hook_jet_deriv
#print axioms nonzero_collision
#print axioms triple_jet
#print axioms hook22_residual
#print axioms hook22_no_real_collision
#print axioms hermite_correction_coeff
#print axioms hermite_center_offset
end HookLaguerre77
