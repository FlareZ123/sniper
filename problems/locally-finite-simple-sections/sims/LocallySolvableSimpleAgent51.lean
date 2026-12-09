import Std

/- An explicit countably infinite F2-algebra, with vectors encoded by the bits of Nat.
   Addition is XOR; scalar multiplication is 0 or identity.  No Mathlib needed. -/
namespace LocalSimple

def code : Nat → Nat → Nat
  | 0, b => 2*b+1
  | a+1, b => 2 * code a b

theorem code_pos (a b : Nat) : 0 < code a b := by
  induction a with
  | zero => simp [code] <;> omega
  | succ a ih => simp [code] <;> omega

theorem code_gt_left (a b : Nat) : a < code a b := by
  induction a with
  | zero => exact code_pos 0 b
  | succ a ih => simp [code] <;> omega

theorem code_gt_right (a b : Nat) : b < code a b := by
  induction a with
  | zero => simp [code] <;> omega
  | succ a ih => simp [code] <;> omega

theorem code_inj {a b c d : Nat} (h : code a b = code c d) : a = c ∧ b = d := by
  induction a generalizing c with
  | zero =>
    cases c with
    | zero => simp [code] at h; exact ⟨rfl, by omega⟩
    | succ c => simp [code] at h; omega
  | succ a ih =>
    cases c with
    | zero => simp [code] at h; omega
    | succ c =>
      simp only [code] at h
      have h' : code a b = code c d := by omega
      obtain ⟨rfl,rfl⟩ := ih h'
      exact ⟨rfl,rfl⟩

noncomputable def act (j y : Nat) : Nat := by
  classical
  exact if h : ∃ p : Nat × Nat, code p.1 p.2 = j then
    if y.testBit (Classical.choose h).1 then 2^(Classical.choose h).2 else 0
  else 0

theorem act_code (a b y : Nat) : act (code a b) y = (if y.testBit a then 2^b else 0) := by
  classical
  have h : ∃ p : Nat × Nat, code p.1 p.2 = code a b := ⟨(a,b),rfl⟩
  have he := code_inj (Classical.choose_spec h)
  unfold act
  rw [dite_eq_left h]
  simp [he.1, he.2]

theorem act_bound (j y n : Nat) (hj : j ≤ n) : act j y < 2^n := by
  classical
  unfold act
  split
  next h =>
    have hp := Classical.choose_spec h
    have hb := code_gt_right (Classical.choose h).1 (Classical.choose h).2
    rw [hp] at hb
    split
    · exact Nat.pow_lt_pow_right (by decide) (by omega)
    · exact Nat.pow_pos (by decide)
  next => exact Nat.pow_pos (by decide)

theorem act_add (j y z : Nat) : act j (y ^^^ z) = act j y ^^^ act j z := by
  classical
  unfold act
  split
  next h =>
    simp only [Nat.testBit_xor]
    cases y.testBit (Classical.choose h).1 <;> cases z.testBit (Classical.choose h).1 <;>
      simp
  next => simp

noncomputable def term (x y j : Nat) : Nat := if x.testBit j then act j y else 0

noncomputable def mulN : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, x, y => mulN n x y ^^^ term x y n

theorem xor_cross (a b c d : Nat) : (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_xor]
  cases a.testBit i <;> cases b.testBit i <;> cases c.testBit i <;> cases d.testBit i <;> decide

theorem term_add_left (x z y j : Nat) : term (x ^^^ z) y j = term x y j ^^^ term z y j := by
  simp only [term, Nat.testBit_xor]
  cases x.testBit j <;> cases z.testBit j <;> simp

theorem term_add_right (x y z j : Nat) : term x (y ^^^ z) j = term x y j ^^^ term x z j := by
  unfold term
  split <;> simp [act_add]

theorem mulN_add_left (n x z y : Nat) : mulN n (x ^^^ z) y = mulN n x y ^^^ mulN n z y := by
  induction n with
  | zero => simp [mulN]
  | succ n ih => simp only [mulN, ih, term_add_left, xor_cross]

