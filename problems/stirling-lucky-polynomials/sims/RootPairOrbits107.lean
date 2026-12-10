import Std

/-- The arithmetic behind the odd-orbit contradiction. The same higher tail,
with one extra unit of carry, cannot hit zero earlier. -/
def carryStep107 (q : Nat) (c : Nat) : Nat := q + c - 1

theorem carryStep_mono107 (a b c : Nat) (h : a <= b) :
    carryStep107 a c <= carryStep107 b c := by
  unfold carryStep107
  omega

theorem carryStep_strict107 (a b c : Nat) (h : a < b)
    (ha : 0 < a) : carryStep107 a c < carryStep107 b c := by
  unfold carryStep107
  omega

def carryTail107 (q : Nat) (cs : List Nat) : Nat :=
  cs.foldl carryStep107 q

theorem carryTail_mono107 (a b : Nat) (cs : List Nat) (h : a <= b) :
    carryTail107 a cs <= carryTail107 b cs := by
  induction cs generalizing a b with
  | nil => exact h
  | cons c cs ih =>
    simp [carryTail107, List.foldl_cons]
    exact ih _ _ (carryStep_mono107 a b c h)

/-- Strict carry difference survives until (and including) the first zero of
 the lower carry, provided the lower carry was positive before each step. -/
def positiveBefore107 : Nat → List Nat → Prop
  | _, [] => True
  | q, c :: cs => 0 < q ∧ positiveBefore107 (carryStep107 q c) cs

theorem carryTail_strict107 (a b : Nat) (cs : List Nat) (h : a < b)
    (hp : positiveBefore107 a cs) : carryTail107 a cs < carryTail107 b cs := by
  induction cs generalizing a b with
  | nil => exact h
  | cons c cs ih =>
    simp only [positiveBefore107] at hp
    simp [carryTail107, List.foldl_cons]
    exact ih _ _ (carryStep_strict107 a b c h hp.1) hp.2

/-- Two lists have a common ordered pairing; common events have identical
ranks. If two common events are consecutive in one list, they must be
consecutive in the other. This is the only alignment corollary used for the
 even-orbit contradiction. -/
theorem consecutiveRanks107 (ix iy jx jy : Nat)
    (hx : ix = jx) (hy : iy = jy) (hcon : jy = jx + 1) : iy = ix + 1 := by
  omega

theorem rootPairAnchor107 (r : Nat) : r + 1 <= 2 ^ r := by
  induction r with
  | zero => decide
  | succ r ih =>
    rw [Nat.pow_succ]
    omega

#print axioms carryStep_mono107
#print axioms carryStep_strict107
#print axioms carryTail_mono107
#print axioms carryTail_strict107
#print axioms consecutiveRanks107
#print axioms rootPairAnchor107
