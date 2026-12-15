import Std
namespace BilinearRoman123

def target (q d : Int) : Int :=
  if d = 2 then 6 else
  if d = 3 ∧ q = 2 then 9 else
  if d = 3 ∧ q = 3 then 11 else
  if d = 4 ∧ q = 2 then 12 else
  if d = 5 ∧ q = 2 then 18 else 4*d

-- Deficits δ ≥ -1 on either side; support below 2d permits
-- only these patterns of deficits and surplus e.
theorem smallSupportPatterns (l r e : Int) (hl : -1 ≤ l)
    (hr : -1 ≤ r) (he : 0 ≤ e) (h : l+r+e < 0) :
    (l = -1 ∧ r = -1 ∧ (e=0 ∨ e=1)) ∨
    (l = -1 ∧ r=0 ∧ e=0) ∨ (l=0 ∧ r = -1 ∧ e=0) := by omega

theorem baseline (q d : Int) (_hd : 2≤d) : target q d ≤ 4*d := by
  unfold target; repeat first | omega | split

-- Each admissible exact minimal-support codimension pair.
theorem pair10 (q d : Int) (hd : 2≤d) : target q d ≤ 5*d-2 := by
  have h := baseline q d hd; omega

theorem pair20 (d : Int) (hd : 2≤d) : target 2 d ≤ 5*d-4 := by
  unfold target; repeat first | omega | split

theorem pair11 (q d : Int) (hd : 2≤d) : target q d ≤ 6*d-6 := by
  unfold target; repeat first | omega | split

theorem pair12binary (d : Int) (hd : 3≤d) : target 2 d ≤ 6*d-9 := by
  unfold target; repeat first | omega | split

theorem pair22binary (d : Int) (hd : 4≤d) : target 2 d ≤ 6*d-12 := by
  unfold target; repeat first | omega | split

theorem pair12ternary (d : Int) (hd : 3≤d) : target 3 d ≤ 6*d-7 := by
  unfold target; repeat first | omega | split

-- If h+1 projective quotient vectors span dimension h, they occupy
-- at least h classes, so no class has multiplicity >2 and at most
-- one class has multiplicity 2. These are the counting consequences.
theorem fiberMultiplicity (h classes total multiplicity : Nat)
    (ht : total=h+1) (hc : h≤classes) (hm : multiplicity+classes≤total+1) : multiplicity≤2 := by omega

theorem doubleFiberCount (h classes total doubles : Nat)
    (ht : total=h+1) (hc : h≤classes) (hm : classes+doubles≤total) : doubles≤1 := by omega

theorem binarySurplus (d kL kR h forced : Nat) (hd : 6≤d)
    (hl : 1≤kL ∧ kL≤2) (hr : 1≤kR ∧ kR≤2)
    (hh : h+kL+kR=d)
    (hf : (kR=2 → h≤forced) ∧ (kR=1 → h≤forced+1)) : 2≤forced := by omega

theorem weightWithSurplus (d s forced w : Nat) (hs : s+1=2*d)
    (hf : 2≤forced) (hw : 2*s+forced≤w) : 4*d≤w := by omega

theorem binarySlaterWitness : 3*17 < 62 ∧ 62≤4*17 ∧ 4*4<18 := by decide

end BilinearRoman123
#print axioms BilinearRoman123.smallSupportPatterns
#print axioms BilinearRoman123.baseline
#print axioms BilinearRoman123.pair10
#print axioms BilinearRoman123.pair20
#print axioms BilinearRoman123.pair11
#print axioms BilinearRoman123.pair12binary
#print axioms BilinearRoman123.pair22binary
#print axioms BilinearRoman123.pair12ternary
#print axioms BilinearRoman123.fiberMultiplicity
#print axioms BilinearRoman123.doubleFiberCount
#print axioms BilinearRoman123.binarySurplus
#print axioms BilinearRoman123.weightWithSurplus
#print axioms BilinearRoman123.binarySlaterWitness
