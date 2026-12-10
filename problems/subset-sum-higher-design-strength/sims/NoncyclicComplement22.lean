import Std
namespace NoncyclicComplement22

def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k)/(k+1)

def genericMargin (d p L0 S cB : Nat) : Prop :=
  let L := S*L0
  let m := d*L
  let U := C (d*(L-L/p)-1) (L0-L0/p-1)
  let W := C ((d-1)*L-2) cB
  m*m*p*p*L*L0*W+7*m*m*m*U < 4*U*W

theorem generic_11_3 : genericMargin 3 11 11 11 5 := by unfold genericMargin; decide
theorem generic_7_5 : genericMargin 5 7 7 7 5 := by unfold genericMargin; decide
theorem generic_7_3 : genericMargin 3 7 7 49 4 := by unfold genericMargin; decide

def primitiveMargin (d L cB : Nat) : Prop :=
  let m := d*L
  m*m*(d-1)^2 < (d-2)*C ((d-1)*L-2) cB

theorem primitive_3_49 : primitiveMargin 3 49 4 := by unfold primitiveMargin; decide
theorem primitive_3_125 : primitiveMargin 3 125 3 := by unfold primitiveMargin; decide
theorem primitive_7_25 : primitiveMargin 7 25 4 := by unfold primitiveMargin; decide
theorem primitive_3_25 : primitiveMargin 3 25 4 := by unfold primitiveMargin; decide

def homoMargin (d L K cA cB scale : Nat) : Prop :=
  let U := C (d*(L-L/5)-1) cA
  let W := C ((d-1)*L-2) cB
  scale*(300*K*W+16*d*(1+K)*U) < 12*U*W

theorem homo_small : homoMargin 3 125 25 3 3 4 := by unfold homoMargin; decide
theorem homo_large : homoMargin 3 125 25 6 5 (375*375) := by unfold homoMargin; decide

-- The q>=2 same-quotient coefficient gap for d,L>=5.
theorem square_margin (d L : Int) (hd : 5 <= d) (hL : 5 <= L) :
  2*(d-1)*(d*L+1) < (d-2)*(d-2)*L*L := by
  have h0 : 0 <= (d-5)*(3*d-4) := Int.mul_nonneg (by omega) (by omega)
  have h1 : 2*d*(d-1)+(d-1) <= 5*(d-2)*(d-2) := by grind
  have h2 := Int.mul_le_mul_of_nonneg_right hL (show 0 <= (d-2)*(d-2) by exact Int.mul_nonneg (by omega) (by omega))
  have h3 := Int.mul_le_mul_of_nonneg_right (show 2*d*(d-1)+(d-1) <= L*(d-2)*(d-2) by grind) (show 0 <= L by omega)
  have h4 : 0 < (d-1)*(L-2) := Int.mul_pos (by omega) (by omega)
  grind

theorem q1_margin (d L : Int) (hd : 5 <= d) (hL : 5 <= L) :
    4*(d-1) < (d-1)*L-1 := by
  have h : 0 <= (L-5)*(d-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem sole_q1_negative (d p L : Int) (hd : 3 <= d) (hp : 5 <= p) (hL : p <= L) :
    p+2*d-d*L < 0 := by
  have h1 := Int.mul_le_mul_of_nonneg_left hL (show 0 <= d by omega)
  have h2 : 0 <= (d-3)*(p-5) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Complete C25 x C5, d=3 primitive order-five size band.
def sign (q : Nat) : Int := if q%2=0 then 1 else -1
def finiteA (k : Nat) : Int := ([1,2,3,4] : List Nat).foldl (fun ans s =>
  let q := (k-s)/5
  let r := (k-s)%5+1
  ans+sign q*((r : Int)*(C 73 q : Int)-5*(if q=0 then 0 else (C 72 (q-1) : Int)))) 0

def finiteCheck (k : Nat) : Bool := decide (16*C 24 (k/15) < (finiteA k).natAbs)
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem finite_162 : (List.range 162).all (fun t => finiteCheck (t+25)) = true := by decide

#print axioms finite_162
#print axioms generic_11_3
#print axioms generic_7_5
#print axioms generic_7_3
#print axioms primitive_3_49
#print axioms primitive_3_125
#print axioms primitive_7_25
#print axioms primitive_3_25
#print axioms homo_small
#print axioms homo_large
#print axioms square_margin
#print axioms q1_margin
#print axioms sole_q1_negative
end NoncyclicComplement22
