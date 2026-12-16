import Std

set_option synthInstance.maxSize 4096
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace RelayTwoPole27

abbrev Bit := Fin 2
abbrev Res := Fin 4

abbrev odd (a : Res) : Prop := a.val % 2 = 1

abbrev typ (t : Res) : Prop := t.val = 0 ∨ t.val = 1 ∨ t.val = 3

abbrev safe (t r : Res) (b : Bit) : Prop :=
  t.val = 0 ∨ (r.val ≠ (t.val + 2*b.val) % 4 ∧
                 r.val ≠ (t.val + 1 + 2*b.val) % 4)

def star (a : Res) (x y z : Bit) : Res :=
  ⟨(a.val+x.val+y.val+z.val)%4, Nat.mod_lt _ (by decide)⟩

-- All equal bits are safe at every minority/free incidence of an odd offset.
theorem equalSafe : ∀ (a t : Res) (b : Bit),
    odd a → typ t → (safe t (star a b b b) b ↔ t ≠ a) := by
  decide

-- At an unflipped neighbour of an all-equal flipped centre, its two other
-- incidences can be equal, meeting its prescribed parity and the cut safety.
theorem neighborChoice : ∀ (a t : Res) (b d : Bit),
    odd a → typ t →
    (safe t (star a b d d) b ↔ t.val = 0 ∨ (t = a ∧ d ≠ b) ∨ (t ≠ a ∧ d = b)) := by
  decide

theorem neighborParity : ∀ (a : Res) (b d : Bit),
    odd a → (star a b d d).val % 2 = (1+b.val)%2 := by
  decide

-- At most one majority port: an all-safe star exists, with either prescribed
-- bit-sum parity, by complementing all its incidences if needed.
theorem oneMajority : ∀ (a t0 t1 t2 : Res) (q : Bit),
    odd a → typ t0 → typ t1 → typ t2 →
    (¬(t0=a ∧ t1=a)) → (¬(t0=a ∧ t2=a)) → (¬(t1=a ∧ t2=a)) →
    ∃ (x y z : Bit), (x.val+y.val+z.val)%2=q.val ∧
      safe t0 (star a x y z) x ∧ safe t1 (star a x y z) y ∧ safe t2 (star a x y z) z := by
  decide

-- K3,3 remaining two same-shore vertices both get one incidence from each
-- of the three neighbours; complementing one neighbour toggles both demands.
theorem threeBits : ∀ (b d0 d1 d2 : Bit),
    (d0.val+d1.val+d2.val)%2=(1+b.val)%2 ↔
    ((d0.val+b.val)%2+(d1.val+b.val)%2+(d2.val+b.val)%2)%2=1 := by
  decide

theorem toggleBit : ∀ (d0 d1 d2 : Bit),
    ((1-d0.val)+d1.val+d2.val)%2=1-(d0.val+d1.val+d2.val)%2 := by
  decide

-- Adjacent-port peeling: opposite boundary XORs force opposite resulting
-- residue parities, and the shared internal bit chooses either orientation.
theorem adjacentLift : ∀ (a0 a1 : Res) (i j b0 b1 q : Bit),
    odd a0 → odd a1 → (i.val+j.val+b0.val+b1.val)%2=1 →
    ∃ w : Bit, (star a0 i b0 w).val%2=q.val ∧
                 (star a1 j b1 w).val%2=1-q.val := by
  decide

-- If the two ports have opposite physical colours, the exterior uniform
-- orientation can align both unsafe port parities, provided they are opposite
-- whenever both ports are unsafe.
theorem glue : ∀ (c0 c1 r0 r1 : Bit) (s0 s1 : Bool),
    c0 ≠ c1 → (s0=false → s1=false → r0 ≠ r1) →
    ∃ g : Bit, (s0=true ∨ r0.val=(c0.val+g.val)%2) ∧
               (s1=true ∨ r1.val=(c1.val+g.val)%2) := by
  decide

#print axioms equalSafe
#print axioms neighborChoice
#print axioms neighborParity
#print axioms oneMajority
#print axioms threeBits
#print axioms toggleBit
#print axioms adjacentLift
#print axioms glue

end RelayTwoPole27
