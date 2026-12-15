import HighOrder109

/-! An endpoint pair in an acyclic digraph with unique predecessors has at most
one directed walk. This upgrades the path-length lemma to the unique-witness
statement needed when interpreting powers of the high-forest adjacency matrix. -/
theorem unique_endwalk_of_unique_predecessor_and_acyclic
    {α : Type} {R : α → α → Prop}
    (hpred : ∀ {x y z : α}, R x z → R y z → x = y)
    (hacyc : ∀ {n : Nat} {a : α}, 0 < n → ¬ EndWalk R n a a)
    {n m : Nat} {a z : α}
    (p : EndWalk R n a z) (q : EndWalk R m a z) :
    ∃ h : n = m, HEq p q := by
  have hn := @unique_path_length_of_unique_predecessor_and_acyclic α R hpred hacyc n m a z p q
  subst m
  exact ⟨rfl, HEq.rfl⟩

#print axioms unique_endwalk_of_unique_predecessor_and_acyclic
