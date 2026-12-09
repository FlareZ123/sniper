import Std

set_option maxHeartbeats 1000000

private theorem endpoint_identity (v : Int) :
  (4*v+1)*(4*v+2)*(4*v+3)*(4*v+4)*(5*v+2)*(5*v+3)*(5*v+4)*(5*v+5)*(5*v+6)
  = 2*(2*v-1)*(2*v+3)*(2*v+4)*(6*v+1)*(6*v+2)*(6*v+3)*(6*v+4)*(6*v+5)*(6*v+6)
    + 8*(v+1)*(2*v+1)*(3344*v^7+16720*v^6+117615*v^5+325484*v^4+382249*v^3+208416*v^2+50652*v+4320) := by grind

private theorem endpoint_strict (v : Int) (hv : 2 ≤ v) :
  2*(2*v-1)*(2*v+3)*(2*v+4)*(6*v+1)*(6*v+2)*(6*v+3)*(6*v+4)*(6*v+5)*(6*v+6)
  < (4*v+1)*(4*v+2)*(4*v+3)*(4*v+4)*(5*v+2)*(5*v+3)*(5*v+4)*(5*v+5)*(5*v+6) := by
  rw [endpoint_identity]
  have hp : 0 ≤ v := by omega
  have p7 := Int.pow_nonneg hp (m:=7)
  have p6 := Int.pow_nonneg hp (m:=6)
  have p5 := Int.pow_nonneg hp (m:=5)
  have p4 := Int.pow_nonneg hp (m:=4)
  have p3 := Int.pow_nonneg hp (m:=3)
  have p2 := Int.pow_nonneg hp (m:=2)
  have hh : 0 < 3344*v^7+16720*v^6+117615*v^5+325484*v^4+382249*v^3+208416*v^2+50652*v+4320 := by omega
  have h1 : 0 < 8*(v+1) := by omega
  have h2 : 0 < 8*(v+1)*(2*v+1) := Int.mul_pos h1 (by omega)
  have h3 := Int.mul_pos h2 hh
  omega

#print axioms endpoint_identity
#print axioms endpoint_strict

/-- The factor (M-i)/(3M-i) is nondecreasing in M. -/
theorem factor_cross (m M i : Int) (hm : m ≤ M) (hi : 0 ≤ i) :
    (m-i)*(3*M-i) ≤ (M-i)*(3*m-i) := by
  have h : 0 ≤ 2*i*(M-m) := Int.mul_nonneg (by omega) (by omega)
  have he : (M-i)*(3*m-i) = (m-i)*(3*M-i) + 2*i*(M-m) := by grind
  omega

/-- At the small k=16 boundary the strict gap is positive. -/
theorem boundary16 (m : Int) (hm : 4 ≤ m) :
    4*m^3+12*m^2+20*m < 18*m^3-6*m^2 := by
  have h1 : 0 ≤ m-4 := by omega
  have h2 : 0 ≤ (m-4)*(m-4) := Int.mul_nonneg h1 h1
  have h3 : 0 < 7*m^2-9*m-10 := by
    have h2a : 0 ≤ 7*((m-4)*(m-4)) := Int.mul_nonneg (by decide) h2
    have h2b : 0 ≤ 47*(m-4) := Int.mul_nonneg (by decide) h1
    have h2c : 0 < 7*((m-4)*(m-4))+47*(m-4)+66 := by omega
    have he : 7*m^2-9*m-10 = 7*((m-4)*(m-4))+47*(m-4)+66 := by grind
    rw [he]
    exact h2c
  have h4 : 0 < 2*m*(7*m^2-9*m-10) := Int.mul_pos (by omega) h3
  have he : (18*m^3-6*m^2) = (4*m^3+12*m^2+20*m) + 2*m*(7*m^2-9*m-10) := by grind
  omega

/-- Use a common exact denominator for the actual rational tail sum. -/
theorem tail_exact :
    15*3*112*21*1729*105 >
      3*112*21*1729*105 + 2*15*112*21*1729*105 + 15*3*21*1729*105 +
      4*15*3*112*1729*105 + 2*15*3*112*21*105 + 2*15*3*112*21*1729 := by decide

/-- Weighted tail terms with odd j>=3 or even j>=2. -/
theorem odd_weight (j : Nat) (hj : 3 ≤ j) : 6 ≤ 2*j := by omega
theorem even_weight (j : Nat) (hj : 2 ≤ j) : 3 ≤ 2*j := by omega

/-- The ratio (7/5)^l <= 2^(l-2), l>=4, without division. -/
theorem scale_compare (t : Nat) : 7^(t+4) ≤ 5^(t+4)*2^(t+2) := by
  induction t with
  | zero => decide
  | succ t ih =>
    have h := Nat.mul_le_mul_right 7 ih
    have h2 := Nat.mul_le_mul_left (5^(t+4)*2^(t+2)) (show 7 ≤ 10 by decide)
    simp only [Nat.succ_add, Nat.pow_succ] at *
    grind

