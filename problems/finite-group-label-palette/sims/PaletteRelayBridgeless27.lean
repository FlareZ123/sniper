import Std

set_option synthInstance.maxSize 4096
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace RelayBridgeless27

abbrev Bit := Fin 2
abbrev Res := Fin 4

def bx (x y : Bit) : Bit := ⟨(x.val+y.val)%2, Nat.mod_lt _ (by decide)⟩

def parity (x : Res) : Bit := ⟨x.val%2, Nat.mod_lt _ (by decide)⟩

abbrev odd (a : Res) : Prop := a.val%2=1
abbrev typ (t : Res) : Prop := t.val=0 ∨ t.val=1 ∨ t.val=3
abbrev safe (t r : Res) (b : Bit) : Prop :=
  t.val=0 ∨ (r.val ≠ (t.val+2*b.val)%4 ∧ r.val ≠ (t.val+1+2*b.val)%4)

def star (a : Res) (x y z : Bit) : Res :=
  ⟨(a.val+x.val+y.val+z.val)%4, Nat.mod_lt _ (by decide)⟩

-- Normalize an odd-offset star by XORing all bits with its bit-sum parity.
-- z is even, and a majority port is safe iff it is the selected port.
theorem normalize : ∀ (a t : Res) (b0 b1 b2 : Bit),
    odd a → typ t →
    let q := bx (bx b0 b1) b2
    let z0 := bx b0 q
    let z1 := bx b1 q
    let z2 := bx b2 q
    (bx (bx z0 z1) z2 = 0) ∧
    (safe t (star a b0 b1 b2) b0 ↔
      t.val=0 ∨ (t=a ∧ z0=0 ∧ z1=1 ∧ z2=1) ∨
      (t≠a ∧ ¬(z0=0 ∧ z1=1 ∧ z2=1))) := by
  decide

theorem evenAllSafe : ∀ (a t0 t1 t2 : Res),
    ¬odd a → typ t0 → typ t1 → typ t2 →
    ∃ (x y z : Bit), safe t0 (star a x y z) x ∧
      safe t1 (star a x y z) y ∧ safe t2 (star a x y z) z := by
  decide

theorem atMostOneMajority : ∀ (a t0 t1 t2 : Res) (q : Bit),
    odd a → typ t0 → typ t1 → typ t2 →
    (¬(t0=a ∧ t1=a)) → (¬(t0=a ∧ t2=a)) → (¬(t1=a ∧ t2=a)) →
    ∃ (x y z : Bit), bx (bx x y) z=q ∧
      safe t0 (star a x y z) x ∧ safe t1 (star a x y z) y ∧ safe t2 (star a x y z) z := by
  decide

-- A minority/free port can always be made safe at given bit-sum parity;
-- a majority port can be safe exactly when its bit equals that parity.
theorem portSafety : ∀ (a t : Res) (b q : Bit),
    odd a → typ t →
    ((∃ (x y : Bit), bx (bx b x) y=q ∧ safe t (star a b x y) b) ↔
      t≠a ∨ b=q) := by
  decide

-- Signed normalized edge identity: q_v=c_v xor 1 xor f_v.
theorem signedNormalize : ∀ (b s c0 c1 f0 f1 : Bit),
    let q0 := bx (bx c0 1) f0
    let q1 := bx (bx c1 1) f1
    let z0 := bx b q0
    let z1 := bx (bx b s) q1
    bx z0 z1 = bx (bx (bx c0 c1) s) (bx f0 f1) := by
  decide

-- On a parity-normal even two-pole, when the outside orientations differ,
-- at least one majority port can be safe if S_C xor c0 xor c1=0.
theorem normalFree : ∀ (b0 b1 c0 c1 g0 g1 : Bit),
    bx b0 b1=bx c0 c1 → g0≠g1 →
    b0=bx (bx c0 1) g1 ∨ b1=bx (bx c1 1) g0 := by
  decide

