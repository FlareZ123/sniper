import Std

/-! Abstract discrete and pullback components of the exact deck-subgroup
construction. The smooth local-flow and tangent-norm realization are analytic.
No mathematical group/manifold library is assumed. -/

universe u v w

/-- A subgroup is stable under left multiplication by each of its members.
We specify only the group equations actually needed. -/
theorem subgroup_left_mem_iff
    {G : Type u} (mul : G → G → G) (e : G) (inv : G → G)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (leftId : ∀ a, mul e a = a)
    (leftInv : ∀ a, mul (inv a) a = e)
    (H : G → Prop)
    (closedMul : ∀ a b, H a → H b → H (mul a b))
    (closedInv : ∀ a, H a → H (inv a))
    {a b : G} (ha : H a) : H (mul a b) ↔ H b := by
  constructor
  · intro h
    have hh := closedMul (inv a) (mul a b) (closedInv a ha) h
    rw [← assoc, leftInv, leftId] at hh
    exact hh
  · exact closedMul a b ha

/-- The left stabilizer of the two-valued indicator of a subgroup is exactly
that subgroup. This is the orbit-length invariant used in the proof. -/
theorem subgroup_marker_stabilizer
    {G : Type u} {V : Type v}
    (mul : G → G → G) (e : G) (inv : G → G)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (leftId : ∀ a, mul e a = a)
    (rightId : ∀ a, mul a e = a)
    (leftInv : ∀ a, mul (inv a) a = e)
    (H : G → Prop) [DecidablePred H]
    (unitMem : H e)
    (closedMul : ∀ a b, H a → H b → H (mul a b))
    (closedInv : ∀ a, H a → H (inv a))
    (high low : V) (hne : high ≠ low)
    (w : G → V) (hw : ∀ a, w a = if H a then high else low)
    (a : G) : (∀ b, w (mul a b) = w b) ↔ H a := by
  constructor
  · intro hinv
    have he := hinv e
    rw [rightId, hw a, hw e] at he
    simp [unitMem] at he
    by_cases ha : H a
    · exact ha
    · simp [ha] at he
      exact False.elim (hne he.symm)
  · intro ha b
    rw [hw, hw]
    have hb := subgroup_left_mem_iff mul e inv assoc leftId leftInv H closedMul closedInv ha (b := b)
    by_cases h : H b
    · simp [h, hb.mpr h]
    · have hnot : ¬ H (mul a b) := fun h' => h (hb.mp h')
      simp [h, hnot]

/-- A length-preserving group action fixes its orbit length marker.
Here X can be the total space of tangent vectors, with w the squared norm. -/
theorem orbit_marker_invariant
    {G : Type u} {X : Type v} {V : Type w}
    (mul : G → G → G) (act : G → X → X)
    (compat : ∀ a b x, act (mul a b) x = act a (act b x))
    (norm : X → V) (x : X) (a : G)
    (isom : ∀ y, norm (act a y) = norm y) :
    ∀ b, norm (act (mul a b) x) = norm (act b x) := by
  intro b
  rw [compat, isom]

/-- Norm preservation of a pullback is equivalent to norm preservation of the
conjugate. The maps represent differentials on the total tangent bundle. -/
theorem pullback_invariant_iff_conjugate
    {X : Type u} {V : Type v}
    (phi psi gamma : X → X)
    (leftInv : ∀ x, psi (phi x) = x)
    (rightInv : ∀ x, phi (psi x) = x)
    (norm : X → V) :
    (∀ x, norm (phi (gamma x)) = norm (phi x)) ↔
    (∀ y, norm (phi (gamma (psi y))) = norm y) := by
  constructor
  · intro h y
    simpa [rightInv] using h (psi y)
  · intro h x
    simpa [leftInv] using h (phi x)

/-- Norm preservation of a pullback follows from commutation with the
perturbing map and preservation of the original norm. -/
theorem pullback_invariant_of_commutation
    {X : Type u} {V : Type v}
    (phi gamma : X → X) (norm : X → V)
    (commute : ∀ x, phi (gamma x) = gamma (phi x))
    (original : ∀ x, norm (gamma x) = norm x) :
    ∀ x, norm (phi (gamma x)) = norm (phi x) := by
  intro x
  rw [commute, original]

/-- The precise stabilizer theorem on the abstract tangent-vector model.
The marker hypothesis records the local derivative computation at the free
orbit; commutation for H is supplied by the equivariant flow. -/
theorem exact_pullback_stabilizer
    {G : Type u} {X : Type v} {V : Type w}
    (mul : G → G → G) (e : G) (inv : G → G)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (leftId : ∀ a, mul e a = a)
    (rightId : ∀ a, mul a e = a)
    (leftInv : ∀ a, mul (inv a) a = e)
    (H : G → Prop) [DecidablePred H]
    (unitMem : H e)
    (closedMul : ∀ a b, H a → H b → H (mul a b))
    (closedInv : ∀ a, H a → H (inv a))
    (act : G → X → X)
    (compat : ∀ a b x, act (mul a b) x = act a (act b x))
    (phi : X → X) (norm : X → V) (x : X)
    (high low : V) (hne : high ≠ low)
    (marker : ∀ b, norm (phi (act b x)) = if H b then high else low)
    (equiv : ∀ a, H a → ∀ y, phi (act a y) = act a (phi y))
    (original : ∀ a y, norm (act a y) = norm y)
    (a : G) : (∀ y, norm (phi (act a y)) = norm (phi y)) ↔ H a := by
  constructor
  · intro h
    apply (subgroup_marker_stabilizer mul e inv assoc leftId rightId leftInv
      H unitMem closedMul closedInv high low hne (fun b => norm (phi (act b x))) marker a).mp
    exact orbit_marker_invariant mul act compat (fun y => norm (phi y)) x a h
  · intro ha
    exact pullback_invariant_of_commutation phi (act a) norm (equiv a ha) (original a)

#print axioms subgroup_left_mem_iff
#print axioms subgroup_marker_stabilizer
#print axioms orbit_marker_invariant
#print axioms pullback_invariant_iff_conjugate
#print axioms pullback_invariant_of_commutation
#print axioms exact_pullback_stabilizer