theorem mulN_add_right (n x y z : Nat) : mulN n x (y ^^^ z) = mulN n x y ^^^ mulN n x z := by
  induction n with
  | zero => simp [mulN]
  | succ n ih => simp only [mulN, ih, term_add_right, xor_cross]

theorem mulN_stable (n m x y : Nat) (hx : x < 2^n) (hnm : n ≤ m) : mulN m x y = mulN n x y := by
  induction m with
  | zero =>
    have he : n=0 := by omega
    rw [he]
  | succ m ih =>
    by_cases h : n = m+1
    · subst n; rfl
    · have hnm' : n ≤ m := by omega
      have hbit : x.testBit m = false := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx (Nat.pow_le_pow_right (by decide) hnm'))
      simp [mulN, ih hnm', term, hbit]

noncomputable def mul (x y : Nat) : Nat := mulN x x y

theorem mul_eq_at (x y n : Nat) (hx : x < 2^n) : mul x y = mulN n x y := by
  unfold mul
  by_cases h : n ≤ x
  · exact mulN_stable n x x y hx h
  · exact (mulN_stable x n x y Nat.lt_two_pow_self (by omega)).symm

theorem mul_add_left (x z y : Nat) : mul (x ^^^ z) y = mul x y ^^^ mul z y := by
  let n := x+z
  have hx : x < 2^n := Nat.lt_of_le_of_lt (by dsimp [n]; omega) Nat.lt_two_pow_self
  have hz : z < 2^n := Nat.lt_of_le_of_lt (by dsimp [n]; omega) Nat.lt_two_pow_self
  rw [mul_eq_at _ _ _ (Nat.xor_lt_two_pow hx hz), mul_eq_at _ _ _ hx, mul_eq_at _ _ _ hz]
  exact mulN_add_left n x z y

theorem mul_add_right (x y z : Nat) : mul x (y ^^^ z) = mul x y ^^^ mul x z := by
  exact mulN_add_right x x y z

theorem mul_zero_left (y : Nat) : mul 0 y = 0 := rfl

theorem mul_zero_right (x : Nat) : mul x 0 = 0 := by
  have h : mul x (0 ^^^ 0) = mul x 0 ^^^ mul x 0 := mul_add_right x 0 0
  simpa using h

theorem mulN_bound (m n x y : Nat) (hm : m ≤ n+1) : mulN m x y < 2^n := by
  induction m with
  | zero => exact Nat.pow_pos (by decide)
  | succ m ih =>
    apply Nat.xor_lt_two_pow (ih (by omega))
    unfold term
    split
    · exact act_bound m y n (by omega)
    · exact Nat.pow_pos (by decide)

/-- Products strictly decrease the left operand's finite coordinate prefix. -/
theorem mul_drop (n x y : Nat) (hx : x < 2^(n+1)) : mul x y < 2^n := by
  rw [mul_eq_at x y (n+1) hx]
  exact mulN_bound (n+1) n x y (by omega)

theorem mulN_single_before (n j y : Nat) (h : n ≤ j) : mulN n (2^j) y = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hn : n ≠ j := by omega
    simp [mulN, ih (by omega), term, Ne.symm hn]

theorem mul_single (j y : Nat) : mul (2^j) y = act j y := by
  rw [mul_eq_at (2^j) y (j+1) (Nat.pow_lt_pow_right (by decide) (by omega))]
  simp [mulN, mulN_single_before j j y (by omega), term]

/-- Every nonzero vector has a nonzero coordinate. -/
theorem nonzero_bit {x : Nat} (hx : x ≠ 0) : ∃ i, x.testBit i = true := by
  classical
  by_cases h : ∃ i, x.testBit i = true
  · exact h
  · exfalso
    apply hx
    apply Nat.eq_of_testBit_eq
    intro i
    cases hh : x.testBit i
    · simp
    · exact False.elim (h ⟨i,hh⟩)

/-- Every nonzero vector can be sent to each basis vector by one left product. -/
theorem reach_basis {x : Nat} (hx : x ≠ 0) (k : Nat) : ∃ a, mul a x = 2^k := by
  obtain ⟨i,hi⟩ := nonzero_bit hx
  exact ⟨2^(code i k), by rw [mul_single, act_code, hi]; rfl⟩

/-- Removing any nonzero bit strictly decreases the natural-number encoding. -/
theorem clear_bit_lt {x i : Nat} (hi : x.testBit i = true) : x ^^^ 2^i < x := by
  have hle : x ^^^ 2^i ≤ x := by
    apply Nat.le_of_testBit
    intro j hj
    rw [Nat.testBit_xor, Nat.testBit_two_pow] at hj
    by_cases h : i = j
    · subst j; simp [hi] at hj
    · simpa [h] using hj
  have hne : x ^^^ 2^i ≠ x := by
    intro h
    have hb := congrArg (fun z : Nat => z.testBit i) h
    simp [Nat.testBit_xor, hi] at hb
  exact Nat.lt_of_le_of_ne hle hne

theorem span_basis (I : Nat → Prop) (h0 : I 0)
    (ha : ∀ x y, I x → I y → I (x ^^^ y)) (hb : ∀ k, I (2^k)) : ∀ x, I x := by
  intro x
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases h : x=0
    · simpa [h] using h0
    · obtain ⟨i,hi⟩ := nonzero_bit h
      have hr := ih (x ^^^ 2^i) (clear_bit_lt hi)
      have hs := ha (x ^^^ 2^i) (2^i) hr (hb i)
      simpa [Nat.xor_assoc] using hs

/-- An F2-vector space is exactly an abelian group of exponent two, with
    the two scalar actions 0 and identity.  These laws and biadditivity give
    the precise nonunital, not necessarily associative algebra signature. -/
structure F2Algebra (α : Type) where
  zero : α
  add : α → α → α
  mul : α → α → α
  add_zero : ∀ a, add a zero = a
  add_comm : ∀ a b, add a b = add b a
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_self : ∀ a, add a a = zero
  mul_add_left : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  mul_add_right : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)

def F2Algebra.smul {α : Type} (A : F2Algebra α) (c : Bool) (x : α) : α := if c then x else A.zero

theorem F2Algebra.zero_add {α : Type} (A : F2Algebra α) (a : α) : A.add A.zero a = a := by
  rw [A.add_comm, A.add_zero]

theorem F2Algebra.mul_zero_left {α : Type} (A : F2Algebra α) (a : α) : A.mul A.zero a = A.zero := by
  have h := A.mul_add_left A.zero A.zero a
  rw [A.add_self, A.add_self] at h
  exact h

theorem F2Algebra.mul_zero_right {α : Type} (A : F2Algebra α) (a : α) : A.mul a A.zero = A.zero := by
  have h := A.mul_add_right a A.zero A.zero
  rw [A.add_self, A.add_self] at h
  exact h

noncomputable def algebra : F2Algebra Nat where
  zero := 0
  add := Nat.xor
  mul := mul
  add_zero := Nat.xor_zero
  add_comm := Nat.xor_comm
  add_assoc := Nat.xor_assoc
  add_self := Nat.xor_self
  mul_add_left := mul_add_left
  mul_add_right := mul_add_right

def Subspace {α : Type} (A : F2Algebra α) (S : α → Prop) : Prop :=
  S A.zero ∧ ∀ x y, S x → S y → S (A.add x y)

def Subalgebra {α : Type} (A : F2Algebra α) (S : α → Prop) : Prop :=
  Subspace A S ∧ ∀ x y, S x → S y → S (A.mul x y)

def Ideal {α : Type} (A : F2Algebra α) (S : α → Prop) : Prop :=
  Subspace A S ∧ ∀ x y, S x → S (A.mul x y) ∧ S (A.mul y x)

def Simple {α : Type} (A : F2Algebra α) : Prop :=
  (∃ x, x ≠ A.zero) ∧ ∀ I, Ideal A I → (∃ x, I x ∧ x ≠ A.zero) → ∀ x, I x

def FiniteCarrier {α : Type} : Prop := ∃ xs : List α, ∀ x : α, x ∈ xs

def LocallyFinite {α : Type} (A : F2Algebra α) : Prop :=
  ∀ xs : List α, ∃ S : α → Prop, Subalgebra A S ∧ (∀ x ∈ xs, S x) ∧
    ∃ ys : List α, ∀ x, S x ↔ x ∈ ys

def NonzeroProduct {α : Type} (A : F2Algebra α) : Prop := ∃ x y, A.mul x y ≠ A.zero

/-- A section is a homomorphic image of an arbitrary subalgebra, not just of
    a finite-dimensional subalgebra.  Maps outside S have no constraints. -/
def Section {α β : Type} (A : F2Algebra α) (B : F2Algebra β) : Prop :=
  ∃ (S : α → Prop) (f : α → β), Subalgebra A S ∧ f A.zero = B.zero ∧
    (∀ x y, S x → S y → f (A.add x y) = B.add (f x) (f y)) ∧
    (∀ x y, S x → S y → f (A.mul x y) = B.mul (f x) (f y)) ∧
    (∀ b, ∃ x, S x ∧ f x = b)

theorem algebra_simple : Simple algebra := by
  refine ⟨⟨1,by decide⟩, ?_⟩
  intro I hI hne
  obtain ⟨x,hx,hxne⟩ := hne
  apply span_basis I hI.1.1 hI.1.2
  intro k
  obtain ⟨a,ha⟩ := reach_basis hxne k
  have hk := (hI.2 x a hx).2
  change I (mul a x) at hk
  rwa [ha] at hk

theorem algebra_nonzeroProduct : NonzeroProduct algebra := by
  obtain ⟨a,ha⟩ := reach_basis (x:=1) (by decide) 0
  refine ⟨a,1,?_⟩
  change mul a 1 ≠ 0
  rw [ha]
  decide

theorem list_bound (xs : List Nat) : ∃ n, ∀ x ∈ xs, x < 2^n := by
  induction xs with
  | nil => exact ⟨0, by simp⟩
  | cons a xs ih =>
    obtain ⟨n,hn⟩ := ih
    refine ⟨max a n, ?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact Nat.lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _))
    · exact Nat.lt_of_lt_of_le (hn x hx) (Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _))

