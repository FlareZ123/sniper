import Std

namespace Hat11

abbrev Rule (q : Nat) := Fin q → Fin q → List (Fin q)

def Bounded (s : Nat) (r : Rule q) : Prop := ∀ a b, (r a b).length ≤ s

def Proper (a c b d : Fin q) : Prop := a ≠ b ∧ a ≠ d ∧ c ≠ b ∧ c ≠ d

-- The cyclic vertices are ordered a,b,c,d; each pair of opposite vertices
-- sees precisely the ordered pair on the other side (reverse order can be
-- absorbed into its rule).
def Wins (u v r t : Rule q) : Prop := ∀ a c b d, Proper a c b d →
  a ∈ u b d ∨ c ∈ v b d ∨ b ∈ r a c ∨ d ∈ t a c

def Failure (u v : Rule q) (a c b d : Fin q) : Prop :=
  Proper a c b d ∧ a ∉ u b d ∧ c ∉ v b d

def Cover (s : Nat) (u v : Rule q) (a c : Fin q) : Prop :=
  ∃ (R T : List (Fin q)), R.length ≤ s ∧ T.length ≤ s ∧
    ∀ b d, Failure u v a c b d → b ∈ R ∨ d ∈ T

theorem completion_iff (s : Nat) (u v : Rule q) :
    (∃ r t : Rule q, Bounded s r ∧ Bounded s t ∧ Wins u v r t) ↔
    ∀ a c, Cover s u v a c := by
  constructor
  · rintro ⟨r,t,hr,ht,hw⟩ a c
    refine ⟨r a c, t a c, hr a c, ht a c, ?_⟩
    rintro b d ⟨hp,hu,hv⟩
    rcases hw a c b d hp with h|h|h|h
    · exact False.elim (hu h)
    · exact False.elim (hv h)
    · exact Or.inl h
    · exact Or.inr h
  · intro h
    classical
    let r : Rule q := fun a c => Classical.choose (h a c)
    let t : Rule q := fun a c => Classical.choose (Classical.choose_spec (h a c))
    have ht (a c : Fin q) := Classical.choose_spec (Classical.choose_spec (h a c))
    refine ⟨r,t,?_,?_,?_⟩
    · intro a c; exact (ht a c).1
    · intro a c; exact (ht a c).2.1
    · intro a c b d hp
      by_cases ha : a ∈ u b d
      · exact Or.inl ha
      by_cases hc : c ∈ v b d
      · exact Or.inr (Or.inl hc)
      exact Or.inr (Or.inr ((ht a c).2.2 b d ⟨hp,ha,hc⟩))

-- A column with more than s distinct failing rows must be chosen by the
-- column player: all its rows cannot fit in a row cover of budget s.
theorem mandatory_column (s : Nat) (u v : Rule q) (a c d : Fin q)
    (R T rows : List (Fin q)) (hR : R.length ≤ s)
    (hcover : ∀ b d, Failure u v a c b d → b ∈ R ∨ d ∈ T)
    (hrows : rows.Nodup) (hsize : s < rows.length)
    (hf : ∀ b ∈ rows, Failure u v a c b d) : d ∈ T := by
  by_cases hd : d ∈ T
  · exact hd
  exfalso
  have hn := hd
  have sub : ∀ b ∈ rows, b ∈ R := by
    intro b hb
    exact (hcover b d (hf b hb)).resolve_right hn
  have hlen : rows.length ≤ R.length := List.Nodup.length_le_of_subset hrows sub
  omega

#print axioms completion_iff
#print axioms mandatory_column
end Hat11
