import Std
open Lean.Grind
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 2000000

namespace TripleFiber74

variable {R : Type} [Field R]

structure V3 (R : Type) where
  a : R
  b : R
  z : R
  deriving DecidableEq
structure V4 (R : Type) where
  a : R
  b : R
  c : R
  z : R
  deriving DecidableEq

theorem V3.ext' {x y : V3 R} (ha : x.a=y.a) (hb : x.b=y.b) (hz : x.z=y.z) : x=y := by
  cases x; cases y; simp_all
theorem V4.ext' {x y : V4 R} (ha : x.a=y.a) (hb : x.b=y.b) (hc : x.c=y.c) (hz : x.z=y.z) : x=y := by
  cases x; cases y; simp_all

structure Ops (R V : Type) where
  zero : V
  add : V → V → V
  smul : R → V → V
  mul : V → V → V

def D : Ops R (V3 R) where
  zero := ⟨0,0,0⟩
  add x y := ⟨x.a+y.a,x.b+y.b,x.z+y.z⟩
  smul r x := ⟨r*x.a,r*x.b,r*x.z⟩
  mul x y := ⟨0,x.a*y.a+x.a*y.b-x.b*y.a,x.b*y.b⟩

def A (t : R) : Ops R (V4 R) where
  zero := ⟨0,0,0,0⟩
  add x y := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.z+y.z⟩
  smul r x := ⟨r*x.a,r*x.b,r*x.c,r*x.z⟩
  mul x y := ⟨0,x.a*y.a+x.a*y.b-x.b*y.a,
    x.a*y.a+t*x.a*y.c-t*x.c*y.a,
    x.b*y.b+x.a*y.c+x.c*y.a+x.a*y.a⟩

structure Tri (V : Type) where
  x : V
  y : V
  z : V

def triple {V : Type} (O : Ops R V) : Ops R (Tri V) where
  zero := ⟨O.zero,O.zero,O.zero⟩
  add x y := ⟨O.add x.x y.x,O.add x.y y.y,O.add x.z y.z⟩
  smul r x := ⟨O.smul r x.x,O.smul r x.y,O.smul r x.z⟩
  mul x y := ⟨O.mul x.x y.x,O.mul x.y y.y,O.mul x.z y.z⟩

-- Fixed-field linear-algebra signature, no named multiplicative unit.
inductive Term (R : Type) where
  | var : Nat → Term R
  | zero : Term R
  | add : Term R → Term R → Term R
  | smul : R → Term R → Term R
  | mul : Term R → Term R → Term R

def eval {V : Type} (O : Ops R V) (v : Nat → V) : Term R → V
  | .var n => v n
  | .zero => O.zero
  | .add x y => O.add (eval O v x) (eval O v y)
  | .smul r x => O.smul r (eval O v x)
  | .mul x y => O.mul (eval O v x) (eval O v y)

def Identity {V : Type} (O : Ops R V) (p q : Term R) : Prop :=
  ∀ v : Nat → V, eval O v p = eval O v q

structure Subalg {V : Type} (O : Ops R V) where
  mem : V → Prop
  zero_mem : mem O.zero
  add_mem : ∀ {x y}, mem x → mem y → mem (O.add x y)
  smul_mem : ∀ r {x}, mem x → mem (O.smul r x)
  mul_mem : ∀ {x y}, mem x → mem y → mem (O.mul x y)

structure SHom {V W : Type} {O : Ops R V} (S : Subalg O) (P : Ops R W) where
  f : V → W
  zero_map : f O.zero = P.zero
  add_map : ∀ {x y}, S.mem x → S.mem y → f (O.add x y) = P.add (f x) (f y)
  smul_map : ∀ r {x}, S.mem x → f (O.smul r x) = P.smul r (f x)
  mul_map : ∀ {x y}, S.mem x → S.mem y → f (O.mul x y) = P.mul (f x) (f y)
  onto : ∀ y, ∃ x, S.mem x ∧ f x = y

