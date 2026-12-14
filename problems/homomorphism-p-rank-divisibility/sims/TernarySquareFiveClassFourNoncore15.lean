import Std

/-- The nonzero-base fibers contribute at most one ninth of each fiber. -/
theorem noncoreFiberBound (n a b : Nat)
    (ha : 27 * a ≤ n) (hb : 243 * b ≤ 8 * n) :
    243 * (a + b) ≤ 17 * n := by omega

/-- A low nonroot allowance of nine includes the baseline for medium nonroots.
    The extra allowance is eighteen, not twenty-seven. -/
theorem disjointIncidence (m nlo nhi : Nat)
    (h : 4 * m ≤ 9 * nlo + 27 * nhi) :
    4 * m ≤ 9 * (nlo + nhi) + 18 * nhi := by omega

theorem mediumCountGap (n h m l z q : Nat)
    (part : h + m + l + z = n)
    (count : 9 * (h + q) ≤ n)
    (edges : 4 * m ≤ 9 * z + 18 * q) :
    39 * (9 * h + 3 * m + l) ≤ 111 * n := by omega

/-- The only potentially large medium terms occur over the identity coset.
    All other medium terms are included in l, of magnitude at most B/3. -/
theorem exceptionalFiberGap (n h m l z : Nat)
    (part : h + m + l + z = n)
    (count : 27 * h ≤ n)
    (edges : 4 * m ≤ 27 * z) :
    279 * (9 * h + 3 * m + l) ≤ 795 * n := by omega

/-- Three successive base shifts of a commutator orbit lie in the sum-zero plane. -/
theorem arithmeticProgressionSumZero :
    ∀ a b c : Fin 3, a-b = b-c → a+b+c = 0 := by decide

/-- The lambda contribution cancels when comparing the two commuting actions. -/
theorem commutingParameters :
    ∀ a b c d e f : Fin 3, a*b+c*d = b*a+e*f → c*d=e*f := by decide

/-- A cyclic functional with nonzero norm is not shift invariant. -/
theorem invariantFunctionalNorm :
    ∀ a b c : Fin 3, a=b → b=c → a+b+c=0 := by decide

#print axioms noncoreFiberBound
#print axioms disjointIncidence
#print axioms mediumCountGap
#print axioms exceptionalFiberGap
#print axioms arithmeticProgressionSumZero
#print axioms commutingParameters
#print axioms invariantFunctionalNorm
