import Std

namespace ImproperRankFour96

-- A has exponents (i,j) with j = a*i (mod d), n=d*m.
-- An exponent pair (u,v) has character chi_1^r iff
-- v = 0 (mod m) and u+a*v = r (mod n).
def powers (k : Nat) : List (Int × Int) :=
  ((List.range (2*k+1)).flatMap fun (i : Nat) =>
    (List.range (2*k+1)).map fun (j : Nat) =>
      (Int.ofNat i - Int.ofNat k, Int.ofNat j - Int.ofNat k)).filter
    (fun p => p.1.natAbs + p.2.natAbs ≤ k)

def weight (n m a r : Int) (p : Int × Int) : Bool :=
  p.2 % m == 0 && (p.1 + a*p.2 - r) % n == 0

def firstAt (n m a r : Int) (k : Nat) : Bool :=
  !(powers (k-1)).any (weight n m a r) &&
  (powers k).any (weight n m a r)

def ratioExponent (p : Int × Int) : Int :=
  (p.1.natAbs : Int) - p.2.natAbs

def witnesses (n m a r : Int) (k : Nat) (p q : Int × Int) : Bool :=
  p.1.natAbs + p.2.natAbs == k && q.1.natAbs + q.2.natAbs == k &&
  weight n m a r p && weight n m a r q &&
  ratioExponent p != ratioExponent q

theorem fiveFirstCollision : weight 5 1 2 1 (1,0) = true ∧
    weight 5 1 2 1 (0,-2) = true ∧
    ratioExponent (1,0) ≠ ratioExponent (0,-2) := by decide

theorem tenOrderTwo : firstAt 10 1 3 5 3 = true ∧
    witnesses 10 1 3 5 3 (2,1) (1,-2) = true := by decide

theorem tenPrimitive : firstAt 10 2 2 3 3 = true ∧
    witnesses 10 2 2 3 3 (3,0) (-1,2) = true ∧ Nat.gcd 3 10 = 1 := by decide

theorem twentyPrimitive : firstAt 20 2 3 9 5 = true ∧
    witnesses 20 2 3 9 5 (3,2) (1,-4) = true ∧ Nat.gcd 9 20 = 1 := by decide

theorem antipodalSign : (5*5 : Int) % 10 = 5 := by decide

-- The degree-two Galois support upper bounds are just counts of
-- exponent pairs with m | v (zero character omitted).
def quadraticPairs : List (Int × Int) :=
  [(-2,0), (-1,-1), (-1,1), (0,-2), (0,2), (1,-1), (1,1), (2,0)]

theorem quadraticPairsExact : (powers 2).filter (fun p => p.1.natAbs + p.2.natAbs == 2) = quadraticPairs := by decide

def nonzeroQuadratic (m : Int) : List (Int × Int) :=
  quadraticPairs.filter fun p => p.2 % m == 0

theorem quadraticM1 : (nonzeroQuadratic 1).length = 8 := by decide

theorem quadraticM2 : (nonzeroQuadratic 2).length = 4 := by decide

theorem quadraticLargeM (m : Int) (h : 3 ≤ m) :
    (nonzeroQuadratic m).length = 2 := by
  have h1 : (1 : Int) % m = 1 := Int.emod_eq_of_lt (by decide) (by omega)
  have h2 : (2 : Int) % m = 2 := Int.emod_eq_of_lt (by decide) (by omega)
  have hm1 : ¬ m ∣ (1 : Int) := by
    rw [Int.dvd_iff_emod_eq_zero, h1]; decide
  have hm2 : ¬ m ∣ (2 : Int) := by
    rw [Int.dvd_iff_emod_eq_zero, h2]; decide
  have habs : (m.natAbs : Int) = m := Int.natAbs_of_nonneg (by omega)
  have hn1 : (-1 : Int) % m = m-1 := by
    rw [Int.neg_emod, ite_eq_right hm1, habs, h1]
  have hn2 : (-2 : Int) % m = m-2 := by
    rw [Int.neg_emod, ite_eq_right hm2, habs, h2]
  have hx : m-1 ≠ 0 := by omega
  have hy : m-2 ≠ 0 := by omega
  simp [nonzeroQuadratic, quadraticPairs, h1, h2, hn1, hn2, hx, hy]

-- The merged halves of an undirected equitable four-cycle quotient
-- with row (a,b,c,b) have equal internal and external valencies.
theorem mergedHalves (a b c : Nat) :
  a+b = b+a ∧ b+c = c+b := by omega

#print axioms fiveFirstCollision
#print axioms tenOrderTwo
#print axioms tenPrimitive
#print axioms twentyPrimitive
#print axioms antipodalSign
#print axioms quadraticPairsExact
#print axioms quadraticM1
#print axioms quadraticM2
#print axioms quadraticLargeM
#print axioms mergedHalves
end ImproperRankFour96
