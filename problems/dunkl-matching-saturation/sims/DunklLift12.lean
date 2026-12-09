import Std
namespace DunklLift12
variable {V : Type}
def GoodAvoid (A B T : V → Prop) : Prop :=
  ∃ a b, A a ∧ B b ∧ ¬ T a ∧ ¬ T b ∧ a ≠ b

theorem bad_avoid_trichotomy (A B T : V → Prop) (h : ¬ GoodAvoid A B T) :
    (∀ a, A a → T a) ∨ (∀ b, B b → T b) ∨
    (∃ z, A z ∧ B z ∧ ¬ T z ∧
      (∀ a, A a → T a ∨ a = z) ∧ (∀ b, B b → T b ∨ b = z)) := by
  classical
  by_cases ha : ∃ a, A a ∧ ¬ T a
  · by_cases hb : ∃ b, B b ∧ ¬ T b
    · obtain ⟨a, hAa, hTa⟩ := ha
      obtain ⟨b, hBb, hTb⟩ := hb
      have hab : a = b := by
        apply Classical.byContradiction; intro hn
        exact h ⟨a,b,hAa,hBb,hTa,hTb,hn⟩
      subst b
      right; right
      refine ⟨a,hAa,hBb,hTa,?_,?_⟩
      · intro c hc
        by_cases ht : T c
        · exact Or.inl ht
        · right
          apply Classical.byContradiction; intro hn
          exact h ⟨c,a,hc,hBb,ht,hTa,hn⟩
      · intro c hc
        by_cases ht : T c
        · exact Or.inl ht
        · right
          apply Classical.byContradiction; intro hn
          exact h ⟨a,c,hAa,hc,hTa,ht,Ne.symm hn⟩
    · right; left
      intro b hb'
      apply Classical.byContradiction; intro hn
      exact hb ⟨b,hb',hn⟩
  · left
    intro a ha'
    apply Classical.byContradiction; intro hn
    exact ha ⟨a,ha',hn⟩

theorem good_two_residual (A B T : V → Prop)
    (ha : ∃ a, A a ∧ ¬ T a) (hb : ∃ b, B b ∧ ¬ T b)
    (hu : ∃ a b, (A a ∨ B a) ∧ (A b ∨ B b) ∧ ¬ T a ∧ ¬ T b ∧ a ≠ b) :
    GoodAvoid A B T := by
  classical
  apply Classical.byContradiction; intro h
  rcases bad_avoid_trichotomy A B T h with ha' | hb' | ⟨z,_,_,_,hzA,hzB⟩
  · obtain ⟨a,hAa,hTa⟩ := ha
    exact hTa (ha' a hAa)
  · obtain ⟨b,hBb,hTb⟩ := hb
    exact hTb (hb' b hBb)
  · obtain ⟨a,b,ha',hb',hta,htb,hab⟩ := hu
    have haz : a = z := by
      rcases ha' with haa | hab'
      · exact (hzA a haa).resolve_left hta
      · exact (hzB a hab').resolve_left hta
    have hbz : b = z := by
      rcases hb' with hba | hbb
      · exact (hzA b hba).resolve_left htb
      · exact (hzB b hbb).resolve_left htb
    exact hab (haz.trans hbz.symm)

/-- If deleting one shared neighbor and the other boundary vertices must
    require at least four deletions, incompatible boundary class is small. -/
theorem boundary_class_bound (m g : Nat) (hg : g ≤ m)
    (h : 4 ≤ 1 + (m-g)) : g ≤ m-3 := by omega

theorem two_low_impossible (m k : Nat) (hm : 3 ≤ m) (hk : 2 ≤ k)
    (h : k * (m-1) ≤ m) : False := by
  have hh := Nat.mul_le_mul_right (m-1) hk
  omega

open Lean.Grind
variable {R : Type} [CommRing R]

theorem swap_two (a b c d : R) :
    (a-c)*(b-d)-(b-c)*(a-d)=(a-b)*(c-d) := by grind

theorem swap_one (a b c d e : R) :
    (a-c)*(d-e)-(b-c)*(d-e)=(a-b)*(d-e) := by grind

theorem square_decompose (q1 q2 r1 r2 a b : R) :
    (q1-r1)*(q2-r2) =
    (q1-a)*(q2-b)+(r1-a)*(r2-b)-(q1-a)*(r2-b)-(r1-a)*(q2-b) := by grind

theorem repeated_color_change (q a b c : R) :
    (q-a)*(q-b)-(q-a)*(q-c)=(q-a)*(c-b) := by grind

theorem recover_missing_pair (a b c q : R) :
    (a-c)*(b-q)+(c-q)*(b-q)=(a-q)*(b-q) := by grind

theorem bridge_telescoping (a b x y z : R) :
    (a-b)*(x-z)=(a-b)*(x-y)+(a-b)*(y-z) := by grind

#print axioms bad_avoid_trichotomy
#print axioms good_two_residual
#print axioms boundary_class_bound
#print axioms two_low_impossible
#print axioms swap_two
#print axioms swap_one
#print axioms square_decompose
#print axioms repeated_color_change
#print axioms recover_missing_pair
#print axioms bridge_telescoping
end DunklLift12
