import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RegulusTrade48

def scoreBound (h l j d : Nat) : Int :=
  (h : Int) * (10 - (h : Int)) + (j : Int) * (8 - 2 * (l : Int)) +
  ((l : Int) - (j : Int)) * (d : Int)

-- All nonempty-low branches with at least three high deficits.
theorem highLowBound : forall h l j d : Fin 9,
    3 <= h.val -> 1 <= l.val -> h.val + l.val <= 8 ->
    1 <= j.val -> j.val <= h.val -> 1 <= d.val ->
    15 <= scoreBound h.val l.val j.val d.val := by decide

-- The all-high branch (2 <= number of vertices <= 8).
theorem allHighBound : forall h : Fin 9, 2 <= h.val ->
    15 <= (h.val : Int) * (10 - (h.val : Int)) := by decide

-- Two high deficits; if their thresholds are not both one,
-- the low-contribution minimum gives the desired bound directly.
theorem twoHighBound : forall a b l : Fin 9,
    1 <= a.val -> a.val <= b.val -> l.val <= 6 ->
    (a.val, b.val) != (1, 1) ->
    15 <= (32 : Int) - a.val - b.val +
      (l.val : Int) * min ((a.val : Int) - 2) ((b.val : Int) - 4) := by decide

-- Three-vertex triangle or larger complete match-constraint triangle.
theorem triangleBound (a b c : Int) (hab : 17 <= a+b)
    (hac : 17 <= a+c) (hbc : 17 <= b+c) : 20 <= a+b+c-6 := by omega

-- Counted incidence inequality for eight possible external regulus footprints.
-- If s>=13*m and each pair intersects at most two, Cauchy yields
-- s^2 <= r*(s+2*m*(m-1)); the next check uses monotonicity separately.
theorem sevenAtMost50 : forall d : Fin 8,
    (13*8 : Nat) + d.val > 0 ->
    (13*8+d.val)^2 > 50*(13*8+d.val+2*8*7) := by decide

theorem eightAtMost51 : forall d : Fin 9, 2 <= d.val ->
    (13*8+d.val)^2 > 51*(13*8+d.val+2*8*7) := by decide

theorem nineAtMost51 : (13*9 : Nat)^2 > 51*(13*9+2*9*8) := by decide

theorem countAtMost51 (r a b : Nat) (hr : 51 <= r) (ha : a <= 32)
    (hb : b <= 37) : 256-r+a+b <= 274 := by omega

#print axioms highLowBound
#print axioms allHighBound
#print axioms twoHighBound
#print axioms triangleBound
#print axioms sevenAtMost50
#print axioms eightAtMost51
#print axioms nineAtMost51
#print axioms countAtMost51
end RegulusTrade48
