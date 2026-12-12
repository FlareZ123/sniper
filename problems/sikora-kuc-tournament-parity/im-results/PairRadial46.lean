import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

/-! Finite algebra core for pair-parity radial convolution. The finite sum is
    an explicit list of other-coordinate fibers. The analytic and iid sampling
    arguments are given in the accompanying manuscript. -/

def fiber00 (f00 f01 f10 f11 g00 g01 g10 g11 : Int) : Int :=
  f00*g00 + f01*g01 + f10*g10 + f11*g11

def fiber11 (f00 f01 f10 f11 g00 g01 g10 g11 : Int) : Int :=
  f00*g11 + f01*g10 + f10*g01 + f11*g00

theorem fiber_difference (f00 f01 f10 f11 g00 g01 g10 g11 : Int)
    (hf : f01 = f10) (hg : g01 = g10) :
    fiber00 f00 f01 f10 f11 g00 g01 g10 g11 -
      fiber11 f00 f01 f10 f11 g00 g01 g10 g11 =
      (f00-f11)*(g00-g11) := by
  subst f10
  subst g10
  simp [fiber00, fiber11, Int.sub_mul, Int.mul_sub]
  omega

theorem fiber_monotone (f00 f01 f10 f11 g00 g01 g10 g11 : Int)
    (hf : f01 = f10) (hg : g01 = g10)
    (hf' : f11 <= f00) (hg' : g11 <= g00) :
    fiber11 f00 f01 f10 f11 g00 g01 g10 g11 <=
      fiber00 f00 f01 f10 f11 g00 g01 g10 g11 := by
  have h := fiber_difference f00 f01 f10 f11 g00 g01 g10 g11 hf hg
  have hp := Int.mul_nonneg (show 0 <= f00-f11 by omega) (show 0 <= g00-g11 by omega)
  omega

-- Compare integer (unnormalized) Bernoulli product weights at distance two.
theorem biased_step (q s a b : Nat) (hs : q <= s) (hb : 2 <= b) :
    q^(a+2)*s^(b-2) <= q^a*s^b := by
  have hq : q^2 <= s^2 := Nat.pow_le_pow_left hs 2
  calc
    q^(a+2)*s^(b-2) = q^a*(q^2*s^(b-2)) := by
      rw [Nat.pow_add, Nat.mul_assoc]
    _ <= q^a*(s^2*s^(b-2)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hq)
    _ = q^a*s^b := by rw [← Nat.pow_add]; congr 2; omega

-- For a column of bits in a clique feature, a pair's output is the pair XOR
-- precisely when total occupancy parity is zero. Bit identities are literal.
def bxor (a b : Bool) : Bool := xor a b

def cliqueOdd (total vertex : Bool) : Bool := vertex && !total

theorem clique_pair (total a b : Bool) :
    bxor (cliqueOdd total a) (cliqueOdd total b) =
      ((bxor a b) && !total) := by cases total <;> cases a <;> cases b <;> decide

theorem pair_total (a b c d r : Bool) :
    bxor (bxor (bxor a b) (bxor c d)) r =
      bxor (bxor a b) (bxor (bxor c d) r) := by cases a <;> cases b <;> cases c <;> cases d <;> cases r <;> decide

theorem switch_pair (total a b : Bool) :
    bxor (bxor a total) (bxor b total) = bxor a b := by cases total <;> cases a <;> cases b <;> decide

-- Handshake parity and central target: h opposite pairs and root bit r
-- yield h+r even exactly when r = h % 2.
theorem central_root (h r : Nat) (hr : r <= 1) (he : (h+r)%2 = 0) :
    r = h%2 := by omega

-- Three-letter exact witness: masses (1/8,1/8,3/4), zero inside squares,
-- cross signs +1 and -1. The cut moments at (2,5),(4,3) are
-- (3/4)^2*(1/4)^5=9/16384 and (3/4)^4*(1/4)^3=81/16384.
def lab : List Nat := [0,1,2]
def w (x : Nat) : Int := if x = 2 then 6 else 1
def signW (x y : Nat) : Int :=
  if x = 2 && y != 2 then if y = 0 then 1 else -1
  else if y = 2 && x != 2 then if x = 0 then 1 else -1
  else 0

def tuples : Nat -> List (List Nat)
  | 0 => [[]]
  | n+1 => lab.flatMap fun a => (tuples n).map fun t => a::t

def cutNum (k l : Nat) : Int :=
  ((tuples k).map fun t =>
    ((t.map w).prod) * (((lab.map fun y => w y * ((t.map fun x => signW x y).prod)).sum)^l)).sum

theorem witness_cut25 : cutNum 2 5 = 1152 := by decide

theorem witness_cut43 : cutNum 4 3 = 10368 := by decide

theorem nonmonotone_m7 : cutNum 4 3 > cutNum 2 5 := by decide

#print axioms fiber_difference
#print axioms fiber_monotone
#print axioms biased_step
#print axioms clique_pair
#print axioms pair_total
#print axioms switch_pair
#print axioms central_root
#print axioms nonmonotone_m7

#print axioms witness_cut25
#print axioms witness_cut43
