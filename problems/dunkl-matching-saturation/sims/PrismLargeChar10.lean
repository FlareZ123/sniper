import Std
namespace PrismLargeChar10
/-- Multiplicity of the weight j in the ordinary SL2 simple character of
highest weight n. Weight parity and the interval are the entire test. -/
def weight (n : Nat) (j : Int) : Nat :=
  if -(n:Int) ≤ j ∧ j ≤ (n:Int) ∧ ((n:Int)-j)%2=0 then 1 else 0
theorem trivialCharacterExtractor (n : Nat) :
    weight n 0 = weight n 2 + (if n=0 then 1 else 0) := by
  by_cases hn : n=0
  · subst n
    decide
  · by_cases hp : (n:Int)%2=0
    · have h2 : (2:Int) ≤ (n:Int) := by omega
      have hpar2 : ((n:Int)-2)%2=0 := by omega
      have h0 : -(n:Int) ≤ 0 := by omega
      have h02 : 0 ≤ (n:Int) := by omega
      have hl2 : -(n:Int) ≤ 2 := by omega
      simp [weight,hn,hp,h2,hpar2,h0,h02,hl2]
    · simp [weight,hn,hp]
#print axioms trivialCharacterExtractor
end PrismLargeChar10
