import Std.Tactic

namespace SharedPrivate44

inductive PairState where
  | ab | bb | bc | cd
  deriving DecidableEq, Repr

open PairState

-- The two opposite corner states differ in both residue-pair keys.
-- Both crossed corner states must exist, forcing BB and CD.
theorem crossedRectangle (r s : PairState → Nat) (x y : PairState)
    (hr : r ab ≠ r bc) (hs : s ab ≠ s bc)
    (hxr : r x = r bc) (hxs : s x = s ab)
    (hyr : r y = r ab) (hys : s y = s bc) :
    (x = bb ∧ y = cd) ∨ (x = cd ∧ y = bb) := by
  have hx1 : x ≠ ab := by intro h; subst x; exact hr hxr
  have hx2 : x ≠ bc := by intro h; subst x; exact hs hxs.symm
  have hy1 : y ≠ ab := by intro h; subst y; exact hs hys
  have hy2 : y ≠ bc := by intro h; subst y; exact hr hyr.symm
  have hxy : x ≠ y := by intro h; subst y; exact hr (hyr.symm.trans hxr)
  clear hr hs hxr hxs hyr hys r s
  cases x <;> cases y <;> simp_all

-- On the line from BC to its CD crossed corner, the two other
-- pairs are impossible; this is true for every retained or omitted rank.
theorem crossedLine (r : PairState → Nat) (z : PairState)
    (ha : r ab ≠ r bc) (hb : r bb = r ab)
    (hz : r z = r bc) : z = bc ∨ z = cd := by
  cases z <;> simp_all

-- If CD is unavailable, the opposite-corner configuration is impossible.
theorem noThreeRectangle (r s : PairState → Nat) (x y : PairState)
    (hr : r ab ≠ r bc) (hs : s ab ≠ s bc)
    (hxr : r x = r bc) (hxs : s x = s ab)
    (hyr : r y = r ab) (hys : s y = s bc)
    (hx : x ≠ cd) (hy : y ≠ cd) : False := by
  rcases crossedRectangle r s x y hr hs hxr hxs hyr hys with h | h <;> simp_all

-- If BB has its own r-key, it cannot occur in a complete product
-- of r/s-keys containing AB and BC with different s-keys.
theorem isolatedBB (r s : PairState → Nat) (x y : PairState)
    (h1 : r bb ≠ r ab) (h2 : r bb ≠ r bc)
    (hs : s ab ≠ s bc)
    (hxr : r x = r bb) (hxs : s x = s ab)
    (hyr : r y = r bb) (hys : s y = s bc)
    (hx : x ≠ cd) (hy : y ≠ cd) : False := by
  cases x <;> cases y <;> simp_all

-- A nonzero difference of two coatom digits cannot be divisible by
-- the product of two alien primes when that product exceeds 32.
theorem alienJump (a b Q : Int) (ha : -16 ≤ a ∧ a ≤ 16)
    (hb : -16 ≤ b ∧ b ≤ 16) (hQ : 32 < Q)
    (hne : a ≠ b) : ¬ Q ∣ a-b := by
  intro h
  have hz : a-b = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h (by omega)
  exact hne (by omega)

-- The two possible alien primes in the exceptional split are 3 and 5.
-- The first normalized jump cannot reach x=±p^h in either order.
theorem firstJump3 (a b x : Int) (ha : -3 ≤ a ∧ a ≤ 3)
    (hb : -3 ≤ b ∧ b ≤ 3) (hx : x ≤ -7 ∨ 7 ≤ x) : a-b ≠ x := by omega

theorem firstJump5 (a b x : Int) (ha : -5 ≤ a ∧ a ≤ 5)
    (hb : -5 ≤ b ∧ b ≤ 5) (hx : x ≤ -11 ∨ 11 ≤ x) : a-b ≠ x := by omega

-- Once every positive lower-rank trace has residue x=y≠0, the
-- negative offset -y of a CC block is impossible at either odd prime.
theorem noNegativeOffset (p x y : Int) (hp : p = 3 ∨ p = 5)
    (hxy : x % p = y % p) (h0 : x % p ≠ 0) : (-y) % p ≠ x % p := by
  rcases hp with rfl | rfl <;> omega

-- Tail at 3 with alien modulus 5. This covers either assignment of
-- the unseparated singleton prime and the exceptional private prime.
theorem pow3mod5 (h : Nat) : (3 : Int)^h % 5 ≠ 0 := by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [Int.pow_succ, Int.mul_emod]
    change ((3 : Int)^h % 5 * 3) % 5 ≠ 0
    omega

theorem impossibleTail (m : Int) (h : Nat) (hm : -3 ≤ m ∧ m ≤ 3)
    (hne : m ≠ 0) (hd : (5 : Int) ∣ (3 : Int)^h * m) : False := by
  have hz := Int.emod_eq_zero_of_dvd hd
  rw [Int.mul_emod] at hz
  have ha := pow3mod5 h
  have hb : m % 5 ≠ 0 := by omega
  have cs : (3 : Int)^h % 5 = 1 ∨ (3 : Int)^h % 5 = 2 ∨
      (3 : Int)^h % 5 = 3 ∨ (3 : Int)^h % 5 = 4 := by omega
  rcases cs with hh | hh | hh | hh <;> rw [hh] at hz <;> omega

#print axioms crossedRectangle
#print axioms crossedLine
#print axioms noThreeRectangle
#print axioms isolatedBB
#print axioms alienJump
#print axioms firstJump3
#print axioms firstJump5
#print axioms noNegativeOffset
#print axioms impossibleTail
end SharedPrivate44
