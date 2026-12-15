import Std

/- The geometric hypotheses are proved in the accompanying manuscript. These
   lemmas check the integer inequalities, not the host-to-ledger reduction. -/
namespace Agent90

theorem regularTournamentUnion (a t : Nat)
    (ha : 1 <= a) (ha5 : a <= 5) (hat : a <= t)
    (one : a = 1 -> 3 <= t)
    (count : 2*a <= a*(a-1)/2 + 2*(t-a)) :
    min (a+2) 5 <= t := by
  have h : a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 := by omega
  rcases h with h | h | h | h | h <;> subst a <;> simp at count ⊢ <;> omega

theorem twoIncomingReserve (n s q z t : Nat)
    (ht : 4 <= t) (h : q + 1 + t <= n + s + z) :
    q + 5 <= n + s + z := by omega

-- All numbers are the ACTUAL quantities in the four-site ledger; the
-- zero-membership bound includes actual good and bad zero incidences.
theorem q2Equality (n S D B H L p o eps Z : Nat)
    (hD : D <= 4) (ho : o <= 1) (hO : 8 <= S + D)
    (hs : S <= n) (hL : L <= 1) (hH : 3 <= H)
    (hbudget : n + S + H + 2*B <= 14 + L)
    (hZ : Z + 2*L <= 2*B + eps)
    (heps : eps <= p)
    (hsite : 3 + D + p <= H + Z + o) :
    n = 4 ∧ S = 4 ∧ D = 4 ∧ L = 0 ∧ B <= 1 := by omega

theorem q2Final (B H p p0 p1 p2 m0 m1 m2 : Nat)
    (hp : 1 <= p)
    (h0 : 1 <= p0) (h1 : 1 <= p1) (h2 : 1 <= p2)
    (h0' : m0 = 0 -> 2 <= p0)
    (h1' : m1 = 0 -> 2 <= p1)
    (h2' : m2 = 0 -> 2 <= p2)
    (hM : m0 + m1 + m2 <= 2*B)
    (hH : H = p0 + p1 + p2 + p)
    (hbudget : H + 2*B <= 6) : False := by omega

#print axioms regularTournamentUnion
#print axioms twoIncomingReserve
#print axioms q2Equality
#print axioms q2Final
end Agent90
