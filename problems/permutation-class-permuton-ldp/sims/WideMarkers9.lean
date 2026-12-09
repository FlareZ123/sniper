import LengthCaps9

namespace WideMarkers9
open LengthCaps9

-- A tail cutoff can rise with total size. Deletion decreases size and can
-- only delete marker labels, so every retained marker remains admissible.
def tailAllowed (cutoff : Nat → Nat) (w : List Atom) : Prop :=
  ∀ j ∈ tags w, cutoff (total w) ≤ j

theorem tail_hereditary (ps : List (Atom × List Atom))
    (h : ∀ p ∈ ps, admissible p) (cutoff : Nat → Nat)
    (hm : ∀ a b, a ≤ b → cutoff a ≤ cutoff b)
    (hw : tailAllowed cutoff (ps.map Prod.fst)) :
    tailAllowed cutoff (ps.flatMap Prod.snd) := by
  have hr := replacement ps h
  intro j hj
  exact Nat.le_trans (hm _ _ hr.1) (hw j (hr.2.mem hj))

-- Local degree bounds for the inflated oscillating path. Endpoints of
-- size four, hub cliques of size two, and other size-two blocks.
theorem hub_degree (within : Nat) (h : within = 1) :
    within + 4 + 2 = 7 := by omega
theorem endpoint_degree (within : Nat) (h : within ≤ 3) :
    within + 2 ≤ 5 := by omega
theorem nonhub_degree (within : Nat) (h : within ≤ 1) :
    within + 2 + 2 ≤ 5 := by omega
theorem hub_forced (dSource dTarget : Nat) (hSource : dSource = 7)
    (hInduced : dSource ≤ dTarget) (hNotHub : dTarget ≤ 5) : False := by omega

-- k marked positive-size atoms with total size L leave n-L base entries;
-- the stars-and-bars upper index n-L+k cannot exceed n.
theorem composition_index (n L k : Nat) (hL : k ≤ L) (hn : L ≤ n) :
    n - L + k ≤ n := by omega

-- Quasi-concave speed control in cross-multiplied form. The main analytic
-- argument uses s increasing and s(n)/n decreasing to bound neighboring
-- sample-size ratios. This checks the finite natural-number inequalities.
theorem scale_squeeze (m n sm sn : Nat) (_hmn : m ≤ n)
    (hInc : sm ≤ sn) (hRatio : m * sn ≤ n * sm) :
    m * sn ≤ n * sm ∧ n * sm ≤ n * sn :=
  ⟨hRatio, Nat.mul_le_mul_left n hInc⟩

#print axioms tail_hereditary
#print axioms hub_degree
#print axioms endpoint_degree
#print axioms nonhub_degree
#print axioms hub_forced
#print axioms composition_index
#print axioms scale_squeeze
end WideMarkers9
