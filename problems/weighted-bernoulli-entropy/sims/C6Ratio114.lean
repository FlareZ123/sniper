import Std.Tactic

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Unreduced positive rational arithmetic. All comparisons are kernel-reduced
-- natural cross products, without native_decide or external oracles.
structure Fr where
  num : Nat
  den : Nat

def F (a b : Nat) : Fr := ⟨a,b⟩
def Fr.add (x y : Fr) : Fr := F (x.num*y.den+y.num*x.den) (x.den*y.den)
def Fr.sub (x y : Fr) : Fr := F (x.num*y.den-y.num*x.den) (x.den*y.den)
def Fr.mul (x y : Fr) : Fr := F (x.num*y.num) (x.den*y.den)
def Fr.div (x y : Fr) : Fr := F (x.num*y.den) (x.den*y.num)
def Fr.pow (x : Fr) (n : Nat) : Fr := F (x.num^n) (x.den^n)
def Fr.lt (x y : Fr) : Prop := x.num*y.den < y.num*x.den
instance (x y : Fr) : Decidable (x.lt y) := inferInstanceAs (Decidable (x.num*y.den < y.num*x.den))
def A (p : Fr) : Fr := (F 1 1).sub (p.mul ((F 1 1).sub p))
def U (p : Fr) : Fr := (F 1 1).sub ((F 3 1).mul (p.mul ((F 1 1).sub p)))
def s (p : Fr) : Fr := (F 1 1).sub ((F 2 1).mul p)
-- sqrt(x)^n <= x^(n/2)*(1+x)/2 when n is odd, by AM-GM.
def powUpper (x : Fr) (n : Nat) : Fr :=
  (x.pow (n/2)).mul (if n % 2 = 0 then F 1 1 else ((F 1 1).add x).div (F 2 1))
def deltaUpper (p : Fr) (b c : Nat) : Fr :=
  let m := 29-b-c
  let first := ((F 2 1).mul (powUpper (A p) m)).mul ((powUpper (U p) b).mul ((s p).pow c))
  (first.add ((F 2 1).mul (powUpper (U p) (m+b)))).add ((s p).pow (m+c))
def mixRatio (x : Fr) : Fr := ((F 1 1).sub x).div ((F 1 1).add x)

theorem parity_gate : (F 56 81).lt (mixRatio ((F 7 8).pow 13)) := by decide
theorem ternary_gate_low : (F 2 7).lt (mixRatio ((F 2 1).mul ((U (F 1 16)).pow 7))) := by decide
theorem ternary_gate_high : (F 2 3).lt (mixRatio ((F 2 1).mul ((U (F 1 8)).pow 7))) := by decide
theorem mixed_triplet_gate : (F 0 1).lt (((F 1 1).sub (F 2 3)).sub (F 5 27)) := by decide

theorem corner_low_00 : (deltaUpper (F 1 16) 0 0).lt (F 167 171) := by decide
theorem corner_low_0c : (deltaUpper (F 1 16) 0 12).lt (F 167 171) := by decide
theorem corner_low_b0 : (deltaUpper (F 1 16) 13 0).lt (F 167 171) := by decide
theorem corner_low_bc : (deltaUpper (F 1 16) 13 12).lt (F 167 171) := by decide

theorem corner_mid_00 : (deltaUpper (F 1 14) 0 0).lt (F 47 51) := by decide
theorem corner_mid_0c : (deltaUpper (F 1 14) 0 12).lt (F 47 51) := by decide
theorem corner_mid_b0 : (deltaUpper (F 1 14) 13 0).lt (F 47 51) := by decide
theorem corner_mid_bc : (deltaUpper (F 1 14) 13 12).lt (F 47 51) := by decide

theorem corner_high_00 : (deltaUpper (F 1 8) 0 0).lt (F 7 11) := by decide
theorem corner_high_0c : (deltaUpper (F 1 8) 0 12).lt (F 7 11) := by decide
theorem corner_high_b0 : (deltaUpper (F 1 8) 13 0).lt (F 7 11) := by decide
theorem corner_high_bc : (deltaUpper (F 1 8) 13 12).lt (F 7 11) := by decide

def sparseBound (r : Nat) : Fr :=
  let s0 := F 7 8
  let u0 := F 211 256
  let a := (F (20*r) 1).mul (s0.pow (2*r-1))
  let b := (F 48 1).mul (s0.pow (2*r))
  (a.add b).div (((F 1 1).sub (s0.pow (2*r))).mul (u0.pow 4))
theorem sparse_gate : (sparseBound 27).lt (F 4 3) := by decide

#print axioms parity_gate
#print axioms ternary_gate_low
#print axioms ternary_gate_high
#print axioms mixed_triplet_gate
#print axioms corner_low_00
#print axioms corner_low_0c
#print axioms corner_low_b0
#print axioms corner_low_bc
#print axioms corner_mid_00
#print axioms corner_mid_0c
#print axioms corner_mid_b0
#print axioms corner_mid_bc
#print axioms corner_high_00
#print axioms corner_high_0c
#print axioms corner_high_b0
#print axioms corner_high_bc
#print axioms sparse_gate

-- Complete-square sparse bound, with r >= 20-k. All operands nonnegative.
def sparseSquareBound (r k : Nat) : Fr :=
  let s0 := F 7 8
  let u0 := F 211 256
  let pq0 := F 15 256
  let a := (F (r*k) (r-1)).div pq0
  let b := ((F (9*k*(k-1)) (32*r*(r-1))).mul (s0.pow 2)).div (pq0.pow 2)
  let rr := s0.pow (2*r)
  ((F 2 1).mul ((a.add b).mul rr)).div ((((F 1 1).sub rr).pow 2).mul (u0.pow k))
theorem sparse_two : (sparseSquareBound 18 2).lt (F 8 3) := by decide
theorem sparse_three : (sparseSquareBound 17 3).lt (F 6 1) := by decide
theorem sparse_four : (sparseSquareBound 16 4).lt (F 32 3) := by decide
-- Exact length-17 failure, using literal numerator totals at p=1/16.
theorem sharp_failure : 225 * (802870479837562501 : Nat) < 2 * 111674156744036503125 := by decide
#print axioms sparse_two
#print axioms sparse_three
#print axioms sparse_four
#print axioms sharp_failure
