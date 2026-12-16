import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DependentBinary13

-- These are the arithmetic implications used after the module bounds.
theorem paired_w2_small (n q h : Nat) (hh : 1 <= h)
    (H : n <= q + 2) : n <= q + 2 + h := by omega

theorem paired_w2_two (n q h : Nat) (hh : 2 <= h)
    (H : n <= q + 4) : n <= q + 2 + h := by omega

theorem paired_w3_zero (n q h : Nat) (hh : 1 <= h)
    (H : 2*n <= q + 4) : 2*n <= q + 3 + h := by omega

theorem paired_w3_one (n q h : Nat) (H : n <= q + 2) :
    n <= q + 3 + h := by omega

theorem invariant_lift_small :
    (List.range 5).all (fun w =>
      (List.range (w+1)).all (fun b =>
        decide (b = 0 ∨ w = 0 ∨ w - 1 <= b*(w-b)+b*(b-1)/2))) = true := by decide

-- The numerical valuation gate, independent of the analytic group bridge.
theorem rank_three_gate (r L c b : Nat) (hb : c+1 <= b) :
    r + c + 1 <= r + b := by omega

theorem rank_four_gate (r c a : Nat) (ha : 3 <= a) :
    r+c+3 <= r+c+a := by omega

-- Independent finite stabilizer census in GL(3,2), all spanning masks.
def xor (x y : Nat) : Nat := Nat.xor x y

def basis3 (a b c : Nat) : Bool :=
  a != 0 && b != 0 && c != 0 && b != a && c != a && c != b && c != xor a b

def bases3 : List (Nat × Nat × Nat) :=
  (List.range 8).flatMap fun a => (List.range 8).flatMap fun b =>
  ((List.range 8).filter (basis3 a b)).map fun c => (a,b,c)

def act3 (m : Nat × Nat × Nat) (v : Nat) : Nat :=
  xor (xor (if v.testBit 0 then m.1 else 0)
           (if v.testBit 1 then m.2.1 else 0))
      (if v.testBit 2 then m.2.2 else 0)

def mask3 (m : Nat × Nat × Nat) (s : Nat) : Nat :=
  (List.range 7).foldl (fun acc i =>
     if s.testBit i then acc + 2^(act3 m (i+1)-1) else acc) 0

def spans3 (s : Nat) : Bool := bases3.any fun (a,b,c) =>
  s.testBit (a-1) && s.testBit (b-1) && s.testBit (c-1)

def stab3 (s : Nat) : Nat := (bases3.filter fun m => mask3 m s == s).length

theorem gl3_size : bases3.length = 168 := by decide

theorem span3_stabilizers :
    (List.range 128).all (fun s =>
       !spans3 s || ((stab3 s == 6) || (stab3 s == 8) ||
         (stab3 s == 24) || (stab3 s == 168))) = true := by decide

#print axioms paired_w2_small
#print axioms paired_w2_two
#print axioms paired_w3_zero
#print axioms paired_w3_one
#print axioms invariant_lift_small
#print axioms rank_three_gate
#print axioms rank_four_gate
#print axioms gl3_size
#print axioms span3_stabilizers

end DependentBinary13
