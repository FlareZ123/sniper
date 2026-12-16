import Std

namespace TopPopulationKernel31

-- A positive polynomial, represented by a finite list of coefficients.
def eval (p : List Nat) (x : Nat) : Nat :=
  match p with
  | [] => 0
  | a :: as => a + x * eval as x

-- Multiplication by a single factor (a+x), without subtraction.
def affineMul (a : Nat) (p : List Nat) : List Nat :=
  match p with
  | [] => []
  | b :: bs => (a*b) :: List.zipWith (· + ·) (bs.map (a*·) ++ [0]) (b::bs)

-- A more direct recursively defined coefficient addition.
def add : List Nat → List Nat → List Nat
  | [], q => q
  | p, [] => p
  | a::as, b::bs => (a+b)::add as bs

@[simp] theorem eval_add (p q : List Nat) (x : Nat) :
    eval (add p q) x = eval p x + eval q x := by
  induction p generalizing q with
  | nil => simp [add,eval]
  | cons a as ih =>
    cases q with
    | nil => simp [add,eval]
    | cons b bs =>
      simp only [add,eval,ih,Nat.mul_add]
      omega

@[simp] theorem eval_scale (a : Nat) (p : List Nat) (x : Nat) :
    eval (p.map (a*·)) x = a * eval p x := by
  induction p with
  | nil => simp [eval]
  | cons b bs ih =>
    simp only [List.map_cons,eval,ih,Nat.mul_add]
    rw [← Nat.mul_assoc x a, Nat.mul_comm x a, Nat.mul_assoc]

-- Multiplication by a+x uses only nonnegative coefficient operations.
def mulAffine (a : Nat) (p : List Nat) : List Nat :=
  add (p.map (a*·)) (0::p)

theorem eval_mulAffine (a x : Nat) (p : List Nat) :
    eval (mulAffine a p) x = (a+x) * eval p x := by
  simp [mulAffine,eval,Nat.add_mul]

-- The numerator of the stars-and-bars coefficient in the chain-power proof.
def chainPolynomial : List Nat → List Nat
  | [] => [1]
  | a::as => mulAffine a (chainPolynomial as)

theorem eval_chainPolynomial (as : List Nat) (x : Nat) :
    eval (chainPolynomial as) x = (as.map (·+x)).prod := by
  induction as with
  | nil => simp [chainPolynomial,eval]
  | cons a as ih => simp [chainPolynomial,eval_mulAffine,ih]

-- Every constant in the chain polynomial is positive at the uniform N shift.
theorem chain_constant_positive (N ell b : Nat) (he : ell < N) :
    0 < N-ell+b := by omega

-- Positive population compensation after a fixed threshold.  Here c is
-- the coefficient of q_alpha*m^(R-1), and g the signed local coefficient.
theorem population_compensation (g : Int) (c M z d : Nat)
    (h : 0 ≤ g + Int.ofNat (c * M^d)) :
    0 ≤ g + Int.ofNat (c * (M+z)^d) := by
  have hm : M ≤ M+z := Nat.le_add_right M z
  have hp : M^d ≤ (M+z)^d := Nat.pow_le_pow_left hm d
  have hc : c * M^d ≤ c * (M+z)^d := Nat.mul_le_mul_left c hp
  have hi : Int.ofNat (c * M^d) ≤ Int.ofNat (c * (M+z)^d) := Int.ofNat_le.mpr hc
  exact Int.le_trans h (Int.add_le_add_left hi g)

-- Exact decomposition of a product of two independent slot sums into
-- within-group and cross-group contributions.
theorem two_slot_partition (a b c d : Nat) :
    (a+b)*(c+d) = a*c+a*d+b*c+b*d := by
  simp only [Nat.add_mul,Nat.mul_add]
  omega

-- Highest multilinear coefficient in an affine product (two independent
-- population variables). The mixed finite difference is independent of
-- the base shifts, as required by the polarization formula.
theorem mixed_affine_difference (a b x y u v : Int) :
    (a+x*u)*(b+y*v) - (a+x*u)*b - a*(b+y*v) + a*b = (x*u)*(y*v) := by
  simp only [Int.add_mul,Int.mul_add]
  omega

end TopPopulationKernel31

#print axioms TopPopulationKernel31.eval_add
#print axioms TopPopulationKernel31.eval_scale
#print axioms TopPopulationKernel31.eval_mulAffine
#print axioms TopPopulationKernel31.eval_chainPolynomial
#print axioms TopPopulationKernel31.chain_constant_positive
#print axioms TopPopulationKernel31.population_compensation
#print axioms TopPopulationKernel31.two_slot_partition
#print axioms TopPopulationKernel31.mixed_affine_difference
