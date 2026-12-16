import Std

namespace ResidualMixed19

def ind (b z : Nat) : Nat := if b = z then 1 else 0

/-- A column has a default output and may have an override. The indicator
identity accounts exactly for an omitted default and a chosen singleton. -/
theorem column_conservation (b z t : Nat) (used : Bool) :
    ind (if used then t else b) z + (if used then ind b z else 0) =
      ind b z + (if used then ind t z else 0) := by
  cases used <;> simp [Nat.add_comm]

structure Slot where
  column : Nat
  target : Nat
  used : Bool

def mixed : List Slot → Nat → Nat
  | [], _ => 0
  | s :: ss, z => ind (if s.used then s.target else s.column) z + mixed ss z

def defaults : List Slot → Nat → Nat
  | [], _ => 0
  | s :: ss, z => ind s.column z + defaults ss z

def outgoing : List Slot → Nat → Nat
  | [], _ => 0
  | s :: ss, z => (if s.used then ind s.column z else 0) + outgoing ss z

def incoming : List Slot → Nat → Nat
  | [], _ => 0
  | s :: ss, z => (if s.used then ind s.target z else 0) + incoming ss z

/-- Exact histogram accounting for any number of columns. -/
theorem row_conservation (slots : List Slot) (z : Nat) :
    mixed slots z + outgoing slots z = defaults slots z + incoming slots z := by
  induction slots with
  | nil => rfl
  | cons s ss ih =>
    simp only [mixed, outgoing, defaults, incoming]
    have h := column_conservation s.column z s.target s.used
    omega

/-- If the default covers the color once, the nonnegative net-shift
formula is valid without any subtraction ambiguity. -/
theorem one_default_formula (slots : List Slot) (z : Nat)
    (hd : defaults slots z = 1) (ho : outgoing slots z ≤ 1) :
    mixed slots z = 1 - outgoing slots z + incoming slots z := by
  have h := row_conservation slots z
  omega

/-- Missing a color in a full row requires a residual override of its
own column, with no residual incoming override of that color. -/
theorem zero_requires_override (slots : List Slot) (z h : Nat)
    (hd : defaults slots z = 1) (ho : outgoing slots z ≤ 1)
    (hm : mixed slots z ≤ h) (hz : h = 0) :
    outgoing slots z = 1 ∧ incoming slots z = 0 := by
  have hh := row_conservation slots z
  omega

/-- For a fixed finite collection of remaining singleton labels,
each unused label incurs its own origin-shift charge. -/
theorem leftover_budget (u q p s : Nat) (h : u + q ≤ p) (hp : p ≤ s) : u ≤ s := by omega

/-- The diagonal/edge omission cost for a rank-zero coordinate:
if v AA entries are available, a diagonal omission d and t omitted
negative edges must satisfy 5-d-t ≤ v. -/
def tri (t : Nat) : Nat := t * (t + 1) / 2

def omission (v : Nat) : Nat := 1 + tri (4 - v)

def canSave (v : Nat) : Nat := if 5 ≤ v then 1 else 0

/-- Exact lower bound for all possible rank-zero diagonal/edge omissions.
Finite check is over all v ≤ 11, d ≤ 1, t ≤ 4; larger v only weakens the bound. -/
theorem omission_lower (v d t : Nat) (hv : v ≤ 11) (hd : d ≤ 1) (ht : t ≤ 4)
    (h : 5 ≤ d + t + v) : omission v ≤ d + tri t + (1-d)*canSave v := by
  have hh : ∀ (v : Fin 12) (d : Fin 2) (t : Fin 5),
      5 ≤ d.val + t.val + v.val →
      omission v.val ≤ d.val + tri t.val + (1-d.val)*canSave v.val := by decide
  exact hh ⟨v, by omega⟩ ⟨d, by omega⟩ ⟨t, by omega⟩ h

theorem omission_linear (v : Nat) (hv : v ≤ 11) :
    8 ≤ omission v + 2*v := by
  have hh : ∀ v : Fin 12, 8 ≤ omission v.val + 2*v.val := by decide
  exact hh ⟨v, by omega⟩

theorem four_owners_impossible (v1 v2 v3 v4 q : Nat)
    (hm : v1+v2+v3+v4 ≤ 11)
    (h1 : v1 ≤ 11) (h2 : v2 ≤ 11) (h3 : v3 ≤ 11) (h4 : v4 ≤ 11)
    (hq : omission v1 + omission v2 + omission v3 + omission v4 ≤ q+1) : 9 ≤ q := by
  have a := omission_linear v1 h1
  have b := omission_linear v2 h2
  have c := omission_linear v3 h3
  have d := omission_linear v4 h4
  omega

end ResidualMixed19

#print axioms ResidualMixed19.column_conservation
#print axioms ResidualMixed19.row_conservation
#print axioms ResidualMixed19.one_default_formula
#print axioms ResidualMixed19.zero_requires_override
#print axioms ResidualMixed19.leftover_budget

#print axioms ResidualMixed19.omission_lower
#print axioms ResidualMixed19.omission_linear
#print axioms ResidualMixed19.four_owners_impossible
