import Std

/- Scalar arithmetic for the unitary rank-four obstruction.
   The algebraic integer a+b*phi is represented by (a,b), phi^2=phi+1.
   These exact computations do not formalize the representation-theoretic bridges. -/
abbrev GInt := Int × Int

def ga (x y : GInt) : GInt := (x.1+y.1, x.2+y.2)
def gs (x y : GInt) : GInt := (x.1-y.1, x.2-y.2)
def gm (x y : GInt) : GInt :=
  (x.1*y.1+x.2*y.2, x.1*y.2+x.2*y.1+x.2*y.2)
def gc (n : Int) : GInt := (n,0)
def phi : GInt := (0,1)
def psi : GInt := (-1,1)

def sc (t : GInt) : Nat → GInt
  | 0 => gc 1
  | 1 => t
  | k+2 => gs (gm t (sc t (k+1))) (sc t k)

-- For odd k the sum of character products over the 120 elements of 2I.
-- Trace counts: 1 each +/-2; 30 zero; 20 each +/-1;
-- 12 each +/-phi and +/-psi.  The conjugate character swaps
-- phi with -psi and psi with -phi.
def oddInnerNumerator (k : Nat) : GInt :=
  ga (ga (gm (gc 4) (sc (gc 2) k)) (gm (gc 40) (sc (gc 1) k)))
    (gm (gc 24) (gs (gc 0) (ga (gm psi (sc phi k)) (gm phi (sc psi k)))))

theorem conjugateAbsence1 : oddInnerNumerator 1 = (0,0) := by decide
theorem conjugateAbsence3 : oddInnerNumerator 3 = (0,0) := by decide
theorem conjugateAbsence5 : oddInnerNumerator 5 = (0,0) := by decide
theorem conjugateFirst7 : oddInnerNumerator 7 = (120,0) := by decide

theorem orderTwoAxisResidual (n : Nat) (h0 : 0 < n) (h8 : n % 8 = 0)
    (hb : n ≤ 56) :
    n = 8 ∨ n = 16 ∨ n = 24 ∨ n = 32 ∨ n = 40 ∨ n = 48 ∨ n = 56 := by omega
theorem orderThreeAxisResidual (n : Nat) (h0 : 0 < n) (h18 : n % 18 = 0)
    (hb : n ≤ 38) : n = 18 ∨ n = 36 := by omega
theorem tetraResidual (n : Nat) (h0 : 0 < n) (h4 : n % 4 = 0)
    (hb : n ≤ 10) : n = 4 ∨ n = 8 := by omega
theorem sevenIsUnit :
  ([8,16,24,32,40,48,18,36] : List Nat).all (fun n => Nat.gcd 7 n == 1) = true := by decide
theorem otherOddWeightIsUnit56 :
  ([1,3,5,51,53,55] : List Nat).all (fun n => Nat.gcd n 56 == 1) = true := by decide
theorem goldenFlip40 : 7 % 5 = 2 := by decide

-- Candidate large coprime weights used by the interpolation argument.
-- Direct arithmetic version: a common divisor of N and the chosen r
-- is a divisor of 2 or 4, whereas r is odd.
theorem noEvenCommon (d r : Nat) (hr : r % 2 = 1) (hd : d ∣ r)
    (hsmall : d ≤ 4) (hpos : 0 < d) (hnot3 : d ≠ 3) : d = 1 := by
  have hdiv := hd
  rcases hdiv with ⟨k,hk⟩
  have hcases : d = 1 ∨ d = 2 ∨ d = 4 := by omega
  rcases hcases with h | h | h
  · exact h
  · subst d; omega
  · subst d; omega

#print axioms conjugateAbsence1
#print axioms conjugateAbsence3
#print axioms conjugateAbsence5
#print axioms conjugateFirst7
#print axioms orderTwoAxisResidual
#print axioms orderThreeAxisResidual
#print axioms tetraResidual
#print axioms sevenIsUnit
#print axioms otherOddWeightIsUnit56
#print axioms goldenFlip40
#print axioms noEvenCommon