theorem prefix_subalgebra (n : Nat) : Subalgebra algebra (fun x => x < 2^n) := by
  refine ⟨⟨Nat.pow_pos (by decide), ?_⟩, ?_⟩
  · intro x y hx hy
    exact Nat.xor_lt_two_pow hx hy
  · intro x y hx hy
    change mul x y < 2^n
    exact mul_drop n x y (Nat.lt_of_lt_of_le hx (Nat.pow_le_pow_right (by decide) (by omega)))

theorem algebra_locallyFinite : LocallyFinite algebra := by
  intro xs
  obtain ⟨n,hn⟩ := list_bound xs
  exact ⟨(fun x => x < 2^n),prefix_subalgebra n,hn,List.range (2^n),by simp⟩

theorem algebra_infinite : ¬ (FiniteCarrier (α:=Nat)) := by
  intro h
  obtain ⟨xs,hxs⟩ := h
  obtain ⟨n,hn⟩ := list_bound xs
  exact Nat.lt_irrefl _ (hn (2^n) (hxs (2^n)))

/-- Every finite list of section elements has lifts in one finite prefix. -/
theorem finite_lift_bound {β : Type} (S : Nat → Prop) (f : Nat → β)
    (hs : ∀ b, ∃ x, S x ∧ f x = b) (bs : List β) :
    ∃ n, ∀ b ∈ bs, ∃ x, S x ∧ x < 2^n ∧ f x = b := by
  induction bs with
  | nil => exact ⟨0, by simp⟩
  | cons b bs ih =>
    obtain ⟨n,hn⟩ := ih
    obtain ⟨x,hx,hfx⟩ := hs b
    refine ⟨max x n,?_⟩
    intro c hc
    rcases List.mem_cons.mp hc with rfl | hc
    · exact ⟨x,hx,Nat.lt_of_lt_of_le Nat.lt_two_pow_self
        (Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _)),hfx⟩
    · obtain ⟨y,hy,hyb,hfy⟩ := hn c hc
      exact ⟨y,hy,Nat.lt_of_lt_of_le hyb
        (Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _)),hfy⟩