/-- Falling-factorial binomial (exact natural division). -/
def fact (n : Nat) := (List.range n).foldl (fun a i => a*(i+1)) 1

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a*(n-i)) 1 / fact k

/-- The exact endpoint and small coefficient constants. -/
theorem endpoint_base : 2*choose 12 1 < choose 8 2 := by decide
theorem tail_base : choose 12 4 = 495 ∧ choose 6 2 = 15 := by decide

#print axioms factor_cross
#print axioms boundary16
#print axioms tail_exact
#print axioms odd_weight
#print axioms even_weight
#print axioms scale_compare
#print axioms endpoint_base
#print axioms tail_base

/-- Integer formulation of the geometric-tail budget in overlap four. -/
theorem overlapFourBudget : 105 > 75+15+7 := by decide

/-- Marked-increment ratios used to lower-bound the low-digit convolution. -/
theorem markFirst (m t : Int) (hm : 4 ≤ m) (ht : 2 ≤ t) :
    16*(m+t-1) ≤ 10*m*t := by
  have h : 0 ≤ (m-4)*(t-2) := Int.mul_nonneg (by omega) (by omega)
  have he : 10*m*t-16*(m+t-1) = 10*((m-4)*(t-2))+4*(m-4)+24*(t-2) := by grind
  omega

theorem markSecond (m t : Int) (hm : 4 ≤ m) (ht : 2 ≤ t) :
    14*(m+t-1)*(m+t-2) ≤ 5*m*(2*m-1)*t*(t-1) := by
  have h0 : 0 ≤ m-4 := by omega
  have h1 : 0 ≤ t-2 := by omega
  have h2 : 0 ≤ (m-4)^2 := Int.pow_nonneg h0
  have h3 : 0 ≤ (t-2)^2 := Int.pow_nonneg h1
  have h4 : 0 ≤ (m-4)*(t-2) := Int.mul_nonneg h0 h1
  have h5 : 0 ≤ (m-4)^2*(t-2) := Int.mul_nonneg h2 h1
  have h6 : 0 ≤ (m-4)*(t-2)^2 := Int.mul_nonneg h0 h3
  have h7 : 0 ≤ (m-4)^2*(t-2)^2 := Int.mul_nonneg h2 h3
  have he : 5*m*(2*m-1)*t*(t-1)-14*(m+t-1)*(m+t-2) =
      6*(m-4)^2+197*(m-4)*(t-2)+126*(t-2)^2+10*(m-4)^2*(t-2)^2+
      75*(m-4)*(t-2)^2+30*(m-4)^2*(t-2)+24*(m-4)+294*(t-2) := by grind
  have h8 : 0 ≤ 197*(m-4)*(t-2) := Int.mul_nonneg (by omega) h1
  have h9 : 0 ≤ 10*(m-4)^2*(t-2)^2 := Int.mul_nonneg (by omega) h3
  have ha : 0 ≤ 75*(m-4)*(t-2)^2 := Int.mul_nonneg (by omega) h3
  have hb : 0 ≤ 30*(m-4)^2*(t-2) := Int.mul_nonneg (by omega) h1
  omega

#print axioms overlapFourBudget
#print axioms markFirst
#print axioms markSecond

/-- Literal words of length n, weight k, and alphabet {0,...,q-1}. -/
def words (q : Nat) : Nat → Nat → List (List Nat)
  | 0, k => if k = 0 then [[]] else []
  | n+1, k => ((List.range (min q (k+1))).flatMap fun a =>
        (words q n (k-a)).map (fun w => a :: w))

def moment (w : List Nat) := (w.zipIdx.map fun (a,i) => a*i).sum

def rotations (w : List Nat) := (List.range w.length).map fun i => w.drop i ++ w.take i

def cop (w : List Nat) := w.length / (rotations w).eraseDups.length

def leastRotation (w : List Nat) : Bool := (rotations w).all fun z => decide (w ≤ z)

def multisets (n k r q : Nat) : Nat :=
  ((words q n k).filter fun w => moment w % n == r).length

def necklaces (n k r q : Nat) : Nat :=
  ((words q n k).filter fun w => leastRotation w && r % cop w == 0).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octary_literal_even : multisets 6 6 0 8 = 80 ∧ necklaces 6 6 0 8 = 80 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octary_literal_odd : multisets 6 6 1 8 = 75 ∧ necklaces 6 6 1 8 = 75 := by decide

#print axioms octary_literal_even
#print axioms octary_literal_odd
