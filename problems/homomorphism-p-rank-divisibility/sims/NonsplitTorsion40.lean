import Std

/-! Core checks for the nonsplit hom-spectrum proof.
Finite-module duality, the filtered-module category and its Hom-length
classification, and the full group/profile transform remain analytic. -/
namespace NonsplitTorsion40

/-- The extra forced p-power flag in a free envelope is respected by every
linear extension once the original flag is respected. -/
theorem forced_flag {X Y : Type} (f : X → Y) (addX : X → X → X)
    (addY : Y → Y → Y) (P Q : X → Prop) (K : Y → Prop)
    (lin : ∀ x y, f (addX x y) = addY (f x) (f y))
    (closed : ∀ a b, K a → K b → K (addY a b))
    (hp : ∀ x, P x → K (f x)) (hq : ∀ x, Q x → K (f x)) :
    ∀ x, (∃ a b, P a ∧ Q b ∧ addX a b = x) → K (f x) := by
  rintro x ⟨a,b,ha,hb,rfl⟩
  rw [lin]
  exact closed _ _ (hp _ ha) (hq _ hb)

def iter {X : Type} (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => iter f n (f x)

/-- Iterated multiplication by p lowers the flag level. -/
theorem flag_step {X : Type} (pMul : X → X) (K : Nat → X → Prop)
    (lower : ∀ n x, K (n+1) x → K n (pMul x)) :
    ∀ d b x, K (b+d) x → K b (iter pMul d x) := by
  intro d
  induction d with
  | zero => intro b x h; exact h
  | succ d ih =>
    intro b x h
    rw [Nat.add_succ] at h
    have hh := lower (b+d) x h
    exact ih b (pMul x) hh

/-- A finite sum of radical endomorphisms cannot be the identity.
The radical closure and exclusion of one are explicit hypotheses. -/
theorem no_section {R : Type} (add : R → R → R) (zero one : R)
    (rad : R → Prop) (hzero : rad zero) (hone : ¬ rad one)
    (hadd : ∀ a b, rad a → rad b → rad (add a b)) :
    ∀ xs : List R, (∀ a, a ∈ xs → rad a) → xs.foldr add zero ≠ one := by
  have h : ∀ xs : List R, (∀ a, a ∈ xs → rad a) → rad (xs.foldr add zero) := by
    intro xs
    induction xs with
    | nil => intro _; exact hzero
    | cons a xs ih =>
      intro ha
      exact hadd _ _ (ha a (by simp)) (ih (fun b hb => ha b (by simp [hb])))
  intro xs hxs heq
  exact hone (heq ▸ h xs hxs)

/-- The universal nonretraction map has exactly the specified image when
all generators are represented and no forbidden composite occurs. -/
theorem exact_image {X Y : Type} (f : X → Y) (P : Y → Prop)
    (contained : ∀ x, P (f x)) (covers : ∀ y, P y → ∃ x, f x = y) :
    ∀ y, (∃ x, f x = y) ↔ P y := by
  intro y
  constructor
  · rintro ⟨x,rfl⟩; exact contained x
  · exact covers y

/-- Exact length subtraction for a kernel-image-cokernel count. -/
theorem length_difference (a b k i c : Nat) (he : b = k+i) (hy : a = i+c) :
    (a : Int) - (b : Int) + (k : Int) = (c : Int) := by omega

/-- Möbius indicator with an arbitrary finite kernel lattice:
the inversion identity is supplied for every nonzero kernel. -/
theorem mobius_indicator {X : Type} (isZero : X → Bool) (muSum : X → Int)
    (hzero : ∀ x, isZero x = true → muSum x = 1)
    (hnonzero : ∀ x, isZero x = false → muSum x = 0) :
    ∀ x, muSum x = if isZero x then 1 else 0 := by
  intro x
  cases h : isZero x with
  | false => simp [hnonzero x h]
  | true => simp [hzero x h]

/-- A common nonempty affine fiber and its homogeneous translate have
identical element types via explicit inverse maps. -/
theorem affine_bijection {X Y : Type} (f : X → Y) (zero : Y) (a : X)
    (add sub : X → X → X)
    (hsub : ∀ x, f x = f a → f (sub x a) = zero)
    (hadd : ∀ k, f k = zero → f (add a k) = f a)
    (hleft : ∀ k, sub (add a k) a = k)
    (hright : ∀ x, add a (sub x a) = x) :
    ∃ (F : {x : X // f x = f a} → {k : X // f k = zero})
      (G : {k : X // f k = zero} → {x : X // f x = f a}),
      (∀ x, G (F x) = x) ∧ (∀ k, F (G k) = k) := by
  refine ⟨fun x => ⟨sub x.val a,hsub x.val x.property⟩,
          fun k => ⟨add a k.val,hadd k.val k.property⟩, ?_, ?_⟩
  · intro x; apply Subtype.ext; exact hright x.val
  · intro k; apply Subtype.ext; exact hleft k.val

#print axioms forced_flag
#print axioms flag_step
#print axioms no_section
#print axioms exact_image
#print axioms length_difference
#print axioms mobius_indicator
#print axioms affine_bijection
end NonsplitTorsion40
