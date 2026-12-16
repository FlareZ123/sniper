import Std
set_option maxHeartbeats 0
namespace TerminalHeavyPairs64

-- Local retained coefficient and the left endpoint of a designated 1-3 pair.
def keep (a ap : Bool) (v vp : Nat) : Nat :=
  if !a then 0 else if v <= 2 then v else
    if v = 3 && ap && vp = 1 then 3 else 2

def pair (a an : Bool) (v vn : Nat) : Bool :=
  a && an && v == 1 && vn == 3

def ind (a : Bool) : Nat := if a then 1 else 0

theorem keep_le (a ap : Bool) (v vp : Nat) : keep a ap v vp <= v := by
  cases a <;> cases ap <;> simp [keep] <;> split <;> (try split) <;> omega

theorem keep_cap (a ap : Bool) (v vp : Nat) : keep a ap v vp <= 3 := by
  cases a <;> cases ap <;> simp [keep] <;> split <;> (try split) <;> omega

theorem keep_positive (a ap : Bool) (v vp : Nat) (hv : a = true -> 0 < v) :
    ind a <= keep a ap v vp := by
  cases a <;> cases ap <;> simp_all [keep, ind] <;> split <;> (try split) <;> omega

-- Written with the subtracted indicator moved to the left over Nat.
theorem gradient_pair (a ap an : Bool) (v vp vn : Nat) :
    keep a ap v vp + ind (pair a an v vn) <= 2 * ind a + ind (pair ap a vp v) := by
  cases a <;> cases ap <;> cases an <;> simp [keep, pair, ind] <;> (repeat' first | split) <;> omega

theorem paired_disjoint (a ap an : Bool) (v vp vn : Nat) :
    ind (pair ap a vp v) + ind (pair a an v vn) <= 1 := by
  cases a <;> cases ap <;> cases an <;> by_cases h3 : v = 3 <;> by_cases h1 : v = 1 <;> by_cases hp : vp = 1 <;> by_cases hn : vn = 3 <;> simp_all [pair, ind] <;> omega

-- Two-step doubling and the discarded-weight charge.
theorem two_step (v vp vpp : Nat) (h1 : v <= 1+2*vp) (h2 : vp <= 1+2*vpp) :
    v <= 3+4*vpp := by omega

theorem omitted_two_step (v vp vpp : Nat) (h1 : v <= 1+2*vp)
    (h2 : vp <= 1+2*vpp) (h3 : vpp > 0) : v-2 <= 5*vpp := by omega

theorem omitted_one_step (v vp vpp : Nat) (h1 : v <= 1+2*vp)
    (h2 : vp <= 1+2*vpp) (h3 : vpp = 0) (h4 : v > 2) :
    vp = 1 ∧ v = 3 ∧ v-2 = vp := by omega

-- An isolated retained 2 has a nonzero omitted predecessor, and this predecessor
-- cannot be charged as the two-step predecessor of another aligned position.
theorem isolated_predecessor (a ap an : Bool) (v vp : Nat)
    (ha : a = true) (hp : ap = false) (hn : an = false)
    (hu : keep a ap v vp = 2) (hd : v <= 1+2*vp) :
    0 < vp ∧ ap = false ∧ an = false := by
  subst a; subst ap; subst an
  by_cases hv : v <= 2 <;> simp_all [keep] <;> omega

-- Scalar certificate (scaled exact discriminant of the 3/5 bound).
theorem discrim_exact : ((6598 : Int)^2 - 4*5042*121*81/4) = -5883038 := by decide

theorem positive_square (x y : Int) (hy : y > 0) :
    (90756*x - 6598*y)^2 + 5883038*y^2 > 0 := by
  have hx : 0 <= (90756*x - 6598*y)^2 := Int.sq_nonneg _
  have hy2 : 0 < y^2 := by
    rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_pos hy hy
  omega

def high (a ap an : Bool) : Bool := a && (ap || an)
def isolatedTwo (a ap an : Bool) (v vp : Nat) : Nat :=
  if a && !ap && !an && keep a ap v vp == 2 then 1 else 0

-- The high-position count and high-mass bounds reduce to these local
-- gradient inequalities; summing cancels adjacent pair indicators.
theorem high_count_local (a ap an : Bool) (v vp vn : Nat) :
    keep a ap v vp + ind (pair a an v vn) <=
      ind a + ind (high a ap an) + ind (pair ap a vp v) + isolatedTwo a ap an v vp := by
  cases a <;> cases ap <;> cases an <;> simp [keep, pair, ind, high, isolatedTwo] <;> (repeat' first | split) <;> omega

theorem high_mass_local (a ap an : Bool) (v vp vn : Nat) :
    2 * keep a ap v vp + ind (pair a an v vn) <=
      2 * ind a + ind (high a ap an) * keep a ap v vp + ind (pair ap a vp v) + 2 * isolatedTwo a ap an v vp := by
  cases a <;> cases ap <;> cases an <;> simp [keep, pair, ind, high, isolatedTwo] <;> (repeat' first | split) <;> omega

-- The positive-square certificate for any rational p=x/y, y>0.
theorem scalar_identity (x y : Int) :
    (90756*x - 6598*y)^2 + 5883038*y^2 =
      45378*(181512*x^2 - 26392*x*y + 1089*y^2) := by
  grind

theorem scalar_positive (x y : Int) (hy : y > 0) :
    181512*x^2 - 26392*x*y + 1089*y^2 > 0 := by
  have h := positive_square x y hy
  rw [scalar_identity] at h
  omega

-- Exact triangular gradient cancellation, on an arbitrary finite list.
def triGrad : List Int -> Int
  | [] => 0
  | [_] => 0
  | a::b::xs => (Int.ofNat (xs.length+1))*(a-b) + triGrad (b::xs)

theorem triGrad_sum (a : Int) (xs : List Int) :
    triGrad (a::xs) = Int.ofNat xs.length * a - xs.sum := by
  induction xs generalizing a with
  | nil => simp [triGrad]
  | cons b ys ih =>
    rw [triGrad, ih]
    simp
    grind

#print axioms high_count_local
#print axioms high_mass_local
#print axioms scalar_identity
#print axioms scalar_positive
#print axioms triGrad_sum
#print axioms keep_le
#print axioms keep_cap
#print axioms keep_positive
#print axioms gradient_pair
#print axioms paired_disjoint
#print axioms two_step
#print axioms omitted_two_step
#print axioms omitted_one_step
#print axioms isolated_predecessor
#print axioms discrim_exact
#print axioms positive_square
end TerminalHeavyPairs64
