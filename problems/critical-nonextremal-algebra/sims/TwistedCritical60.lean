import Std

/-! Literal F5 linear-algebra signature certificate.  No native_decide or sorry.
D has dimension 3 and A dimension 4.  The shared fiber product S gives
mutual equational inclusion by two injective pairs of homomorphisms.
The final theorem uses the literal proper-section criterion (subalgebra/ideal).
-/
set_option maxHeartbeats 3000000
set_option linter.unusedSimpArgs false
set_option maxRecDepth 100000
namespace TwistedCritical60
abbrev F := Fin 5
structure D where
  a : F
  b : F
  z : F
  deriving DecidableEq, Repr
structure A where
  a : F
  b : F
  c : F
  z : F
  deriving DecidableEq, Repr
structure S where
  a : F
  b : F
  c : F
  z : F
  w : F
  deriving DecidableEq, Repr

structure Alg (X : Type) where
  zero : X
  add : X → X → X
  smul : F → X → X
  mul : X → X → X

def dAlg : Alg D := ⟨⟨0,0,0⟩,
  fun x y => ⟨x.a+y.a,x.b+y.b,x.z+y.z⟩,
  fun r x => ⟨r*x.a,r*x.b,r*x.z⟩,
  fun x y => ⟨0,x.a*y.a+x.a*y.b-x.b*y.a,x.b*y.a⟩⟩
def aAlg : Alg A := ⟨⟨0,0,0,0⟩,
  fun x y => ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.z+y.z⟩,
  fun r x => ⟨r*x.a,r*x.b,r*x.c,r*x.z⟩,
  fun x y => ⟨0,x.a*y.a+x.a*y.b-x.b*y.a,
    x.a*y.a-x.a*y.c+x.c*y.a,x.b*y.a+3*x.c*y.a⟩⟩
def sAlg : Alg S := ⟨⟨0,0,0,0,0⟩,
  fun x y => ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.z+y.z,x.w+y.w⟩,
  fun r x => ⟨r*x.a,r*x.b,r*x.c,r*x.z,r*x.w⟩,
  fun x y => ⟨0,x.a*y.a+x.a*y.b-x.b*y.a,
    x.a*y.a-x.a*y.c+x.c*y.a,x.b*y.a,4*x.c*y.a⟩⟩

structure Hom {X Y : Type} (P : Alg X) (Q : Alg Y) where
  f : X → Y
  zero : f P.zero = Q.zero
  add : ∀ x y, f (P.add x y) = Q.add (f x) (f y)
  smul : ∀ r x, f (P.smul r x) = Q.smul r (f x)
  mul : ∀ x y, f (P.mul x y) = Q.mul (f x) (f y)

def p1 : S → D := fun x => ⟨x.a,x.b,x.z⟩
def p2 : S → D := fun x => ⟨4*x.a,x.c,x.w⟩
def h1 : S → A := fun x => ⟨x.a,x.b,x.c,x.z+2*x.w⟩
def h2 : S → A := fun x => ⟨4*x.a,x.c,x.b,x.w+2*x.z⟩

private theorem neg_add : ∀ a b : F, 4*(a+b)=4*a+4*b := by decide
private theorem neg_smul : ∀ r a : F, 4*(r*a)=r*(4*a) := by decide
private theorem glue_add : ∀ a b c d : F, a+b+2*(c+d)=(a+2*c)+(b+2*d) := by decide
private theorem glue_smul : ∀ r a b : F, r*a+2*(r*b)=r*(a+2*b) := by decide
private theorem p2u : ∀ a b c d : F,
  a*b-a*d+c*b=(4*a)*(4*b)+(4*a)*d-c*(4*b) := by decide
private theorem p2z : ∀ c b : F, 4*c*b=c*(4*b) := by decide
private theorem h1z : ∀ b c a : F, b*a+2*(4*c*a)=b*a+3*c*a := by decide
private theorem h2u : ∀ a b c d : F,
  a*b+a*d-c*b=(4*a)*(4*b)-(4*a)*d+c*(4*b) := by decide
