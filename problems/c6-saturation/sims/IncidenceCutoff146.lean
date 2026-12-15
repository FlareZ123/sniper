import Std

namespace IncidenceCutoff146

-- All branch charges are scaled by eight in the first discharge.
theorem nonleafA (d s : Int) (hd : 3 ≤ d) (hs : 1 ≤ s) (_hds : s ≤ d)
    (hc : 4 ≤ d ∨ 2 ≤ s) : s ≤ 3*d+5*s-16 := by omega

theorem leafA (d s : Int) (hd : 3 ≤ d) (hs : 1 ≤ s) (_hds : s ≤ d)
    (hc : 4 ≤ d ∨ 2 ≤ s) : s ≤ 6*d+18*s-40 := by omega

theorem Blarge (d s : Int) (hd : 4 ≤ d) (_hs : 0 ≤ s) (hds : s ≤ d) :
    s ≤ 8*(d-3) ∧ 1 ≤ 8*(d-3) := by omega

theorem BnoHighTwo (d s : Int) (hd : 3 ≤ d) (_hs : 0 ≤ s) (hds : s ≤ d-1) :
    s ≤ 8*d-22 ∧ 1 ≤ 8*d-22 := by omega

theorem incidence (J f k h L : Int)
    (hD : 48*h - 2*L - 3 ≤ 8*(J-1+f+5*h+5*k)) :
    8*h ≤ 8*(J-1+f+5*k)+2*L+3 := by omega

theorem branches (J f k h b : Int)
    (hD : b-h-k-1 ≤ 6*(J-1+f+5*h+5*k)) :
    b ≤ 31*h+31*k+6*f+6*J-5 := by omega

def T : Nat := 48
def F : Nat := 1+T+T*(T-1)^4
def M : Nat := 1+(T-1)^3
def K (t : Nat) : Nat := 2*F+146+5*M+2*t
-- The numerator is positive even for J=0, so no truncated subtraction occurs.
def hBound (J t : Nat) : Nat := (8*(J+F+5*K t)+2*(73+t)+3-8)/8
def bBound (J t : Nat) : Nat := 31*hBound J t+31*K t+6*F+6*J-5
def C (J t : Nat) : Nat := max F (9*bBound J t+2*J+228+3*t)
def L2 (J : Nat) : Nat := C (J+40) (J+9)+(J+23)*C (J+2) 1
def B (J : Nat) : Nat := C (J+40) (J+9)+(J+23)*L2 (J+2)

theorem constants : F = 234224737 ∧ M = 103824 ∧ K 0 = 468968740 := by decide

theorem minimal : hBound 1 0 = 2579068455 ∧ bBound 1 0 = 95894501468 ∧
    C 1 0 = 863050513442 ∧ (C 1 0+1)/3 = 287683504481 := by decide

theorem eventual : C 44 13 = 863050572247 ∧ C 46 15 = 863050579898 ∧
    C 8 1 = 863050519138 ∧ L2 6 = 25891515634900 ∧ B 4 = 699933972714547 := by decide

#print axioms nonleafA
#print axioms leafA
#print axioms Blarge
#print axioms BnoHighTwo
#print axioms incidence
#print axioms branches
#print axioms constants
#print axioms minimal
#print axioms eventual
end IncidenceCutoff146