theorem eval_mem {V : Type} {O : Ops R V} (S : Subalg O) (v : Nat → V)
    (hv : ∀ n, S.mem (v n)) (p : Term R) : S.mem (eval O v p) := by
  induction p with
  | var n => exact hv n
  | zero => exact S.zero_mem
  | add x y hx hy => exact S.add_mem hx hy
  | smul r x hx => exact S.smul_mem r hx
  | mul x y hx hy => exact S.mul_mem hx hy

theorem eval_hom {V W : Type} {O : Ops R V} {P : Ops R W} {S : Subalg O}
    (H : SHom S P) (v : Nat → V) (hv : ∀ n, S.mem (v n)) (p : Term R) :
    H.f (eval O v p) = eval P (fun n => H.f (v n)) p := by
  induction p with
  | var n => rfl
  | zero => exact H.zero_map
  | add x y hx hy =>
    simp only [eval]; rw [H.add_map (eval_mem S v hv x) (eval_mem S v hv y),hx,hy]
  | smul r x hx =>
    simp only [eval]; rw [H.smul_map r (eval_mem S v hv x),hx]
  | mul x y hx hy =>
    simp only [eval]; rw [H.mul_map (eval_mem S v hv x) (eval_mem S v hv y),hx,hy]

theorem eval_triple {V : Type} (O : Ops R V) (v : Nat → Tri V) (p : Term R) :
    eval (triple O) v p = ⟨eval O (fun n => (v n).x) p,
      eval O (fun n => (v n).y) p,eval O (fun n => (v n).z) p⟩ := by
  induction p <;> simp_all [eval,triple]

theorem transfer {V W : Type} {O : Ops R V} {P : Ops R W}
    {S : Subalg (triple O)} (H : SHom S P) {p q : Term R} (h : Identity O p q) : Identity P p q := by
  intro v
  let w : Nat → Tri V := fun n => Classical.choose (H.onto (v n))
  have hw : ∀ n, S.mem (w n) := fun n => (Classical.choose_spec (H.onto (v n))).1
  have hwv : (fun n => H.f (w n)) = v := by
    funext n; exact (Classical.choose_spec (H.onto (v n))).2
  have he : eval (triple O) w p = eval (triple O) w q := by
    rw [eval_triple,eval_triple,h,h,h]
  have hp := eval_hom H w hw p
  have hq := eval_hom H w hw q
  rw [hwv] at hp hq
  rw [←hp,←hq,he]

-- Three copies of D, two of which have the same twist but different lifts.
def forwardMem (t : R) (x : Tri (V3 R)) : Prop :=
  x.y.a=t*x.x.a ∧ x.z.a=t*x.x.a ∧ x.z.b=x.y.b+t*t*x.x.a

def forwardSub (t : R) : Subalg (triple (D : Ops R (V3 R))) where
  mem := forwardMem t
  zero_mem := by simp [forwardMem,triple,D]; grind
  add_mem := by intro x y hx hy; dsimp [forwardMem,triple,D] at *; grind
  smul_mem := by intro r x hx; dsimp [forwardMem,triple,D] at *; grind
  mul_mem := by intro x y hx hy; dsimp [forwardMem,triple,D] at *; grind

def forward (t h j : R) (x : Tri (V3 R)) : V4 R :=
  ⟨x.x.a,x.x.b,h*x.y.b,x.x.z+j*(x.z.z-x.y.z)⟩

theorem forward_mul (t h j : R) (ht : h*(t*t)=1) (hj : j*(t*t*t*t)=1)
    (x y : Tri (V3 R)) (hx : forwardMem t x) (hy : forwardMem t y) :
    forward t h j ((triple D).mul x y) = (A t).mul (forward t h j x) (forward t h j y) := by
  apply V4.ext' <;> dsimp [forward,forwardMem,triple,D,A] at * <;> grind

