import Std

/-! Rational arithmetic and finite path certificates for the companion plank
period-reduction theorems. Continuity, irrationality, Abel inversion and the
geometric conclusions are proved in the accompanying manuscript. -/
namespace PlankPeriodReduction27

def AffinePeriod (F : Rat → Rat) (W h C : Rat) : Prop :=
  ∀ x, 0 ≤ x → x+h ≤ W → F (x+h) = F x+C

-- Two overlapping long periods imply the difference period on the initial arc.
theorem differencePeriod (F : Rat → Rat) (W q d Cq Cr : Rat)
    (hd : 0 ≤ d) (hq : AffinePeriod F W q Cq)
    (hr : AffinePeriod F W (q+d) Cr) :
    AffinePeriod F (W-q) d (Cr-Cq) := by
  intro x hx hxd
  have h1 := hq (x+d) (by grind) (by grind)
  have h2 := hr x hx (by grind)
  have hsame : x+d+q = x+(q+d) := by grind
  rw [hsame] at h1
  grind

-- W=K+p and q=K+a; K is a multiple of the base period.
theorem lastCellReduction (F : Rat → Rat) (K p a CK Cq : Rat)
    (ha : 0 ≤ a) (hK : AffinePeriod F (K+p) K CK)
    (hq : AffinePeriod F (K+p) (K+a) Cq) :
    AffinePeriod F p a (Cq-CK) := by
  intro x hx hxa
  have h1 := hK (x+a) (by grind) (by grind)
  have h2 := hq x hx (by grind)
  have hsame : x+a+K = x+(K+a) := by grind
  rw [hsame] at h1
  grind

-- Conversely the short residual period gives the long period.
theorem lastCellLift (F : Rat → Rat) (K p a CK Ca : Rat)
    (ha : 0 ≤ a) (hK : AffinePeriod F (K+p) K CK)
    (hp : AffinePeriod F p a Ca) :
    AffinePeriod F (K+p) (K+a) (CK+Ca) := by
  intro x hx hxa
  have h1 := hK (x+a) (by grind) (by grind)
  have h2 := hp x hx (by grind)
  have hsame : x+a+K = x+(K+a) := by grind
  rw [hsame] at h1
  grind

-- The negative residue of q modulo p is a local affine period.
theorem negativeResidue (P : Rat → Rat) (K e L C : Rat)
    (he : 0 ≤ e) (hK : ∀ t, P (t+K) = P t)
    (hq : ∀ t, 0 ≤ t → t ≤ L → P (t+(K-e)) = P t+C) :
    AffinePeriod P L e (-C) := by
  intro x hx hxe
  have h1 := hq (x+e) (by grind) hxe
  have h2 := hK x
  have hsame : x+e+(K-e) = x+K := by grind
  rw [hsame, h2] at h1
  grind

-- Copying a residual partition to the first and last cells.
theorem longShift (K a x : Rat) : x+(K+a)=K+(x+a) := by grind

theorem longShiftLegal (K p a x : Rat) :
    x+(K+a) ≤ K+p ↔ x+a ≤ p := by grind

theorem longShiftInverse (K a y : Rat) : (K+y)-(K+a)=y-a := by grind

theorem cellReflection (K p j x : Rat) :
    K+p-(j+x)=(K-j)+(p-x) := by grind

-- Strictly inside the nonintegral parameter range, all conditions hold.
theorem parameterRange (K p delta e d : Rat)
    (hK : 2*p ≤ K) (_hp : 0 < p) (hdelta : 0 < delta)
    (hdeltaP : delta < p) (he1 : delta/2 < e) (he2 : e < delta)
    (_hd : 0 < d) (hdP : d < p-delta) :
    p < K-e ∧ K-e+d < K+p-delta ∧
    K+p-delta < p+(K-e) ∧
    e+d ≤ (K+p-delta)-(K-e) ∧
    p ≤ (K+p-delta)-(K-e)+e := by grind

-- A connected finite graph example which no two of its three periods force.
def Edge (x y : Nat) : Prop :=
    x < 11 ∧ y < 11 ∧ (x+5=y ∨ y+5=x ∨ x+8=y ∨ y+8=x ∨ x+9=y ∨ y+9=x)

inductive Reach : Nat → Nat → Prop where
  | refl (x : Nat) : Reach x x
  | step {x y z : Nat} : Reach x y → Edge y z → Reach x z

theorem reach11 (x : Nat) (hx : x < 11) : Reach 0 x := by
  have r0 : Reach 0 0 := Reach.refl 0
  have r5 : Reach 0 5 := Reach.step r0 (by unfold Edge; decide)
  have r8 : Reach 0 8 := Reach.step r0 (by unfold Edge; decide)
  have r9 : Reach 0 9 := Reach.step r0 (by unfold Edge; decide)
  have r10 : Reach 0 10 := Reach.step r5 (by unfold Edge; decide)
  have r3 : Reach 0 3 := Reach.step r8 (by unfold Edge; decide)
  have r4 : Reach 0 4 := Reach.step r9 (by unfold Edge; decide)
  have r1 : Reach 0 1 := Reach.step r9 (by unfold Edge; decide)
  have r2 : Reach 0 2 := Reach.step r10 (by unfold Edge; decide)
  have r6 : Reach 0 6 := Reach.step r1 (by unfold Edge; decide)
  have r7 : Reach 0 7 := Reach.step r2 (by unfold Edge; decide)
  have cases : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8 ∨ x=9 ∨ x=10 := by omega
  rcases cases with h|h|h|h|h|h|h|h|h|h|h <;> subst x <;> assumption

theorem graphExampleThresholds :
    11 < 5+8-Nat.gcd 5 8 ∧ 11 < 5+9-Nat.gcd 5 9 ∧
    11 < 8+9-Nat.gcd 8 9 ∧ 2*5 < 11 := by decide

#print axioms differencePeriod
#print axioms lastCellReduction
#print axioms lastCellLift
#print axioms negativeResidue
#print axioms longShift
#print axioms longShiftLegal
#print axioms longShiftInverse
#print axioms cellReflection
#print axioms parameterRange
#print axioms reach11
#print axioms graphExampleThresholds
end PlankPeriodReduction27
