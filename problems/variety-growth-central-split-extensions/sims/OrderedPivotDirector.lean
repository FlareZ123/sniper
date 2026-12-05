import Std

/- Core of the ordered-pivot proof. Words are encoded by natural-valued
   letters; a finite alphabet is embedded in Nat in its chosen total order.
   No assumption on the source/target operations is made by pivot_pullback.
   The quasigroup fiber argument uses genuine division identities. -/
namespace OrderedPivotDirector

def Word (n : Nat) := Fin n → Nat

def lexLT {n : Nat} (x y : Word n) : Prop :=
  ∃ i : Fin n, x i < y i ∧ ∀ j : Fin n, j < i → x j = y j

def dup {m n : Nat} (f : Fin m → Fin n) (x : Word n) : Word m :=
  fun j => x (f j)

/-- For each index its first occurrence has only smaller indices before it.
    Equivalent to a surjection whose first occurrences are increasing. -/
def orderedDup {m n : Nat} (f : Fin m → Fin n) : Prop :=
  ∀ i : Fin n, ∃ p : Fin m, f p = i ∧ ∀ q : Fin m, q < p → f q < i

theorem orderedDup_surjective {m n : Nat} {f : Fin m → Fin n}
    (hf : orderedDup f) : Function.Surjective f := by
  intro i
  obtain ⟨p, hp, _⟩ := hf i
  exact ⟨p, hp⟩

theorem dup_injective {m n : Nat} {f : Fin m → Fin n}
    (hf : orderedDup f) : Function.Injective (dup f) := by
  intro x y heq
  funext i
  obtain ⟨p, hp, _⟩ := hf i
  have h := congrFun heq p
  simpa [dup, hp] using h

theorem dup_preserves_lex {m n : Nat} {f : Fin m → Fin n}
    (hf : orderedDup f) {x y : Word n} (h : lexLT x y) :
    lexLT (dup f x) (dup f y) := by
  obtain ⟨i, hi, hprev⟩ := h
  obtain ⟨p, hp, hbefore⟩ := hf i
  refine ⟨p, ?_, ?_⟩
  · simpa [dup, hp] using hi
  · intro j hj
    exact hprev (f j) (hbefore j hj)

theorem orderedDup_first {m n : Nat} {f : Fin (m+1) → Fin (n+1)}
    (hf : orderedDup f) : f 0 = 0 := by
  obtain ⟨p, hp, hbefore⟩ := hf 0
  by_cases h : p = 0
  · simpa [h] using hp
  · have hpos : (0 : Fin (m+1)) < p := by
      apply Fin.lt_iff_val_lt_val.mpr
      have hp0 : p.val ≠ 0 := by
        intro hh
        apply h
        apply Fin.ext
        exact hh
      simp
      omega
    have hbad := hbefore 0 hpos
    have : (f 0).val < 0 := Fin.lt_iff_val_lt_val.mp hbad
    omega

/-- A pivot value is attainable by a function satisfying every earlier
    coordinate constraint at the coherent basepoint. -/
def pivot {n : Nat} {Y : Type} (C : (Word n → Y) → Prop)
    (b : Word n → Y) (x : Word n) (v : Y) : Prop :=
  ∃ c : Word n → Y, C c ∧ c x = v ∧ ∀ y : Word n, lexLT y x → c y = b y

theorem pivot_nonempty {n : Nat} {Y : Type} {C : (Word n → Y) → Prop}
    {b : Word n → Y} (hb : C b) (x : Word n) : pivot C b x (b x) := by
  exact ⟨b, hb, rfl, fun _ _ => rfl⟩

/-- All the key hypotheses of the monotonicity argument are explicit. -/
theorem pivot_pullback {m n : Nat} {Y : Type}
    {f : Fin m → Fin n} (hf : orderedDup f)
    {Csmall : (Word n → Y) → Prop} {Clarge : (Word m → Y) → Prop}
    {bsmall : Word n → Y} {blarge : Word m → Y}
    (hminor : ∀ c, Clarge c → Csmall (fun y => c (dup f y)))
    (hbase : ∀ y, blarge (dup f y) = bsmall y)
    {x : Word n} {v : Y} (hv : pivot Clarge blarge (dup f x) v) :
    pivot Csmall bsmall x v := by
  obtain ⟨c, hc, hvalue, hprev⟩ := hv
  refine ⟨fun y => c (dup f y), hminor c hc, hvalue, ?_⟩
  intro y hy
  exact (hprev (dup f y) (dup_preserves_lex hf hy)).trans (hbase y)

theorem first_coordinate_base_coherent {m n : Nat} {Y : Type}
    {f : Fin (m+1) → Fin (n+1)} (hf : orderedDup f)
    (u : Nat → Y) (x : Word (n+1)) :
    u ((dup f x) 0) = u (x 0) := by
  simp [dup, orderedDup_first hf]

/-- Translations give a bijection of arbitrary fibers of a surjective
    quasigroup homomorphism. The operations used here are right multiplication
    and right division in the domain, left division in the codomain. -/
theorem quasigroup_fiber_bijection {A B : Type}
    (mulA rdivA : A → A → A) (mulB ldivB : B → B → B)
    (h : A → B) (hs : Function.Surjective h)
    (hmul : ∀ x y, h (mulA x y) = mulB (h x) (h y))
    (ha1 : ∀ x y, rdivA (mulA x y) y = x)
    (ha2 : ∀ x y, mulA (rdivA x y) y = x)
    (hb1 : ∀ x y, mulB x (ldivB x y) = y)
    (hrcancel : ∀ x y z, mulB x z = mulB y z → x = y)
    (b b' : B) :
    ∃ (F : {a : A // h a = b} → {a : A // h a = b'})
      (I : {a : A // h a = b'} → {a : A // h a = b}),
      (∀ a, I (F a) = a) ∧ (∀ a, F (I a) = a) := by
  obtain ⟨t, ht⟩ := hs (ldivB b b')
  have hforward : ∀ a : {a : A // h a = b}, h (mulA a.val t) = b' := by
    intro a
    rw [hmul, a.property, ht, hb1]
  have hback : ∀ a : {a : A // h a = b'}, h (rdivA a.val t) = b := by
    intro a
    apply hrcancel _ _ (h t)
    calc
      mulB (h (rdivA a.val t)) (h t) = h (mulA (rdivA a.val t) t) := (hmul _ _).symm
      _ = h a.val := by rw [ha2]
      _ = b' := a.property
      _ = mulB b (h t) := by rw [ht, hb1]
  let F : {a : A // h a = b} → {a : A // h a = b'} := fun a => ⟨mulA a.val t, hforward a⟩
  let I : {a : A // h a = b'} → {a : A // h a = b} := fun a => ⟨rdivA a.val t, hback a⟩
  refine ⟨F, I, ?_, ?_⟩
  · intro a
    apply Subtype.ext
    exact ha1 a.val t
  · intro a
    apply Subtype.ext
    exact ha2 a.val t

end OrderedPivotDirector

#print axioms OrderedPivotDirector.orderedDup_surjective
#print axioms OrderedPivotDirector.dup_injective
#print axioms OrderedPivotDirector.dup_preserves_lex
#print axioms OrderedPivotDirector.orderedDup_first
#print axioms OrderedPivotDirector.pivot_nonempty
#print axioms OrderedPivotDirector.pivot_pullback
#print axioms OrderedPivotDirector.first_coordinate_base_coherent
#print axioms OrderedPivotDirector.quasigroup_fiber_bijection