def forwardHom (t h j : R) (ht : h*(t*t)=1) (hj : j*(t*t*t*t)=1) :
    SHom (forwardSub t) (A t) where
  f := forward t h j
  zero_map := by apply V4.ext' <;> dsimp [forward,triple,D,A] <;> grind
  add_map := by intro x y hx hy; apply V4.ext' <;> dsimp [forward,triple,D,A] <;> grind
  smul_map := by intro r x hx; apply V4.ext' <;> dsimp [forward,triple,D,A] <;> grind
  mul_map := by intro x y hx hy; exact forward_mul t h j ht hj x y hx hy
  onto := by
    intro x
    refine ⟨⟨⟨x.a,x.b,x.z⟩,⟨t*x.a,t*t*x.c,0⟩,⟨t*x.a,t*t*(x.c+x.a),0⟩⟩,?_,?_⟩
    · dsimp [forwardSub,forwardMem]; grind
    · apply V4.ext' <;> dsimp [forward] <;> grind

-- Reverse fibre: compare two A evaluations with the same second-branch
-- coordinates, differing only by a shift of the first branch.
def reverseMem (t : R) (x : Tri (V4 R)) : Prop :=
  x.y.a=t*x.x.a ∧ x.z.a=t*x.x.a ∧ x.y.b=t*t*x.x.c ∧
  x.z.b=t*t*(x.x.c+x.x.a) ∧ x.y.c=x.z.c

def reverseSub (t : R) : Subalg (triple (A t)) where
  mem := reverseMem t
  zero_mem := by simp [reverseMem,triple,A]; grind
  add_mem := by intro x y hx hy; dsimp [reverseMem,triple,A] at *; grind
  smul_mem := by intro r x hx; dsimp [reverseMem,triple,A] at *; grind
  mul_mem := by intro x y hx hy; dsimp [reverseMem,triple,A] at *; grind

def reverse (j : R) (x : Tri (V4 R)) : V3 R :=
  ⟨x.x.a,x.x.b,x.x.z-j*(x.z.z-x.y.z)⟩

theorem reverse_mul (t j : R) (hj : j*(t*t*t*t)=1)
    (x y : Tri (V4 R)) (hx : reverseMem t x) (hy : reverseMem t y) :
    reverse j ((triple (A t)).mul x y) = D.mul (reverse j x) (reverse j y) := by
  apply V3.ext' <;> dsimp [reverse,reverseMem,triple,D,A] at * <;> grind

def reverseHom (t j : R) (hj : j*(t*t*t*t)=1) : SHom (reverseSub t) D where
  f := reverse j
  zero_map := by apply V3.ext' <;> dsimp [reverse,triple,D,A] <;> grind
  add_map := by intro x y hx hy; apply V3.ext' <;> dsimp [reverse,triple,D,A] <;> grind
  smul_map := by intro r x hx; apply V3.ext' <;> dsimp [reverse,triple,D,A] <;> grind
  mul_map := by intro x y hx hy; exact reverse_mul t j hj x y hx hy
  onto := by
    intro x
    refine ⟨⟨⟨x.a,x.b,0,x.z⟩,⟨t*x.a,0,0,0⟩,⟨t*x.a,t*t*x.a,0,0⟩⟩,?_,?_⟩
    · dsimp [reverseSub,reverseMem]; grind
    · apply V3.ext' <;> dsimp [reverse] <;> grind

theorem identical_identities (t h j : R) (ht : h*(t*t)=1) (hj : j*(t*t*t*t)=1) :
    ∀ p q : Term R, Identity D p q ↔ Identity (A t) p q := by
  intro p q
  constructor
  · exact transfer (forwardHom t h j ht hj)
  · exact transfer (reverseHom t j hj)

-- Witness identity (xx)(xx)=0.
def square {V : Type} (O : Ops R V) (x : V) := O.mul x x
def witness {V : Type} (O : Ops R V) (x : V) := square O (square O x)

def ez : V4 R := ⟨0,0,0,1⟩
def eu : V4 R := ⟨0,1,0,0⟩
def ev : V4 R := ⟨0,0,1,0⟩
def ee : V4 R := ⟨1,0,0,0⟩

theorem A_witness (t : R) (x : V4 R) : witness (A t) x = (A t).smul (x.a*x.a*x.a*x.a) ez := by
  apply V4.ext' <;> dsimp [witness,square,A,ez] <;> grind

theorem witness_nonzero (t : R) : witness (A t) ee ≠ (A t).zero := by
  rw [A_witness]; intro h
  have hz := congrArg V4.z h
  dsimp [A,ee,ez] at hz
  grind [Field.zero_ne_one]

