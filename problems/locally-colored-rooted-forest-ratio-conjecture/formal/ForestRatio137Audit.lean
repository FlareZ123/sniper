import Std
structure Frac where
  num : Nat
  den : Nat
def lt (a b : Frac) : Prop := a.num * b.den < b.num * a.den
def pos (a : Frac) : Prop := lt ⟨0,1⟩ a
def leftCoefficients : List Frac := [⟨119,400⟩,⟨27,112⟩,⟨28139,151200⟩,⟨10877,81000⟩,⟨149363,1701000⟩,⟨14453,291600⟩,⟨285973,12247200⟩,⟨18613,1312200⟩]
def middleCoefficients : List Frac := [⟨18613,1312200⟩,⟨184409,36741600⟩,⟨237029,18370800⟩,⟨1968139,45927000⟩,⟨4643711,45927000⟩,⟨7180631,36741600⟩,⟨6163349,18370800⟩,⟨279941,524880⟩]
def rightCoefficients : List Frac := [⟨279941,524880⟩,⟨4477507,6123600⟩,⟨575513,583200⟩,⟨4464389,3402000⟩,⟨139483,81000⟩,⟨56279,25200⟩,⟨48163,16800⟩,⟨1459,400⟩]
def allPositive (xs : List Frac) : Prop := xs.all (fun a => decide (pos a)) = true
theorem leftBernsteinPositive : allPositive leftCoefficients := by unfold allPositive leftCoefficients pos lt; decide
theorem middleBernsteinPositive : allPositive middleCoefficients := by unfold allPositive middleCoefficients pos lt; decide
theorem rightBernsteinPositive : allPositive rightCoefficients := by unfold allPositive rightCoefficients pos lt; decide
theorem forestLowerSumAtOne64 : lt ⟨203,200⟩ ⟨8523943,8388608⟩ := by unfold lt; decide
#print axioms leftBernsteinPositive
#print axioms middleBernsteinPositive
#print axioms rightBernsteinPositive
#print axioms forestLowerSumAtOne64
