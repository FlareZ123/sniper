import Std

namespace ConnectorShell102

-- t = number of attachment sites on the cycle; e = number antipodal
-- to its port; f = whether the two attachment sites are antipodal.
-- o = number of degree-two roots entering that cycle through its port.
-- Additional attachment-gated deficit terms are nonnegative.
def defect (t e f o : Int) : Int := 2 + 2*t - 2*e - 2*f + e*o

theorem defect_recognizes_connector
    (p q ta tb ea eb fa fb oa ob : Int)
    (hp : 3 <= p) (hq : 3 <= q)
    (hta : 0 <= ta) (htb : 0 <= tb) (ht : ta+tb <= 2)
    (hea : 0 <= ea ∧ ea <= ta) (heb : 0 <= eb ∧ eb <= tb)
    (hfa : 0 <= fa ∧ fa <= 1 ∧ (ta < 2 → fa=0))
    (hfb : 0 <= fb ∧ fb <= 1 ∧ (tb < 2 → fb=0))
    (htriA : ea=2 ∧ fa=1 → p=3)
    (htriB : eb=2 ∧ fb=1 → q=3)
    (hoa : q-1-tb <= oa) (hob : p-1-ta <= ob) :
    4 <= defect ta ea fa oa + defect tb eb fb ob ∧
      (defect ta ea fa oa + defect tb eb fb ob = 4 ↔ ta+tb=0) := by
  have EA : ea=0 ∨ ea=1 ∨ ea=2 := by omega
  have EB : eb=0 ∨ eb=1 ∨ eb=2 := by omega
  rcases EA with ha|ha|ha <;> rcases EB with hb|hb|hb <;>
    subst ea <;> subst eb <;> simp [defect] at * <;> omega

-- For connector-only graphs the four true antipodal depths,
-- after subtracting their own cycle radii, recover the Y stem.
theorem stem_recovery (d s a b u : Int) :
    (u+s+a)+(u+s+b)+(d-u+s+a)+(d-u+s+b) =
      2*(d+s+a+b+s) := by omega

-- In the equal-arm ambiguity case the two repeated values H,L
-- could be interchanged only if the arm length also changes.
theorem equal_arm_swap (H L K a a' : Int)
    (ha : 2*a=2*K-H-2*L) (hb : 2*a'=2*K-L-2*H)
    (h : a=a') : H=L := by omega

-- Once paired to the same leaf, port distances recover its coordinate
-- and pendant path length uniquely.
theorem port_pair_unique (d s A B u v a b : Int)
    (hA : A=u+s+a) (hB : B=d-u+s+a)
    (hA' : A=v+s+b) (hB' : B=d-v+s+b) :
    u=v ∧ a=b := by omega

-- With nonnegative differences, the two distinct possible matchings
-- produce different separation of attachment sites, except ties.
theorem pairing_separations (A B x y : Int)
    (ha : A > 0) (hb : B > 0)
    (hx : x = A-B ∨ x=B-A) (hy : y=A+B) : x < y := by omega

-- Off-path roots cannot attain the true leaf distance itself; the
-- nearest degree-two leaf neighbor attains distance minus two.
theorem leaf_projection_difference (l t : Int)
    (_hl : 2 <= l) (ht : 1 <= t ∧ t <= l-1) :
    -(l-2) <= 2*t-l ∧ 2*t-l <= l-2 := by omega

end ConnectorShell102
#print axioms ConnectorShell102.defect_recognizes_connector
#print axioms ConnectorShell102.stem_recovery
#print axioms ConnectorShell102.equal_arm_swap
#print axioms ConnectorShell102.port_pair_unique
#print axioms ConnectorShell102.pairing_separations
#print axioms ConnectorShell102.leaf_projection_difference