/-- A simple nonzero-product target cannot be covered by lifts from a bounded
    prefix.  The image of the next smaller prefix is an ideal: all target
    products already lie in it by the left-operand drop property. -/
theorem no_bounded_simple_image {β : Type} (B : F2Algebra β) (S : Nat → Prop) (f : Nat → β)
    (hS : Subalgebra algebra S) (h0 : f 0 = B.zero)
    (ha : ∀ x y, S x → S y → f (x ^^^ y) = B.add (f x) (f y))
    (hm : ∀ x y, S x → S y → f (mul x y) = B.mul (f x) (f y))
    (hSimple : Simple B) (hProd : NonzeroProduct B) (n : Nat) :
    ¬ (∀ b, ∃ x, S x ∧ x < 2^n ∧ f x = b) := by
  induction n with
  | zero =>
    intro h
    obtain ⟨b,hb⟩ := hSimple.1
    obtain ⟨x,hx,hxlt,hfx⟩ := h b
    have hx0 : x=0 := by simp at hxlt; omega
    subst x
    exact hb (hfx.symm.trans h0)
  | succ n ih =>
    intro h
    let I : β → Prop := fun b => ∃ x, S x ∧ x < 2^n ∧ f x = b
    have hproducts (b c : β) : I (B.mul b c) := by
      obtain ⟨x,hx,hxb,hfx⟩ := h b
      obtain ⟨y,hy,hyb,hfy⟩ := h c
      exact ⟨mul x y,hS.2 x y hx hy,mul_drop n x y hxb,by rw [hm x y hx hy,hfx,hfy]⟩
    have hI : Ideal B I := by
      refine ⟨⟨⟨0,hS.1.1,Nat.pow_pos (by decide),h0⟩,?_⟩,?_⟩
      · intro b c hb hc
        obtain ⟨x,hx,hxb,hfx⟩ := hb
        obtain ⟨y,hy,hyb,hfy⟩ := hc
        exact ⟨x ^^^ y,hS.1.2 x y hx hy,Nat.xor_lt_two_pow hxb hyb,by rw [ha x y hx hy,hfx,hfy]⟩
      · intro b c _
        exact ⟨hproducts b c,hproducts c b⟩
    obtain ⟨b,c,hbc⟩ := hProd
    have hall := hSimple.2 I hI ⟨B.mul b c,hproducts b c,hbc⟩
    exact ih hall

