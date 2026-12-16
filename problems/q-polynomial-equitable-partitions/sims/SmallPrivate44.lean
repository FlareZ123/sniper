import Std.Tactic

namespace SmallPrivate44

-- The only small distinct odd-prime products below 33.
-- The graph proof uses primality separately; these finite checks record the
-- bounded arithmetic, not the graph-theoretic hypotheses.
theorem smallProduct (p q : Nat) (hp : p = 3) (hq : q = 5 ∨ q = 7) :
    p*q = 15 ∨ p*q = 21 := by rcases hq with hq | hq <;> simp [hp, hq]

theorem exceptionalTail (y : Int) (hy : -6 ≤ y ∧ y ≤ 6)
    (hr : y % 3 = 1) (h12 : 7-y ≠ 12) : y = -2 ∨ y = 1 ∨ y = 4 := by omega

theorem negativeOffset (y : Int) (hy : y = -2 ∨ y = 1 ∨ y = 4)
    (hr : (-y) % 5 = 7 % 5) : y = -2 := by omega

theorem lastTwoDigits (a b : Int) (h : a-b = 7) (hb : b = 0 ∨ b = -1) : a > 5 := by omega

theorem oneStepBound (u d : Int) (hu : 7 ≤ u) (hd : 7*d ≥ 34*u-45) : 16 < d := by omega

theorem twoStepBound (u d : Int) (hu : 7 ≤ u) (hd : 49*d ≥ 34*u-45) : 2 < d := by omega

theorem largeUBound (u : Int) (hu : 11 ≤ u) : 49*(u-5) > 15*u+45 := by omega

theorem smallUBound : (68 : Int)*3 > 150 := by decide

theorem smallRatio (k l : Int) (hk : k ≠ 0) (hkl : 3 * k.natAbs < l.natAbs)
    (hl : l.natAbs ≤ 4) : k.natAbs = 1 ∧ l.natAbs = 4 := by omega

theorem fiveDivides (x y : Int) (h : 2*y = 5*(105-x)) : y % 5 = 0 := by omega

-- A binary cube with AB at 000, BC at 111, and only BB/CD
-- at the other six vertices cannot preserve U/V residue keys
-- in each direction. Finite kernel reduction checks 64*8 assignments.
def cubeState (a v : Nat) : Nat :=
  if v = 0 then 0 else if v = 7 then 2 else
    if (a / (2^(v-1))) % 2 = 0 then 1 else 3

def key (t s : Nat) : Nat :=
  if t = 0 then (if s ≤ 1 then 0 else 1)
  else (if s = 0 ∨ s = 3 then 0 else 1)

def validCube (a types : Nat) : Bool :=
  (List.range 3).all fun i =>
    (List.range 8).all fun v =>
      if (v / (2^i)) % 2 = 0 then
        key ((types / 2^i) % 2) (cubeState a v) ==
        key ((types / 2^i) % 2) (cubeState a (v+2^i))
      else true

theorem noMinimalThreeCube :
    (List.range 64).all (fun a => (List.range 8).all (fun t => !(validCube a t))) = true := by decide

#print axioms smallProduct
#print axioms exceptionalTail
#print axioms negativeOffset
#print axioms lastTwoDigits
#print axioms oneStepBound
#print axioms twoStepBound
#print axioms largeUBound
#print axioms smallUBound
#print axioms smallRatio
#print axioms fiveDivides
#print axioms noMinimalThreeCube
end SmallPrivate44
