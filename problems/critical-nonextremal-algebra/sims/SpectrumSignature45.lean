import SpectrumFourier45
open Lean.Grind DimensionSpectrum45 SpectrumFourier45
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace SpectrumSignature45
variable {F : Type} [Field F]

-- Fixed-field (nonunital, not necessarily associative) algebra signature.
structure Ops (F V : Type) where
  zero : V
  add : V → V → V
  smul : F → V → V
  mul : V → V → V

inductive Term (F : Type) where
  | var : Nat → Term F
  | zero : Term F
  | add : Term F → Term F → Term F
  | smul : F → Term F → Term F
  | mul : Term F → Term F → Term F

def eval {V : Type} (O : Ops F V) (x : Nat → V) : Term F → V
  | .var n => x n
  | .zero => O.zero
  | .add p q => O.add (eval O x p) (eval O x q)
  | .smul c p => O.smul c (eval O x p)
  | .mul p q => O.mul (eval O x p) (eval O x q)

def Identity {V : Type} (O : Ops F V) (p q : Term F) : Prop :=
  ∀ x : Nat → V, eval O x p = eval O x q

def SameVariety {V W : Type} (O : Ops F V) (P : Ops F W) : Prop :=
  ∀ p q : Term F, Identity O p q ↔ Identity P p q

structure Subalg {V : Type} (O : Ops F V) where
  mem : V → Prop
  zero_mem : mem O.zero
  add_mem : ∀ {x y}, mem x → mem y → mem (O.add x y)
  smul_mem : ∀ r {x}, mem x → mem (O.smul r x)
  mul_mem : ∀ {x y}, mem x → mem y → mem (O.mul x y)

structure SHom {V W : Type} {O : Ops F V} (S : Subalg O) (P : Ops F W) where
  f : V → W
  zero_map : f O.zero = P.zero
  add_map : ∀ {x y}, S.mem x → S.mem y → f (O.add x y) = P.add (f x) (f y)
  smul_map : ∀ r {x}, S.mem x → f (O.smul r x) = P.smul r (f x)
  mul_map : ∀ {x y}, S.mem x → S.mem y → f (O.mul x y) = P.mul (f x) (f y)
  onto : ∀ y, ∃ x, S.mem x ∧ f x = y

def productOps (J : Type) {V : Type} (O : Ops F V) : Ops F (J → V) where
  zero := fun _ => O.zero
  add x y := fun j => O.add (x j) (y j)
  smul c x := fun j => O.smul c (x j)
  mul x y := fun j => O.mul (x j) (y j)

theorem eval_mem {V : Type} {O : Ops F V} (S : Subalg O) (x : Nat → V)
    (hx : ∀ n, S.mem (x n)) (p : Term F) : S.mem (eval O x p) := by
  induction p with
  | var n => exact hx n
  | zero => exact S.zero_mem
  | add p q hp hq => exact S.add_mem hp hq
  | smul r p hp => exact S.smul_mem r hp
  | mul p q hp hq => exact S.mul_mem hp hq

theorem eval_hom {V W : Type} {O : Ops F V} {P : Ops F W} {S : Subalg O}
    (H : SHom S P) (x : Nat → V) (hx : ∀ n, S.mem (x n)) (p : Term F) :
    H.f (eval O x p) = eval P (fun n => H.f (x n)) p := by
  induction p with
  | var n => rfl
  | zero => exact H.zero_map
  | add p q hp hq => simp only [eval]; rw [H.add_map (eval_mem S x hx p) (eval_mem S x hx q),hp,hq]
  | smul c p hp => simp only [eval]; rw [H.smul_map c (eval_mem S x hx p),hp]
  | mul p q hp hq => simp only [eval]; rw [H.mul_map (eval_mem S x hx p) (eval_mem S x hx q),hp,hq]

theorem eval_product {V J : Type} (O : Ops F V) (x : Nat → J → V) (p : Term F) (j : J) :
    eval (productOps J O) x p j = eval O (fun n => x n j) p := by
  induction p <;> simp_all [eval,productOps]

theorem transfer {V W J : Type} {O : Ops F V} {P : Ops F W}
    {S : Subalg (productOps J O)} (H : SHom S P) {p q : Term F}
    (h : Identity O p q) : Identity P p q := by
  intro x
  let w : Nat → J → V := fun n => Classical.choose (H.onto (x n))
  have hw : ∀ n, S.mem (w n) := fun n => (Classical.choose_spec (H.onto (x n))).1
  have hwx : (fun n => H.f (w n)) = x := by
    funext n; exact (Classical.choose_spec (H.onto (x n))).2
  have he : eval (productOps J O) w p = eval (productOps J O) w q := by
    funext j
    rw [eval_product,eval_product,h]
  have hp := eval_hom H w hw p
  have hq := eval_hom H w hw q
  rw [hwx] at hp hq
  rw [←hp,←hq,he]

