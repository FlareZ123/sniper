import Std

namespace MixedBridgeCover77

-- A mixed group contributes exactly one odd slot when its number of
-- original marked positions is odd. Grouping cannot increase that count.
theorem parity_budget (oddSlots halfPairs : Nat)
    (h : oddSlots + 2 * halfPairs = 6) (hcover : 4 ≤ oddSlots) :
    halfPairs ≤ 1 := by omega

theorem equality_requires_repeated_mix (p n : Nat)
    (hp : 7 ≤ p) (hn : n = 2*p-2) (hcap : n ≤ p+4) : False := by omega

theorem triple_triple_bound (p e n : Nat) (hp : 5 ≤ p)
    (he : e+n = 4*p-1) (hn : n ≤ p+2) : 3*p-3 ≤ e := by omega

theorem deficit_two (p n₁ n₂ d₁ d₂ : Nat) (hp : 7 ≤ p)
    (h₁ : n₁+d₁ = p-1) (h₂ : n₂+d₂ = p-1)
    (h : n₁+n₂+2 = 2*p-2) : d₁+d₂ = 2 := by omega

theorem deficit_three (p n₁ n₂ d₁ d₂ : Nat) (hp : 7 ≤ p)
    (h₁ : n₁+d₁ = p-1) (h₂ : n₂+d₂ = p-1)
    (h : n₁+n₂+3 = 2*p-2) : d₁+d₂ = 3 := by omega

theorem equality_high_loss (p h B e : Nat) (hp : 7 ≤ p)
    (hh : 1 ≤ h) (hB : 5 ≤ B) (he : e = 2*p+1)
    (hlow : 2*(p-1)-2+h+B ≤ e) : False := by omega

-- Rectangle arithmetic in F_7. x and y are least nonnegative residues.
def res (x j a : Nat) : Nat := (x+28-j*a)%7

def outside (nx ny x y : Nat) : Bool := decide (nx < x ∨ ny < y)
def interior (nx ny x y : Nat) : Bool :=
  decide (x ≤ nx ∧ y ≤ ny ∧ ((0 < x ∧ x < nx) ∨ (0 < y ∧ y < ny)))

def validOne (nx ny mx my u v sx sy j : Nat) (zeroTarget : Bool) : Bool :=
  let x := res sx j u
  let y := res sy j v
  outside nx ny x y ||
    (zeroTarget && decide (j = 0 ∧ x = 0 ∧ y = 0)) ||
    (decide ((x = 0 ∨ x = nx) ∧ (y = 0 ∨ y = ny)) &&
      decide ((j+(if x = nx then mx else 0)+(if y = ny then my else 0))%2 = 1))

def valid (nx ny mx my m u v sx sy : Nat) (zeroTarget : Bool) : Bool :=
  (List.range (m+1)).all fun j => validOne nx ny mx my u v sx sy j zeroTarget

def hasTarget (nx ny mx my m u v : Nat) : Bool :=
  (List.range 7).any fun x => (List.range 7).any fun y =>
    valid nx ny mx my m u v x y false

def allNonemptyOutside (nx ny m u v : Nat) : Bool :=
  (List.range m).all fun j => outside nx ny (res 0 (j+1) u) (res 0 (j+1) v)

-- If the H-only tests and at least one proper outside target are valid,
-- all nonempty H-only possibilities are out of range, and the mark-only
-- vector itself lies strictly inside at least one mixed group interval.
theorem rect7_triple_mixed : ∀ da : Fin 3, ∀ u v : Fin 7,
    let nx := 6-da.val
    let ny := 4+da.val
    3 < nx → 1 < ny → v.val ≠ 0 → (u.val ≠ 0 ∨ v.val ≠ 1) →
    valid nx ny 3 1 2 u.val v.val 0 0 true = true →
    hasTarget nx ny 3 1 2 u.val v.val = true →
    allNonemptyOutside nx ny 2 u.val v.val = true ∧
      interior nx ny u.val v.val = true := by decide

theorem rect7_double_mixed : ∀ da : Fin 4, ∀ u v : Fin 7,
    let nx := 6-da.val
    let ny := 3+da.val
    2 < nx → 1 < ny → u.val ≠ 0 → v.val ≠ 0 →
    valid nx ny 2 1 3 u.val v.val 0 0 true = true →
    hasTarget nx ny 2 1 3 u.val v.val = true →
    allNonemptyOutside nx ny 3 u.val v.val = true ∧
      interior nx ny u.val v.val = true := by decide

#print axioms parity_budget
#print axioms equality_requires_repeated_mix
#print axioms triple_triple_bound
#print axioms deficit_two
#print axioms deficit_three
#print axioms equality_high_loss
#print axioms rect7_triple_mixed
#print axioms rect7_double_mixed
end MixedBridgeCover77
