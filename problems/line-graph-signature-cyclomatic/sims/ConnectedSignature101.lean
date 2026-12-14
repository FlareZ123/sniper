import Std
namespace ConnectedSignature101

-- The bridge response case split (real quadratic-form classification in prose).
theorem bridgeBudget (etaA etaB w : Nat) (delta : Int)
    (hw : 1 ≤ w) (hmax : delta ≤ 2)
    (h00 : etaA+etaB=0 → delta ≤ -1)
    (hsmall : etaA+etaB ≤ 2 → delta ≤ 0)
    (hmedium : etaA+etaB ≤ 4 → delta ≤ 1) :
    2*delta ≤ (etaA : Int)+etaB+w-2 := by
  by_cases h : etaA+etaB=0
  · have := h00 h; omega
  by_cases h : etaA+etaB ≤ 2
  · have := hsmall h; omega
  by_cases h : etaA+etaB ≤ 4
  · have := hmedium h; omega
  omega

-- Weight-two bridges need only the weaker low-slack response bound.
theorem heavyBridgeBudget (etaA etaB w : Nat) (delta : Int)
    (hw : 2 ≤ w) (hmax : delta ≤ 2)
    (hsmall : etaA+etaB ≤ 2 → delta ≤ 0)
    (hmedium : etaA+etaB = 3 → delta ≤ 1) :
    2*delta ≤ (etaA : Int)+etaB+w-2 := by
  by_cases h : etaA+etaB ≤ 2
  · have := hsmall h; omega
  by_cases h : etaA+etaB=3
  · have := hmedium h; omega
  omega

theorem bridgeScore (mA mB w : Nat) (sA sB s etaA etaB : Int)
    (ha : etaA = (mA : Int)+2-2*sA)
    (hb : etaB = (mB : Int)+2-2*sB)
    (h : 2*(s-sA-sB) ≤ etaA+etaB+w-2) :
    2*s ≤ (mA : Int)+mB+w+2 := by omega

-- Pendant path elimination: m adds 1+w and t components remain after
-- deleting the attachment vertex. Weighted degree d >= t and d+w <= 3.
theorem pendantPath (m d t w : Nat) (s : Int)
    (hw : 1 ≤ w) (ht : t ≤ d) (hd : d+w ≤ 3)
    (hs : 2*s ≤ (m : Int)-d+2*t+2) :
    2*s ≤ (m : Int)+1+w+2 := by omega

-- Noncut deletion of a marked vertex or a vertex with weighted degree >=2.
theorem noncut (m d : Nat) (k : Int) (s : Int)
    (hk : k=0 ∨ k=1) (h : 2 ≤ (d : Int)+2*k)
    (hs : 2*s ≤ (m : Int)-d+4-2*k) :
    2*s ≤ (m : Int)+2 := by omega

theorem evenLeaf (m : Nat) (s s' : Int) (h : m%2=0)
    (hs : s ≤ s'+1) (h' : 2*s' ≤ (m : Int)+1) :
    2*s ≤ (m : Int)+2 := by omega

-- A central tree consists of unit leaf branches and two-leaf cherries.
-- c0 and c1 count unmarked and marked cherry roots, k marks the center.
def signI (x : Int) : Int := if 0 < x then 1 else if x < 0 then -1 else 0

theorem centralTree (l c0 c1 k : Int)
    (hl : 0 ≤ l) (hc0 : 0 ≤ c0) (hc1 : 0 ≤ c1)
    (h : l+c0+c1 ≤ 3) (hk : k=0 ∨ k=1) :
    2*(l+c0+2*c1+signI (1+2*k-l+c0-c1)-k) ≤
      l+3*(c0+c1)+2 := by
  unfold signI
  split <;> (try split) <;> omega

-- Each quotient-component connection uses >=2 cancelled physical edges.
-- Delta counts physical multiplicity minus the absolute signed multiplicity.
theorem loopConclusion (b n L mPhys mEff C kLoop : Nat) (D : Int)
    (hb : b=n+L) (hdegree : 3*n=2*mPhys+L)
    (hcancel : mEff+2*(C-1) ≤ mPhys) (hc : 1 ≤ C)
    (h : 4*(n : Int)-2*mEff-4*C+4*kLoop ≤ 4*D) :
    (b : Int) ≤ 4*D+4 := by omega

#print axioms bridgeBudget
#print axioms heavyBridgeBudget
#print axioms bridgeScore
#print axioms pendantPath
#print axioms noncut
#print axioms evenLeaf
#print axioms centralTree
#print axioms loopConclusion
end ConnectedSignature101