private theorem h2z : ∀ b c a : F, 4*c*a+2*(b*a)=c*(4*a)+3*b*(4*a) := by decide

def P1 : Hom sAlg dAlg := ⟨p1,rfl,by intro x y; rfl,by intro r x; rfl,by intro x y; rfl⟩
def P2 : Hom sAlg dAlg where
  f := p2
  zero := rfl
  add := by intro x y; cases x; cases y; simp [sAlg,dAlg,p2,D.mk.injEq,neg_add]
  smul := by intro r x; cases x; simp [sAlg,dAlg,p2,D.mk.injEq,neg_smul]
  mul := by intro x y; cases x; cases y; simp [sAlg,dAlg,p2,D.mk.injEq,p2u,p2z]

def H1 : Hom sAlg aAlg where
  f := h1
  zero := rfl
  add := by intro x y; cases x; cases y; simp [sAlg,aAlg,h1,A.mk.injEq,glue_add]
  smul := by intro r x; cases x; simp [sAlg,aAlg,h1,A.mk.injEq,glue_smul]
  mul := by intro x y; cases x; cases y; simp [sAlg,aAlg,h1,A.mk.injEq,h1z]

def H2 : Hom sAlg aAlg where
  f := h2
  zero := rfl
  add := by intro x y; cases x; cases y; simp [sAlg,aAlg,h2,A.mk.injEq,neg_add,glue_add]
  smul := by intro r x; cases x; simp [sAlg,aAlg,h2,A.mk.injEq,neg_smul,glue_smul]
  mul := by
    intro x y
    cases x with
    | mk a b c z w =>
      cases y with
      | mk d e f g h =>
        simp only [sAlg,aAlg,h2,A.mk.injEq]
        exact ⟨rfl,p2u a d c f,h2u a d b e,h2z b c d⟩

private theorem p_joint (x y : S) (h : p1 x = p1 y) (k : p2 x = p2 y) : x=y := by
  cases x; cases y
  simp [p1,p2,D.mk.injEq,S.mk.injEq] at *
  exact ⟨h.1,h.2.1,k.2.1,h.2.2,k.2.2⟩
private theorem glue_inj : ∀ a b c d : F,
  a+2*b=c+2*d → b+2*a=d+2*c → a=c ∧ b=d := by decide
private theorem h_joint (x y : S) (h : h1 x = h1 y) (k : h2 x = h2 y) : x=y := by
  cases x; cases y
  simp [h1,h2,A.mk.injEq,S.mk.injEq] at *
  have w := glue_inj _ _ _ _ h.2.2.2 k.2.2.2
  exact ⟨h.1,h.2.1,h.2.2.1,w.1,w.2⟩

def liftD (x : D) : S := ⟨x.a,x.b,0,x.z,0⟩
def liftA (x : A) : S := ⟨x.a,x.b,x.c,x.z,0⟩
private theorem liftD_ok (x : D) : p1 (liftD x)=x := rfl
private theorem liftA_ok (x : A) : h1 (liftA x)=x := by
  cases x
  simp [h1,liftA,A.mk.injEq]

-- All terms of the fixed-field linear-algebra signature.
inductive Term (n : Nat) where
  | var : Fin n → Term n
  | zero : Term n
  | add : Term n → Term n → Term n
  | smul : F → Term n → Term n
  | mul : Term n → Term n → Term n

def eval {X : Type} (P : Alg X) {n : Nat} (v : Fin n → X) : Term n → X
  | .var i => v i
  | .zero => P.zero
  | .add x y => P.add (eval P v x) (eval P v y)
  | .smul r x => P.smul r (eval P v x)
  | .mul x y => P.mul (eval P v x) (eval P v y)

theorem eval_hom {X Y : Type} {P : Alg X} {Q : Alg Y} (f : Hom P Q)
    {n : Nat} (v : Fin n → X) (t : Term n) :
    f.f (eval P v t) = eval Q (fun i => f.f (v i)) t := by
  induction t with
  | var i => rfl
  | zero => exact f.zero
  | add x y hx hy => simp only [eval,f.add,hx,hy]
  | smul r x hx => simp only [eval,f.smul,hx]
  | mul x y hx hy => simp only [eval,f.mul,hx,hy]

