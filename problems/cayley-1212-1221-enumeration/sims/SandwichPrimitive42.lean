import Std

namespace SandwichPrimitive42

-- A progress edge carries one switch or no switch, so 2q-c increases
-- strictly along a nonterminal greedy path.
theorem progress_score_strict (q c q' c' : Nat)
    (hq : q < q') (hc : c ≤ c') (hc' : c' - c ≤ q' - q) :
    (2*(q' : Int) - c') > (2*(q : Int) - c) := by omega

-- m is the length of the central projection, r its progress steps,
-- c its expected-symbol switches. A single-symbol word cannot attain
-- the top score; a mixed word must advance at least once.
theorem central_bound (h m r c : Nat) (hh : 2 ≤ h)
    (hc : c ≤ r) (hc2 : c ≤ 2) (hr : r ≤ m)
    (cases : m ≤ h-1 ∨ (m ≤ 2*h-2 ∧ 1 ≤ r)) :
    2*((m : Int)-r)+c ≤ 4*(h : Int)-5 := by omega

-- Equality can only come from the full mixed projection, a single
-- progress step, and an expected-letter switch at that step.
theorem central_equality (h m r c : Nat) (hh : 2 ≤ h)
    (hc : c ≤ r) (hc2 : c ≤ 2) (hr : r ≤ m)
    (cases : m ≤ h-1 ∨ (m ≤ 2*h-2 ∧ 1 ≤ r))
    (heq : 2*((m : Int)-r)+c = 4*(h : Int)-5) :
    m = 2*h-2 ∧ r = 1 ∧ c = 1 := by omega

-- Combine the central and outer bounds, where the full projection
-- path to q=L-1 has two switches. Strictness of the progress score
-- forces equality at q=L-1.
theorem max_length (s h q c m r v : Nat) (hs : 2 ≤ s) (hh : 2 ≤ h)
    (hq : q ≤ s+h-1) (hc : c ≤ 2) (hc' : 2-c ≤ s+h-1-q)
    (hv : v ≤ r) (hv2 : v ≤ 2) (hr : r ≤ m)
    (cases : m ≤ h-1 ∨ (m ≤ 2*h-2 ∧ 1 ≤ r)) :
    2*(q : Int)+2*s-1-c+2*((m : Int)-r)+v ≤ 4*(s : Int)+6*h-10 := by
  have hb := central_bound h m r v hh hv hv2 hr cases
  omega

theorem max_length_equality (s h q c m r v : Nat) (hs : 2 ≤ s) (hh : 2 ≤ h)
    (hq : q ≤ s+h-1) (hc : c ≤ 2) (hc' : 2-c ≤ s+h-1-q)
    (hv : v ≤ r) (hv2 : v ≤ 2) (hr : r ≤ m)
    (cases : m ≤ h-1 ∨ (m ≤ 2*h-2 ∧ 1 ≤ r))
    (heq : 2*(q : Int)+2*s-1-c+2*((m : Int)-r)+v = 4*(s : Int)+6*h-10) :
    q = s+h-1 ∧ c = 2 ∧ m = 2*h-2 ∧ r = 1 ∧ v = 1 := by
  have hb := central_bound h m r v hh hv hv2 hr cases
  have hq' : q = s+h-1 := by omega
  have hc'' : c = 2 := by omega
  have he : 2*((m : Int)-r)+v = 4*(h : Int)-5 := by omega
  exact ⟨hq', hc'', central_equality h m r v hh hv hv2 hr cases he⟩

-- Fewer-than-s A's: a smaller upper bound in every height >=2.
theorem fewer_A_strict (s h : Nat) (hs : 2 ≤ s) (hh : 2 ≤ h) :
    4*(s : Int)+2*h-5 < 4*(s : Int)+6*h-10 := by omega

#print axioms progress_score_strict
#print axioms central_bound
#print axioms central_equality
#print axioms max_length
#print axioms max_length_equality
#print axioms fewer_A_strict
end SandwichPrimitive42
