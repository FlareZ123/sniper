import Std

/- Discrete core of the Director's high-budget Czech-cycle parity theorem.
   The first theorem is the exact finite support/majority-map implication
   for the three-color transition digraph. Balance implies the arc-cycle
   conditions analytically; the path and game bridges remain analytic. -/

namespace CzechParityDirector

def imp (a b : Bool) : Bool := !a || b

def arcHyp (ab bc ca ba cb ac : Bool) (x y z : Fin 3) : Bool :=
  (ab || ac) && (bc || ba) && (ca || cb) &&
  imp ab (ba || (bc && ca)) &&
  imp bc (cb || (ca && ab)) &&
  imp ca (ac || (ab && bc)) &&
  imp ba (ab || (ac && cb)) &&
  imp cb (bc || (ba && ac)) &&
  imp ac (ca || (cb && ba)) &&
  imp ab (z != y) && imp bc (x != z) && imp ca (y != x) &&
  imp ba (z != x) && imp cb (x != y) && imp ac (y != z) &&
  imp (ab && ba) (x == y) &&
  imp (bc && cb) (y == z) &&
  imp (ca && ac) (z == x)

def arcConcl (ab bc ca ba cb ac : Bool) (x y z : Fin 3) : Bool :=
  ((ab && bc && ca && !ba && !cb && !ac) ||
   (!ab && !bc && !ca && ba && cb && ac)) &&
  (x != y) && (y != z) && (z != x)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem ternary_support :
    ∀ (ab bc ca ba cb ac : Bool) (x y z : Fin 3),
      arcHyp ab bc ca ba cb ac x y z = true →
      arcConcl ab bc ca ba cb ac x y z = true := by
  decide

theorem force_three (H a b : Nat) (hH : 3 ≤ H)
    (ha : H - 1 ≤ a) (hb : H - 2 ≤ b) (hs : a + b ≤ H) :
    H = 3 ∧ a = 2 ∧ b = 1 := by
  omega

theorem incompatible_three_demands (H a b c : Nat) (hH : 3 ≤ H)
    (ha : H - 1 ≤ a) (hb : H - 2 ≤ b) (hc : H - 2 ≤ c)
    (hs : a + b + c ≤ H) : False := by
  omega

theorem four_palette_majority (a b : Nat) (ha : 3 ≤ a)
    (hb : 2 ≤ b) (hs : a + b ≤ 4) : False := by
  omega

theorem singleton_cover (q s : Nat) (hq : 5 ≤ q) (hs : s ≤ 2) :
    2 * s < q := by omega

#print axioms ternary_support
#print axioms force_three
#print axioms incompatible_three_demands
#print axioms four_palette_majority
#print axioms singleton_cover

end CzechParityDirector
