import Std

namespace ParityAlt56

-- A Boolean denotes one of the two signs.
def sg (x : Bool) : Int := if x then 1 else -1

theorem fourier_four (a b c d : Bool) :
    (if a = b ∧ b = c ∧ c = d then (8 : Int) else 0) =
    1 + sg a * sg b + sg a * sg c + sg a * sg d +
      sg b * sg c + sg b * sg d + sg c * sg d +
      sg a * sg b * sg c * sg d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- Sign of indegree times vertex colour. Each e_ij=true means edge i -> j.
def tau0 (s0 e01 e02 e03 : Bool) : Bool := ((s0 == e01) == e02) == e03
def tau1 (s1 e01 e12 e13 : Bool) : Bool := ((s1 == !e01) == e12) == e13
def tau2 (s2 e02 e12 e23 : Bool) : Bool := ((s2 == !e02) == !e12) == e23
def tau3 (s3 e03 e13 e23 : Bool) : Bool := ((s3 == !e03) == !e13) == !e23

theorem sg_eq (a b : Bool) : sg (a == b) = sg a * sg b := by
  cases a <;> cases b <;> decide

theorem sg_not (a : Bool) : sg (!a) = - sg a := by cases a <;> decide

theorem sg_sq (a : Bool) : sg a * sg a = 1 := by cases a <;> decide

-- The Fourier pair term is minus a product of the four crossing edge signs.
theorem pair01 (s0 s1 e01 e02 e03 e12 e13 : Bool) :
    sg (tau0 s0 e01 e02 e03) * sg (tau1 s1 e01 e12 e13) =
      -(sg s0 * sg s1 * sg e02 * sg e03 * sg e12 * sg e13) := by
  simp only [tau0, tau1, sg_eq, sg_not]
  calc
    _ = -(sg e01 * sg e01) * (sg s0 * sg s1 * sg e02 * sg e03 * sg e12 * sg e13) := by
      simp only [Int.mul_neg, Int.neg_mul]; congr 1 <;> ac_rfl
    _ = _ := by rw [sg_sq]; simp

-- The total sign for four vertices equals their colour product, since six
-- internal edge pairs each contribute minus one.
theorem total4 (s0 s1 s2 s3 e01 e02 e03 e12 e13 e23 : Bool) :
    sg (tau0 s0 e01 e02 e03) * sg (tau1 s1 e01 e12 e13) *
      sg (tau2 s2 e02 e12 e23) * sg (tau3 s3 e03 e13 e23) =
      sg s0 * sg s1 * sg s2 * sg s3 := by
  simp only [tau0,tau1,tau2,tau3,sg_eq,sg_not,Int.mul_neg,Int.neg_mul,Int.neg_neg]
  calc
    _ = (sg e01 * sg e01) * (sg e02 * sg e02) * (sg e03 * sg e03) *
      (sg e12 * sg e12) * (sg e13 * sg e13) * (sg e23 * sg e23) *
      (sg s0 * sg s1 * sg s2 * sg s3) := by ac_rfl
    _ = _ := by simp [sg_sq]

-- Exact coordinate-parity counts for the d=5 six-vertex obstruction.
def good (xs : List Nat) : Bool :=
  (xs.count 0 % 2 == 1) && (xs.count 1 % 2 == 1) &&
  (xs.count 2 % 2 == 0) && (xs.count 3 % 2 == 0) &&
  (xs.count 4 % 2 == 0)

def words : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range 5).flatMap (fun x => (words n).map (List.cons x))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem two_coordinate_count : (words 2).countP good = 2 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem four_coordinate_count : (words 4).countP good = 44 := by decide

-- Compare J2=2/(64*5^2) and J1=44/(64*5^4), and compute
-- (1+15*(J2-J1))/32 = 4009/128000 > 1/32 by integer cross products.
theorem six_obstruction_strict : 2 * (5 : Nat)^4 > 44 * 5^2 := by decide

theorem six_obstruction_value :
    (64 * (5 : Nat)^4 + 15 * (2 * 5^2 - 44)) * 128000 =
      4009 * 32 * 64 * 5^4 := by decide

-- If M=[[a,b],[c,d]] has determinant one, the trace of (M J)^2,
-- J=[[0,1],[1,0]], equals (b+c)^2+2. Used in the odd-length doubling.
theorem doubled_trace (a b c d : Nat) (h : a*d = b*c + 1) :
    b*b + a*d + d*a + c*c = (b+c)*(b+c) + 2 := by
  rw [Nat.mul_comm d a, h]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm c b]
  omega

#print axioms fourier_four
#print axioms pair01
#print axioms total4
#print axioms two_coordinate_count
#print axioms four_coordinate_count
#print axioms six_obstruction_strict
#print axioms six_obstruction_value
#print axioms doubled_trace
end ParityAlt56
