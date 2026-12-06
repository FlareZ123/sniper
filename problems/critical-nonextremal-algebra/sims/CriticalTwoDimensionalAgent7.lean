import Std

/-! Agent 7, 2026-12-06. Core of the minimal subdirect-product argument.
The operations are abstract; no Mathlib or external axioms. The analytic
manuscript supplies the standard vector-space facts (proper nonzero ideal in
2D is a line, scalar action kernels) and the finite-field classification.
Here the finite-coordinate decomposition, common-line square-zero argument,
nonzero-action collapse, annihilator transfer, and full-factor splitting are
proved for actual coordinate homomorphisms, with their stated hypotheses. -/
namespace CriticalTwoDimensionalAgent7

structure Ops (X : Type) where
  zero : X
  add : X → X → X
  mul : X → X → X
  zero_add : ∀ x, add zero x = x
  add_zero : ∀ x, add x zero = x
  zero_mul : ∀ x, mul zero x = zero
  mul_zero : ∀ x, mul x zero = zero

variable {n : Nat} {S A : Type} {B : Fin n → Type}
variable (sO : Ops S) (aO : Ops A) (bO : ∀ i, Ops (B i))
variable (c : S → ∀ i, B i) (f : S → A)

def Supported (i : Fin n) (s : S) : Prop :=
  ∀ j, j ≠ i → c s j = (bO j).zero

def LineCoord (i : Fin n) (x : B i) : Prop :=
  ∃ s, Supported bO c i s ∧ c s i = x

def sumS (l : List S) : S := l.foldr sO.add sO.zero

section Coordinate
variable (cz : ∀ i, c sO.zero i = (bO i).zero)
variable (ca : ∀ x y i, c (sO.add x y) i = (bO i).add (c x i) (c y i))
variable (cm : ∀ x y i, c (sO.mul x y) i = (bO i).mul (c x i) (c y i))
variable (ci : Function.Injective c)

include cz ca in
/-- The value of a sum of supported vectors is exactly its one selected
coordinate. This is valid for any finite list of distinct coordinates. -/
theorem supported_fold (u : Fin n → S)
    (hu : ∀ i, Supported bO c i (u i))
    (l : List (Fin n)) (hl : l.Nodup) (j : Fin n) :
    c (l.foldr (fun i v => sO.add (u i) v) sO.zero) j =
      if j ∈ l then c (u j) j else (bO j).zero := by
  induction l with
  | nil => simpa using cz j
  | cons i l ih =>
    have hnd := List.nodup_cons.mp hl
    rw [List.foldr_cons, ca, ih hnd.2]
    by_cases h : j = i
    · subst i
      simp [hnd.1, (bO j).add_zero]
    · have hzero := hu i j h
      rw [hzero, (bO j).zero_add]
      simp [h]

include cz ca ci in
/-- If every coordinate of s lies in its supported-coordinate ideal,
s actually is a sum of supported vectors inside S, not merely in the ambient
product. This is the key step in the nonzero-action contradiction. -/
theorem supported_decomposition (s : S)
    (hs : ∀ i, LineCoord bO c i (c s i)) :
    ∃ u : Fin n → S, (∀ i, Supported bO c i (u i)) ∧
      s = (List.finRange n).foldr (fun i v => sO.add (u i) v) sO.zero := by
  classical
  let u : Fin n → S := fun i => Classical.choose (hs i)
  have hu : ∀ i, Supported bO c i (u i) := fun i => (Classical.choose_spec (hs i)).1
  have hv : ∀ i, c (u i) i = c s i := fun i => (Classical.choose_spec (hs i)).2
  refine ⟨u, hu, ci ?_⟩
  funext j
  rw [supported_fold sO bO c cz ca u hu (List.finRange n) (List.nodup_finRange n) j]
  simp [List.mem_finRange, hv]

include cz cm ci in
/-- Products from different supported coordinate ideals vanish. -/
theorem cross_product_zero {i j : Fin n} (hij : i ≠ j) {u v : S}
    (hu : Supported bO c i u) (hv : Supported bO c j v) :
    sO.mul u v = sO.zero := by
  apply ci
  funext k
  rw [cm, cz]
  by_cases hk : k = i
  · subst k
    rw [hv i hij, (bO i).mul_zero]
  · rw [hu k hk, (bO k).zero_mul]

include cm in
/-- The supported-coordinate set is a two-sided ideal at the product level. -/
theorem supported_left {i : Fin n} (x u : S) (hu : Supported bO c i u) :
    Supported bO c i (sO.mul x u) := by
  intro j hj
  rw [cm, hu j hj, (bO j).mul_zero]

include cm in
theorem supported_right {i : Fin n} (u x : S) (hu : Supported bO c i u) :
    Supported bO c i (sO.mul u x) := by
  intro j hj
  rw [cm, hu j hj, (bO j).zero_mul]

end Coordinate

section CommonLine
variable (cz : ∀ i, c sO.zero i = (bO i).zero)
variable (ca : ∀ x y i, c (sO.add x y) i = (bO i).add (c x i) (c y i))
variable (cm : ∀ x y i, c (sO.mul x y) i = (bO i).mul (c x i) (c y i))
variable (ci : Function.Injective c)
variable (fz : f sO.zero = aO.zero)
variable (fa : ∀ x y, f (sO.add x y) = aO.add (f x) (f y))
variable (fm : ∀ x y, f (sO.mul x y) = aO.mul (f x) (f y))
variable (M : A → Prop)
variable (Mz : M aO.zero) (Ma : ∀ x y, M x → M y → M (aO.add x y))
variable (hM : ∀ i s, Supported bO c i s → M (f s))

