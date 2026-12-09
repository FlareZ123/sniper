import Lean

/-! Arithmetic and literal Heisenberg-coordinate core for the fixed-modulus
minimal-host theorem. The analytic manuscript supplies the finite-group
quotients, finite-field linear-map count, LTE and Hall's regularity theorem. -/
namespace OptimalProfileHost23

structure H where
  a : Int
  b : Int
  c : Int
  deriving DecidableEq

def mul (x y : H) : H := ⟨x.a+y.a, x.b+y.b, x.c+y.c+x.a*y.b⟩
def one : H := ⟨0,0,0⟩
def inv (x : H) : H := ⟨-x.a,-x.b,-x.c+x.a*x.b⟩

theorem mul_assoc (x y z : H) : mul (mul x y) z = mul x (mul y z) := by
  cases x; cases y; cases z
  simp [mul, Int.add_mul, Int.mul_add, Int.add_assoc, Int.add_left_comm, Int.add_comm]

theorem mul_inv (x : H) : mul x (inv x) = one ∧ mul (inv x) x = one := by
  cases x
  simp [mul,inv,one,Int.mul_neg,Int.neg_mul] <;> omega

def congruent (q : Int) (x y : H) : Prop :=
  q ∣ x.a-y.a ∧ q ∣ x.b-y.b ∧ q ∣ x.c-y.c

theorem commutation_iff (q : Int) (x y : H) :
    congruent q (mul x y) (mul y x) ↔ q ∣ x.a*y.b-y.a*x.b := by
  unfold congruent mul
  simp only [Int.add_comm x.a y.a, Int.add_comm x.b y.b, Int.sub_self, Int.dvd_zero, true_and]
  have he : x.c+y.c+x.a*y.b-(y.c+x.c+y.a*x.b) = x.a*y.b-y.a*x.b := by omega
  rw [he]

def tri : Nat → Int
  | 0 => 0
  | n+1 => tri n + n

theorem twice_tri (n : Nat) : 2*tri n = (n:Int)*((n:Int)-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [tri, Int.natCast_succ, Int.mul_add, Int.add_sub_cancel]
    rw [ih]
    simp [Int.add_mul,Int.mul_sub]
    omega

def power (x : H) : Nat → H
  | 0 => one
  | n+1 => mul (power x n) x

theorem power_formula (x : H) (n : Nat) :
    power x n = ⟨(n:Int)*x.a,(n:Int)*x.b,(n:Int)*x.c+tri n*x.a*x.b⟩ := by
  induction n with
  | zero => simp [power,one,tri]
  | succ n ih =>
    rw [power,ih]
    simp [mul,tri,Int.natCast_succ,Int.add_mul,Int.mul_assoc,Int.add_assoc,Int.add_comm,Int.add_left_comm]

theorem odd_tri_dvd (k : Nat) : (2*(k:Int)+1) ∣ tri (2*k+1) := by
  have h := twice_tri (2*k+1)
  have hc : ((2*k+1:Nat):Int) = 2*(k:Int)+1 := by omega
  rw [hc] at h
  have hs : 2*(k:Int)+1-1=2*(k:Int) := by omega
  rw [hs] at h
  have hp : (2*(k:Int)+1)*(2*(k:Int)) = 2*((2*(k:Int)+1)*(k:Int)) := by
    rw [← Int.mul_assoc, Int.mul_comm (2*(k:Int)+1) 2, Int.mul_assoc]
  rw [hp] at h
  refine ⟨(k:Int),?_⟩
  omega

theorem odd_power_trivial (k : Nat) (x : H) :
    congruent (2*(k:Int)+1) (power x (2*k+1)) one := by
  rw [power_formula]
  simp only [congruent,one,Int.sub_zero,Int.natCast_add,Int.natCast_mul,Int.natCast_one]
  refine ⟨Int.dvd_mul_right _ _,Int.dvd_mul_right _ _,?_⟩
  exact Int.dvd_add (Int.dvd_mul_right _ _) (Int.dvd_mul_of_dvd_left (Int.dvd_mul_of_dvd_left (odd_tri_dvd k)))

-- Rank-one maps into a vector-space block: the number of lines is the
-- geometric coefficient. No division in a residue ring is used.
def geo (q : Int) : Nat → Int
  | 0 => 0
  | n+1 => geo q n + q^n

theorem geo_factor (q : Int) (n : Nat) : (q-1)*geo q n=q^n-1 := by
  induction n with
  | zero => simp [geo]
  | succ n ih =>
    rw [geo,Int.mul_add,ih,Int.pow_succ,Int.sub_mul,Int.one_mul]
    rw [Int.mul_comm q (q^n)]
    omega

theorem geo_add (q : Int) (m n : Nat) : geo q (m+n)=geo q m+q^m*geo q n := by
  induction n with
  | zero => simp [geo]
  | succ n ih =>
    rw [Nat.add_succ,geo,ih,geo,Int.mul_add,Int.pow_add]
    omega

def rankOneCount (q x : Int) (n : Nat) : Int := 1+geo q n*(x-1)
def correction (q x : Int) (n : Nat) : Int := x^n-rankOneCount q x n

theorem singleton_correction_zero (q x : Int) : correction q x 1=0 := by
  simp [correction,rankOneCount,geo,Int.pow_succ] <;> omega

-- Adding one rank-one block only changes the coefficient of X-1.
theorem pad_linear (q x : Int) (l : Nat) :
    rankOneCount q x (l+1)+correction q x 1-rankOneCount q x l=q^l*(x-1) := by
  rw [singleton_correction_zero,rankOneCount,rankOneCount,geo,Int.add_mul]
  omega

theorem effective_linear_modulus (M D g u v x : Int)
    (hM : M=D*g) (hg : g ∣ x-1) (hD : D ∣ u-v) : M ∣ (u-v)*(x-1) := by
  obtain ⟨s,hs⟩ := hg
  obtain ⟨t,ht⟩ := hD
  rw [ht,hs,hM]
  refine ⟨t*s,?_⟩
  simp [Int.mul_left_comm,Int.mul_comm]

-- Gaussian diagonal divisibility D_(j+1)=D_j*q^j*(q^(j+1)-1).
def diagonal (q : Int) : Nat → Int
  | 0 => 1
  | j+1 => diagonal q j*q^j*(q^(j+1)-1)

theorem diagonal_chain (q : Int) (i j : Nat) (h : i≤j) : diagonal q i ∣ diagonal q j := by
  induction j with
  | zero =>
    have hi : i=0 := by omega
    subst i
    exact Int.dvd_refl _
  | succ j ih =>
    by_cases hij : i≤j
    · apply Int.dvd_trans (ih hij)
      rw [diagonal]
      exact Int.dvd_mul_of_dvd_left (Int.dvd_mul_right _ _)
    · have he : i=j+1 := by omega
      subst i
      exact Int.dvd_refl _

theorem diagonal_two (q : Int) : diagonal q 2=q*(q-1)*(q-1)*(q+1) := by
  simp [diagonal,Int.pow_succ]
  grind

#print axioms mul_assoc
#print axioms mul_inv
#print axioms commutation_iff
#print axioms power_formula
#print axioms odd_tri_dvd
#print axioms odd_power_trivial
#print axioms geo_factor
#print axioms geo_add
#print axioms singleton_correction_zero
#print axioms pad_linear
#print axioms effective_linear_modulus
#print axioms diagonal_chain
#print axioms diagonal_two
end OptimalProfileHost23