-- The following closure lemmas give a literal proof that every nonzero
-- outer-coordinate element generates A. No finite list of subspaces is used.
theorem sub_of_mem {t : R} {S : Subalg (A t)} {x y : V4 R}
    (hx : S.mem x) (hy : S.mem y) : S.mem ((A t).add x ((A t).smul (-1) y)) :=
  S.add_mem hx (S.smul_mem (-1) hy)

theorem scalar_cancel_mem {t : R} {S : Subalg (A t)} {x : V4 R} (r : R) (hr : r ≠ 0)
    (h : S.mem ((A t).smul r x)) : S.mem x := by
  have hx := S.smul_mem r⁻¹ h
  have he : (A t).smul r⁻¹ ((A t).smul r x)=x := by
    apply V4.ext' <;> dsimp [A] <;> grind [Field.inv_mul_cancel hr]
  rw [he] at hx; exact hx

theorem basis_mem_all {t : R} {S : Subalg (A t)}
    (he : S.mem ee) (hu : S.mem eu) (hv : S.mem ev) (hz : S.mem ez) : ∀ x, S.mem x := by
  intro x
  have h := S.add_mem (S.add_mem (S.smul_mem x.a he) (S.smul_mem x.b hu))
    (S.add_mem (S.smul_mem x.c hv) (S.smul_mem x.z hz))
  have heq : (A t).add ((A t).add ((A t).smul x.a ee) ((A t).smul x.b eu))
    ((A t).add ((A t).smul x.c ev) ((A t).smul x.z ez))=x := by
    apply V4.ext' <;> dsimp [A,ee,eu,ev,ez] <;> grind
  rw [heq] at h; exact h

theorem nonzero_outer_generates (t : R) (ht : t ≠ 1) (S : Subalg (A t)) (x : V4 R)
    (hx : S.mem x) (ha : x.a ≠ 0) : ∀ y, S.mem y := by
  have hsq := S.mul_mem hx hx
  have hfour := S.mul_mem hsq hsq
  change S.mem (witness (A t) x) at hfour
  rw [A_witness] at hfour
  have ha4 : x.a*x.a*x.a*x.a ≠ 0 := by grind
  have hz := scalar_cancel_mem (x.a*x.a*x.a*x.a) ha4 hfour
  let uv : V4 R := ⟨0,1,1,0⟩
  let utv : V4 R := ⟨0,1,t,0⟩
  have h1 := sub_of_mem hsq (S.smul_mem (x.b*x.b+x.a*x.c+x.c*x.a+x.a*x.a) hz)
  have eq1 : (A t).add ((A t).mul x x) ((A t).smul (-1) ((A t).smul (x.b*x.b+x.a*x.c+x.c*x.a+x.a*x.a) ez)) = (A t).smul (x.a*x.a) uv := by
    apply V4.ext' <;> dsimp [A,ez,uv] <;> grind
  rw [eq1] at h1
  have ha2 : x.a*x.a ≠ 0 := by grind
  have huv := scalar_cancel_mem (x.a*x.a) ha2 h1
  have h2 := sub_of_mem (S.mul_mem hx huv) (S.smul_mem (x.a+x.b) hz)
  have eq2 : (A t).add ((A t).mul x uv) ((A t).smul (-1) ((A t).smul (x.a+x.b) ez)) = (A t).smul x.a utv := by
    apply V4.ext' <;> dsimp [A,ez,uv,utv] <;> grind
  rw [eq2] at h2
  have hutv := scalar_cancel_mem x.a ha h2
  have h3 := sub_of_mem hutv huv
  have eq3 : (A t).add utv ((A t).smul (-1) uv) = (A t).smul (t-1) ev := by
    apply V4.ext' <;> dsimp [A,ev,uv,utv] <;> grind
  rw [eq3] at h3
  have hv := scalar_cancel_mem (t-1) (by grind) h3
  have hu := sub_of_mem huv hv
  have eq4 : (A t).add uv ((A t).smul (-1) ev)=eu := by
    apply V4.ext' <;> dsimp [A,eu,ev,uv] <;> grind
  rw [eq4] at hu
  have hrest := S.add_mem (S.smul_mem x.b hu) (S.add_mem (S.smul_mem x.c hv) (S.smul_mem x.z hz))
  have he := sub_of_mem hx hrest
  have eq5 : (A t).add x ((A t).smul (-1) ((A t).add ((A t).smul x.b eu)
    ((A t).add ((A t).smul x.c ev) ((A t).smul x.z ez)))) = (A t).smul x.a ee := by
    apply V4.ext' <;> dsimp [A,ee,eu,ev,ez] <;> grind
  rw [eq5] at he
  exact basis_mem_all (scalar_cancel_mem x.a ha he) hu hv hz

