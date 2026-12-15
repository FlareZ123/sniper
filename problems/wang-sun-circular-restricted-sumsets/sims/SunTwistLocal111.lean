import Std

open Lean.Grind
set_option warningAsError true

namespace SunTwistLocal111

structure M2 (F : Type) where
  a : F
  b : F
  c : F
  d : F
  deriving DecidableEq

variable {F : Type} [CommRing F]

def zero : M2 F := ⟨0,0,0,0⟩
def one : M2 F := ⟨1,0,0,1⟩
def add (X Y : M2 F) : M2 F := ⟨X.a+Y.a,X.b+Y.b,X.c+Y.c,X.d+Y.d⟩
def scale (s : F) (X : M2 F) : M2 F := ⟨s*X.a,s*X.b,s*X.c,s*X.d⟩
def mul (X Y : M2 F) : M2 F :=
  ⟨X.a*Y.a+X.b*Y.c,X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c,X.c*Y.b+X.d*Y.d⟩
def tr (X : M2 F) : F := X.a+X.d
def det (X : M2 F) : F := X.a*X.d-X.b*X.c
def T (z x : F) : M2 F := ⟨x*z,-1,x*(x-1)*z,-x⟩

theorem det_T (z x : F) : det (T z x) = -x*z := by
  simp [det,T]; grind

theorem det_mul (X Y : M2 F) : det (mul X Y) = det X * det Y := by
  simp [det,mul]; grind

theorem det_scale (s : F) (X : M2 F) : det (scale s X) = s*s*det X := by
  simp [det,scale]; grind

theorem mul_assoc (X Y Z : M2 F) : mul (mul X Y) Z = mul X (mul Y Z) := by
  cases X; cases Y; cases Z; simp [mul]; grind

theorem mul_add (X Y Z : M2 F) : mul X (add Y Z) = add (mul X Y) (mul X Z) := by
  cases X; cases Y; cases Z; simp [mul,add]; grind

theorem add_mul (X Y Z : M2 F) : mul (add X Y) Z = add (mul X Z) (mul Y Z) := by
  cases X; cases Y; cases Z; simp [mul,add]; grind

theorem trace_cycle (X Y : M2 F) : tr (mul X Y) = tr (mul Y X) := by
  simp [tr,mul]; grind

-- The first coordinate is the ordinary transfer product; the second is
-- the sum of all single-site correction products (the epsilon coefficient).
structure Jet (F : Type) where
  A : M2 F
  B : M2 F

def jzero : Jet F := ⟨zero,zero⟩
def jone : Jet F := ⟨one,zero⟩
def jadd (U V : Jet F) : Jet F := ⟨add U.A V.A,add U.B V.B⟩
def jscale (s : F) (U : Jet F) : Jet F := ⟨scale s U.A,scale s U.B⟩
def jmul (U V : Jet F) : Jet F :=
  ⟨mul U.A V.A,add (mul U.B V.A) (mul U.A V.B)⟩

theorem jmul_assoc (U V W : Jet F) : jmul (jmul U V) W = jmul U (jmul V W) := by
  rcases U with ⟨⟨a,b,c,d⟩,⟨e,f,g,h⟩⟩
  rcases V with ⟨⟨i,j,k,l⟩,⟨m,n,o,p⟩⟩
  rcases W with ⟨⟨q,r,s,t⟩,⟨u,v,w,x⟩⟩
  simp [jmul,mul,add]; grind

theorem jmul_one (U : Jet F) : jmul jone U = U := by
  rcases U with ⟨⟨a,b,c,d⟩,⟨e,f,g,h⟩⟩
  simp [jmul,jone,mul,add,zero,one]; grind

def jprod : List (Jet F) → Jet F
  | [] => jone
  | x::xs => jmul x (jprod xs)

theorem jprod_append (xs ys : List (Jet F)) :
    jprod (xs++ys) = jmul (jprod xs) (jprod ys) := by
  induction xs with
  | nil => simp [jprod,jmul_one]
  | cons x xs ih => simp only [List.cons_append,jprod,ih,jmul_assoc]

