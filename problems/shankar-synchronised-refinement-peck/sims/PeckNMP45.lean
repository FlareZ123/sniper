import Std
namespace PeckNMP45
def rankTwoWeights : List Nat := [64,64,48,32,20,12,7]
def rankThreeWeights : List Nat := [243,324,324,288,240,192,324,324,288,240,192,243,216,180,144,144,120,96,75,60,36]
def rankSize (weights : List Nat) (l : Nat) : Nat := (weights.map (fun x => x ^ l)).sum
def sourceSize (l : Nat) : Nat := 2 * (64 ^ l - 56 ^ l)
def neighborBound (l : Nat) : Nat := rankSize rankThreeWeights l - 2 * 300 ^ l
theorem exactViolation : neighborBound 15 * rankSize rankTwoWeights 15 < sourceSize 15 * rankSize rankThreeWeights 15 := by decide
#print axioms exactViolation
end PeckNMP45
