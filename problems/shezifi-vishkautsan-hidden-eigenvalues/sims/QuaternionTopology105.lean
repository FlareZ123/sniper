import Std

namespace QuaternionTopology105

-- The Chern numbers are expressed in units of the helicity line.
-- The helicity line has absolute Chern number 2; δ is orientation,
-- x and y record whether the two extreme degeneracy pairs are enclosed.
def orientation (p : Bool) : Int := if p then 1 else -1
def indicator (b : Bool) : Int := if b then 1 else 0
def cLow (p x : Bool) : Int := - orientation p * indicator x
def cHigh (p y : Bool) : Int := orientation p * indicator y
def cMid (p x y : Bool) : Int := - cLow p x - cHigh p y
def compulsory (p x y : Bool) : Int :=
  2 * (Int.ofNat (cLow p x - 1).natAbs) + 2 * (Int.ofNat (cHigh p y - 1).natAbs)

theorem compulsoryFormula (p x y : Bool) :
    compulsory p x y = 4 + 2 * orientation p * (indicator x - indicator y) := by
  cases p <;> cases x <;> cases y <;> decide

theorem compulsoryBounds (p x y : Bool) :
    2 <= compulsory p x y ∧ compulsory p x y <= 6 := by
  cases p <;> cases x <;> cases y <;> decide

theorem phaseBound (p x y : Bool) (lo mid hi : Int)
    (hl : 2 * (Int.ofNat (cLow p x - 1).natAbs) <= lo)
    (hh : 2 * (Int.ofNat (cHigh p y - 1).natAbs) <= hi)
    (hall : lo + mid + hi <= 30) :
    mid <= 26 - 2 * orientation p * (indicator x - indicator y) := by
  have h := compulsoryFormula p x y
  unfold compulsory at h
  omega

theorem uniformBound (p x y : Bool) (lo mid hi : Int)
    (hl : 2 * (Int.ofNat (cLow p x - 1).natAbs) <= lo)
    (hh : 2 * (Int.ofNat (cHigh p y - 1).natAbs) <= hi)
    (hall : lo + mid + hi <= 30) : mid <= 28 := by
  have h := (compulsoryBounds p x y).1
  unfold compulsory at h
  omega

theorem transposePhase (p x y : Bool) :
    30 - compulsory (!p) x y = 26 + 2 * orientation p * (indicator x - indicator y) := by
  cases p <;> cases x <;> cases y <;> decide

-- Signed zero counts in antipodal pairs: both members have the same
-- local index. This checks only the arithmetic, not the bundle theorem.
theorem pairParity (nplus nminus signed : Int)
    (h : 2*nplus - 2*nminus = signed) :
    (2*nplus + 2*nminus) % 4 = signed % 4 := by omega

end QuaternionTopology105
#print axioms QuaternionTopology105.compulsoryFormula
#print axioms QuaternionTopology105.compulsoryBounds
#print axioms QuaternionTopology105.phaseBound
#print axioms QuaternionTopology105.uniformBound
#print axioms QuaternionTopology105.transposePhase
#print axioms QuaternionTopology105.pairParity
