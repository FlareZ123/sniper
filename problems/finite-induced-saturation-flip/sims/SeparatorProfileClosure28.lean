import Std

namespace SeparatorProfileClosure28

variable {V : Type}

/-- An independent set, with the no-loop condition included. -/
def Independent (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ a b, s a → s b → ¬ adj a b

/-- If every single omission from a set is independent, and there is a third
point distinct from either member of a proposed edge, the whole set is
independent. -/
theorem independent_of_omissions (adj : V → V → Prop) (d : V → Prop)
    (third : ∀ a b, d a → d b → ∃ z, d z ∧ z ≠ a ∧ z ≠ b)
    (hOmit : ∀ z, d z → Independent adj (fun v => d v ∧ v ≠ z)) :
    Independent adj d := by
  intro a b ha hb
  obtain ⟨z, hz, hza, hzb⟩ := third a b ha hb
  exact hOmit z hz a b ⟨ha, Ne.symm hza⟩ ⟨hb, Ne.symm hzb⟩

/-- Witness-independent propagation: complementary profiles are independent;
for each omitted vertex a second profile is contained in the original
complement and misses that vertex. Hence the whole separator is independent.
No common coordinates on different target copies enter the statement. -/
theorem separator_independent (adj : V → V → Prop) (s good : V → Prop)
    (profile : V → V → Prop)
    (exists_good : ∃ y, good y)
    (nonempty_complement : ∀ y, good y → ∃ z, s z ∧ ¬ profile y z)
    (complement_indep : ∀ y, good y →
      Independent adj (fun v => s v ∧ ¬ profile y v))
    (transfer : ∀ y z, good y → s z → ¬ profile y z →
      ∃ u, good u ∧ (∀ v, profile u v → s v ∧ ¬ profile y v) ∧ ¬ profile u z) :
    Independent adj s := by
  classical
  obtain ⟨y, hy⟩ := exists_good
  intro a b ha hb
  by_cases hya : profile y a
  · by_cases hyb : profile y b
    · obtain ⟨z, hz, hyz⟩ := nonempty_complement y hy
      obtain ⟨u, hu, hsub, _⟩ := transfer y z hy hz hyz
      exact complement_indep u hu a b
        ⟨ha, fun hua => (hsub a hua).2 hya⟩
        ⟨hb, fun hub => (hsub b hub).2 hyb⟩
    · obtain ⟨u, hu, hsub, hub⟩ := transfer y b hy hb hyb
      exact complement_indep u hu a b
        ⟨ha, fun hua => (hsub a hua).2 hya⟩ ⟨hb, hub⟩
  · by_cases hyb : profile y b
    · obtain ⟨u, hu, hsub, hua⟩ := transfer y a hy ha hya
      exact complement_indep u hu a b ⟨ha, hua⟩
        ⟨hb, fun hub => (hsub b hub).2 hyb⟩
    · exact complement_indep y hy a b ⟨ha, hya⟩ ⟨hb, hyb⟩

/-- No two distinct rows can survive when each is excluded from the two
components and must have a separator neighbor, and the sole remaining
exceptional class has cardinality at most one. -/
theorem no_two_near_rows (adj : V → V → Prop) (s a b exc near : V → Prop)
    (cover : ∀ v, near v → a v ∨ b v ∨ s v ∨ exc v)
    (noA : ∀ v, near v → ¬ a v)
    (noB : ∀ v, near v → ¬ b v)
    (s_neighbor : ∀ v, near v → ∃ u, s u ∧ adj v u)
    (indep : Independent adj s)
    (at_most_one : ∀ v w, exc v → exc w → v = w)
    (two : ∃ v w, near v ∧ near w ∧ v ≠ w) : False := by
  have hex : ∀ v, near v → exc v := by
    intro v hv
    rcases cover v hv with ha | hb | hs | he
    · exact False.elim (noA v hv ha)
    · exact False.elim (noB v hv hb)
    · obtain ⟨u, hu, hvu⟩ := s_neighbor v hv
      exact False.elim (indep v u hs hu hvu)
    · exact he
  obtain ⟨v,w,hv,hw,hn⟩ := two
  exact hn (at_most_one v w (hex v hv) (hex w hw))

/-- The two local steps above imply a contradiction in the abstract
separator situation. -/
theorem minimum_separator_impossible (adj : V → V → Prop)
    (s good a b exc near : V → Prop) (profile : V → V → Prop)
    (exists_good : ∃ y, good y)
    (nonempty_complement : ∀ y, good y → ∃ z, s z ∧ ¬ profile y z)
    (complement_indep : ∀ y, good y →
      Independent adj (fun v => s v ∧ ¬ profile y v))
    (transfer : ∀ y z, good y → s z → ¬ profile y z →
      ∃ u, good u ∧ (∀ v, profile u v → s v ∧ ¬ profile y v) ∧ ¬ profile u z)
    (cover : ∀ v, near v → a v ∨ b v ∨ s v ∨ exc v)
    (noA : ∀ v, near v → ¬ a v)
    (noB : ∀ v, near v → ¬ b v)
    (s_neighbor : ∀ v, near v → ∃ u, s u ∧ adj v u)
    (at_most_one : ∀ v w, exc v → exc w → v = w)
    (two : ∃ v w, near v ∧ near w ∧ v ≠ w) : False :=
  no_two_near_rows adj s a b exc near cover noA noB s_neighbor
    (separator_independent adj s good profile exists_good nonempty_complement
      complement_indep transfer) at_most_one two

#print axioms independent_of_omissions
#print axioms separator_independent
#print axioms no_two_near_rows
#print axioms minimum_separator_impossible

end SeparatorProfileClosure28