def Identity {X : Type} (P : Alg X) {n : Nat} (t u : Term n) : Prop :=
  ∀ v : Fin n → X, eval P v t = eval P v u

def SameIdentities {X Y : Type} (P : Alg X) (Q : Alg Y) : Prop :=
  ∀ (n : Nat) (t u : Term n), Identity P t u ↔ Identity Q t u

theorem same_identities : SameIdentities dAlg aAlg := by
  intro n t u
  constructor
  · intro hd v
    let w : Fin n → S := fun i => liftA (v i)
    have hp : p1 (eval sAlg w t)=p1 (eval sAlg w u) := by
      change P1.f (eval sAlg w t)=P1.f (eval sAlg w u)
      rw [eval_hom,eval_hom]; exact hd _
    have hq : p2 (eval sAlg w t)=p2 (eval sAlg w u) := by
      change P2.f (eval sAlg w t)=P2.f (eval sAlg w u)
      rw [eval_hom,eval_hom]; exact hd _
    have e := congrArg H1.f (p_joint _ _ hp hq)
    rw [eval_hom,eval_hom] at e
    have hv : (fun i => H1.f (w i)) = v := by funext i; exact liftA_ok _
    rw [hv] at e
    exact e
  · intro ha v
    let w : Fin n → S := fun i => liftD (v i)
    have hp : h1 (eval sAlg w t)=h1 (eval sAlg w u) := by
      change H1.f (eval sAlg w t)=H1.f (eval sAlg w u)
      rw [eval_hom,eval_hom]; exact ha _
    have hq : h2 (eval sAlg w t)=h2 (eval sAlg w u) := by
      change H2.f (eval sAlg w t)=H2.f (eval sAlg w u)
      rw [eval_hom,eval_hom]; exact ha _
    have e := congrArg P1.f (h_joint _ _ hp hq)
    rw [eval_hom,eval_hom] at e
    have hv : (fun i => P1.f (w i)) = v := by funext i; exact liftD_ok _
    rw [hv] at e
    exact e

-- Literal subalgebras and ideals of a subalgebra, with linear-algebra closure.
structure Closed (U : A → Prop) : Prop where
  zero : U aAlg.zero
  add : ∀ {x y}, U x → U y → U (aAlg.add x y)
  smul : ∀ r {x}, U x → U (aAlg.smul r x)
  mul : ∀ {x y}, U x → U y → U (aAlg.mul x y)
structure IdealIn (U I : A → Prop) : Prop where
  sub : ∀ {x}, I x → U x
  zero : I aAlg.zero
  add : ∀ {x y}, I x → I y → I (aAlg.add x y)
  smul : ∀ r {x}, I x → I (aAlg.smul r x)
  left : ∀ {x y}, U x → I y → I (aAlg.mul x y)
  right : ∀ {x y}, I x → U y → I (aAlg.mul x y)

def E : A := ⟨1,0,0,0⟩
def U1 : A := ⟨0,1,0,0⟩
def U2 : A := ⟨0,0,1,0⟩
def Z : A := ⟨0,0,0,1⟩
def inv (a : F) : F := a*a*a
def subA (x y : A) : A := aAlg.add x (aAlg.smul 4 y)
def symm (x y : A) : A := aAlg.add (aAlg.mul x y) (aAlg.mul y x)
def y3 (x : A) := aAlg.mul x (aAlg.mul x x)
def y4 (x : A) := aAlg.mul x (y3 x)
def pick1 (x : A) := aAlg.smul (3*inv (x.a*x.a*x.a))
  (aAlg.add (y3 x) (aAlg.smul (inv x.a) (y4 x)))
def pick2 (x : A) := aAlg.smul (3*inv (x.a*x.a*x.a))
  (subA (aAlg.smul (inv x.a) (y4 x)) (y3 x))