theorem every_finite_simple_section_zero {β : Type} (B : F2Algebra β)
    (hfin : FiniteCarrier (α:=β)) (hsec : Section algebra B) (hs : Simple B) :
    ∀ x y, B.mul x y = B.zero := by
  obtain ⟨S,f,hS,h0,ha,hm,hsurj⟩ := hsec
  obtain ⟨bs,hbs⟩ := hfin
  obtain ⟨n,hn⟩ := finite_lift_bound S f hsurj bs
  intro x y
  by_cases h : B.mul x y = B.zero
  · exact h
  · exact False.elim (no_bounded_simple_image B S f hS h0 ha hm hs ⟨x,y,h⟩ n (fun b => hn b (hbs b)))

/-- A nonzero simple zero-product F2-algebra has precisely two vectors. -/
theorem simple_zero_two {β : Type} (B : F2Algebra β) (hs : Simple B)
    (hz : ∀ x y, B.mul x y = B.zero) : ∃ v, v ≠ B.zero ∧ ∀ x, x = B.zero ∨ x = v := by
  obtain ⟨v,hv⟩ := hs.1
  let I : β → Prop := fun x => x = B.zero ∨ x = v
  have hi : Ideal B I := by
    refine ⟨⟨Or.inl rfl,?_⟩,?_⟩
    · intro x y hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
        simp [I,B.zero_add,B.add_zero,B.add_self]
    · intro x y _
      simp [I,hz]
  exact ⟨v,hv,hs.2 I hi ⟨v,Or.inr rfl,hv⟩⟩

