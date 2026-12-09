import Std

set_option autoImplicit false
namespace PaletteTightClass83

-- A residual signed nonloop pair group has p positive and q negative pairs.
-- A and B count positive/negative groups chosen at the first pin.
def cnt (q a b : Nat) : Nat × Nat := ((a+b)%4, (a+q-b)%4)

def reachable (p q i j : Nat) : Prop :=
  ∃ a : Fin 4, ∃ b : Fin 4, a.val ≤ p ∧ b.val ≤ q ∧ cnt q a.val b.val = (i,j)

instance (p q i j : Nat) : Decidable (reachable p q i j) := by
  unfold reachable
  infer_instance

-- In either mixed three-pair group every compatible target with a
-- nonextreme incidence count at at least one pin is literally attainable.
theorem mixed_three_nonextreme :
    ∀ q : Fin 4, ∀ i j : Fin 4,
      (q.val = 1 ∨ q.val = 2) →
      (i.val+j.val)%2 = q.val%2 →
      (i.val = 1 ∨ i.val = 2 ∨ j.val = 1 ∨ j.val = 2) →
      reachable (3-q.val) q.val i.val j.val := by decide

-- The exact three-pair relation has full projection in every compatible
-- parity sector.  No fourth pair is silently assumed.
theorem mixed_three_projection :
    ∀ q : Fin 4, ∀ i : Fin 4,
      (q.val = 1 ∨ q.val = 2) →
      ∃ j : Fin 4, reachable (3-q.val) q.val i.val j.val := by decide

def countSector (p q c : Nat) : Nat :=
  ((List.range 4).flatMap fun i => (List.range 4).map fun j => (i,j)).countP
    (fun ij => ij.1%2 == c ∧ decide (reachable p q ij.1 ij.2))

theorem mixed_three_exact_sizes :
    countSector 2 1 0 = 3 ∧ countSector 2 1 1 = 3 ∧
    countSector 1 2 0 = 3 ∧ countSector 1 2 1 = 3 := by decide

-- Incidence spin t is represented by 1 or 7 modulo eight.  At a forced
-- singleton the weight is 4*beta + 2*c*t.  The opposite weight at a pin
-- with B then prescribes residual spin rho after removing t.
def rho (b beta c t : Nat) : Nat := (4*beta + 2*c*t + 4 + 8 - 4*b + 8 - t)%8

theorem forced_residual_magnitude :
    ∀ b beta c t0 : Fin 2,
      let t := if t0.val = 0 then 1 else 7
      if b = beta then rho b.val beta.val c.val t = 3 ∨ rho b.val beta.val c.val t = 5
      else rho b.val beta.val c.val t = 1 ∨ rho b.val beta.val c.val t = 7 := by decide

-- Pure sign relation has a simultaneous high-bit toggle.  Two classes
-- with the same xor of ambient B values have the same allowable xor of
-- high bits at matching defect endpoints.
def pure (neg c1 c2 t1 t2 h1 h2 : Nat) : Prop :=
  let s1 := (2*c1+4*h1+8-t1)%8
  let s2 := (2*c2+4*h2+8-t2)%8
  if neg=0 then s1=s2 else (s1+s2)%8=0

instance (neg c1 c2 t1 t2 h1 h2 : Nat) : Decidable (pure neg c1 c2 t1 t2 h1 h2) := by
  unfold pure
  infer_instance

theorem pure_simultaneous_toggle :
    ∀ neg c1 c2 x y h1 h2 : Fin 2,
      let t1 := if x.val=0 then 1 else 7
      let t2 := if y.val=0 then 1 else 7
      pure neg.val c1.val c2.val t1 t2 h1.val h2.val ↔
      pure neg.val c1.val c2.val t1 t2 (1-h1.val) (1-h2.val) := by decide

-- Pure relation parity fixes the inherited pair sign.  A positive
-- residual needs matching middle xor; a negative residual the opposite.
theorem pure_parent_parity :
    ∀ neg c1 c2 x y h1 h2 : Fin 2,
      let t1 := if x.val=0 then 1 else 7
      let t2 := if y.val=0 then 1 else 7
      pure neg.val c1.val c2.val t1 t2 h1.val h2.val →
      (x.val+y.val)%2 = (neg.val+c1.val+c2.val)%2 := by decide

-- All-negative loops contribute zero spin.  If both middle bits are
-- zero, an even total of negative nonloop pairs forces the positive
-- count even too.  Selecting half of each group gives zero spin at
-- both pins, for arbitrary multiplicity (literal integer equalities).
theorem half_signed_counts (p q : Nat) (hp : p%2=0) (hq : q%2=0) :
    2*(p/2+q/2)=p+q ∧ 2*(p/2+(q-q/2))=p+q := by omega

-- Root pair with one genuine positive edge: a negative pair supplies a
-- choice of the high-bit difference independently of the first parity.
theorem negative_group_toggle :
    ∀ u v c : Fin 4, (u.val+v.val)%2=0 →
      ∃ a b : Fin 2, (u.val+a.val+b.val)%2=c.val%2 ∧
        (u.val+a.val+b.val)%4 ≠ (v.val+a.val+4-b.val)%4 := by decide

-- With zero residual offsets at a tight root of distinct B bits, both
-- weights are opposite to any singleton of the other B value.
theorem routed_zero_spin :
    ∀ b beta : Fin 2, b ≠ beta → (4*b.val)%8 ≠ (4*beta.val)%8 := by decide

#print axioms mixed_three_nonextreme
#print axioms mixed_three_projection
#print axioms mixed_three_exact_sizes
#print axioms forced_residual_magnitude
#print axioms pure_simultaneous_toggle
#print axioms pure_parent_parity
#print axioms half_signed_counts
#print axioms negative_group_toggle
#print axioms routed_zero_spin
end PaletteTightClass83
