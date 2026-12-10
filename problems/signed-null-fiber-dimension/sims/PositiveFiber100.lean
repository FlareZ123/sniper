import Std

namespace PositiveFiber100

-- The arithmetic progression in each quartet cancels under signs +--+.
theorem quartet (s h t : Rat) (i : Int) :
    let x := fun j : Int => s + (j : Rat)*h
    x i - x (i+2) - x (i+4) + x (i+6) = 0 ∧ t-t-t+t=0 := by
  dsimp
  constructor <;> grind

-- The two correction terms, when given the same sign, change only y.
theorem correction_packet (r t : Rat) :
    r + (-r) = 0 ∧ t+t=2*t ∧ (-r)+r=0 ∧ -t-t= -(2*t) := by
  constructor <;> grind

-- Pairing opposite centered coefficients proves zero unweighted sum.
def centeredPairSum : Nat → Int
  | 0 => 0
  | n+1 => centeredPairSum n + (2*(n : Int)+1) - (2*(n : Int)+1)

theorem centeredPairSum_zero (n : Nat) : centeredPairSum n=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [centeredPairSum, ih]

-- Absolute coefficient mass in the 2M-term centered progression.
def oddSum : Nat → Nat
  | 0 => 0
  | n+1 => oddSum n + (2*n+1)

theorem oddSum_square (n : Nat) : oddSum n = n*n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [oddSum, ih, Nat.add_mul, Nat.mul_add]; omega

theorem centered_mass (n : Nat) : 2*oddSum n=2*n*n := by
  rw [oddSum_square, Nat.mul_assoc]

-- An interval of integer length at most three cannot contain three
-- distinct signed binary numerators, since the spacing is at least two.
theorem three_points_impossible (a b c lo hi : Int)
    (hab : a+2≤b) (hbc : b+2≤c) (ha : lo≤a) (hc : c≤hi)
    (hw : hi-lo≤3) : False := by omega

-- The positive shear used in the planar example is invertible, has
-- determinant 1, and sends x > -y/2, y > 0 to the positive quadrant.
def shear (v : Rat × Rat) : Rat × Rat := (v.1+v.2, v.1+2*v.2)
def unshear (v : Rat × Rat) : Rat × Rat := (2*v.1-v.2, v.2-v.1)

theorem shear_inverse (v : Rat × Rat) : unshear (shear v)=v := by
  apply Prod.ext <;> simp [unshear,shear] <;> grind

theorem shear_positive (x y : Rat) (hy : 0<y) (hx : -y/2 < x) :
    0 < (shear (x,y)).1 ∧ 0 < (shear (x,y)).2 := by
  simp [shear]; constructor <;> grind

def cross (v w : Rat × Rat) : Rat := v.1*w.2-v.2*w.1

theorem shear_cross (v w : Rat × Rat) : cross (shear v) (shear w)=cross v w := by
  simp [cross,shear]; grind

-- Every power of 2 is nonzero modulo 3. Thus positive correction
-- directions 1/(3*2^p) can never equal a dyadic direction.
theorem pow2_mod3 (n : Nat) : 2^n % 3 = 1 ∨ 2^n % 3 = 2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    rcases ih with h|h <;> rw [h] <;> decide

theorem nondyadic (a p q : Nat) : 3*a*2^p ≠ 2^q := by
  intro h
  have hd : (3*a*2^p)%3 = 0 := by
    rw [Nat.mul_mod, Nat.mul_mod 3 a]
    simp
  rw [h] at hd
  rcases pow2_mod3 q with hh|hh <;> omega

-- Perturbed slopes in [3/4,5/4] of widely separated base slopes
-- cannot be equal even across different levels.
theorem separated_slopes (a b x y : Rat) (ha : 0<a) (hb : b≤a/4)
    (hx : 3*a/4≤x) (hy : y≤5*b/4) : y<x := by grind

-- Exact count of nonmultiples among the first n positions, the
-- finite arithmetic behind the Q5.3 restriction-map exponent.
theorem reserve_count (n q : Nat) (_hq : 0<q) :
    (q-1)*n ≤ q*(n-n/q) := by
  have hdiv : n/q ≤ n := Nat.div_le_self n q
  have hmul : q*(n/q) ≤ n := by
    rw [Nat.mul_comm]; exact Nat.div_mul_le_self n q
  rw [Nat.sub_mul, Nat.mul_sub_left_distrib, Nat.one_mul]
  omega

-- Uniform finite geometric-tail bound, for any nonnegative list
-- whose adjacent entries shrink by at least a factor of two.
def Shrinks : List Rat → Prop
  | [] => True
  | [_] => True
  | x::y::xs => 2*y≤x ∧ Shrinks (y::xs)

theorem tail_bound (a : Rat) (as : List Rat) (ha : 0≤a)
    (h : Shrinks (a::as)) (hn : ∀ x ∈ as, 0≤x) : (a::as).sum≤2*a := by
  induction as generalizing a with
  | nil => simp; grind
  | cons b bs ih =>
    have hb : 0≤b := hn b (by simp)
    have hbs : ∀ x ∈ bs, 0≤x := by intro x hx; exact hn x (by simp [hx])
    have h' : 2*b≤a ∧ Shrinks (b::bs) := by simpa [Shrinks] using h
    have ht := ih b hb h'.2 hbs
    simp only [List.sum_cons] at *
    grind

#print axioms quartet
#print axioms correction_packet
#print axioms centeredPairSum_zero
#print axioms oddSum_square
#print axioms centered_mass
#print axioms three_points_impossible
#print axioms shear_inverse
#print axioms shear_positive
#print axioms shear_cross
#print axioms pow2_mod3
#print axioms nondyadic
#print axioms separated_slopes
#print axioms reserve_count
#print axioms tail_bound

end PositiveFiber100
