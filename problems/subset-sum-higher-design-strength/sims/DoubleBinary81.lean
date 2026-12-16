import Std
namespace DoubleBinary81

-- The two pair-type numerator identities after clearing denominators.
theorem pairZero (z : Int) :
    -(z^3)*(1-z)^2-z^4*(1-z)= -(z^3)*(1-z) := by grind

theorem pairOne (z : Int) :
    z^2*(1+z+z^2)*(1-z)^2+z^5*(1-z)=z^2*(1-z) := by grind

theorem pairSignZero (z : Int) :
    1+z^2-(1+z)^2= -2*z := by grind

theorem pairSignOne (z : Int) :
    1+z^2+(1+z)^2=2*(1+z+z^2) := by grind

-- Positive binomial coefficients, using Pascal's recursion in core Lean.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choosePos (n k : Nat) (hk : k ≤ n) : 0 < choose n k := by
  induction n generalizing k with
  | zero =>
    have he : k=0 := by omega
    subst k
    decide
  | succ n ih =>
    cases k with
    | zero => simp [choose]
    | succ k => simp only [choose]; have hp := ih k (by omega); omega

-- The coefficient of (1-z)(1-z^2)^r cannot vanish within its support.
def coeff (r d : Nat) : Int :=
  (-1 : Int)^(d/2+d%2) * Int.ofNat (choose r (d/2))

theorem coeffNe (r d : Nat) (hd : d ≤ 2*r+1) : coeff r d ≠ 0 := by
  have h : d/2 ≤ r := by omega
  have hp := choosePos r (d/2) h
  have hn : (Int.ofNat (choose r (d/2))) ≠ 0 := Int.ofNat_ne_zero.mpr (Nat.ne_of_gt hp)
  have hm : ((-1 : Int)^(d/2+d%2)) ≠ 0 := by
    exact Int.pow_ne_zero (by decide)
  exact Int.mul_ne_zero hm hn

-- Both pair-difference ranges cover precisely the nonempty 1-design cases.
theorem zeroSumRange (m k : Nat) (hm : 4 ≤ m) (hk : 3 ≤ k) (hmax : k ≤ 2*m-4) :
    k-3 ≤ 2*(m-4)+1 := by omega

theorem aSumRange (m k : Nat) (hm : 4 ≤ m) (hk : 2 ≤ k) (hmax : k ≤ 2*m-5) :
    k-2 ≤ 2*(m-4)+1 := by omega

theorem exceptionalSingletonRange (m k : Nat) (hm : 4 ≤ m) (hk : 2 ≤ k) (hmax : k ≤ 2*m-4) :
    k-1 ≤ 2*(m-3)+1 ∧ k-2 ≤ 2*(m-3)+1 := by omega

-- The disjoint-pair extensions use no more than the available quotient cosets.
theorem oddExtension (m k : Nat) (hm : 4 ≤ m) (hk : 3 ≤ k) (hmax : k ≤ m-1) :
    (k-3)/2 ≤ m-4 := by omega

theorem evenExtension (m k : Nat) (hm : 8 ≤ m) (hk : 4 ≤ k) (hmax : k ≤ m-1) :
    (k-4)/2 ≤ m-5 := by omega

#print axioms pairZero
#print axioms pairOne
#print axioms pairSignZero
#print axioms pairSignOne
#print axioms choosePos
#print axioms coeffNe
#print axioms zeroSumRange
#print axioms aSumRange
#print axioms exceptionalSingletonRange
#print axioms oddExtension
#print axioms evenExtension
end DoubleBinary81