/-- Literal negative P4 over the finite field F2.  The infinite-dimensional
    carrier is Nat with bit-vector addition; every finitely generated
    subalgebra lies in an explicitly finite prefix.  All finite simple
    sections (even quotients of infinite subalgebras) have zero multiplication
    and exactly two elements, hence at most one isomorphism type. -/
theorem P4_counterexample :
    ∃ A : F2Algebra Nat,
      ¬ (FiniteCarrier (α:=Nat)) ∧ LocallyFinite A ∧ Simple A ∧ NonzeroProduct A ∧
      (∀ (β : Type) (B : F2Algebra β), FiniteCarrier (α:=β) → Section A B → Simple B →
        (∀ x y, B.mul x y = B.zero) ∧ (∃ v, v ≠ B.zero ∧ ∀ x, x = B.zero ∨ x = v)) := by
  refine ⟨algebra,algebra_infinite,algebra_locallyFinite,algebra_simple,algebra_nonzeroProduct,?_⟩
  intro β B hf hsec hs
  have hz := every_finite_simple_section_zero B hf hsec hs
  exact ⟨hz,simple_zero_two B hs hz⟩

/-- The two scalar actions satisfy the F2 vector-space and bilinear laws. -/
theorem F2Algebra.smul_laws {α : Type} (A : F2Algebra α) (c d : Bool) (x y : α) :
    A.smul (c ^^ d) x = A.add (A.smul c x) (A.smul d x) ∧
    A.smul (c && d) x = A.smul c (A.smul d x) ∧
    A.smul c (A.add x y) = A.add (A.smul c x) (A.smul c y) ∧
    A.mul (A.smul c x) y = A.smul c (A.mul x y) ∧
    A.mul x (A.smul c y) = A.smul c (A.mul x y) := by
  cases c <;> cases d <;> simp [F2Algebra.smul,A.add_zero,A.zero_add,A.add_self,A.mul_zero_left,A.mul_zero_right]

/-- The full algebra isomorphism to the one-dimensional zero algebra. -/
theorem simple_zero_iso {β : Type} (B : F2Algebra β) (hs : Simple B)
    (hz : ∀ x y, B.mul x y = B.zero) :
    ∃ f : Bool → β, Function.Injective f ∧ (∀ b, ∃ c, f c = b) ∧ f false = B.zero ∧
      (∀ a b, f (a ^^ b) = B.add (f a) (f b)) ∧ (∀ a b : Bool, f false = B.mul (f a) (f b)) := by
  obtain ⟨v,hv,hall⟩ := simple_zero_two B hs hz
  let f : Bool → β := fun c => if c then v else B.zero
  refine ⟨f,?_,?_,rfl,?_,?_⟩
  · intro a b h
    cases a <;> cases b <;> simp_all [f]
  · intro b
    rcases hall b with rfl | rfl
    · exact ⟨false,rfl⟩
    · exact ⟨true,rfl⟩
  · intro a b
    cases a <;> cases b <;> simp [f,B.zero_add,B.add_zero,B.add_self]
  · intro a b
    simp [f,hz]

/-- Explicit isomorphism classification of all finite simple sections. -/
theorem P4_finite_simple_section_iso {β : Type} (B : F2Algebra β)
    (hfin : FiniteCarrier (α:=β)) (hsec : Section algebra B) (hs : Simple B) :
    ∃ f : Bool → β, Function.Injective f ∧ (∀ b, ∃ c, f c = b) ∧ f false = B.zero ∧
      (∀ a b, f (a ^^ b) = B.add (f a) (f b)) ∧ (∀ a b : Bool, f false = B.mul (f a) (f b)) :=
  simple_zero_iso B hs (every_finite_simple_section_zero B hfin hsec hs)

#print axioms P4_counterexample
#print axioms P4_finite_simple_section_iso
#print axioms F2Algebra.smul_laws
end LocalSimple