theorem proper_sub_witness (t : R) (ht : t ≠ 1) (S : Subalg (A t))
    (proper : ¬ ∀ x, S.mem x) (x : V4 R) (hx : S.mem x) : witness (A t) x = (A t).zero := by
  have h0 : x.a=0 := by
    by_cases h : x.a=0
    · exact h
    · exact False.elim (proper (nonzero_outer_generates t ht S x hx h))
  rw [A_witness]
  apply V4.ext' <;> dsimp [A,ez] <;> grind

structure Ideal {V : Type} (O : Ops R V) extends Subalg O where
  left_mem : ∀ a {x}, mem x → mem (O.mul a x)
  right_mem : ∀ a {x}, mem x → mem (O.mul x a)

theorem every_nonzero_ideal_has_z (t : R) (h2 : (2:R) ≠ 0) (I : Ideal (A t))
    (x : V4 R) (hx : I.mem x) (hn : x ≠ (A t).zero) : I.mem ez := by
  by_cases ha : x.a=0
  · by_cases hb : x.b=0
    · by_cases hc : x.c=0
      · have hz : x.z ≠ 0 := by intro h; apply hn; apply V4.ext' <;> dsimp [A] <;> grind
        have he : x = (A t).smul x.z ez := by apply V4.ext' <;> dsimp [A,ez] <;> grind
        rw [he] at hx
        exact scalar_cancel_mem x.z hz hx
      · have h := I.add_mem (I.left_mem ee hx) (I.right_mem ee hx)
        have he : (A t).add ((A t).mul ee x) ((A t).mul x ee) = (A t).smul (2*x.c) ez := by
          apply V4.ext' <;> dsimp [A,ee,ez] <;> grind
        rw [he] at h
        exact scalar_cancel_mem (2*x.c) (by grind) h
    · have h := I.mul_mem hx hx
      have he : (A t).mul x x = (A t).smul (x.b*x.b) ez := by
        apply V4.ext' <;> dsimp [A,ez] <;> grind
      rw [he] at h
      exact scalar_cancel_mem (x.b*x.b) (by grind) h
  · have h := I.mul_mem (I.mul_mem hx hx) (I.mul_mem hx hx)
    change I.mem (witness (A t) x) at h
    rw [A_witness] at h
    exact scalar_cancel_mem (x.a*x.a*x.a*x.a) (by grind) h

theorem proper_quotient_witness (t : R) (h2 : (2:R) ≠ 0) (I : Ideal (A t))
    (nontrivial : ∃ x, I.mem x ∧ x ≠ (A t).zero) (y : V4 R) : I.mem (witness (A t) y) := by
  obtain ⟨x,hx,hn⟩ := nontrivial
  rw [A_witness]
  exact I.smul_mem _ (every_nonzero_ideal_has_z t h2 I x hx hn)

-- Exact signature-level identity equality and a polynomial identity true in
-- every proper subalgebra and modulo every nonzero ideal, but false in A.
theorem construction (t h j : R) (ht : h*(t*t)=1) (hj : j*(t*t*t*t)=1)
    (ht1 : t ≠ 1) (h2 : (2:R) ≠ 0) :
    (∀ p q : Term R, Identity D p q ↔ Identity (A t) p q) ∧
    (∀ S : Subalg (A t), (¬ ∀ x, S.mem x) → ∀ x, S.mem x → witness (A t) x = (A t).zero) ∧
    (∀ I : Ideal (A t), (∃ x, I.mem x ∧ x ≠ (A t).zero) → ∀ y, I.mem (witness (A t) y)) ∧
    witness (A t) ee ≠ (A t).zero := by
  exact ⟨identical_identities t h j ht hj,proper_sub_witness t ht1,proper_quotient_witness t h2,witness_nonzero t⟩

