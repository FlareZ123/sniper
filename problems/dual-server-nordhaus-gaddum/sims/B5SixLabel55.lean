import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace B5SixLabel55

def pop (m : Nat) : Nat := ((List.range 6).filter (fun i => m.testBit i)).length
def balanced : List Nat := (List.range 64).filter (fun m => pop m == 3)
def pairs : List (Nat × Nat) := (List.range 6).flatMap (fun i => ((List.range 6).filter (fun j => i < j)).map (fun j => (i,j)))
def same (m : Nat) (p : Nat × Nat) : Bool := m.testBit p.1 == m.testBit p.2
def opp (m : Nat) (p : Nat × Nat) : Bool := !same m p

theorem two_equalities_balanced : pairs.all (fun p => pairs.all (fun q => balanced.any (fun m => same m p && same m q))) = true := by decide

theorem two_inequalities_balanced : pairs.all (fun p => pairs.all (fun q => balanced.any (fun m => opp m p && opp m q))) = true := by decide

theorem compatible_eq_ineq_balanced : pairs.all (fun p => pairs.all (fun q => p == q || balanced.any (fun m => same m p && opp m q))) = true := by decide

theorem four_trace_split : balanced.all (fun m => (List.range 64).all (fun t => pop t < 4 || (((List.range 6).any (fun i => t.testBit i && m.testBit i)) && ((List.range 6).any (fun i => t.testBit i && !m.testBit i))))) = true := by decide

theorem odd_loss (q : Nat) (hq : 7 ≤ q) (ho : q % 2 = 1) : 3 ≤ q - 2 * (2*q/5) := by omega

theorem even_loss (q : Nat) (hq : 6 ≤ q) (he : q % 2 = 0) : 2 ≤ q - 2*(q/3) := by omega

theorem symmetric_pair_sums (s t u k : Nat) (h1 : s+t=k) (h2 : s+u=k) (h3 : t+u=k) : s=t ∧ t=u ∧ k=2*s := by omega

theorem pair_bound (n k : Nat) : min (k+3) (n-k) ≤ (n+3)/2 := by omega

-- The almost-total construction: the three disjoint groups have their own blue
-- anchor, and the third group's red vertices dominate the other two groups.
theorem two_groups_white {V : Type} (adj : V → V → Prop) (A B T : V → Prop)
    (alpha beta : V)
    (ha : ∀ v, A v → adj v alpha) (hb : ∀ v, B v → adj v beta)
    (ht : ∀ v, A v ∨ B v → ∃ w, T w ∧ adj v w) :
    ∀ v, A v ∨ B v → (∃ w, T w ∧ adj v w) ∧
      (∃ w, (w=alpha ∨ w=beta) ∧ adj v w) := by
  intro v hv
  constructor
  · exact ht v hv
  · rcases hv with h|h
    · exact ⟨alpha, Or.inl rfl, ha v h⟩
    · exact ⟨beta, Or.inr rfl, hb v h⟩

#print axioms two_equalities_balanced
#print axioms two_inequalities_balanced
#print axioms compatible_eq_ineq_balanced
#print axioms four_trace_split
#print axioms odd_loss
#print axioms even_loss
#print axioms symmetric_pair_sums
#print axioms pair_bound
#print axioms two_groups_white
end B5SixLabel55
