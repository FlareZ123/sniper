import Std.Tactic.BVDecide

/-! Independent SAT-based Lean certificate (bv_decide in Lean 4.36 uses a
native-checking axiom). Each mask represents a subset of the 21 edges.
All sums are 5-bit unsigned, so the cardinality (at most 21) and degrees
(at most 5) cannot overflow. Incidence comes from HallGadget42.lean. -/
namespace HallSAT42
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def selected (m : BitVec 21) (i : Nat) : BitVec 5 :=
  (BitVec.ofBool (m.getLsbD i)).zeroExtend 5
def d0 (m : BitVec 21) : BitVec 5 := selected m 0 + selected m 12 + selected m 13 + selected m 19
def d1 (m : BitVec 21) : BitVec 5 := selected m 1 + selected m 4 + selected m 9 + selected m 11 + selected m 12
def d2 (m : BitVec 21) : BitVec 5 := selected m 0 + selected m 1 + selected m 2 + selected m 5 + selected m 12
def d3 (m : BitVec 21) : BitVec 5 := selected m 3 + selected m 5 + selected m 7 + selected m 8 + selected m 10
def d4 (m : BitVec 21) : BitVec 5 := selected m 8 + selected m 12 + selected m 14 + selected m 17 + selected m 18
def d5 (m : BitVec 21) : BitVec 5 := selected m 4 + selected m 10 + selected m 17 + selected m 19 + selected m 20
def d6 (m : BitVec 21) : BitVec 5 := selected m 6 + selected m 9 + selected m 13 + selected m 14 + selected m 16
def d7 (m : BitVec 21) : BitVec 5 := selected m 0 + selected m 6 + selected m 9 + selected m 15 + selected m 19
def d8 (m : BitVec 21) : BitVec 5 := selected m 4 + selected m 7 + selected m 8 + selected m 11 + selected m 13
def d9 (m : BitVec 21) : BitVec 5 := selected m 1 + selected m 6 + selected m 11 + selected m 15 + selected m 20
def d10 (m : BitVec 21) : BitVec 5 := selected m 2 + selected m 7 + selected m 14 + selected m 15 + selected m 16
def d11 (m : BitVec 21) : BitVec 5 := selected m 5 + selected m 7 + selected m 13 + selected m 16 + selected m 17
def d12 (m : BitVec 21) : BitVec 5 := selected m 3 + selected m 5 + selected m 10 + selected m 18 + selected m 20
def d13 (m : BitVec 21) : BitVec 5 := selected m 10 + selected m 11 + selected m 15 + selected m 17 + selected m 18
def d14 (m : BitVec 21) : BitVec 5 := selected m 2 + selected m 3 + selected m 9 + selected m 14 + selected m 20
def d15 (m : BitVec 21) : BitVec 5 := selected m 1 + selected m 2 + selected m 3 + selected m 4 + selected m 19
def d16 (m : BitVec 21) : BitVec 5 := selected m 0 + selected m 6 + selected m 8 + selected m 16 + selected m 18
def count (m : BitVec 21) : BitVec 5 := selected m 0 + selected m 1 + selected m 2 + selected m 3 + selected m 4 + selected m 5 + selected m 6 + selected m 7 + selected m 8 + selected m 9 + selected m 10 + selected m 11 + selected m 12 + selected m 13 + selected m 14 + selected m 15 + selected m 16 + selected m 17 + selected m 18 + selected m 19 + selected m 20

theorem capTwo (m : BitVec 21)
    (h0 : d0 m ≤ 2)
    (h1 : d1 m ≤ 3)
    (h2 : d2 m ≤ 3)
    (h3 : d3 m ≤ 3)
    (h4 : d4 m ≤ 3)
    (h5 : d5 m ≤ 3)
    (h6 : d6 m ≤ 3)
    (h7 : d7 m ≤ 3)
    (h8 : d8 m ≤ 3)
    (h9 : d9 m ≤ 3)
    (h10 : d10 m ≤ 3)
    (h11 : d11 m ≤ 3)
    (h12 : d12 m ≤ 3)
    (h13 : d13 m ≤ 3)
    (h14 : d14 m ≤ 3)
    (h15 : d15 m ≤ 3)
    (h16 : d16 m ≤ 3)
    : count m ≤ 11 := by
  simp only [d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14, d15, d16, count, selected] at *
  bv_decide

theorem capThree (m : BitVec 21)
    (h0 : d0 m ≤ 3)
    (h1 : d1 m ≤ 3)
    (h2 : d2 m ≤ 3)
    (h3 : d3 m ≤ 3)
    (h4 : d4 m ≤ 3)
    (h5 : d5 m ≤ 3)
    (h6 : d6 m ≤ 3)
    (h7 : d7 m ≤ 3)
    (h8 : d8 m ≤ 3)
    (h9 : d9 m ≤ 3)
    (h10 : d10 m ≤ 3)
    (h11 : d11 m ≤ 3)
    (h12 : d12 m ≤ 3)
    (h13 : d13 m ≤ 3)
    (h14 : d14 m ≤ 3)
    (h15 : d15 m ≤ 3)
    (h16 : d16 m ≤ 3)
    : count m ≤ 12 := by
  simp only [d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14, d15, d16, count, selected] at *
  bv_decide

#print axioms capTwo
#print axioms capThree
end HallSAT42
