import Std

namespace BalancedPair144

def bx (a b : Bool) : Bool := Bool.xor a b
infixl:65 " ^. " => bx

def gamma (e A R S : Bool) : Bool := A ^. R ^. (e && !S)

def xorSum : List Bool → Bool
  | [] => false
  | x :: xs => x ^. xorSum xs

theorem mismatchIdentity : ∀ e A R S T : Bool,
    gamma e A R S = true →
      ((A ^. R ^. (e && T)) && (T ^. S)) = T ^. S := by decide

theorem gammaOneSingleton : ∀ u B a S c : Bool,
    (B ^. (a && S) ^. c = u) ↔ c = u ^. B ^. (a && S) := by decide

theorem gammaOneDouble : ∀ u B a S c : Bool,
    (B ^. (a && S) ^. c = u) ↔ (true ^. B ^. (a && S) ^. !c = u) := by decide

theorem gammaZeroClique : ∀ A R S : Bool,
    gamma true A R S = false ↔ S = !(A ^. R) := by decide

theorem mismatchAtVertex : ∀ d e a c A R S T : Bool,
    let predicted := d ^. (a && S) ^. (c && gamma e A R S)
    let actual := d ^. (a && T) ^. (c && gamma e A R T)
    actual = predicted ^. ((a ^. (e && c)) && (T ^. S)) := by decide

theorem cliqueProfile : ∀ r s h a b : Bool,
    r ^. s = h →
    ((r ^. (h && a)) ^. (s ^. (h && b))) = (h && !(a ^. b)) := by decide

private theorem xorDist : ∀ a b c : Bool,
    ((a && b) ^. (a && c)) = (a && (b ^. c)) := by decide

theorem xorSumAnd (a : Bool) (xs : List Bool) :
    xorSum (xs.map (fun b => a && b)) = (a && xorSum xs) := by
  induction xs with
  | nil => cases a <;> rfl
  | cons b xs ih =>
    simp only [List.map_cons, xorSum, ih]
    exact xorDist a b (xorSum xs)

private theorem cliqueSelf : ∀ a s : Bool,
    (a && s) = (a && !(a ^. s)) := by decide

theorem cliqueDegree (a : Bool) (other : List Bool) :
    xorSum (other.map (fun b => a && b)) = (a && !(xorSum (a::other))) := by
  rw [xorSumAnd]
  exact cliqueSelf a (xorSum other)

-- The outward contour damping has strictly more than one unit of slack
-- after both the entropy term and the squared-odds correction.
theorem dampingSlack (D : Nat) : 6*D+10-3 ≥ 4*D+4 := by omega

#print axioms mismatchIdentity
#print axioms gammaOneSingleton
#print axioms gammaOneDouble
#print axioms gammaZeroClique
#print axioms mismatchAtVertex
#print axioms cliqueProfile
#print axioms xorSumAnd
#print axioms cliqueDegree
#print axioms dampingSlack

end BalancedPair144
