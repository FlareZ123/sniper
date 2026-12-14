import Std

namespace LongOddChain29

-- A smaller birth row cannot receive its first endpoint before the larger
-- row's first mandatory endpoint. The strict spatial order separates lengths.
theorem separated_lengths (a a' b b' mandatory : Nat)
    (ha : a < a') (hb : mandatory < b) (hb' : b' <= mandatory)
    (hstart' : a' <= b') : b' - a' < b - a := by omega

-- Any two equal lengths from these separated ranges are impossible.
theorem distinct_candidate (a a' b b' mandatory d : Nat)
    (ha : a < a') (hb : mandatory < b) (hb' : b' <= mandatory)
    (hs : a' <= b') (hd : b-a=d) (hd' : b'-a'=d) : False := by
  have h := separated_lengths a a' b b' mandatory ha hb hb' hs
  omega

-- Every unmarked nontrivial chain has at least two labels; discarding
-- all but one two-label comparison in each gives a factor 2 per chain.
theorem choices_paid (c : Nat) (hc : 0 < c) : c <= 2^(c-1) := by
  induction c with
  | zero => omega
  | succ c ih =>
    cases c with
    | zero => decide
    | succ k =>
      have h := ih (by omega)
      have hpos : 1 <= 2^k := by
        have hp : 0 < 2^k := Nat.pow_pos (by decide)
        omega
      simp only [Nat.succ_sub_succ_eq_sub, Nat.sub_zero, Nat.pow_succ] at *
      omega

-- With one marked odd event, the two complementary budgets cover all
-- parities and occupancies, including p even and the last odd endpoint n.
theorem balance (p h k l delta : Nat)
    (hp : p <= 2*h) (hd : delta <= 1) (hs : k+l=p+delta) :
    l <= h+1 ∨ k+1 <= h := by omega

theorem balanceSharp (p h k l delta : Nat)
    (hp : p <= 2*h) (hd : delta <= 1) (hs : k+l=p+delta)
    (hl : h<l) (hk : h<k+1) : p=2*h ∧ delta=1 ∧ l=h+1 ∧ k=h := by omega

#print axioms separated_lengths
#print axioms distinct_candidate
#print axioms choices_paid
#print axioms balance
#print axioms balanceSharp
end LongOddChain29