include cz cm ci fz fm in
/-- If supported coordinate ideals surject to the same line in A, that
line is square-zero. This does not assume associativity. -/
theorem common_line_square_zero {i j : Fin n} (hij : i ≠ j)
    (hi : ∀ x, M x → ∃ u, Supported bO c i u ∧ f u = x)
    (hj : ∀ x, M x → ∃ v, Supported bO c j v ∧ f v = x)
    {x y : A} (hx : M x) (hy : M y) : aO.mul x y = aO.zero := by
  obtain ⟨u, hu, rfl⟩ := hi x hx
  obtain ⟨v, hv, rfl⟩ := hj y hy
  rw [← fm, cross_product_zero sO bO c cz cm ci hij hu hv, fz]

include cz ca ci fz fa Mz Ma hM in
/-- Image of a vector with every coordinate in the supported line is in M. -/
theorem image_all_lines (s : S) (hs : ∀ i, LineCoord bO c i (c s i)) : M (f s) := by
  obtain ⟨u, hu, eq⟩ := supported_decomposition sO bO c cz ca ci s hs
  rw [eq]
  suffices H : ∀ l : List (Fin n), M (f (l.foldr (fun i v => sO.add (u i) v) sO.zero)) by
    exact H (List.finRange n)
  intro l
  induction l with
  | nil => simpa [fz] using Mz
  | cons i l ih =>
    rw [List.foldr_cons, fa]
    exact Ma _ _ (hM i (u i) (hu i)) ih

include cz ca ci fz fa Mz Ma hM in
/-- The nonzero scalar-action kernel collapses to M. In the intended
application each coordinate pullback of a nonzero linear scalar action
has kernel exactly its line J_i, since B_i/J_i has dimension one.
This theorem checks the complete finite-product implication from those
linear-algebra facts. -/
theorem scalar_kernel_in_line {F : Type} (z : F) (action : A → F)
    (fsurj : Function.Surjective f)
    (hk : ∀ s i, action (f s) = z → LineCoord bO c i (c s i)) :
    ∀ x, action x = z → M x := by
  intro x hx
  obtain ⟨s, rfl⟩ := fsurj x
  exact image_all_lines sO aO bO c f cz ca ci fz fa M Mz Ma hM s (fun i => hk s i hx)

include cz cm fm hM in
/-- If a line has zero action in A and the quotient map is injective on
supported coordinates, the actual coordinate line annihilates its factor.
This checks both sides of multiplication, not just an abstract equality. -/
theorem annihilator_transfer (i : Fin n)
    (csurj : Function.Surjective (fun s => c s i))
    (fkinj : ∀ u, Supported bO c i u → f u = aO.zero → u = sO.zero)
    (hleft : ∀ x y, M y → aO.mul x y = aO.zero)
    (hright : ∀ x y, M x → aO.mul x y = aO.zero)
    {j : B i} (hj : LineCoord bO c i j) (b : B i) :
    (bO i).mul b j = (bO i).zero ∧ (bO i).mul j b = (bO i).zero := by
  obtain ⟨u, hu, rfl⟩ := hj
  obtain ⟨s, rfl⟩ := csurj b
  have hmu : M (f u) := hM i u hu
  have hl : sO.mul s u = sO.zero :=
    fkinj _ (supported_left sO bO c cm s u hu) (by rw [fm, hleft _ _ hmu])
  have hr : sO.mul u s = sO.zero :=
    fkinj _ (supported_right sO bO c cm u s hu) (by rw [fm, hright _ _ hmu])
  constructor
  · rw [← cm, hl, cz]
  · rw [← cm, hr, cz]
end CommonLine

/-- If the entire coordinate factor is supported, it splits off: each
s decomposes into a vector supported at i and one with i-coordinate zero.
Subtraction and its elementary laws are hypotheses, rather than external
axioms. The analytic argument uses this split to contradict criticality. -/
theorem full_factor_split
    (subS : S → S → S) (subB : ∀ i, B i → B i → B i)
    (csub : ∀ x y i, c (subS x y) i = subB i (c x i) (c y i))
    (subself : ∀ i x, subB i x x = (bO i).zero)
    (reconstruct : ∀ x y, sO.add y (subS x y) = x)
    (i : Fin n) (full : ∀ b : B i, LineCoord bO c i b) (s : S) :
    ∃ u v, Supported bO c i u ∧ c v i = (bO i).zero ∧ s = sO.add u v := by
  obtain ⟨u, hu, he⟩ := full (c s i)
  refine ⟨u, subS s u, hu, ?_, (reconstruct s u).symm⟩
  rw [csub, he, subself]

#print axioms supported_fold
#print axioms supported_decomposition
#print axioms cross_product_zero
#print axioms common_line_square_zero
#print axioms image_all_lines
#print axioms scalar_kernel_in_line
#print axioms annihilator_transfer
#print axioms full_factor_split
end CriticalTwoDimensionalAgent7
