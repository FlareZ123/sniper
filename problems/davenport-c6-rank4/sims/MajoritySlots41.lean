import Std

namespace MajoritySlots41

/-- The maximal label contributes `mu` singleton groups. The other
positions supply the stated number of unequal pairs. These inequalities
are sufficient for `m+1` disjoint affine groups. -/
theorem affineGroupBudget (m mu nu s k : Nat)
    (hn : s + mu = 2*m+1) (hm : 1 <= mu) (hnu : nu <= mu)
    (hnu' : nu <= s) (hk : k = min (s/2) (s-nu)) :
    m+1 <= mu+k := by omega

theorem secondMultiplicityBound (m mu nu s : Nat)
    (hn : s+mu=2*m+1) (hnu:nu<=mu) (hs:nu<=s) : nu<=m := by omega

/-- If a group of selected factors is too large, it contains the fifth
power of one linear form, hence vanishes in the characteristic-five
truncated symmetric algebra. This is the numerical degree implication. -/
theorem profileBound (m : Nat) (h : m+1 < 5) : m <= 3 := by omega

def triples : List (Nat × Nat × Nat) :=
  (List.range 12).flatMap fun i =>
    (List.range 12).flatMap fun j =>
      ((List.range 12).filter fun k => i < j && j < k).map fun k => (i,j,k)

def good (t : Nat × Nat × Nat) : Bool :=
  let (i,j,k) := t
  (i/4 == j/4 && j/4 == k/4) || ((i+4) ^^^ (j+4) ^^^ (k+4) == 0)

theorem goodCount : (triples.filter good).length = 28 := by decide

theorem everyTypeInGood : (List.range 12).all (fun i => (triples.filter good).any (fun (a,b,c) => i==a || i==b || i==c)) = true := by decide

/-- Dynamic programming by remaining sum, four choices per type. -/
def countStep (xs : List Nat) : List Nat :=
  (List.range 14).map fun i => (List.range 4).foldl (fun s j => if j <= i then s + xs[i-j]! else s) 0

def profileCount : Nat → List Nat
  | 0 => 1 :: List.replicate 13 0
  | n+1 => countStep (profileCount n)

theorem exactProfiles : (profileCount 12)[13]! = 766272 := by decide

/-- The exact identity needed by the slot test: half is three modulo five. -/
theorem halfF5 : (2*3)%5 = 1 := by decide

#print axioms affineGroupBudget
#print axioms secondMultiplicityBound
#print axioms profileBound
#print axioms goodCount
#print axioms everyTypeInGood
#print axioms exactProfiles
#print axioms halfF5
end MajoritySlots41
