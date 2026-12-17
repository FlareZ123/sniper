import LoopyConverse5Core
namespace LoopyConverse5
set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem graphSmall0 : (small 0).length=47 ∧ simple 23 (small 0)=true ∧ connected 23 (small 0)=true := by decide
theorem graphSmall1 : (small 1).length=47 ∧ simple 23 (small 1)=true ∧ connected 23 (small 1)=true := by decide
theorem graphLarge0 : (large 0).length=47 ∧ simple 26 (large 0)=true ∧ connected 26 (large 0)=true := by decide
theorem graphLarge1 : (large 1).length=47 ∧ simple 26 (large 1)=true ∧ connected 26 (large 1)=true := by decide

def gen0 : List Nat := [1,0,2,3]
def gen1 : List Nat := [0,2,1,3]
def gen2 : List Nat := [0,1,3,2]

theorem smallT0 : transport 16 smallBase smallAction 0 gen0 = true ∧ transport 16 smallBase smallAction 1 gen0 = true := by decide
theorem smallT1 : transport 16 smallBase smallAction 0 gen1 = true ∧ transport 16 smallBase smallAction 1 gen1 = true := by decide
theorem smallT2 : transport 16 smallBase smallAction 0 gen2 = true ∧ transport 16 smallBase smallAction 1 gen2 = true := by decide
theorem largeT0 : transport 19 largeBase largeAction 0 gen0 = true ∧ transport 19 largeBase largeAction 1 gen0 = true := by decide
theorem largeT1 : transport 19 largeBase largeAction 0 gen1 = true ∧ transport 19 largeBase largeAction 1 gen1 = true := by decide
theorem largeT2 : transport 19 largeBase largeAction 0 gen2 = true ∧ transport 19 largeBase largeAction 1 gen2 = true := by decide

theorem compsSmall : ([0,1] : List Nat).all (fun s => compCheck 16 (smallBase s) (smallComps s)) = true := by decide
theorem compsLarge : ([0,1] : List Nat).all (fun s => compCheck 19 (largeBase s) (largeComps s)) = true := by decide

#print axioms graphSmall0
#print axioms graphSmall1
#print axioms graphLarge0
#print axioms graphLarge1
#print axioms smallT0
#print axioms smallT1
#print axioms smallT2
#print axioms largeT0
#print axioms largeT1
#print axioms largeT2
#print axioms compsSmall
#print axioms compsLarge
end LoopyConverse5
