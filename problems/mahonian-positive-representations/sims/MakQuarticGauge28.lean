import Std

namespace MakQuartic28

theorem residualDifferences (s0 s1 s2 t1 t2 t3 t4 : Int)
    (hs : t1 + t2 + t3 + t4 = s0)
    (hv : 3 * (t1 - t3) + 2 * (t2 - t4) = s1)
    (hq : -199 * (t1 - t3) - 104 * (t2 - t4) = s2) :
    86 * (t1 - t3) = -104 * s1 - 2 * s2 ∧
    86 * (t2 - t4) = 199 * s1 + 3 * s2 ∧
    2 * (t3 + t4) = s0 - (t1 - t3) - (t2 - t4) := by
  refine ⟨?_, ?_, ?_⟩ <;> omega

theorem existenceIff (s0 s1 s2 : Int) :
    (∃ t1 t2 t3 t4 : Int,
      t1 + t2 + t3 + t4 = s0 ∧
      3 * (t1 - t3) + 2 * (t2 - t4) = s1 ∧
      -199 * (t1 - t3) - 104 * (t2 - t4) = s2) ↔
    (∃ a b l : Int,
      86 * a = -104 * s1 - 2 * s2 ∧
      86 * b = 199 * s1 + 3 * s2 ∧
      2 * l = s0 - a - b) := by
  constructor
  · rintro ⟨t1,t2,t3,t4,hs,hv,hq⟩
    exact ⟨t1-t3,t2-t4,t3+t4,
      residualDifferences s0 s1 s2 t1 t2 t3 t4 hs hv hq⟩
  · rintro ⟨a,b,l,h1,h2,h0⟩
    refine ⟨a,l+b,0,l,?_,?_,?_⟩ <;> omega

theorem gaugeIff (t1 t2 t3 t4 u1 u2 u3 u4 : Int) :
    (t1+t2+t3+t4 = u1+u2+u3+u4 ∧
      3*(t1-t3)+2*(t2-t4) = 3*(u1-u3)+2*(u2-u4) ∧
      -199*(t1-t3)-104*(t2-t4) = -199*(u1-u3)-104*(u2-u4)) ↔
    (∃ k : Int, t1=u1+k ∧ t2=u2-k ∧ t3=u3+k ∧ t4=u4-k) := by
  constructor
  · rintro ⟨hs,hv,hq⟩
    refine ⟨t3-u3,?_,?_,?_,?_⟩ <;> omega
  · rintro ⟨k,h1,h2,h3,h4⟩
    refine ⟨?_,?_,?_⟩ <;> omega

def jumps (a : Int) : List Int → Int
  | [] => 0
  | b::bs => (b-a)+jumps b bs

def endValue (a : Int) : List Int → Int
  | [] => a
  | b::bs => endValue b bs

theorem telescope (a : Int) (xs : List Int) :
    jumps a xs = endValue a xs - a := by
  induction xs generalizing a with
  | nil => simp [jumps,endValue]
  | cons b bs ih =>
    simp only [jumps,endValue,ih]
    omega

theorem boundedOrientationTransfer (a b : Int)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb0 : 0 ≤ b) (hb1 : b ≤ 1) :
    -1 ≤ b-a ∧ b-a ≤ 1 := by omega

theorem oddRowConstraint (c0 c1 c2 c3 c4 c5 : Int)
    (hrev0 : c0=c5) (hrev1 : c1=c3) (hrev2 : c2=c4)
    (hgauge : c1-c2+c3-c4=0)
    (hsum : c0+c1+c2+c3+c4+c5=0) :
    c1=c2 ∧ c2=c3 ∧ c3=c4 ∧ c0=-2*c1 := by
  refine ⟨?_,?_,?_,?_⟩ <;> omega

#print axioms residualDifferences
#print axioms existenceIff
#print axioms gaugeIff
#print axioms telescope
#print axioms boundedOrientationTransfer
#print axioms oddRowConstraint

end MakQuartic28
