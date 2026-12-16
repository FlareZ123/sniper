import Lean

namespace LocalEnvelopeDirector

/-- Independent finite avoidance in each factor gives simultaneous compatibility.
The predicates `inSmallX`, `inSmallY` describe the chosen common field.
The hypotheses are the algebraic-geometry specialization inputs, not assumed facts
about q-matroids in this abstract statement. -/
theorem simultaneous_sections {I X Y : Type}
    (P : X → Prop) (Q : Y → Prop)
    (inSmallX : X → Prop) (inSmallY : Y → Prop)
    (R : I → X → Y → Prop)
    (hx : ∀ ys : I → Y,
      (∀ i, ∃ x, P x ∧ R i x (ys i)) →
      ∃ x, P x ∧ inSmallX x ∧ ∀ i, R i x (ys i))
    (hy : ∀ x : X,
      (∀ i, ∃ y, Q y ∧ R i x y) →
      ∃ y, Q y ∧ inSmallY y ∧ ∀ i, R i x y)
    (h : ∀ i, ∃ x, P x ∧ ∃ y, Q y ∧ R i x y) :
    ∃ x, P x ∧ inSmallX x ∧
      ∃ y, Q y ∧ inSmallY y ∧ ∀ i, R i x y := by
  have h' : ∀ i, ∃ y, Q y ∧ ∃ x, P x ∧ R i x y := by
    intro i
    obtain ⟨x, px, y, qy, hxy⟩ := h i
    exact ⟨y, qy, x, px, hxy⟩
  let ys : I → Y := fun i => Classical.choose (h' i)
  have hys : ∀ i, Q (ys i) ∧ ∃ x, P x ∧ R i x (ys i) :=
    fun i => Classical.choose_spec (h' i)
  obtain ⟨x, px, sx, hr⟩ := hx ys (fun i => (hys i).2)
  obtain ⟨y, qy, sy, hxy⟩ := hy x (fun i => ⟨ys i, (hys i).1, hr i⟩)
  exact ⟨x, px, sx, y, qy, sy, hxy⟩

/-- A component orbit of size e and a point orbit of size r fit in the
uniform lcm bound whenever e times the component degree is bounded. -/
theorem point_orbit_bound (e r d delta : Nat)
    (hr : r ≤ d) (hd : e * d ≤ delta) : e * r ≤ delta :=
  Nat.le_trans (Nat.mul_le_mul_left e hr) hd

/-- If L is a common multiple of every positive number at most delta,
then the extension from the finite projective slice embeds in degree s*L. -/
theorem uniform_extension_divides (s e r d delta L : Nat)
    (he : 0 < e) (hr0 : 0 < r) (hr : r ≤ d) (hd : e * d ≤ delta)
    (hL : ∀ j, 0 < j → j ≤ delta → j ∣ L) :
    s * e * r ∣ s * L := by
  have hpos : 0 < e * r := Nat.mul_pos he hr0
  have hbound : e * r ≤ delta := point_orbit_bound e r d delta hr hd
  have hdiv : e * r ∣ L := hL (e * r) hpos hbound
  simpa [Nat.mul_assoc] using Nat.mul_dvd_mul_left s hdiv

#print axioms simultaneous_sections
#print axioms point_orbit_bound
#print axioms uniform_extension_divides
end LocalEnvelopeDirector
