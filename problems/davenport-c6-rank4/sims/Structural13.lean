import Std

/-! Scalar consequences used in the constant-double reduction.
The actual-position and truncated-algebra hypotheses are proved in prose. -/
namespace Davenport13

theorem sixGroupCapacity
    (a b c d e f : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2)
    (hd : d ≤ 2) (he : e ≤ 2) (hf : f ≤ 2)
    (hs : a+b+c+d+e+f = 13) : False := by
  omega

theorem fourGroupUnsaturated
    (a b c d m : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2) (hd : d ≤ 2)
    (hnot : ¬ (a = 2 ∧ b = 2 ∧ c = 2 ∧ d = 2))
    (hs : a+b+c+d+m = 13) : 6 ≤ m := by
  omega

theorem signedCircuitThreshold
    (t a b c d : Nat) (ht : 1 ≤ t)
    (ha : a ≤ 2*t) (hb : b ≤ 2*t)
    (hc : c ≤ 2*t) (hd : d ≤ 2*t)
    (hs : 7*t ≤ a+b+c+d) :
    t ≤ a ∧ t ≤ b ∧ t ≤ c ∧ t ≤ d ∧
    ¬ (a = t ∧ b = t) ∧ ¬ (a = t ∧ c = t) ∧
    ¬ (a = t ∧ d = t) ∧ ¬ (b = t ∧ c = t) ∧
    ¬ (b = t ∧ d = t) ∧ ¬ (c = t ∧ d = t) := by
  omega

theorem signedCircuitRemainingMass
    (t n m : Nat) (ht : 1 ≤ t)
    (hn : n + 1 ≤ 7*t) (hs : n+m = 8*t+5) :
    t+6 ≤ m := by
  omega

#print axioms sixGroupCapacity
#print axioms fourGroupUnsaturated
#print axioms signedCircuitThreshold
#print axioms signedCircuitRemainingMass



/-! Independent literal support-gap checks for the unflipped deficit orbits. -/
def binaryPairParity (w g : Nat) : Nat :=
  ((w % 2)*(g % 2) + ((w/2) % 2)*((g/2) % 2) +
   ((w/4) % 2)*((g/4) % 2) + ((w/8) % 2)*((g/8) % 2)) % 2

def deficitGap (profile : List Int) (w : Nat) : Int :=
  ((List.range 12).map fun i =>
    if binaryPairParity w (i+4) = 1 then 1 - 2*profile[i]! else 0).sum

def oneExteriorProfile : List Int := [-1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]

theorem oneExteriorGaps :
    (List.range 16).map (deficitGap oneExteriorProfile) =
      [0, 2, 2, 2, 2, 4, 4, 4, 0, 2, 2, 2, 10, 4, 4, 4] := by
  decide

theorem oneExteriorEqualityWords :
    (List.range 16).filter (fun w => deficitGap oneExteriorProfile w == 0) =
      [0, 8] := by
  decide

#print axioms oneExteriorGaps
#print axioms oneExteriorEqualityWords

def sameRowExteriorsProfile : List Int := [-1, -1, 0, 1, 0, 0, 0, 0, 1, 1, 1, 1]

theorem sameRowExteriorsGaps :
    (List.range 16).map (deficitGap sameRowExteriorsProfile) =
      [0, 2, 0, 4, 2, 4, 6, 2, 0, 2, 0, 4, 10, 4, 6, 2] := by
  decide

theorem sameRowExteriorsEqualityWords :
    (List.range 16).filter (fun w => deficitGap sameRowExteriorsProfile w == 0) =
      [0, 2, 8, 10] := by
  decide

#print axioms sameRowExteriorsGaps
#print axioms sameRowExteriorsEqualityWords

def crossRowExteriorsProfile : List Int := [-1, 0, 0, 1, -1, 0, 0, 1, 1, 1, 1, 0]

theorem crossRowExteriorsGaps :
    (List.range 16).map (deficitGap crossRowExteriorsProfile) =
      [0, 0, 0, 2, 2, 2, 2, 4, 2, 2, 2, 4, 8, 8, 8, 2] := by
  decide

theorem crossRowExteriorsEqualityWords :
    (List.range 16).filter (fun w => deficitGap crossRowExteriorsProfile w == 0) =
      [0, 1, 2] := by
  decide

#print axioms crossRowExteriorsGaps
#print axioms crossRowExteriorsEqualityWords

def rankFourOrbitTwoProfile : List Int := [-1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0]

theorem rankFourOrbitTwoGaps :
    (List.range 16).map (deficitGap rankFourOrbitTwoProfile) =
      [0, 2, 2, 2, 4, 6, 6, 6, 6, 0, 0, 0, 2, 4, 4, 4] := by
  decide

theorem rankFourOrbitTwoEqualityWords :
    (List.range 16).filter (fun w => deficitGap rankFourOrbitTwoProfile w == 0) =
      [0, 9, 10, 11] := by
  decide

#print axioms rankFourOrbitTwoGaps
#print axioms rankFourOrbitTwoEqualityWords

def rankFourOrbitThreeProfile : List Int := [-1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0]

theorem rankFourOrbitThreeGaps :
    (List.range 16).map (deficitGap rankFourOrbitThreeProfile) =
      [0, 0, 2, 0, 2, 6, 4, 6, 6, 2, 0, 2, 4, 4, 6, 4] := by
  decide

theorem rankFourOrbitThreeEqualityWords :
    (List.range 16).filter (fun w => deficitGap rankFourOrbitThreeProfile w == 0) =
      [0, 1, 3, 10] := by
  decide

#print axioms rankFourOrbitThreeGaps
#print axioms rankFourOrbitThreeEqualityWords

end Davenport13
