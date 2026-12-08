import Std

namespace PaletteRelayCubicTokens27

/-- An odd shore cannot be an odd absorber plus an odd trapped three-cut shore. -/
theorem no_trapped_shore (a b k : Nat) (ha : a % 2 = 1)
    (hb : b % 2 = 1) (hk : k = a + b) (ho : k % 2 = 1) : False := by
  omega

/-- Removing at most two of three ports leaves at most one component. -/
theorem port_deletion (k components boundary : Nat) (hk : k <= 2)
    (hbound : boundary <= 3 + k) (hcut : 3 * components <= boundary) :
    components <= 1 := by omega

/-- With opposite colours a shared selected incidence is complementary;
    each two-mark block therefore sends precisely one external token. -/
theorem pair_token (sharedA sharedB outA outB : Nat)
    (hshared : sharedA + sharedB = 1)
    (hA : sharedA + outA = 1) (hB : sharedB + outB = 1) :
    outA + outB = 1 := by omega

/-- Same-parity Tutte component bound rounds down by one. -/
theorem tutte_round (removed odd : Nat) (h : odd <= removed + 1)
    (hp : odd % 2 = removed % 2) : odd <= removed := by omega

/-- If all-token deletion violates Tutte, the two-shore bound forces
    exactly two excess components and every free component is odd. -/
theorem all_tokens (tokens odd free : Nat) (hfree : free <= tokens + 2)
    (hodd : odd <= free) (hbad : tokens < odd)
    (hp : odd % 2 = tokens % 2) : odd = free ∧ free = tokens + 2 := by omega

/-- External incidence budget rules out the all-token exceptional case. -/
theorem incidence_budget (single pairs free three boundary : Nat)
    (hb : boundary = 3 * single + 4 * pairs)
    (hf : free = single + pairs + 2) (ht : three <= single)
    (hc : 4 * free <= boundary + three) : False := by omega

/-- When all three cut edges are blocked, odd free demand is exactly
    even interior colour parity. Here `ports` is the inside colour count. -/
theorem odd_demand_good_cut (inside ports outside : Nat)
    (hports : ports + outside = 3)
    (hodd : (inside + ports + outside) % 2 = 1) : inside % 2 = 0 := by omega

/-- A majority safe port with even z has port zero and its two other
    incidences one; a minority port is safe automatically when its z is one. -/
def evenZ (a b c : Bool) : Bool := !(a ^^ b ^^ c)
def majorSafe (a b c : Bool) : Bool := !a && b && c
def minorSafe (a b c : Bool) : Bool := !(majorSafe a b c)

theorem minority_automatic (a b c : Bool) (ha : a = true) :
    minorSafe a b c = true := by cases a <;> cases b <;> cases c <;> simp_all [minorSafe,majorSafe]

theorem majority_and_minority_fixed :
    evenZ false true true = true ∧ majorSafe false true true = true ∧
    evenZ false false false = true ∧ minorSafe false false false = true := by decide

/-- The two fixed port patterns on a shared blocked edge are compatible. -/
theorem mixed_fixed_edge : (true ^^ false) = true := by decide

/-- Any three colours have a repeated pair; used to nominate two safe
    majority ports in one shore of an all-blocked good cut. -/
theorem repeated_colour (a b c : Bool) : a = b ∨ a = c ∨ b = c := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms no_trapped_shore
#print axioms port_deletion
#print axioms pair_token
#print axioms tutte_round
#print axioms all_tokens
#print axioms incidence_budget
#print axioms odd_demand_good_cut
#print axioms minority_automatic
#print axioms majority_and_minority_fixed
#print axioms mixed_fixed_edge
#print axioms repeated_colour

end PaletteRelayCubicTokens27