structure Ideal {V : Type} (O : Ops F V) extends Subalg O where
  left_mem : ∀ a {x}, mem x → mem (O.mul a x)
  right_mem : ∀ a {x}, mem x → mem (O.mul x a)

structure ZeroLaws {V : Type} (O : Ops F V) : Prop where
  add_zero_zero : O.add O.zero O.zero = O.zero
  smul_zero : ∀ r, O.smul r O.zero = O.zero
  mul_zero : ∀ x, O.mul x O.zero = O.zero
  zero_mul : ∀ x, O.mul O.zero x = O.zero

-- A proper section is a surjective linear/multiplicative image of a
-- subalgebra, with either proper domain or a nontrivial kernel. For finite
-- algebras this is exactly a section of strictly smaller cardinality.
def ProperSection {V W : Type} {O : Ops F V} {P : Ops F W}
    {S : Subalg O} (H : SHom S P) : Prop :=
  (¬∀ x, S.mem x) ∨ ∃ x, S.mem x ∧ x≠O.zero ∧ H.f x=P.zero

-- An identity true in all proper sections and false in the algebra is a
-- certificate of criticality, by preservation of identities under H,S,P.
def CriticalWitness {V : Type} (O : Ops F V) (p q : Term F) : Prop :=
  (¬ Identity O p q) ∧
  ∀ (W : Type) (P : Ops F W), ZeroLaws P → ∀ (S : Subalg O) (H : SHom S P),
    ProperSection H → Identity P p q

theorem kernel_ideal {V W : Type} {O : Ops F V} {P : Ops F W} (laws : ZeroLaws P)
    {S : Subalg O} (H : SHom S P) (hs : ∀ x, S.mem x) :
    ∃ I : Ideal O, ∀ x, I.mem x ↔ H.f x=P.zero := by
  let I : Ideal O := {
    mem := fun x => H.f x=P.zero
    zero_mem := H.zero_map
    add_mem := by intro a b ha hb; rw [H.add_map (hs a) (hs b),ha,hb,laws.add_zero_zero]
    smul_mem := by intro r a ha; rw [H.smul_map r (hs a),ha,laws.smul_zero]
    mul_mem := by intro a b ha hb; rw [H.mul_map (hs a) (hs b),ha,laws.zero_mul]
    left_mem := by intro a b hb; rw [H.mul_map (hs a) (hs b),hb,laws.mul_zero]
    right_mem := by intro a b hb; rw [H.mul_map (hs b) (hs a),hb,laws.zero_mul] }
  exact ⟨I,fun _ => Iff.rfl⟩

-- The zero-witness bridge works for arbitrary multivariable terms.
theorem critical_from_zero_term {V : Type} {O : Ops F V} (p : Term F)
    (hfail : ¬ Identity O p .zero)
    (hsub : ∀ S : Subalg O, (¬∀ x, S.mem x) → ∀ x : Nat → V,
      (∀ n, S.mem (x n)) → eval O x p=O.zero)
    (hideal : ∀ I : Ideal O, (∃ x, I.mem x ∧ x≠O.zero) → ∀ x : Nat → V,
      I.mem (eval O x p)) : CriticalWitness O p .zero := by
  refine ⟨hfail,?_⟩
  intro W P laws S H hp v
  let x : Nat → V := fun n => Classical.choose (H.onto (v n))
  have hx : ∀ n, S.mem (x n) := fun n => (Classical.choose_spec (H.onto (v n))).1
  have hxv : (fun n => H.f (x n))=v := by
    funext n; exact (Classical.choose_spec (H.onto (v n))).2
  have he := eval_hom H x hx p
  rw [hxv] at he
  change eval P v p=P.zero
  rw [←he]
  by_cases hs : ∀ x, S.mem x
  · obtain ⟨I,hI⟩ := kernel_ideal laws H hs
    obtain ⟨w,_,hn,hw⟩ := hp.resolve_left (by simp [hs])
    exact (hI _).mp (hideal I ⟨w,(hI w).mpr hw,hn⟩ x)
  · rw [hsub S hs x hx,H.zero_map]

-- Coordinate extensionality, reused for both odd and even families.
theorem dvec_ext {x y : DVec F} (ha : x.x=y.x) (hu : x.u=y.u) (hz : x.z=y.z) : x=y := by
  cases x; cases y; simp_all

theorem avec_ext {I : Type} {x y : AVec I F} (ha : x.x=y.x) (hu : ∀ i, x.u i=y.u i) (hz : x.z=y.z) : x=y := by
  have he : x.u=y.u := funext hu
  cases x; cases y; simp_all

#print axioms transfer
#print axioms critical_from_zero_term
end SpectrumSignature45