-- Quotient sections can equivalently be described by a surjective
-- linear algebra homomorphism from a subalgebra, with either a proper
-- domain or a nontrivial kernel. These zero laws hold in every algebra.
structure ZeroLaws {V : Type} (O : Ops R V) : Prop where
  add_zero_zero : O.add O.zero O.zero = O.zero
  smul_zero : ∀ r, O.smul r O.zero = O.zero
  mul_zero : ∀ x, O.mul x O.zero = O.zero
  zero_mul : ∀ x, O.mul O.zero x = O.zero

theorem proper_section_witness {W : Type} {P : Ops R W} (laws : ZeroLaws P)
    (t : R) (ht : t ≠ 1) (h2 : (2:R) ≠ 0) {S : Subalg (A t)} (H : SHom S P)
    (proper : (¬ ∀ x, S.mem x) ∨ ∃ x, S.mem x ∧ x ≠ (A t).zero ∧ H.f x = P.zero) :
    ∀ y, witness P y = P.zero := by
  intro y
  obtain ⟨x,hx,hxy⟩ := H.onto y
  have hw : H.f (witness (A t) x) = witness P y := by
    dsimp [witness,square]
    rw [H.mul_map (S.mul_mem hx hx) (S.mul_mem hx hx), H.mul_map hx hx, hxy]
  rw [←hw]
  by_cases hs : ∀ x, S.mem x
  · have hk : ∃ x, S.mem x ∧ x ≠ (A t).zero ∧ H.f x = P.zero := proper.resolve_left (by simp [hs])
    let I : Ideal (A t) := {
      mem := fun x => H.f x = P.zero
      zero_mem := H.zero_map
      add_mem := by intro a b ha hb; rw [H.add_map (hs a) (hs b),ha,hb,laws.add_zero_zero]
      smul_mem := by intro r a ha; rw [H.smul_map r (hs a),ha,laws.smul_zero]
      mul_mem := by intro a b ha hb; rw [H.mul_map (hs a) (hs b),ha,laws.zero_mul]
      left_mem := by intro a b hb; rw [H.mul_map (hs a) (hs b),hb,laws.mul_zero]
      right_mem := by intro a b hb; rw [H.mul_map (hs b) (hs a),hb,laws.zero_mul] }
    obtain ⟨w,_,hn,hker⟩ := hk
    exact proper_quotient_witness t h2 I ⟨w,hker,hn⟩ x
  · rw [proper_sub_witness t ht S hs x hx,H.zero_map]

theorem odd_field_construction (t : R) (ht0 : t ≠ 0) (ht1 : t ≠ 1) (h2 : (2:R) ≠ 0) :
    (∀ p q : Term R, Identity D p q ↔ Identity (A t) p q) ∧
    (∀ (W : Type) (P : Ops R W), ZeroLaws P → ∀ (S : Subalg (A t)) (H : SHom S P),
      ((¬ ∀ x, S.mem x) ∨ ∃ x, S.mem x ∧ x ≠ (A t).zero ∧ H.f x = P.zero) →
      ∀ y, witness P y = P.zero) ∧ witness (A t) ee ≠ (A t).zero := by
  have ht2 : t*t ≠ 0 := by grind
  have ht4 : t*t*t*t ≠ 0 := by grind
  refine ⟨identical_identities t (t*t)⁻¹ (t*t*t*t)⁻¹ (Field.inv_mul_cancel ht2) (Field.inv_mul_cancel ht4),?_,witness_nonzero t⟩
  intro W P laws S H hp
  exact proper_section_witness laws t ht1 h2 H hp

#print axioms forward_mul
#print axioms reverse_mul
#print axioms identical_identities
#print axioms nonzero_outer_generates
#print axioms every_nonzero_ideal_has_z
#print axioms construction
#print axioms proper_section_witness
#print axioms odd_field_construction

end TripleFiber74
