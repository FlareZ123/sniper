import Std

namespace OddErasure17

theorem tailCount (initial o e f x y : Nat)
    (hi : initial <= 2) (he : e <= 1) (hf : f <= 1)
    (hx : x + o + e = initial) (hy : y + o + f = initial)
    (hnx : x = 1 -> False) (hny : y = 1 -> False) : x = y := by
  have bx : x <= 2 := by omega
  have byy : y <= 2 := by omega
  by_cases hx0 : x = 0
  · by_cases hy0 : y = 0
    · omega
    · exact False.elim (hny (by omega))
  · by_cases hy0 : y = 0
    · exact False.elim (hnx (by omega))
    · have xx : x = 2 := by
        by_cases h : x = 1
        · exact False.elim (hnx h)
        · omega
      have yy : y = 2 := by
        by_cases h : y = 1
        · exact False.elim (hny h)
        · omega
      omega

theorem commonCarry (q r t d : Nat)
    (h : d = q + 2*t) (h' : d = r + 2*t) : q = r := by omega

theorem orderedEndpoints (v u bp bq d : Nat)
    (hvu : v < u) (hub : u <= bp) (hb : bp <= bq)
    (hp : d = bp-u) (hq : d = bq-v) : False := by omega

theorem decrementMonotone (p q : Nat) (h : p <= q) : p-1 <= q-1 := by omega

theorem strictNewDeficit (p q : Nat) (h : p <= q) (hp : 0 < p) : p-1 < q := by omega

theorem zeroCarryTransfer (p q : Nat) (h : p <= q) (hq : q = 0) : p = 0 := by omega

theorem evenOpen (q t d : Nat) (hq : 0 < q)
    (hd : d = q + 2*t) (he : d % 2 = 0) :
    2 <= q ∧ (q-1)%2 = 1 ∧ 0 < q-1 := by omega

theorem parityObstruction (q p : Nat) (hq : q % 2 = 0)
    (hp : p % 2 = 1) : q = p -> False := by omega

theorem pendingCloseOther (initial o e f x y : Nat)
    (_hi : initial <= 2) (_he : e <= 1) (hf : f <= 1)
    (hx : x + o + e = initial) (hy : y + o + f = initial)
    (h1 : x = 1) (h2 : y = 1 -> False) (h3 : x + o = initial) : y = 0 := by
  have hy1 : y <= 1 := by omega
  by_cases hy0 : y = 0
  · exact hy0
  · exact False.elim (h2 (by omega))

#print axioms tailCount
#print axioms commonCarry
#print axioms orderedEndpoints
#print axioms decrementMonotone
#print axioms strictNewDeficit
#print axioms zeroCarryTransfer
#print axioms evenOpen
#print axioms parityObstruction
#print axioms pendingCloseOther
end OddErasure17
