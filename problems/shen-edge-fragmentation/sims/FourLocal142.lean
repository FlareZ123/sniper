import Std

def BlockLE (a b c d e f : Nat) : Prop :=
  a ≤ d ∧ a ≤ e ∧ a ≤ f ∧ b ≤ d ∧ b ≤ e ∧ b ≤ f ∧ c ≤ d ∧ c ≤ e ∧ c ≤ f

theorem pair_dominance_local (a b c d e f : Nat)
    (had : a ≤ d) (hae : a ≤ e) (hbd : b ≤ d)
    (hbf : b ≤ f) (hce : c ≤ e) (hcf : c ≤ f)
    (h : BlockLE a b c d e f ∨ BlockLE a d e b c f ∨
         BlockLE b d f a c e ∨ BlockLE c e f a b d) :
    BlockLE a b c d e f := by
  rcases h with h | h | h | h
  · exact h
  · rcases h with ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
    exact ⟨had,hae,h3,hbd,by omega,hbf,by omega,hce,hcf⟩
  · rcases h with ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
    exact ⟨had,hae,by omega,hbd,h3,hbf,by omega,hce,hcf⟩
  · rcases h with ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
    exact ⟨had,hae,by omega,hbd,by omega,hbf,h3,hce,hcf⟩

theorem swap_weak_center (a b c d e f : Nat)
    (hab : a ≤ d) (hac : a ≤ e) (haf : a ≤ f)
    (hbd : b ≤ d) (hce : c ≤ e)
    (h : BlockLE a d e b c f) : BlockLE a b c d e f := by
  rcases h with ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
  exact ⟨hab,hac,haf,hbd,by omega,by omega,by omega,hce,by omega⟩

#print axioms pair_dominance_local
#print axioms swap_weak_center
