import Std

/- Independent explicit low-degree counterexample to Hermoso--Alcazar's
   rational-Wronskian conjecture. Polynomial expressions over integers,
   ordinary formal differentiation, rational functions as numerator /
   denominator, and pointwise Wronskian over Q away from the poles. -/
namespace Wronskian116

inductive Poly where
  | C (c : Int)
  | X
  | add (p q : Poly)
  | mul (p q : Poly)
  | neg (p : Poly)
  deriving Repr

def Poly.eval : Poly → Rat → Rat
  | .C c, _ => (c : Rat)
  | .X, x => x
  | .add p q, x => p.eval x + q.eval x
  | .mul p q, x => p.eval x * q.eval x
  | .neg p, x => -(p.eval x)

def Poly.deriv : Poly → Poly
  | .C _ => .C 0
  | .X => .C 1
  | .add p q => .add p.deriv q.deriv
  | .mul p q => .add (.mul p.deriv q) (.mul p q.deriv)
  | .neg p => .neg p.deriv

instance : Add Poly := ⟨Poly.add⟩
instance : Mul Poly := ⟨Poly.mul⟩
instance : Neg Poly := ⟨Poly.neg⟩
instance : Sub Poly := ⟨fun p q => p + -q⟩
instance (n : Nat) : OfNat Poly n := ⟨.C (Int.ofNat n)⟩

def Poly.pow (p : Poly) : Nat → Poly
  | 0 => 1
  | n+1 => p * p.pow n
instance : HPow Poly Nat Poly := ⟨Poly.pow⟩

structure RF where
  num : Poly
  den : Poly

def RF.eval (f : RF) (x : Rat) : Rat := f.num.eval x / f.den.eval x

def RF.deriv (f : RF) : RF :=
  ⟨f.num.deriv * f.den - f.num * f.den.deriv, f.den * f.den⟩

def RF.valid (f : RF) : Prop := ∃ x : Rat, f.den.eval x ≠ 0

def RF.simplePole (f : RF) (a : Rat) : Prop :=
  f.den.eval a = 0 ∧ f.den.deriv.eval a ≠ 0 ∧ f.num.eval a ≠ 0

def commonDomain (f g h : RF) (x : Rat) : Prop :=
  f.den.eval x ≠ 0 ∧ g.den.eval x ≠ 0 ∧ h.den.eval x ≠ 0

def independent (f g h : RF) : Prop :=
  ∀ a b c : Rat, (∀ x : Rat, commonDomain f g h x →
    a * f.eval x + b * g.eval x + c * h.eval x = 0) →
    a = 0 ∧ b = 0 ∧ c = 0

def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def wronskian (f g h : RF) (x : Rat) : Rat :=
  det3 (f.eval x) (g.eval x) (h.eval x)
    (f.deriv.eval x) (g.deriv.eval x) (h.deriv.eval x)
    (f.deriv.deriv.eval x) (g.deriv.deriv.eval x) (h.deriv.deriv.eval x)

def Q : Poly := .add (.mul .X .X) (.C (-1))
def A : Poly := .add .X (.C 1)
def B : Poly := .add .X (.C (-1))
def U : Poly := .mul (.mul A A) (.mul A A)
def V : Poly := .mul (.mul B B) (.mul B B)
def M : Poly := .mul Q Q

def F : RF := ⟨U+V,Q⟩
def G : RF := ⟨U+(.C 2)*V,Q⟩
def H : RF := ⟨U+V+M,Q⟩

-- Fully evaluated polynomial jets, from the recursive formal derivative.
@[simp] theorem eval_add (p q : Poly) (x : Rat) : (p+q).eval x = p.eval x + q.eval x := rfl
@[simp] theorem eval_mul (p q : Poly) (x : Rat) : (p*q).eval x = p.eval x * q.eval x := rfl
@[simp] theorem eval_neg (p : Poly) (x : Rat) : (-p).eval x = -p.eval x := rfl
@[simp] theorem eval_sub (p q : Poly) (x : Rat) : (p-q).eval x = p.eval x - q.eval x := by
  change p.eval x + -(q.eval x) = p.eval x - q.eval x
  grind
@[simp] theorem deriv_add (p q : Poly) : (p+q).deriv = p.deriv+q.deriv := rfl
@[simp] theorem deriv_mul (p q : Poly) : (p*q).deriv = p.deriv*q+p*q.deriv := rfl
@[simp] theorem deriv_neg (p : Poly) : (-p).deriv = -p.deriv := rfl
@[simp] theorem deriv_sub (p q : Poly) : (p-q).deriv = p.deriv-q.deriv := rfl

