import Std

namespace ParallelSlots50

-- Only the pair-packing rule, the two distinct third labels, and the
-- literal collision-or-forbidden rejection relation are needed here.
theorem one_parallel_label {A : Type} (F : A → A → A → Prop)
    (pack : ∀ a b c d, F a b c → F a b d → c = d)
    (x z r s u : A) (hxz : x ≠ z) (hrs : r ≠ s)
    (hux : u ≠ x) (huz : u ≠ z)
    (hu : u = r ∨ u = s)
    (hBx : u = z ∨ u = r ∨ F u r z)
    (hBz : u = x ∨ u = r ∨ F u r x)
    (hCx : u = z ∨ u = s ∨ F u s z)
    (hCz : u = x ∨ u = s ∨ F u s x) : False := by
  rcases hu with h | h
  · have h₁ : F u s z := by
      rcases hCx with h' | h' | h'
      · exact False.elim (huz h')
      · exact False.elim (hrs (h.symm.trans h'))
      · exact h'
    have h₂ : F u s x := by
      rcases hCz with h' | h' | h'
      · exact False.elim (hux h')
      · exact False.elim (hrs (h.symm.trans h'))
      · exact h'
    exact hxz (pack u s x z h₂ h₁)
  · have h₁ : F u r z := by
      rcases hBx with h' | h' | h'
      · exact False.elim (huz h')
      · exact False.elim (hrs (h'.symm.trans h))
      · exact h'
    have h₂ : F u r x := by
      rcases hBz with h' | h' | h'
      · exact False.elim (hux h')
      · exact False.elim (hrs (h'.symm.trans h))
      · exact h'
    exact hxz (pack u r x z h₂ h₁)

-- A shared third label cannot supply the same blocker at two distinct
-- target holders outside its donor row.
theorem spare_holder_unique {A I : Type} (Has : A → I → Prop)
    (maxTwo : ∀ a i j k, Has a i → Has a j → Has a k →
      i = j ∨ i = k ∨ j = k)
    (a : A) (B C D : I) (hB : Has a B) (hC : Has a C) (hD : Has a D)
    (hBC : B ≠ C) (hBD : B ≠ D) : C = D := by
  rcases maxTwo a B C D hB hC hD with h | h | h
  · exact False.elim (hBC h)
  · exact False.elim (hBD h)
  · exact h

-- Source-pair labels contribute 4d literal incidences in the target.
-- At most one H incidence can be assigned to each unblocked third slot.
theorem parallel_slot_bound (d q H O cap : Nat)
    (total : H + O = 4*d) (eligible : H + q ≤ 2*d) (room : O ≤ cap) :
    2*d + q ≤ cap := by omega

-- The extremal source-target counting forces exact values; no division,
-- subtraction, or parity assumption is needed in this arithmetic step.
theorem extremal_arithmetic (U p o h v w dX dY q : Nat)
    (ho : o ≤ U) (hh : U + p ≤ h)
    (hr : h + v + w ≤ U + o)
    (hy : 2*dY + p = 2*U)
    (hq : o ≤ q + v) (hs : 2*dY + q ≤ 2*o)
    (hd : h = 2*dX + v) :
    o = U ∧ h = U+p ∧ v+p = U ∧ w = 0 ∧ dX = p := by omega

theorem no_nonzero_doubled (p : Nat) (donor_slots : 2*p ≤ p) : p = 0 := by omega

theorem parity_improves_bound (N U : Nat) (h : N < 3*U)
    (parity : N % 2 = U % 2) : N + 2 ≤ 3*U := by omega

-- Uniform general improvement of the aligned-duplicate core, using the
-- intersection of the chosen unique-witness rows (at least max(oX,oY)).
theorem general_core (U NX NY oX oY p K : Nat) (_pos : 0 < U)
    (hx : NX + 2 ≤ 3*U) (hy : NY+2 ≤ 3*U)
    (bx : NX ≤ U+2*oX) (_byy : NY ≤ U+2*oY)
    (hp : p+1 ≤ U)
    (kX : K+oX ≤ NX+NY+p) (_kY : K+oY ≤ NX+NY+p) :
    K+4 ≤ 6*U := by omega

-- If the singleton holders are separated at both endpoints, the two
-- unique-witness row sets are disjoint, so their sizes add in the overlap.
theorem separated_core (U NX NY oX oY p K : Nat) (_pos : 0 < U)
    (hx : NX + 2 ≤ 3*U) (hy : NY+2 ≤ 3*U)
    (bx : NX ≤ U+2*oX) (_byy : NY ≤ U+2*oY)
    (hp : p+1 ≤ U)
    (k : K+oX+oY ≤ NX+NY+p) : K+3 ≤ 5*U := by omega

-- Even with grouped singleton holders, an overlap of the two sets of
-- chosen unique-witness rows consumes at least one extra singleton slot.
-- Thus K+2*O ≤ NX+NY+p+J, where O=oX+oY and J=jX+jY.
theorem general_core_overlap (U N O J p K : Nat)
    (hN : N+4 ≤ 6*U) (hSlots : N+2*J ≤ 2*U+4*O)
    (hp : p+1 ≤ U) (hK : K+2*O ≤ N+p+J)
    (parity : K % 2 = U % 2) : K+4 ≤ 5*U := by omega

-- Optional two-sided stability: reciprocal singleton labels have size at
-- least oX+oY-U, and only non-double-paired H rows can prevent a blocked slot.
theorem stability (U O P J H V D q : Nat)
    (hj : O ≤ J) (hd : D + V = H)
    (hq : O ≤ U+V+q)
    (hslots : D+2*q+J ≤ 3*(O+P))
    (hres : H+V+P+2*J ≤ 2*U+3*O) : 4*H ≤ 8*U+3*O := by omega

#print axioms one_parallel_label
#print axioms spare_holder_unique
#print axioms parallel_slot_bound
#print axioms extremal_arithmetic
#print axioms no_nonzero_doubled
#print axioms parity_improves_bound
#print axioms general_core
#print axioms separated_core
#print axioms general_core_overlap
#print axioms stability

end ParallelSlots50
