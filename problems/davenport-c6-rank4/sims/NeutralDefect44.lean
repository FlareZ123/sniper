import Std

namespace NeutralDefect44

def deficit (m M : Nat) : Nat := min m (2*m+1-M)

/-- Removal of an opposite pair reduces the virtual deficit by at least one:
    the largest nonzero multiplicity can decrease by at most one. -/
theorem deleteOpposite (m M M' : Nat) (hm : 1 ≤ m)
    (hM : M ≤ 2*m+1) (hM' : M' ≤ 2*(m-1)+1)
    (hdrop : M ≤ M'+1) :
    deficit (m-1) M' + 1 ≤ deficit m M := by
  unfold deficit
  omega

/-- A positive large fiber of virtual deficit one has exactly one exception
    to its largest nonzero scalar class. -/
theorem largeDefect (m M : Nat) (hm : 2 ≤ m)
    (hM : M ≤ 2*m+1) (hd : deficit m M = 1) : M = 2*m := by
  unfold deficit at hd
  omega

/-- The selected common scalar is largest in a common-dominated fiber. -/
theorem commonDominated (m r M : Nat) (hr : r ≤ m)
    (hM : M = 2*m+1-r) : deficit m M = r := by
  unfold deficit
  omega

/-- Pigeonhole: with p>=11 and at most two lost pairs, one common stock
    has at least three pairs. -/
theorem largeResidualStock (p q a b c d : Nat) (hp : 11 ≤ p)
    (hq : q ≤ 2) (hs : a+b+c+d+q = p) :
    3 ≤ a ∨ 3 ≤ b ∨ 3 ≤ c ∨ 3 ≤ d := by omega

/-- The individual mass cap guarantees enough common pairs outside a chosen
    large stock, expressed without truncated subtraction. -/
theorem outsideStock (p k q qg Mg outside : Nat)
    (hs : Mg+outside+q = p+k) (hc : Mg+qg+2 ≤ p) :
    outside+q ≥ k+2+qg := by omega

/-- At the original p+1 boundary, if all four common stocks are <=2,
    the only arithmetic possibility is p=11,q=4, all stocks 2. -/
theorem smallOriginalStocks (p q a b c d : Nat) (hp : 11 ≤ p)
    (hq : q ≤ 4) (hs : a+b+c+d+q = p+1)
    (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2) (hd : d ≤ 2) :
    p=11 ∧ q=4 ∧ a=2 ∧ b=2 ∧ c=2 ∧ d=2 := by omega

/-- A common-pair pool of p-C leaves exactly 2(k+C+2) bits. -/
theorem retainedBits (p k C N : Nat) (hC : C ≤ p)
    (hN : N = 2*(p+k)+4-2*(p-C)) : N = 2*(k+C+2) := by omega

end NeutralDefect44
#print axioms NeutralDefect44.deleteOpposite
#print axioms NeutralDefect44.largeDefect
#print axioms NeutralDefect44.commonDominated
#print axioms NeutralDefect44.largeResidualStock
#print axioms NeutralDefect44.outsideStock
#print axioms NeutralDefect44.smallOriginalStocks
#print axioms NeutralDefect44.retainedBits
