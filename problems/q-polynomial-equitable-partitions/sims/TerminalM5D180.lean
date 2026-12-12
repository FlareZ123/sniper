import Std.Tactic

namespace Agent80D1

def pairEq (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem stepTwoParity (f1 f2 f3 f4 f5 f6 : Nat)
    (h13 : pairEq f1 f2 f3 f4)
    (h35 : pairEq f3 f4 f5 f6)
    (h24 : pairEq f2 f3 f4 f5)
    (nonconstant : ¬(f1=f2 ∧ f2=f3 ∧ f3=f4 ∧ f4=f5 ∧ f5=f6)) :
    f1=f3 ∧ f3=f5 ∧ f2=f4 ∧ f4=f6 ∧ f1≠f2 := by
  unfold pairEq at h13 h35 h24
  rcases h13 with h13 | h13 <;> rcases h35 with h35 | h35 <;> rcases h24 with h24 | h24 <;> omega

theorem good_pair (a b c : Nat) : a <= max b c ∨ b <= max a c := by omega

-- A pair of freely attainable residual ranks plus one fixed singleton.
def pairSingle (a c b : Nat) : Prop := (c<=a ∧ b<=a) ∨ (a<c ∧ b=c)

theorem no_residual (a c : Nat) : pairSingle a c c := by
  unfold pairSingle; omega

theorem residual_dominance (a c b : Nat) (h : pairSingle a c b) (hne : b≠c) :
    max b c <= a := by
  unfold pairSingle at h; omega

theorem required_distinct (a b c t : Nat)
    (full : pairSingle (max a b) c t) : pairSingle a c t ∨ pairSingle b c t := by
  unfold pairSingle at *; omega

-- If the B-pair sum plus C reaches a residue-zero target mod p, and
-- each B summand is nonzero, B1+C is nonzero. Abstract additive version
-- of B1+C = -B2 (mod p).
theorem unit_sum_ne_zero (B1 B2 C : Int) (h : B1+B2+C=0) (h2 : B2≠0) : B1+C≠0 := by omega

#print axioms stepTwoParity
#print axioms good_pair
#print axioms no_residual
#print axioms residual_dominance
#print axioms required_distinct
#print axioms unit_sum_ne_zero
end Agent80D1
