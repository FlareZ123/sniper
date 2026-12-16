import Std

/-! Concrete F2-linear associative P6 counterexample. No native computation:
small finite vector equalities are proved by kernel `decide`, and all term
identities, subalgebras and ideals are quantified symbolically. -/
namespace AssocCriticalAgent2
set_option maxRecDepth 8192
set_option maxHeartbeats 0

abbrev A := BitVec 4
abbrev S := BitVec 5
abbrev B := BitVec 3
abbrev C := BitVec 3

def bit {n : Nat} (x : BitVec n) (i : Nat) := x.getLsbD i
def put {n : Nat} (i : Nat) (b : Bool) : BitVec n := if b then (1 <<< i) else 0

-- Basis A = a,b,u,z; B = a,u,z; C = c,d,t; S = X,Y,U,Z,T.
def ma (x y : A) : A :=
  put 2 (bit x 0 && bit y 0) ^^^
  put 3 (((bit x 0 && bit y 2) ^^ (bit x 2 && bit y 0)) ^^ (bit x 0 && bit y 1))
def mb (x y : B) : B :=
  put 1 (bit x 0 && bit y 0) ^^^
  put 2 ((bit x 0 && bit y 1) ^^ (bit x 1 && bit y 0))
def mc (x y : C) : C := put 2 (bit x 0 && bit y 1)
def ms (x y : S) : S :=
  put 2 (bit x 0 && bit y 0) ^^^
  put 3 ((bit x 0 && bit y 2) ^^ (bit x 2 && bit y 0)) ^^^
  put 4 (bit x 0 && bit y 1)

-- Bilinear maps are explicitly presented as XOR sums of products of bits.
-- The following general lemmas certify bilinearity for every such sum.
def Bilin {n : Nat} (m : BitVec n → BitVec n → BitVec n) : Prop :=
  (∀ x y z, m (x ^^^ y) z = m x z ^^^ m y z) ∧
  (∀ x y z, m x (y ^^^ z) = m x y ^^^ m x z) ∧
  (∀ x, m 0 x = 0 ∧ m x 0 = 0)

@[simp] theorem bit_xor {n : Nat} (x y : BitVec n) (i : Nat) :
    bit (x ^^^ y) i = (bit x i ^^ bit y i) := by simp [bit]
@[simp] theorem bit_zero {n : Nat} (i : Nat) : bit (0 : BitVec n) i = false := by simp [bit]

theorem put_xor {n : Nat} (i : Nat) (p q : Bool) :
    put (n:=n) i (p ^^ q) = put i p ^^^ put i q := by
  cases p <;> cases q <;> simp [put]

def mono {n : Nat} (i j k : Nat) (x y : BitVec n) : BitVec n :=
  put k (bit x i && bit y j)

theorem mono_bilin {n : Nat} (i j k : Nat) : Bilin (@mono n i j k) := by
  constructor
  · intro x y z; simp [mono, Bool.and_xor_distrib_right, put_xor]
  constructor
  · intro x y z; simp [mono, Bool.and_xor_distrib_left, put_xor]
  · intro x; simp only [mono, bit_zero, Bool.false_and, Bool.and_false, put, Bool.false_eq_true, ite_false, and_self]

theorem xor_bilin {n : Nat} {m l : BitVec n → BitVec n → BitVec n}
    (hm : Bilin m) (hl : Bilin l) : Bilin (fun x y => m x y ^^^ l x y) := by
  obtain ⟨hm1,hm2,hm0⟩ := hm
  obtain ⟨hl1,hl2,hl0⟩ := hl
  constructor
  · intro x y z; dsimp only; rw [hm1,hl1]; ac_rfl
  constructor
  · intro x y z; dsimp only; rw [hm2,hl2]; ac_rfl
  · intro x; dsimp only; rw [(hm0 x).1,(hm0 x).2,(hl0 x).1,(hl0 x).2]; simp

theorem ma_bilin : Bilin ma := by
  unfold ma
  simp only [put_xor]
  exact xor_bilin (mono_bilin 0 0 2)
    (xor_bilin (xor_bilin (mono_bilin 0 2 3) (mono_bilin 2 0 3)) (mono_bilin 0 1 3))

theorem mb_bilin : Bilin mb := by
  unfold mb
  simp only [put_xor]
  exact xor_bilin (mono_bilin 0 0 1) (xor_bilin (mono_bilin 0 1 2) (mono_bilin 1 0 2))

