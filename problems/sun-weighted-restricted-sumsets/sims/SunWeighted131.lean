import Std

namespace SunWeighted131

-- Exact enumeration of the source's n=3, m=4 normalized case.
def attainable (s : Nat) : Prop :=
  ∃ a b c : Fin 4,
    a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ a.val + b.val + 2*c.val = s

instance (s : Nat) : Decidable (attainable s) := by
  unfold attainable
  infer_instance

theorem exactImage (s : Fin 10) :
    attainable s.val ↔ s.val = 3 ∨ s.val = 4 ∨ s.val = 5 ∨
      s.val = 7 ∨ s.val = 8 ∨ s.val = 9 := by
  revert s
  decide

theorem sumBound (a b c : Fin 4) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    a.val + b.val + 2*c.val < 10 := by
  revert a b c
  decide

theorem missingSix : ¬ attainable 6 := by decide

-- Field F_7 is represented by residues with addition/multiplication modulo 7.
theorem finiteFieldMissing : ¬ (∃ a b c : Fin 4,
    a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ (a.val + b.val + 2*c.val) % 7 = 6) := by decide

-- The arithmetic of the precise lower-bound formula at n=3, m=4.
theorem predicted : (1+1+2)*(4-3) + (3+1-2)*(2-1) + 1 = (7 : Nat) := by decide

theorem weightGCD : Nat.gcd (Nat.gcd 1 1) 2 = 1 := by decide

-- Omit one and double one: the general obstruction is a translate of a nonzero difference set.
theorem omittedDoubled (base total omitted doubled : Int)
    (h : base + omitted = total) : base + doubled = total + (doubled - omitted) := by omega

theorem missingTotal (base total omitted doubled : Int)
    (h : base + omitted = total) (hne : omitted ≠ doubled) : base + doubled ≠ total := by omega

-- The substantive consecutive-weight conjecture, n=3 over F_11.
def elt (i : Fin 4) : Nat := if i.val = 3 then 5 else i.val

def consecAttainable (s : Fin 11) : Prop :=
  ∃ a b c : Fin 4,
    a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ (elt a + 2*elt b + 3*elt c) % 11 = s.val

instance (s : Fin 11) : Decidable (consecAttainable s) := by
  unfold consecAttainable
  infer_instance

theorem eltInjective (a b : Fin 4) : elt a = elt b → a = b := by
  revert a b
  decide

theorem consecutiveImage (s : Fin 11) :
    consecAttainable s ↔ s.val = 0 ∨ s.val = 1 ∨ s.val = 2 ∨ s.val = 4 ∨
      s.val = 5 ∨ s.val = 6 ∨ s.val = 7 ∨ s.val = 8 ∨ s.val = 9 := by
  revert s
  decide

theorem consecutivePredicted : min 11 ((4-3)*(3*(3+1)/2)+3*(3^2-1)/6+1) = (11 : Nat) := by decide

theorem missingThreeTen : ¬ consecAttainable (3 : Fin 11) ∧ ¬ consecAttainable (10 : Fin 11) := by decide

#print axioms eltInjective
#print axioms consecutiveImage
#print axioms consecutivePredicted
#print axioms missingThreeTen
#print axioms exactImage
#print axioms sumBound
#print axioms missingSix
#print axioms finiteFieldMissing
#print axioms predicted
#print axioms weightGCD
#print axioms omittedDoubled
#print axioms missingTotal
end SunWeighted131
