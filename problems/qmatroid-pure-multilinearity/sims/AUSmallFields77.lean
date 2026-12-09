import Std
namespace AUSmallFields77
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def present (mask row col : Nat) : Bool :=
  let d := (col + 5 - row) % 5
  d != 0 && ((mask >>> (d-1)) &&& 1) == 1

def restricted (mask j k row : Nat) : List Nat :=
  (List.range 5).filter (fun col => col != j && col != k && present mask row col)

def obstruction (mask j k : Nat) : Bool :=
  let a := restricted mask j k j
  let b := restricted mask j k k
  j != k && !a.isEmpty && !b.isEmpty && (a != b || a.length > 2)

theorem cyclic_support_obstruction :
    (List.range 15).all (fun m =>
      (List.range 5).any (fun j => (List.range 5).any (obstruction (m+1) j))) = true := by decide

theorem unique_high (q a b : Nat) (hq : 3 <= q) (ha : q <= a) (hb : q <= b) : 6 <= a+b := by omega
theorem degree5_unique (q a b : Nat) (hq : 3 <= q) (ha : q <= a) (hb : q <= b) : 5 < a+b := by omega
theorem degree6_q4_unique (a b : Nat) (ha : 4 <= a) (hb : 4 <= b) : 6 < a+b := by omega
theorem degree6_q3_overlap (a b r : Nat) (ha : 3 <= a) (hb : 3 <= b) (h : a+b+r = 6) : a = 3 ∧ b = 3 ∧ r = 0 := by omega
theorem degree4_q3_support (a b r : Nat) (h : a+b+r = 4) (ha : 3 <= a) (hb : 1 <= b) : a = 3 ∧ b = 1 ∧ r = 0 := by omega
theorem degree5_q3_triple (a b c r : Nat) (h : a+b+c+r = 5) (ha : 3 <= a) (hb : 1 <= b) (hc : 1 <= c) : a = 3 ∧ b = 1 ∧ c = 1 ∧ r = 0 := by omega
theorem degree5_q4_triple_impossible (a b c r : Nat) (h : a+b+c+r = 5) (ha : 4 <= a) (hb : 1 <= b) (hc : 1 <= c) : False := by omega
theorem cubic_budget (star anti : Nat) (h : 2*star + 3*anti = 3) : star = 0 ∧ anti = 1 := by omega
def reducedExponent (q a : Nat) : Nat := if a = 0 then 0 else 1 + (a-1) % (q-1)
theorem cubic_reduced (a : Nat) (ha : a <= 3) : reducedExponent 3 a <= a := by
  unfold reducedExponent
  split <;> omega
theorem quartic_reduced (a : Nat) (ha : a <= 4) : reducedExponent 4 a <= a := by
  unfold reducedExponent
  split <;> omega
theorem reduced_positive (q a : Nat) (ha : a > 0) : reducedExponent q a > 0 := by
  unfold reducedExponent
  simp [Nat.ne_of_gt ha]; omega

#print axioms cyclic_support_obstruction
#print axioms degree5_unique
#print axioms degree6_q4_unique
#print axioms degree6_q3_overlap
#print axioms degree4_q3_support
#print axioms degree5_q3_triple
#print axioms degree5_q4_triple_impossible
#print axioms cubic_budget
#print axioms cubic_reduced
#print axioms quartic_reduced
#print axioms reduced_positive
end AUSmallFields77