private theorem pick1_eq : ∀ a b c : F, a≠0 → pick1 ⟨a,b,c,0⟩=U1 := by decide
private theorem pick2_eq : ∀ a b c : F, a≠0 → pick2 ⟨a,b,c,0⟩=U2 := by decide
private theorem pick1_any (x : A) (ha : x.a≠0) : pick1 x=U1 := by
  cases x; exact pick1_eq _ _ _ ha
private theorem pick2_any (x : A) (ha : x.a≠0) : pick2 x=U2 := by
  cases x; exact pick2_eq _ _ _ ha
private theorem symm_z0 : ∀ a b c : F, symm ⟨a,b,c,0⟩ U1 = ⟨0,0,0,a⟩ := by decide
private theorem symm_z (x : A) : symm x U1 = ⟨0,0,0,x.a⟩ := by
  cases x; exact symm_z0 _ _ _
private theorem inv_z : ∀ a : F, a≠0 → aAlg.smul (inv a) ⟨0,0,0,a⟩=Z := by decide
private theorem coord_a : ∀ a p : F, a≠0 → (p*inv a)*a=p := by decide
private theorem coord_b : ∀ r b q : F, r*b+(q-r*b)=q := by decide
private theorem add_zero : ∀ a : F, a+0=a := by decide
private theorem zero_add : ∀ a : F, 0+a=a := by decide
private theorem mul_zero : ∀ a : F, a*0=0 := by decide
private theorem mul_one : ∀ a : F, a*1=a := by decide
private theorem expand (x v : A) (ha : x.a≠0) :
  let r := v.a * inv x.a
  aAlg.add (aAlg.add (aAlg.add (aAlg.smul r x)
    (aAlg.smul (v.b-r*x.b) U1)) (aAlg.smul (v.c-r*x.c) U2))
    (aAlg.smul (v.z-r*x.z) Z) = v := by
  cases x; cases v
  simp [aAlg,U1,U2,Z,A.mk.injEq,coord_a,coord_b,add_zero,zero_add,mul_zero,mul_one,ha]

private theorem sub_closed {U} (h : Closed U) {x y} (hx : U x) (hy : U y) : U (subA x y) :=
  h.add hx (h.smul 4 hy)

theorem top_generates {U : A → Prop} (h : Closed U) (x : A) (hx : U x) (ha : x.a≠0) : ∀ v, U v := by
  have hy : U (y3 x) := h.mul hx (h.mul hx hx)
  have hw : U (y4 x) := h.mul hx hy
  have h1 : U U1 := by
    rw [←pick1_any x ha]
    exact h.smul _ (h.add hy (h.smul _ hw))
  have h2 : U U2 := by
    rw [←pick2_any x ha]
    exact h.smul _ (sub_closed h (h.smul _ hw) hy)
  have hz : U Z := by
    have hs : U (symm x U1) := h.add (h.mul hx h1) (h.mul h1 hx)
    rw [symm_z] at hs
    have hi := h.smul (inv x.a) hs
    rwa [inv_z x.a ha] at hi
  intro v
  rw [←expand x v ha]
  exact h.add (h.add (h.add (h.smul _ hx) (h.smul _ h1)) (h.smul _ h2)) (h.smul _ hz)

private theorem ideal_closed {U I} (h : IdealIn U I) : Closed I :=
  ⟨h.zero,h.add,h.smul,fun hx hy => h.left (h.sub hx) hy⟩
private theorem idealZ_a : ∀ b c z : F, b+3*c ≠ 0 →
  aAlg.smul (inv (b+3*c)) (symm E ⟨0,b,c,z⟩)=Z := by decide
private theorem idealZ_b : ∀ b c z : F, b-3*c ≠ 0 →
  aAlg.smul (inv (b-3*c)) (symm E (aAlg.mul E ⟨0,b,c,z⟩))=Z := by decide
private theorem idealZ_case : ∀ b c : F, b+3*c=0 → b-3*c=0 → b=0 ∧ c=0 := by decide
private theorem idealZ_c : ∀ z : F, z≠0 → aAlg.smul (inv z) ⟨0,0,0,z⟩=Z := by decide