-- A common denominator cancels through the second-order quotient jet.
def jet0 (u q : Rat) : Rat := u/q
def jet1 (u u1 q q1 : Rat) : Rat := (u1*q-u*q1)/(q*q)
def jet2 (u u1 u2 q q1 q2 : Rat) : Rat :=
  u2/q - 2*u1*q1/q^2 - u*q2/q^2 + 2*u*q1^2/q^3

theorem eval_d1 (f : RF) (x : Rat) : f.deriv.eval x =
    jet1 (f.num.eval x) (f.num.deriv.eval x) (f.den.eval x) (f.den.deriv.eval x) := by
  simp [RF.eval, RF.deriv, jet1]

theorem eval_d2 (f : RF) (x : Rat) (hq : f.den.eval x ≠ 0) : f.deriv.deriv.eval x =
    jet2 (f.num.eval x) (f.num.deriv.eval x) (f.num.deriv.deriv.eval x)
         (f.den.eval x) (f.den.deriv.eval x) (f.den.deriv.deriv.eval x) := by
  rw [eval_d1]
  simp [RF.deriv, jet1, jet2]
  have h2 : f.den.eval x ^ 2 ≠ 0 := by rw [Rat.pow_succ, Rat.pow_succ]; simp [Rat.mul_eq_zero, hq]
  have h3 : f.den.eval x ^ 3 ≠ 0 := by rw [Rat.pow_succ]; simp [Rat.mul_eq_zero, hq, h2]
  grind

theorem quotientDet (u v w u1 v1 w1 u2 v2 w2 q q1 q2 : Rat) (hq : q ≠ 0) :
  det3 (jet0 u q) (jet0 v q) (jet0 w q)
    (jet1 u u1 q q1) (jet1 v v1 q q1) (jet1 w w1 q q1)
    (jet2 u u1 u2 q q1 q2) (jet2 v v1 v2 q q1 q2) (jet2 w w1 w2 q q1 q2) =
  det3 u v w u1 v1 w1 u2 v2 w2 / q^3 := by
  unfold det3 jet0 jet1 jet2
  grind

-- All nine numerator jets of the untransformed basis U,V,M.
theorem Ujet (x : Rat) : U.eval x = (x+1)^4 ∧
  U.deriv.eval x = 4*(x+1)^3 ∧ U.deriv.deriv.eval x = 12*(x+1)^2 := by
  simp only [U, A, Poly.eval, Poly.deriv]
  grind

theorem Vjet (x : Rat) : V.eval x = (x-1)^4 ∧
  V.deriv.eval x = 4*(x-1)^3 ∧ V.deriv.deriv.eval x = 12*(x-1)^2 := by
  simp only [V, B, Poly.eval, Poly.deriv]
  grind

theorem Qjet (x : Rat) : Q.eval x = x^2-1 ∧ Q.deriv.eval x = 2*x ∧
  Q.deriv.deriv.eval x = 2 := by
  simp only [Q, Poly.eval, Poly.deriv]
  grind

theorem Mjet (x : Rat) : M.eval x = (x^2-1)^2 ∧
  M.deriv.eval x = 4*x*(x^2-1) ∧ M.deriv.deriv.eval x = 12*x^2-4 := by
  simp only [M, Q, Poly.eval, Poly.deriv]
  grind

theorem numeratorDet (x : Rat) :
  det3 (F.num.eval x) (G.num.eval x) (H.num.eval x)
       (F.num.deriv.eval x) (G.num.deriv.eval x) (H.num.deriv.eval x)
       (F.num.deriv.deriv.eval x) (G.num.deriv.deriv.eval x) (H.num.deriv.deriv.eval x)
  = -128 * (Q.eval x)^3 := by
  simp [F, G, H, (Ujet x).1, (Ujet x).2.1, (Ujet x).2.2,
    (Vjet x).1, (Vjet x).2.1, (Vjet x).2.2,
    (Mjet x).1, (Mjet x).2.1, (Mjet x).2.2, (Qjet x).1,
    Poly.eval, Poly.deriv, det3]
  grind

