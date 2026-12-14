import Std

set_option autoImplicit false
namespace OlsonStability74

-- Quantitative span potential: the total cost of the middle terms is at most
-- the baseline t plus the slack, after dividing the p fibers by p.
theorem middleBudget (p t slack c : Nat) (hp : 0 < p)
    (h : p*c <= p*(t+slack)) : c <= t+slack := by
  by_cases hlt : t+slack < c
  . have hm := Nat.mul_lt_mul_of_pos_left hlt hp
    omega
  . omega

-- When t is small, p short blocks of weight at most slack+1 cannot
-- conceal a nonzero n-step torsion shift. The input w is their total weight.
theorem torsionSmall (p n t slack w span : Nat)
    (_hp : 5 <= p) (hn : p*p <= n) (hs : slack+3 <= p)
    (ht : t <= slack) (hw : w <= p*(slack+1))
    (hspan : span <= t+slack) : w+span < n := by
  have h1 : slack+1+2 <= p := by omega
  have hm := Nat.mul_le_mul_left p h1
  rw [Nat.mul_add] at hm
  have h2 : p*2 = 2*p := by omega
  omega

-- For t>slack the total weight excess above unit weights is <= slack,
-- so a p-occurrence block weighs <= p+slack.
theorem torsionLarge (p n r slack w span : Nat)
    (_hp : 5 <= p) (hn : p*p <= n) (hs : slack+3 <= p)
    (hr : r+p <= p*p) (hw : w <= p+slack)
    (hspan : span+2*p <= r+2+slack) : w+span < n := by omega

-- Low, middle and high sorted blocks. Difference of tail masses plus
-- the middle mass bounds t*m + the total absolute deviation from m.
theorem medianBudget (t m dev slack span : Nat)
    (hm : 1 <= m) (h1 : t*m+dev <= span)
    (h2 : span <= t+slack) : t*(m-1)+dev <= slack := by
  have hEq : m = (m-1)+1 := by omega
  conv at h1 => lhs; lhs; rhs; rw [hEq]
  rw [Nat.mul_add, Nat.mul_one] at h1
  omega

-- If the sorted low reserve is restricted to at most one element of each
-- of k unequal-transverse pairs, it saves k*m on both endpoint witnesses.
theorem pairSavings (t m dev slack k : Nat) (hm : 1 <= m)
    (h : t*m+dev+2*k*m <= t+slack) :
    t*(m-1)+dev+2*k*m <= slack := by
  have hEq : m = (m-1)+1 := by omega
  have htm : t*m = t*(m-1)+t := by
    conv => lhs; rhs; rw [hEq]
    rw [Nat.mul_add, Nat.mul_one]
  omega

-- Reserve capacity for the first number of pairs beyond the slack budget.
theorem reserveCapacity (p slack dev a rem k : Nat)
    (hp : 5 <= p) (hs : slack+3 <= p) (ha : a <= dev)
    (hr : rem+dev <= slack) (hk : 2*k <= rem+2) :
    2*k+a <= p-1 := by omega

-- If no more than rem unequal-pair exceptions can be retained, and dev
-- terms have off-median weights, the dominant exact class is large.
theorem concentration (r slack dev rem med maj : Nat)
    (h1 : dev+rem <= slack) (h2 : r <= med+dev)
    (h3 : med <= maj+rem) : r <= maj+slack := by omega

theorem capContradiction (p r slack maj : Nat)
    (hp : 5 <= p) (hs : slack+3 <= p)
    (hr : 2*p-1 <= r) (hc : r <= maj+slack) : p-1 < maj := by omega

-- Multiple uncovered gaps have small total uncovered mass once the
-- generator interval exceeds p(p-2)+2. Peng coverage then forbids them.
theorem twoGapMass (p m d e r hole : Nat)
    (hp : 5 <= p) (hd : d <= p-2)
    (hr : r+p <= p*p) (hm : p*p+2 < m+2*p)
    (hh : hole+m+p+e <= r+2+d) : hole < p := by omega

