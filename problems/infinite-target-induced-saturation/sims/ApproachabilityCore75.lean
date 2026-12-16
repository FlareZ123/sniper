import Std

/-- A rooted-tree partial order: the predecessors of every node are linearly ordered. -/
structure TreePoset (V : Type) where
  le : V → V → Prop
  refl : ∀ x, le x x
  trans : ∀ ⦃x y z⦄, le x y → le y z → le x z
  antisymm : ∀ ⦃x y⦄, le x y → le y x → x = y
  predecessor_linear : ∀ ⦃x y z⦄, le x z → le y z → le x y ∨ le y x

/-- If x and y are incomparable, every node comparable with both is
necessarily a common predecessor. -/
theorem common_comparable_is_common_predecessor
    {V : Type} (T : TreePoset V) {x y z : V}
    (hxy : ¬ T.le x y) (hyx : ¬ T.le y x)
    (hx : T.le z x ∨ T.le x z)
    (hy : T.le z y ∨ T.le y z) :
    T.le z x ∧ T.le z y := by
  rcases hx with hzx | hxz
  · rcases hy with hzy | hyz
    · exact ⟨hzx, hzy⟩
    · have hyx' : T.le y x := T.trans hyz hzx
      exact False.elim (hyx hyx')
  · rcases hy with hzy | hyz
    · have hxy' : T.le x y := T.trans hxz hzy
      exact False.elim (hxy hxy')
    · rcases T.predecessor_linear hxz hyz with hxy' | hyx'
      · exact False.elim (hxy hxy')
      · exact False.elim (hyx hyx')