theorem mc_bilin : Bilin mc := mono_bilin 0 1 2

theorem ms_bilin : Bilin ms := by
  unfold ms
  simp only [put_xor]
  exact xor_bilin (xor_bilin (mono_bilin 0 0 2) (xor_bilin (mono_bilin 0 2 3) (mono_bilin 2 0 3))) (mono_bilin 0 1 4)

-- All term identities are quantified over arbitrary arity, not a bounded
-- sample of equations. Scalar multiplication by 0,1 and negation can be
-- eliminated in the F2-linear signature.
inductive Term (n : Nat) where
  | var : Fin n → Term n
  | zero : Term n
  | add : Term n → Term n → Term n
  | mul : Term n → Term n → Term n

def eval {n w : Nat} (m : BitVec w → BitVec w → BitVec w)
    (v : Fin n → BitVec w) : Term n → BitVec w
  | .var i => v i
  | .zero => 0
  | .add s t => eval m v s ^^^ eval m v t
  | .mul s t => m (eval m v s) (eval m v t)

def Identity {n w : Nat} (m : BitVec w → BitVec w → BitVec w) (s t : Term n) : Prop :=
  ∀ v : Fin n → BitVec w, eval m v s = eval m v t

structure Hom {w w' : Nat} (m : BitVec w → BitVec w → BitVec w)
    (m' : BitVec w' → BitVec w' → BitVec w') (f : BitVec w → BitVec w') : Prop where
  zero : f 0 = 0
  add : ∀ x y, f (x ^^^ y) = f x ^^^ f y
  mul : ∀ x y, f (m x y) = m' (f x) (f y)

theorem map_eval {n w w' : Nat} {m : BitVec w → BitVec w → BitVec w}
    {m' : BitVec w' → BitVec w' → BitVec w'} {f : BitVec w → BitVec w'}
    (h : Hom m m' f) (v : Fin n → BitVec w) (t : Term n) :
    f (eval m v t) = eval m' (fun i => f (v i)) t := by
  induction t with
  | var i => rfl
  | zero => exact h.zero
  | add s t hs ht => simp only [eval, h.add, hs, ht]
  | mul s t hs ht => simp only [eval, h.mul, hs, ht]

theorem id_inj {n w w' : Nat} {m : BitVec w → BitVec w → BitVec w}
    {m' : BitVec w' → BitVec w' → BitVec w'} {f : BitVec w → BitVec w'}
    (h : Hom m m' f) (hf : ∀ x y, f x = f y → x = y) {s t : Term n}
    (hi : Identity m' s t) : Identity m s t := by
  intro v
  apply hf
  rw [map_eval h, map_eval h]
  exact hi _

theorem id_joint_inj {n w w' w'' : Nat} {m : BitVec w → BitVec w → BitVec w}
    {m' : BitVec w' → BitVec w' → BitVec w'} {m'' : BitVec w'' → BitVec w'' → BitVec w''}
    {f : BitVec w → BitVec w'} {g : BitVec w → BitVec w''}
    (hf : Hom m m' f) (hg : Hom m m'' g)
    (hinj : ∀ x y, f x = f y → g x = g y → x = y) {s t : Term n}
    (hi : Identity m' s t) (hj : Identity m'' s t) : Identity m s t := by
  intro v
  apply hinj
  · rw [map_eval hf, map_eval hf]; exact hi _
  · rw [map_eval hg, map_eval hg]; exact hj _

theorem id_surj {n w w' : Nat} {m : BitVec w → BitVec w → BitVec w}
    {m' : BitVec w' → BitVec w' → BitVec w'} {f : BitVec w → BitVec w'}
    (h : Hom m m' f) (g : BitVec w' → BitVec w) (hg : ∀ x, f (g x) = x)
    {s t : Term n} (hi : Identity m s t) : Identity m' s t := by
  intro v
  have he := congrArg f (hi (fun i => g (v i)))
  rw [map_eval h, map_eval h] at he
  simpa only [hg] using he

-- Explicit HSP maps of the paper. These are linear over F2.
def eB (x : S) : B := put 0 (bit x 0) ^^^ put 1 (bit x 2) ^^^ put 2 (bit x 3)
def eC (x : S) : C := put 0 (bit x 0) ^^^ put 1 (bit x 1) ^^^ put 2 (bit x 4)
def f (x : S) : A := put 0 (bit x 0) ^^^ put 1 (bit x 1) ^^^ put 2 (bit x 2) ^^^ put 3 (bit x 3 ^^ bit x 4)
def g (x : S) : A := put 0 (bit x 0) ^^^ put 2 (bit x 2) ^^^ put 3 (bit x 3)
def j (x : B) : A := put 0 (bit x 0) ^^^ put 2 (bit x 1) ^^^ put 3 (bit x 2)
def liftA (x : A) : S := x.setWidth 5
def liftC (x : C) : S := put 0 (bit x 0) ^^^ put 1 (bit x 1) ^^^ put 4 (bit x 2)

-- Each `decide` below is a closed proposition checked by kernel reduction.
theorem eB_hom : Hom ms mb eB := by
  constructor
  · decide
  · exact (show ∀ x y : S, eB (x ^^^ y) = eB x ^^^ eB y from by decide)
  · exact (show ∀ x y : S, eB (ms x y) = mb (eB x) (eB y) from by decide)
theorem eC_hom : Hom ms mc eC := by
  constructor
  · decide
  · exact (show ∀ x y : S, eC (x ^^^ y) = eC x ^^^ eC y from by decide)
  · exact (show ∀ x y : S, eC (ms x y) = mc (eC x) (eC y) from by decide)
theorem f_hom : Hom ms ma f := by
  constructor
  · decide
  · exact (show ∀ x y : S, f (x ^^^ y) = f x ^^^ f y from by decide)
  · exact (show ∀ x y : S, f (ms x y) = ma (f x) (f y) from by decide)
theorem g_hom : Hom ms ma g := by
  constructor
  · decide
  · exact (show ∀ x y : S, g (x ^^^ y) = g x ^^^ g y from by decide)
  · exact (show ∀ x y : S, g (ms x y) = ma (g x) (g y) from by decide)
theorem j_hom : Hom mb ma j := by
  constructor
  · decide
  · exact (show ∀ x y : B, j (x ^^^ y) = j x ^^^ j y from by decide)
  · exact (show ∀ x y : B, j (mb x y) = ma (j x) (j y) from by decide)
theorem BC_inj : ∀ x y : S, eB x = eB y → eC x = eC y → x = y := by decide
theorem AA_inj : ∀ x y : S, f x = f y → g x = g y → x = y := by decide
theorem j_inj : ∀ x y : B, j x = j y → x = y := by decide
theorem f_surj : ∀ x : A, f (liftA x) = x := by decide
theorem eC_surj : ∀ x : C, eC (liftC x) = x := by decide

-- Exact equality of equational theories, including all arities and terms.
theorem same_variety {n : Nat} (s t : Term n) :
    Identity ma s t ↔ (Identity mb s t ∧ Identity mc s t) := by
  constructor
  · intro ha
    exact ⟨id_inj j_hom j_inj ha,
      id_surj eC_hom liftC eC_surj (id_joint_inj f_hom g_hom AA_inj ha ha)⟩
  · rintro ⟨hb,hc⟩
    exact id_surj f_hom liftA f_surj (id_joint_inj eB_hom eC_hom BC_inj hb hc)

-- Associativity is checked for all triples of four-dimensional vectors.
theorem associative : ∀ x y z : A, ma (ma x y) z = ma x (ma y z) := by decide

def wit (x y : A) : A := ma x y ^^^ ma y x

theorem wit_range : ∀ x y : A, wit x y = 0 ∨ wit x y = 8 := by decide
theorem wit_nonzero : wit 1 2 = 8 := by decide

def low (x : A) : A := x &&& 3

theorem wit_lifts : ∀ x y : A, wit x y ≠ 0 →
    (low x = 1 ∨ low y = 1 ∨ low (x ^^^ y) = 1) ∧
    (low x = 2 ∨ low y = 2 ∨ low (x ^^^ y) = 2) := by decide

structure Subalg (B : A → Prop) : Prop where
  zero : B 0
  add : ∀ {x y}, B x → B y → B (x ^^^ y)
  mul : ∀ {x y}, B x → B y → B (ma x y)

structure Ideal (B I : A → Prop) : Prop where
  zero : I 0
  add : ∀ {x y}, I x → I y → I (x ^^^ y)
  subset : ∀ {x}, I x → B x
  left : ∀ {x y}, B x → I y → I (ma x y)
  right : ∀ {x y}, I x → B y → I (ma x y)

theorem lifts_products : ∀ x : A, low x = 1 →
    ma x x = 4 ∧ ma (ma x x) x = 8 := by decide

theorem upper_decomp : ∀ x : A,
    x &&& 12 = (if bit x 2 then 4 else 0) ^^^ (if bit x 3 then 8 else 0) := by decide

theorem full_decomp : ∀ x : A,
    x = (if bit x 0 then 1 else 0) ^^^ (if bit x 1 then 2 else 0) ^^^ (x &&& 12) := by decide

theorem low_eq : ∀ x : A, x ^^^ (x &&& 12) = low x := by decide

theorem full_of_lifts (B : A → Prop) (hB : Subalg B) (x y : A)
    (hx : B x) (hy : B y) (hx1 : low x = 1) (hy2 : low y = 2) : ∀ z, B z := by
  obtain ⟨hu,hz⟩ := lifts_products x hx1
  have huB : B 4 := hu ▸ hB.mul hx hx
  have hzB : B 8 := hz ▸ hB.mul (hB.mul hx hx) hx
  have hsel (p : Bool) (z : A) (hz : B z) : B (if p then z else 0) := by
    cases p <;> simp_all only [Bool.false_eq_true, ite_false, ite_true, hB.zero]
  have hup (z : A) : B (z &&& 12) := by
    rw [upper_decomp]; exact hB.add (hsel _ _ huB) (hsel _ _ hzB)
  have h1 : B 1 := by
    have hh := hB.add hx (hup x)
    rw [low_eq, hx1] at hh; exact hh
  have h2 : B 2 := by
    have hh := hB.add hy (hup y)
    rw [low_eq, hy2] at hh; exact hh
  intro z
  have hh := hB.add (hB.add (hsel (bit z 0) _ h1) (hsel (bit z 1) _ h2)) (hup z)
  exact (full_decomp z).symm ▸ hh

theorem proper_subalg_wit (B : A → Prop) (hB : Subalg B) (hproper : ∃ z, ¬ B z)
    (x y : A) (hx : B x) (hy : B y) : wit x y = 0 := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨hl, hr⟩ := wit_lifts x y hn
  have hxy := hB.add hx hy
  have h1 : ∃ u, B u ∧ low u = 1 := by
    rcases hl with h | h | h
    · exact ⟨x, hx, h⟩
    · exact ⟨y, hy, h⟩
    · exact ⟨x ^^^ y, hxy, h⟩
  have h2 : ∃ u, B u ∧ low u = 2 := by
    rcases hr with h | h | h
    · exact ⟨x, hx, h⟩
    · exact ⟨y, hy, h⟩
    · exact ⟨x ^^^ y, hxy, h⟩
  obtain ⟨u, hu, hu1⟩ := h1
  obtain ⟨v, hv, hv2⟩ := h2
  obtain ⟨z, hz⟩ := hproper
  exact hz (full_of_lifts B hB u v hu hv hu1 hv2 z)

-- Every nonzero ideal of the whole algebra contains the commutator z.
theorem socle_test : ∀ x : A, x ≠ 0 →
    x = 8 ∨ ma x 2 = 8 ∨ ma x 1 = 8 ∨ ma 1 x = 8 := by decide

theorem nonzero_ideal_socle (B I : A → Prop) (hfull : ∀ z, B z)
    (hI : Ideal B I) (x : A) (hx : I x) (hn : x ≠ 0) : I 8 := by
  rcases socle_test x hn with h | h | h | h
  · exact h ▸ hx
  · exact h ▸ hI.right hx (hfull 2)
  · exact h ▸ hI.right hx (hfull 1)
  · exact h ▸ hI.left (hfull 1) hx

-- The commutator is in the quotient kernel for EVERY proper section B/I.
-- Over F2 every linear subspace is exactly an additive subgroup, and the
-- given ideal conditions are precisely the two-sided quotient conditions.
theorem every_proper_section_commutes (B I : A → Prop) (hB : Subalg B)
    (hI : Ideal B I) (hp : (∃ z, ¬ B z) ∨ ∃ z, I z ∧ z ≠ 0)
    (x y : A) (hx : B x) (hy : B y) : I (wit x y) := by
  classical
  by_cases hb : ∃ z, ¬ B z
  · rw [proper_subalg_wit B hB hb x y hx hy]; exact hI.zero
  · have hf : ∀ z, B z := by
      intro z; apply Classical.byContradiction; intro hz; exact hb ⟨z, hz⟩
    have hi : ∃ z, I z ∧ z ≠ 0 := hp.resolve_left hb
    obtain ⟨z, hz, hn⟩ := hi
    have h8 := nonzero_ideal_socle B I hf hI z hz hn
    rcases wit_range x y with h | h
    · rw [h]; exact hI.zero
    · rw [h]; exact h8

-- Literal quotient B/I: the relation is equality modulo the two-sided ideal.
theorem xor_cancel_middle {n : Nat} (x y z : BitVec n) :
    (x ^^^ y) ^^^ (y ^^^ z) = x ^^^ z := by
  rw [BitVec.xor_assoc, ← BitVec.xor_assoc y y z, BitVec.xor_self, BitVec.zero_xor]

def sectionSetoid {B I : A → Prop} (hI : Ideal B I) : Setoid (Subtype B) where
  r x y := I (x.val ^^^ y.val)
  iseqv := {
    refl := by intro x; change I (x.val ^^^ x.val); rw [BitVec.xor_self]; exact hI.zero
    symm := by intro x y h; change I (y.val ^^^ x.val); rw [BitVec.xor_comm]; exact h
    trans := by
      intro x y z hxy hyz
      change I (x.val ^^^ z.val)
      have h := hI.add hxy hyz
      rw [xor_cancel_middle] at h
      exact h }

abbrev Section {B I : A → Prop} (hI : Ideal B I) := Quotient (sectionSetoid hI)

def sectionZero {B I : A → Prop} (hB : Subalg B) (hI : Ideal B I) : Section hI :=
  Quotient.mk _ ⟨0,hB.zero⟩

def sectionAdd {B I : A → Prop} (hB : Subalg B) (hI : Ideal B I)
    (x y : Section hI) : Section hI :=
  Quotient.liftOn₂ x y
    (fun a b => Quotient.mk _ ⟨a.val ^^^ b.val,hB.add a.property b.property⟩) (by
      intro a b c d hac hbd
      apply Quotient.sound
      change I ((a.val ^^^ b.val) ^^^ (c.val ^^^ d.val))
      have h : I ((a.val ^^^ c.val) ^^^ (b.val ^^^ d.val)) := hI.add hac hbd
      rw [show (a.val ^^^ b.val) ^^^ (c.val ^^^ d.val) =
        (a.val ^^^ c.val) ^^^ (b.val ^^^ d.val) by ac_rfl]
      exact h)

def sectionMul {B I : A → Prop} (hB : Subalg B) (hI : Ideal B I)
    (x y : Section hI) : Section hI :=
  Quotient.liftOn₂ x y
    (fun a b => Quotient.mk _ ⟨ma a.val b.val,hB.mul a.property b.property⟩) (by
      intro a b c d hac hbd
      apply Quotient.sound
      change I (ma a.val b.val ^^^ ma c.val d.val)
      have h : I (ma (a.val ^^^ c.val) b.val ^^^ ma c.val (b.val ^^^ d.val)) :=
        hI.add (hI.right hac b.property) (hI.left c.property hbd)
      rw [ma_bilin.1, ma_bilin.2.1, xor_cancel_middle] at h
      exact h)

-- Every proper section is literally a commutative quotient algebra.
theorem every_proper_section_literal {B I : A → Prop} (hB : Subalg B) (hI : Ideal B I)
    (hp : (∃ z, ¬ B z) ∨ ∃ z, I z ∧ z ≠ 0) :
    ∀ x y : Section hI, sectionMul hB hI x y = sectionMul hB hI y x := by
  intro x y
  induction x,y using Quotient.inductionOn₂ with
  | _ a b =>
    apply Quotient.sound
    exact every_proper_section_commutes B I hB hI hp a.val b.val a.property b.property

theorem noncommutative : ¬ (∀ x y : A, ma x y = ma y x) := by
  intro h
  have he := h 1 2
  have hz : wit 1 2 = 0 := by unfold wit; rw [he, BitVec.xor_self]; rfl
  rw [wit_nonzero] at hz
  exact (by decide : (8 : A) ≠ 0) hz

theorem strict_order : 2^3 < (2:Nat)^4 := by decide

#print axioms ma_bilin
#print axioms mb_bilin
#print axioms mc_bilin
#print axioms ms_bilin
#print axioms associative
#print axioms same_variety
#print axioms every_proper_section_commutes
#print axioms wit_nonzero
#print axioms every_proper_section_literal
#print axioms noncommutative
#print axioms strict_order
end AssocCriticalAgent2