-- The factors multiplying local corrected matrices, after common scaling.
theorem ratio_one (t r w0 w1 : F) (h : t*w1 = (t+r)*w0) :
    t*(t-1)*w1 = (t+r)*(t-1)*w0 := by grind

theorem ratio_two (t r w0 w1 w2 : F)
    (h1 : t*w1 = (t+r)*w0) (h2 : (t-1)*w2 = (t+r-1)*w1) :
    t*(t-1)*w2 = (t+r)*(t+r-1)*w0 := by
  calc
    t*(t-1)*w2 = t*((t-1)*w2) := by grind
    _ = t*((t+r-1)*w1) := by rw [h2]
    _ = (t+r-1)*(t*w1) := by grind
    _ = (t+r-1)*((t+r)*w0) := by rw [h1]
    _ = (t+r)*(t+r-1)*w0 := by grind

-- All exterior corrections enter the same unknown Q; local row equations
-- depend on the outside factors only through Q and the ordinary product R.
def pairing (Q R : M2 F) (U : Jet F) : F := tr (mul U.A Q)-tr (mul U.B R)

theorem split_constraint (h a : F) (U V : Jet F)
    (eq : h*tr (jmul U V).A = a*tr (jmul U V).B) :
    pairing (add (scale h V.A) (scale (-a) V.B)) (scale a V.A) U = 0 := by
  simp [pairing,jmul,tr,mul,add,scale] at *; grind

-- Finite row-span formulation, independent of a particular elimination algorithm.
inductive Span (rows : List (Jet F)) : Jet F → Prop where
  | zero : Span rows jzero
  | row (U : Jet F) : U ∈ rows → Span rows U
  | add {U V : Jet F} : Span rows U → Span rows V → Span rows (jadd U V)
  | scale (s : F) {U : Jet F} : Span rows U → Span rows (jscale s U)

theorem annihilator_span (rows : List (Jet F)) (Q R : M2 F)
    (h : ∀ U ∈ rows, pairing Q R U = 0) {U : Jet F} (hs : Span rows U) :
    pairing Q R U = 0 := by
  induction hs with
  | zero => simp [pairing,jzero,zero,tr,mul]; grind
  | row U hm => exact h U hm
  | add _ _ h1 h2 => simp [pairing,jadd,add,tr,mul] at *; grind
  | scale s _ h1 => simp [pairing,jscale,scale,tr,mul] at *; grind

def e11 : Jet F := ⟨zero,⟨1,0,0,0⟩⟩
def e12 : Jet F := ⟨zero,⟨0,1,0,0⟩⟩
def e21 : Jet F := ⟨zero,⟨0,0,1,0⟩⟩
def e22 : Jet F := ⟨zero,⟨0,0,0,1⟩⟩

theorem full_correction_span_contradiction (rows : List (Jet F)) (Q R : M2 F)
    (h : ∀ U ∈ rows, pairing Q R U = 0)
    (h11 : Span rows e11) (h12 : Span rows e12)
    (h21 : Span rows e21) (h22 : Span rows e22) (hd : det R ≠ 0) : False := by
  have p11 := annihilator_span rows Q R h h11
  have p12 := annihilator_span rows Q R h h12
  have p21 := annihilator_span rows Q R h h21
  have p22 := annihilator_span rows Q R h h22
  simp [e11,e12,e21,e22,pairing,zero,tr,mul,det] at *
  grind

end SunTwistLocal111

#print axioms SunTwistLocal111.det_T
#print axioms SunTwistLocal111.det_mul
#print axioms SunTwistLocal111.det_scale
#print axioms SunTwistLocal111.mul_assoc
#print axioms SunTwistLocal111.mul_add
#print axioms SunTwistLocal111.add_mul
#print axioms SunTwistLocal111.trace_cycle
#print axioms SunTwistLocal111.jmul_assoc
#print axioms SunTwistLocal111.jmul_one
#print axioms SunTwistLocal111.jprod_append
#print axioms SunTwistLocal111.ratio_one
#print axioms SunTwistLocal111.ratio_two
#print axioms SunTwistLocal111.split_constraint
#print axioms SunTwistLocal111.annihilator_span
#print axioms SunTwistLocal111.full_correction_span_contradiction