-- Small capped remainder: add horizontal copies to reach 2p-1, and the
-- projected missing fiber is still too short to cover all p positions.
theorem smallCapped (p r slack D k : Nat)
    (hp : 5 <= p) (hs : slack+3 <= p) (hD : 1 <= D)
    (hr : r+2 <= 2*p) (h : D+2*p <= r+3+slack)
    (hk : r+k = 2*p-1) : 1 <= k /\ k <= p-1 /\ D+k < p := by omega

-- Returned block with r0=p-2-kappa. The fixed remainder majority is
-- independent of kappa, which forces every block to the same direction.
theorem commonLine (p d slack kappa eta r0 s : Nat)
    (hp : 5 <= p) (hd : 3*d <= p) (hs : slack+1 <= d)
    (h0 : r0+kappa+2 = p) (hEta : kappa+eta = slack)
    (hOut : s <= eta) : r0 < 2*(r0-s) := by omega

-- Every short witness for excess > kappa fits in an embedded P of size
-- r0+1, under p>=3d. No finite enumeration is required.
theorem shortWitnessFits (p d slack kappa r0 : Nat)
    (_hp : 5 <= p) (hd : 3*d <= p) (hs : slack+1 <= d)
    (hk : kappa <= slack) (h0 : r0+kappa+2 = p) :
    2*(kappa+1) <= r0+1 := by omega

-- The exact upper gap is a multiple of p. If it is not attained,
-- its next possible value is already shorter than the shrunken interval.
theorem gapJump (p A eta k M : Nat) (_hp : 5 <= p)
    (he : eta+3 <= p) (hA : A+2 = p*M)
    (hLe : p*k <= A+2) (hNe : Not (p*k = A+2)) :
    p*k+eta < A+1 := by
  have hlt : p*k < p*M := by omega
  have hk : k < M := by
    by_cases h : k < M
    . exact h
    . have hge : M <= k := by omega
      have hm := Nat.mul_le_mul_left p hge
      omega
  have hm := Nat.mul_le_mul_left p (show k+1 <= M by omega)
  rw [Nat.mul_add, Nat.mul_one] at hm
  omega

-- Coordinate uniqueness in a small rectangle: congruence modulo p and
-- an interval of possible differences of length <p imply equality.
theorem rectCoordinate (p x y a k : Int)
    (hp : 0 < p) (_ha : 0 <= a) (h2 : 2*a < p)
    (hx : -a <= x) (hx' : x <= a)
    (hy : -a <= y) (hy' : y <= a)
    (hmod : x-y = p*k) : x = y := by
  by_cases hk : k = 0
  . simp [hk] at hmod
    omega
  . by_cases hkpos : 0 < k
    . have hm := Int.mul_le_mul_of_nonneg_left (show 1 <= k by omega) (show 0 <= p by omega)
      rw [Int.mul_one] at hm
      omega
    . have hm := Int.mul_le_mul_of_nonneg_left (show k <= -1 by omega) (show 0 <= p by omega)
      rw [Int.mul_neg, Int.mul_one] at hm
      omega

-- Under the gap/weight budgets the two coordinate deficits are nonnegative,
-- and the exact missing rectangle has side lengths one plus remaining deletions.
theorem remainingDeletions (eta a sx sy dg dh : Nat)
    (hx : sx <= eta) (hy : sy <= a)
    (hdg : dg = eta-sx) (hdh : dh = a-sy) :
    dg+sx = eta /\ dh+sy = a /\ 1 <= dg+1 /\ 1 <= dh+1 := by omega

-- Expand the two pure intervals and mixed exceptions. The cost of the
-- elementary merge/deletion operations equals the total length deficit.
theorem operationCount (L ext pureMixedExpanded dg dh merges d : Nat)
    (hLen : L+d = ext+1) (hMerge : L+merges = pureMixedExpanded)
    (hDel : pureMixedExpanded+dg+dh = ext) : merges+dg+dh+1 = d := by omega

#print axioms middleBudget
#print axioms torsionSmall
#print axioms torsionLarge
#print axioms medianBudget
#print axioms pairSavings
#print axioms reserveCapacity
#print axioms concentration
#print axioms capContradiction
#print axioms twoGapMass
#print axioms smallCapped
#print axioms commonLine
#print axioms shortWitnessFits
#print axioms gapJump
#print axioms rectCoordinate
#print axioms remainingDeletions
#print axioms operationCount
end OlsonStability74
