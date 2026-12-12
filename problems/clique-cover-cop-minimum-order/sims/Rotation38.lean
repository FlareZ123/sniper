import LocalSupport38

/-! Strengthened simultaneous-rotation consequences of the restricted
aligned-game axioms. The two-neighbor hypotheses hold on stabilized cores,
so these lemmas do not require that the original graph equal its cores. -/
namespace Rotation38
open LocalSupport38
variable {A B C : Type}

-- If the B robber is losing against A_x and some C cop c0, and x can
-- move to C_j, each B neighbor w of c0 gives a legal simultaneous rotation.
-- Thus all those distinct guard indices admit an A response.
theorem y_rotation_all (g : Game A B C) {x r j}
    (hy : Y g x r) (hx : g.ac x j) :
    ∃ c0, ∀ w, g.bc w c0 → ∃ a, X g a w j ∧ g.ab a r := by
  obtain ⟨c0, hlose⟩ := hy
  refine ⟨c0, ?_⟩
  intro w hw
  obtain ⟨v,hv,he⟩ := g.response _ _ (.bc w j) hlose (Or.inr ⟨hx,hw⟩)
  obtain ⟨a,rfl⟩ := vacantBC g v w j hv
  exact ⟨a,hv,he⟩

theorem z_rotation_all (g : Game A B C) {x r i}
    (hz : Z g x r) (hx : g.ab x i) :
    ∃ b0, ∀ w, g.bc b0 w → ∃ a, X g a i w ∧ g.ac a r := by
  obtain ⟨b0,hlose⟩ := hz
  refine ⟨b0, ?_⟩
  intro w hw
  obtain ⟨v,hv,he⟩ := g.response _ _ (.bc i w) hlose (Or.inl ⟨hx,hw⟩)
  obtain ⟨a,rfl⟩ := vacantBC g v i w hv
  exact ⟨a,hv,he⟩

theorem y_rotation_two (g : Game A B C)
    (hCB : ∀ c, ∃ b b', g.bc b c ∧ g.bc b' c ∧ b ≠ b')
    {x r j} (hy : Y g x r) (hx : g.ac x j) :
    ∃ w w', (∃ a, X g a w j ∧ g.ab a r) ∧
      (∃ a', X g a' w' j ∧ g.ab a' r) ∧ w ≠ w' := by
  obtain ⟨c0,h⟩ := y_rotation_all g hy hx
  obtain ⟨w,w',hw,hw',hne⟩ := hCB c0
  exact ⟨w,w',h w hw,h w' hw',hne⟩

theorem z_rotation_two (g : Game A B C)
    (hBC : ∀ b, ∃ c c', g.bc b c ∧ g.bc b c' ∧ c ≠ c')
    {x r i} (hz : Z g x r) (hx : g.ab x i) :
    ∃ w w', (∃ a, X g a i w ∧ g.ac a r) ∧
      (∃ a', X g a' i w' ∧ g.ac a' r) ∧ w ≠ w' := by
  obtain ⟨b0,h⟩ := z_rotation_all g hz hx
  obtain ⟨w,w',hw,hw',hne⟩ := hBC b0
  exact ⟨w,w',h w hw,h w' hw',hne⟩

-- Re-establish the previous ordinary-arrival strengthening directly in
-- the abstract game interface, not just for the original unstabilized core.
theorem x_to_y_two (g : Game A B C) {a b c x}
    (hx : X g a b c) (hab : g.ab x b) :
    ∃ r s, Y g x r ∧ Y g x s ∧ g.ab a r ∧ g.ab a s ∧ r ≠ s := by
  obtain ⟨v,hv,he⟩ := g.response _ _ (.ac x c) hx (Or.inl ⟨hab,trivial⟩)
  obtain ⟨r,rfl⟩ := vacantAC g v x c hv
  obtain ⟨c',hbc⟩ := g.b_to_c r
  obtain ⟨w,hw,he'⟩ := g.response _ _ (.ac x c') hx (Or.inl ⟨hab,trivial⟩)
  obtain ⟨s,rfl⟩ := vacantAC g w x c' hw
  refine ⟨r,s,⟨c,hv⟩,⟨c',hw⟩,he,he',?_⟩
  intro h; subst s; exact (g.safety _ _ hw).2 hbc

theorem x_to_z_two (g : Game A B C) {a b c x}
    (hx : X g a b c) (hac : g.ac x c) :
    ∃ r s, Z g x r ∧ Z g x s ∧ g.ac a r ∧ g.ac a s ∧ r ≠ s := by
  obtain ⟨v,hv,he⟩ := g.response _ _ (.ab x b) hx (Or.inr ⟨trivial,hac⟩)
  obtain ⟨r,rfl⟩ := vacantAB g v x b hv
  obtain ⟨b',hbc⟩ := g.c_to_b r
  obtain ⟨w,hw,he'⟩ := g.response _ _ (.ab x b') hx (Or.inr ⟨trivial,hac⟩)
  obtain ⟨s,rfl⟩ := vacantAB g w x b' hw
  refine ⟨r,s,⟨b,hv⟩,⟨b',hw⟩,he,he',?_⟩
  intro h; subst s; exact (g.safety _ _ hw).2 hbc

#print axioms y_rotation_all
#print axioms z_rotation_all
#print axioms y_rotation_two
#print axioms z_rotation_two
#print axioms x_to_y_two
#print axioms x_to_z_two
end Rotation38