theorem nonzero_ideal_contains_Z {U I : A → Prop} (h : IdealIn U I)
    (hu : ∀ x, U x) (x : A) (hx : I x) (hn : x≠aAlg.zero) : I Z := by
  by_cases ha : x.a=0
  · cases x with
    | mk a b c z =>
      change a=0 at ha; subst a
      have he := hu E
      by_cases hbc : b+3*c=0
      · by_cases hbc' : b-3*c=0
        · obtain ⟨hb,hc⟩ := idealZ_case b c hbc hbc'
          subst b; subst c
          have hz : z≠0 := by intro hz; subst z; exact hn rfl
          have hi := h.smul (inv z) hx
          rwa [idealZ_c z hz] at hi
        · have hs : I (symm E (aAlg.mul E ⟨0,b,c,z⟩)) :=
            h.add (h.left he (h.left he hx)) (h.right (h.left he hx) he)
          have hi := h.smul (inv (b-3*c)) hs
          rwa [idealZ_b b c z hbc'] at hi
      · have hs : I (symm E ⟨0,b,c,z⟩) := h.add (h.left he hx) (h.right hx he)
        have hi := h.smul (inv (b+3*c)) hs
        rwa [idealZ_a b c z hbc] at hi
  · exact top_generates (ideal_closed h) x hx ha Z

-- Witness x(xx)+(xx)x.  Its values lie in FZ, and vanish when x.a=0.
def witness (x : A) : A := symm x (aAlg.mul x x)
private theorem witness_formula0 : ∀ a b c : F, witness ⟨a,b,c,0⟩=aAlg.smul (4*a*a*a) Z := by decide
private theorem witness_formula (x : A) : witness x=aAlg.smul (4*x.a*x.a*x.a) Z := by
  cases x; exact witness_formula0 _ _ _
private theorem witness_zero : ∀ b c z : F, witness ⟨0,b,c,z⟩=aAlg.zero := by decide

def witnessTerm : Term 1 :=
  .add (.mul (.var 0) (.mul (.var 0) (.var 0)))
       (.mul (.mul (.var 0) (.var 0)) (.var 0))
private theorem witness_eval (v : Fin 1 → A) : eval aAlg v witnessTerm = witness (v 0) := rfl

def ProperSectionIdentity : Prop := ∀ (U I : A → Prop), Closed U → IdealIn U I →
  ((¬∀ x, U x) ∨ ∃ x, I x ∧ x≠aAlg.zero) →
  ∀ x, U x → I (witness x)

theorem witness_on_all_proper_sections : ProperSectionIdentity := by
  intro U I hu hi hp x hx
  classical
  by_cases hfull : ∀ y, U y
  · rcases hp with hbad | ⟨y,hy,hn⟩
    · exact False.elim (hbad hfull)
    · rw [witness_formula]
      exact hi.smul _ (nonzero_ideal_contains_Z hi hfull y hy hn)
  · have ha : x.a=0 := by
      by_cases he : x.a=0
      · exact he
      · exact False.elim (hfull (top_generates hu x hx he))
    cases x with
    | mk a b c z =>
      change a=0 at ha; subst a
      rw [witness_zero]
      exact hi.zero

theorem witness_fails : ¬ Identity aAlg witnessTerm (.zero : Term 1) := by
  intro h
  have hh := h (fun _ => E)
  change witness E = aAlg.zero at hh
  exact (by decide : witness E ≠ aAlg.zero) hh

-- This is the exact equational form of a critical 4D algebra with a 3D generator.
theorem critical_equal_variety_certificate : SameIdentities dAlg aAlg ∧
    ProperSectionIdentity ∧ ¬ Identity aAlg witnessTerm (.zero : Term 1) :=
  ⟨same_identities,witness_on_all_proper_sections,witness_fails⟩

#print axioms same_identities
#print axioms top_generates
#print axioms nonzero_ideal_contains_Z
#print axioms witness_on_all_proper_sections
#print axioms critical_equal_variety_certificate
end TwistedCritical60