-- The three ports of an augmented two-vertex torso all cross the defect
-- partition. Edge 0 is the virtual edge, with independent endpoint types.
abbrev dipole (a0 a1 t0 t0' t1 t2 : Res) (p s1 s2 : Bit) : Prop :=
  let s0 := bx 1 (bx (bx p s1) s2)
  ∃ (b0 b1 b2 : Bit),
    let d0 := bx b0 s0
    let d1 := bx b1 s1
    let d2 := bx b2 s2
    let r0 := star a0 b0 b1 b2
    let r1 := star a1 d0 d1 d2
    (safe t0 r0 b0 ∨ safe t0' r1 d0) ∧
    (safe t1 r0 b1 ∨ safe t1 r1 d1) ∧
    (safe t2 r0 b2 ∨ safe t2 r1 d2)

-- Odd offset weight implies a valid abnormal response.
theorem dipoleOdd : ∀ (a0 a1 t0 t0' t1 t2 : Res) (p s1 s2 : Bit),
    odd a0 → odd a1 → a0≠a1 →
    typ t0 → typ t0' → typ t1 → typ t2 →
    (s1=0 ∨ t1.val=0) → (s2=0 ∨ t2.val=0) →
    dipole a0 a1 t0 t0' t1 t2 p s1 s2 := by
  decide

-- The hard case has majority boundary types and S_C xor p=1, i.e.
-- s1 xor s2=1. If no abnormal response exists, normal S_C=0 and
-- the two offsets (hence boundary types) coincide.
theorem dipoleHard : ∀ (a0 a1 t1 t2 : Res) (p s1 s2 : Bit),
    odd a0 → odd a1 → typ t1 → typ t2 →
    (s1=0 ∨ t1.val=0) → (s2=0 ∨ t2.val=0) → bx s1 s2=1 →
    ¬dipole a0 a1 a0 a1 t1 t2 p s1 s2 →
    a0=a1 ∧ bx (bx p s1) s2=0 := by
  decide

-- With a virtual sign 1 xor S_C, the parity of the residue-defect
-- difference at the two-vertex torso is 1, regardless of the three bits.
theorem dipoleDefect : ∀ (a0 a1 : Res) (p s1 s2 b0 b1 b2 : Bit),
    odd a0 → odd a1 →
    let s0 := bx 1 (bx (bx p s1) s2)
    bx (bx (parity (star a0 b0 b1 b2))
           (parity (star a1 (bx b0 s0) (bx b1 s1) (bx b2 s2)))) p=1 := by
  decide

-- In a uniform majority three-cut whose outside ports all have one colour,
-- s_i=1 means safety is supplied from outside, and p_i=0 means flat.
-- The parity of outside-safe flat ports is Q. At most two ports are fixed
-- per shore; if two are fixed inside, their physical colours agree.
theorem uniformCutOrient : ∀ (p0 p1 p2 Q : Bit),
    (Q=0 ∨ p0=0 ∨ p1=0 ∨ p2=0) →
    ∃ (s0 s1 s2 : Bit),
      (((1-p0.val)*s0.val+(1-p1.val)*s1.val+(1-p2.val)*s2.val)%2=Q.val) ∧
      (s0.val+s1.val+s2.val=1 ∨ s0.val+s1.val+s2.val=2) ∧
      (s0=0 → s1=0 → p0=p1) ∧
      (s0=0 → s2=0 → p0=p2) ∧
      (s1=0 → s2=0 → p1=p2) := by
  decide

-- With a signed blocked triangle, orient its three internal incidences
-- cyclically. Each star then has z=(0,1,1) with its outer port one,
-- so the outer minority/free port is safe for either parity target.
theorem triangleExternal : ∀ (a t : Res) (q : Bit),
    odd a → typ t → t≠a →
    let x := q
    let y := bx q 1
    let z := bx q 1
    bx (bx x y) z=q ∧ safe t (star a x y z) z := by
  decide

#print axioms normalize
#print axioms evenAllSafe
#print axioms atMostOneMajority
#print axioms portSafety
#print axioms signedNormalize
#print axioms normalFree
#print axioms dipoleOdd
#print axioms dipoleHard
#print axioms dipoleDefect
#print axioms uniformCutOrient
#print axioms triangleExternal

end RelayBridgeless27