theorem explicitWronskian (x : Rat) (hx : commonDomain F G H x) : wronskian F G H x = -128 := by
  have hq : Q.eval x ≠ 0 := hx.1
  unfold wronskian
  rw [eval_d1, eval_d1, eval_d1, eval_d2 F x hx.1, eval_d2 G x hx.2.1, eval_d2 H x hx.2.2]
  change det3 (jet0 (F.num.eval x) (Q.eval x)) (jet0 (G.num.eval x) (Q.eval x)) (jet0 (H.num.eval x) (Q.eval x))
    (jet1 (F.num.eval x) (F.num.deriv.eval x) (Q.eval x) (Q.deriv.eval x))
    (jet1 (G.num.eval x) (G.num.deriv.eval x) (Q.eval x) (Q.deriv.eval x))
    (jet1 (H.num.eval x) (H.num.deriv.eval x) (Q.eval x) (Q.deriv.eval x))
    (jet2 (F.num.eval x) (F.num.deriv.eval x) (F.num.deriv.deriv.eval x) (Q.eval x) (Q.deriv.eval x) (Q.deriv.deriv.eval x))
    (jet2 (G.num.eval x) (G.num.deriv.eval x) (G.num.deriv.deriv.eval x) (Q.eval x) (Q.deriv.eval x) (Q.deriv.deriv.eval x))
    (jet2 (H.num.eval x) (H.num.deriv.eval x) (H.num.deriv.deriv.eval x) (Q.eval x) (Q.deriv.eval x) (Q.deriv.deriv.eval x)) = -128
  rw [quotientDet _ _ _ _ _ _ _ _ _ _ _ _ hq, numeratorDet]
  grind

theorem poleWitness : F.simplePole 1 ∧ F.simplePole (-1) ∧
    G.simplePole 1 ∧ G.simplePole (-1) ∧ H.simplePole 1 ∧ H.simplePole (-1) := by
  unfold RF.simplePole
  decide +kernel

theorem validWitness : F.valid ∧ G.valid ∧ H.valid := by
  have h : Q.eval 0 ≠ 0 := by rw [(Qjet 0).1]; decide +kernel
  exact ⟨⟨0, h⟩,⟨0, h⟩,⟨0, h⟩⟩

-- Independent of any general Wronskian/linear-independence implication:
-- evaluate a hypothetical linear relation at three nonsingular points.
theorem independentWitness : independent F G H := by
  intro a b c h
  have hd0 : commonDomain F G H 0 := by
    change Q.eval 0 ≠ 0 ∧ Q.eval 0 ≠ 0 ∧ Q.eval 0 ≠ 0
    rw [(Qjet 0).1]
    decide +kernel
  have hd2 : commonDomain F G H 2 := by
    change Q.eval 2 ≠ 0 ∧ Q.eval 2 ≠ 0 ∧ Q.eval 2 ≠ 0
    rw [(Qjet 2).1]
    decide +kernel
  have hdm : commonDomain F G H (-2) := by
    change Q.eval (-2) ≠ 0 ∧ Q.eval (-2) ≠ 0 ∧ Q.eval (-2) ≠ 0
    rw [(Qjet (-2)).1]
    decide +kernel
  have h0 := h 0 hd0
  have h2 := h 2 hd2
  have hm := h (-2) hdm
  simp [RF.eval, F, G, H, U, V, M, A, B, Q, Poly.eval] at h0 h2 hm
  grind

-- Literal existential negation of the n=3 case over Q. All three
-- functions have two distinct genuine simple finite poles; the denominator
-- is not identically zero, independence is global, and the determinant is
-- the same nonzero constant on the full common rational domain.
theorem rationalWronskianConjectureFalse :
    ∃ (f g h : RF) (a b c : Rat), a ≠ b ∧ c ≠ 0 ∧
    f.valid ∧ g.valid ∧ h.valid ∧ independent f g h ∧
    f.simplePole a ∧ f.simplePole b ∧ g.simplePole a ∧ g.simplePole b ∧
    h.simplePole a ∧ h.simplePole b ∧
    (∀ x : Rat, commonDomain f g h x → wronskian f g h x = c) := by
  obtain ⟨vf,vg,vh⟩ := validWitness
  obtain ⟨fa,fb,ga,gb,ha,hb⟩ := poleWitness
  exact ⟨F,G,H,1,-1,-128,by decide,by decide,vf,vg,vh,independentWitness,
    fa,fb,ga,gb,ha,hb,explicitWronskian⟩

#print axioms eval_d2
#print axioms quotientDet
#print axioms numeratorDet
#print axioms explicitWronskian
#print axioms poleWitness
#print axioms independentWitness
#print axioms rationalWronskianConjectureFalse
end Wronskian116
