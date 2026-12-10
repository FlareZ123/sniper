import Std

set_option warningAsError true

namespace DisconnectedRepeated96

def PairEq (a b c d : Nat) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem mixed_scalar (a b c : Nat) (hab : a ≠ b) :
    ¬ PairEq a b c c := by
  intro h
  rcases h with h | h <;> omega

theorem separated_mixed_shift (a b c d : Nat) (hac : a ≠ c)
    (hp : PairEq a b c d) : c=b ∧ d=a := by
  rcases hp with h | h <;> omega

theorem exclude_nonuniform_seeds (a b c d e : Nat) (hab : a ≠ b)
    (hc : c=b) (hd : d=a) :
    ¬ PairEq a a c c ∧ ¬ PairEq b b d d ∧ ¬ PairEq b c d e := by
  subst c
  subst d
  simp [PairEq, hab, Ne.symm hab]

-- If the residue sequence alternates over a prefix and contains a
-- consecutive equality within the prefix, its two parity classes merge.
theorem alternating_merge (a b : Nat) (u v : Bool)
    (hne : u ≠ v)
    (heq : (if u then a else b) = (if v then a else b)) : a=b := by
  cases u <;> cases v <;> simp_all

#print axioms mixed_scalar
#print axioms separated_mixed_shift
#print axioms exclude_nonuniform_seeds
#print axioms alternating_merge
end DisconnectedRepeated96
