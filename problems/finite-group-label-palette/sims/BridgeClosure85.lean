import Std

namespace BridgeClosure85

abbrev Edge := Nat × Nat × Bool

def bit (b : Bool) : Nat := if b then 1 else 0

def incident (v : Nat) (e : Edge) : Bool := e.1 == v || e.2.1 == v

def degree (g : List Edge) (v : Nat) : Nat := (g.filter (incident v)).length

def reds (g : List Edge) (v : Nat) : Nat :=
  (g.filter (fun e => incident v e && e.2.2)).length

def color (g : List Edge) (v : Nat) : Nat := (degree g v / 2 + reds g v) % 4

def separates (g : List Edge) (e : Edge) : Bool :=
  degree g e.1 % 2 != degree g e.2.1 % 2 || color g e.1 != color g e.2.1

def closure (B t0 t1 i a b c : Bool) : List Edge :=
  let v := if B then 1 else 0
  [(0,4,t0),(0,5,t1),(0,1,i),(v,2,a),(v,3,b),(2,3,c)]

def internallyProper (g : List Edge) : Bool :=
  g.all (fun e => if e.1 < 4 && e.2.1 < 4 then separates g e else true)

theorem closure_forces_equal :
    ∀ B t0 t1 i a b c : Bool,
      internallyProper (closure B t0 t1 i a b c) = true → t0 = t1 := by
  decide

theorem closure_exact_colors :
    ∀ B t i a b c : Bool,
      internallyProper (closure B t t i a b c) = true →
        color (closure B t t i a b c) 0 = (2 * bit B + 3 + 2 * bit t + bit i) % 4 ∧
        color (closure B t t i a b c) 1 = (2 * bit B + bit i) % 4 := by
  decide

theorem closure_all_equal_responses :
    ∀ B t i : Bool,
      internallyProper (closure B t t i false true false) = true := by
  decide

-- Incoming cavity messages O=(0,2), C=(1,1), C=(1,1),
-- after subtracting the common internal offset. The child's
-- color includes its incident bit, hence 3*i or 1+j or 1+k.
def internalResidue (delta i j k : Nat) : Nat := (delta+i+j+k)%4

def internalAllowed (delta : Nat) (i j k : Bool) : Bool :=
  let r := internalResidue delta (bit i) (bit j) (bit k)
  r != (3 * bit i)%4 && r != (1+bit j)%4 && r != (1+bit k)%4

theorem cavity_negative : ∀ r : Fin 4,
    (∃ i j k : Bool, internalAllowed 3 i j k = true ∧
      internalResidue 3 (bit i) (bit j) (bit k) = r.val) ↔
    (r.val = 0 ∨ r.val = 1 ∨ r.val = 3) := by decide

theorem cavity_positive : ∀ r : Fin 4,
    (∃ i j k : Bool, internalAllowed 1 i j k = true ∧
      internalResidue 1 (bit i) (bit j) (bit k) = r.val) ↔
    (r.val = 0 ∨ r.val = 2 ∨ r.val = 3) := by decide

theorem leaf_shift (d : Nat) (t i : Bool) (hd : d % 2 = 1) :
    (d-1+3+2*bit t+bit i)%4 =
      (2*((d/2)%2)+3+2*bit t+bit i)%4 := by
  omega

-- The two consecutive responses are distinct, and the three
-- internal responses cannot be blocked by only two colors.
theorem two_distinct : ∀ a : Fin 4, a.val ≠ (a.val+1)%4 := by decide

theorem three_avoid_two : ∀ a b c x y : Fin 4,
    a ≠ b → a ≠ c → b ≠ c →
    (a ≠ x ∧ a ≠ y) ∨ (b ≠ x ∧ b ≠ y) ∨ (c ≠ x ∧ c ≠ y) := by decide

end BridgeClosure85

#print axioms BridgeClosure85.closure_forces_equal
#print axioms BridgeClosure85.closure_exact_colors
#print axioms BridgeClosure85.closure_all_equal_responses
#print axioms BridgeClosure85.cavity_negative
#print axioms BridgeClosure85.cavity_positive
#print axioms BridgeClosure85.leaf_shift
#print axioms BridgeClosure85.two_distinct
#print axioms BridgeClosure85.three_avoid_two
