import Std

namespace DyadicPurity69

-- A common code atom misses r rows and c columns in a rectangle of
-- side masses p,q. Its complement has product mass at most r*q+c*p.
theorem rectangleLeakage (p q r c beta : Nat)
    (h : r+c <= 2*beta) :
    r*q+c*p <= (2*beta) * max p q := by
  have h1 : r*q <= r*max p q := Nat.mul_le_mul_left r (Nat.le_max_right p q)
  have h2 : c*p <= c*max p q := Nat.mul_le_mul_left c (Nat.le_max_left p q)
  calc
    r*q+c*p <= r*max p q+c*max p q := Nat.add_le_add h1 h2
    _ = (r+c)*max p q := (Nat.add_mul r c (max p q)).symm
    _ <= (2*beta)*max p q := Nat.mul_le_mul_right (max p q) h

-- Strictly more allowed mass than leakage forces active mass.
theorem positiveActive (allowed active leakage bound : Nat)
    (hMass : allowed = active + leakage) (hLeak : leakage <= bound)
    (hCert : bound < allowed) : 0 < active := by omega

-- A majority atom remains the unique majority in a large nested subset,
-- if the total mass of all other atoms in the initial cell is small.
theorem stableDominant (initial sub atom other loss beta : Nat)
    (hInitial : initial = atom + other)
    (hOther : other <= 2*beta)
    (hLoss : initial <= sub+loss)
    (hLossBound : loss <= 3*beta)
    (hMargin : 16*beta < initial) : 2*other < sub := by omega

-- A certified nested cover with contamination eps can lose at most the
-- old contamination and the new approximation error at one refinement.
theorem nestedLoss (old new active eps eta : Nat)
    (hActive : old <= active+eps) (hApprox : active <= new+eta) :
    old <= new+eps+eta := by omega

-- For two pure sets of different atoms, a separating tight cut splits
-- their union into the two sets, so its smaller side is positive.
theorem separatedPure (a b threshold : Nat)
    (ha : threshold < a) (hb : threshold < b) : threshold < min a b := by
  exact Nat.lt_min.mpr ⟨ha,hb⟩

#print axioms rectangleLeakage
#print axioms positiveActive
#print axioms stableDominant
#print axioms nestedLoss
#print axioms separatedPure

end DyadicPurity69
