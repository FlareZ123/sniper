import Std

namespace PooledWindow129

-- Thirty times the exact probability that a pair at gap d is chosen.
def windowWeight (d : Nat) : Nat := 5-d

-- The distance mixture has total probability one.
theorem mixture_mass : (2*4 + 3*3 + 4*2 + 5*1 : Nat) = 30 := by decide

-- Sum the positive-part lower envelope over arbitrary consecutive gaps.
theorem gap_lower (ds : List Nat) :
    5 * ds.length <= (ds.map windowWeight).sum + ds.sum := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    simp only [List.length_cons, List.map_cons, List.sum_cons, windowWeight] at *
    omega

-- If the gaps span at most K-1, the selected actual consecutive pairs have
-- expected count at least (5m-K-4)/30, with negative RHS harmless.
theorem pooled_lower (ds : List Nat) (m K : Nat)
    (hm : ds.length + 1 = m) (hk : ds.sum + 1 <= K) :
    5*m <= (ds.map windowWeight).sum + K + 4 := by
  have h := gap_lower ds
  omega

-- Turning on two endpoints preserves the reference position parity after
-- the interval. Within an interval with no selected fixed labels, its two
-- selected endpoints have opposite position parities.
theorem even_interval (n : Nat) : (n+2)%2 = n%2 := by omega

theorem consecutive_parities (n : Nat) : (n+1)%2 = 1 - n%2 := by omega

#print axioms mixture_mass
#print axioms gap_lower
#print axioms pooled_lower
#print axioms even_interval
#print axioms consecutive_parities

end PooledWindow129
