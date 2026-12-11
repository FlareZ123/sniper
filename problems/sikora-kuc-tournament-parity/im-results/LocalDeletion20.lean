import Std

namespace LocalDeletion20

-- Extremal choices within selected runs change the exterior imbalance
-- from B-E to B+E.  Both fit the permitted interval only if E fits.
theorem run_weight_bound (B E k : Int) (h1 : -k ≤ B-E) (h2 : B+E ≤ k) : E ≤ k := by omega

-- Split an even cyclic gap by one selected run, or an odd gap by two.
theorem even_gap_split (d : Nat) (hd : 2 ≤ d) (he : d % 2 = 0) :
    0 < d-1 ∧ (d-1)%2=1 ∧ 1+(d-1)=d := by omega

theorem odd_gap_split (d : Nat) (hd : 3 ≤ d) (ho : d % 2 = 1) :
    0 < d-2 ∧ (d-2)%2=1 ∧ 1+1+(d-2)=d := by omega

-- If k specified runs occupy an odd cycle, the number of even gaps
-- is at most k-1 because at least one gap is odd.
theorem inserted_size (k e j : Nat) (he : e < k) (hj : 2*k-1 ≤ j) : k+e ≤ j := by omega

theorem defect_parity_bound (N R d : Nat) (h : N = R+d) (hN : N%2=1)
    (hR : R%2=1) (hd : d≤2) : d=0 ∨ d=2 := by omega

-- Switching by a row constant on each nondefect adjacency and flipped on
-- each defect adjacency makes every signed adjacency alternating.
theorem switched_edge (c c' a a' : Bool)
    (h : (c = c' ∧ a ≠ a') ∨ (c ≠ c' ∧ a = a')) :
    (c == a) ≠ (c' == a') := by
  cases c <;> cases c' <;> cases a <;> cases a' <;> simp_all

def change (a b : Bool) : Nat := if a=b then 0 else 1

theorem skip_change (a b c : Bool) : change a c ≤ change a b + change b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem alternating_four (a b c d : Bool) (h1 : a ≠ b) (h2 : b ≠ c) (h3 : c ≠ d) :
    3 = change a b + change b c + change c d := by
  simp [change,h1,h2,h3]

-- A three-run ABA subword induces a directed triangle in the switched
-- transitive representation (forward edge iff the signs agree).
theorem aba_cycle (a b c : Bool) (h1 : a ≠ b) (h2 : b ≠ c) :
    (a==c) = true ∧ (a==b) = false ∧ (b==c) = false := by
  cases a <;> cases b <;> cases c <;> simp_all

-- Parameter threshold for the rooted alternating count: M=(n+m-1)/2
-- strictly exceeds m once n>=m+3.
theorem rooted_ratio (n m M : Nat) (hn : m+3≤n) (hM : 2*M=n+m-1) : m<M := by omega

#print axioms run_weight_bound
#print axioms even_gap_split
#print axioms odd_gap_split
#print axioms inserted_size
#print axioms defect_parity_bound
#print axioms switched_edge
#print axioms skip_change
#print axioms alternating_four
#print axioms aba_cycle
#print axioms rooted_ratio
end LocalDeletion20
