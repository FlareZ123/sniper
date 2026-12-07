import Std

namespace BoundaryUncertainty

-- A partition disagreement changes by at most two between consecutive
-- cuts in the union of the two boundary sets. At a first crossing, the
-- chosen hybrid can thus be fixed in the two allowed adjacent levels.
theorem firstCrossing (k hBefore h : Nat)
    (hb : k + 3 < hBefore) (hh : h <= k + 3)
    (step : hBefore <= h + 2) : k + 2 <= h ∧ h <= k + 3 := by
  omega

-- Exact arithmetic of the complementary hybrid, allowing one inserted
-- boundary to increase or decrease total median disagreement.
theorem complementaryHybrid (k p q h j : Int)
    (hp : p <= k) (hq : k + 4 < q)
    (hh1 : k + 2 <= h) (hh2 : h <= k + 3)
    (hd1 : p + q - 1 <= h + j) (hd2 : h + j <= p + q + 1) :
    p < j ∧ j < q := by omega

-- Scaling rational masses to integers: if each unfixed configuration
-- has >= k+1 disagreements and each fixed configuration >= k+2,
-- their lower bound exceeds the permitted mean <= k + E.
theorem needLow (kMass den fixedMass error : Int)
    (hd : 0 < den) (he : error <= fixedMass) :
    kMass + den + fixedMass > kMass + error := by omega

-- Use den for the common denominator and kFixed for k*fixedMass.
-- At termination (k+2)f <= mu+E <= mu+f implies (k+1)f <= mu.
theorem capCharge (kFixed f E mu : Int)
    (he : E <= f) (hm : kFixed + 2*f <= mu + E) :
    kFixed + f <= mu := by omega

-- Signed changed-interval interpolation: preserving the first added
-- count and last removed count in a bin gives one-sided discrepancy
-- at most the combined bin variation. No monotonicity of A-Z needed.
theorem signedBin (As Ar Zr Zt newA newZ Hs Ht w : Int)
    (ha : newA <= As) (hz : Zt <= newZ)
    (hmon1 : Zt <= Zr) (hmon2 : Ar <= As)
    (hvar : As - Ar + (Zr - Zt) <= Hs - Ht)
    (hw : Hs - Ht < w) : newA - newZ < Ar - Zr + w := by omega

-- Extra support multiplicity controls the number of fractional chunks
-- and configurations that remain after preserving 2m global moments.
theorem supportBound (m q f s : Nat)
    (hf : f <= q) (hs : 2*f <= s) (h : q-f+s <= q+2*m) :
    f <= 2*m ∧ s <= 4*m := by omega

theorem atomBound (j b F : Nat)
    (hb : b <= j) (hF : F = j+b) : F <= 2*j := by omega

-- The two intermediate real-u bands use quadratic convexity. Check
-- their rational endpoint inequalities without floating point.
-- a_1=37/42; a_2=487/900. For u=19/2, 12, 17:
theorem bandEndpoints :
    37*19*19 + 99*168 <= 19*19*84 ∧
    37*12*12 + 99*42 <= 19*12*42 ∧
    487*12*12 + 146*900 <= 19*12*900 ∧
    487*17*17 + 146*900 <= 19*17*900 ∧
    81*480 <= 4*99*99 ∧ 81*1040 <= 4*146*146 ∧
    53*8 <= 25*17 := by decide

end BoundaryUncertainty

#print axioms BoundaryUncertainty.firstCrossing
#print axioms BoundaryUncertainty.complementaryHybrid
#print axioms BoundaryUncertainty.needLow
#print axioms BoundaryUncertainty.capCharge
#print axioms BoundaryUncertainty.signedBin
#print axioms BoundaryUncertainty.supportBound
#print axioms BoundaryUncertainty.atomBound
#print axioms BoundaryUncertainty.bandEndpoints
