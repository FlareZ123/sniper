import MinDArm90Budget7Defs
import MinDArm90Budget7Part1
import MinDArm90Budget7Part2
import MinDArm90Budget7Part3
import MinDArm90Budget7Part4
import MinDArm90Budget7Part5
import MinDArm90Budget7Part6
import MinDArm90Budget7Part7
import MinDArm90Budget7Part8
import MinDArm90Budget7Part9
import MinDArm90Budget7Part10
import MinDArm90Budget7Part11
import MinDArm90Budget7Part12
import MinDArm90Budget7Part13
import MinDArm90Budget7Part14
import MinDArm90Budget7Part15
import MinDArm90Budget7Part16
namespace MinDArm90Budget7
def firstTable : List Nat := group1 ++ group2 ++ group3 ++ group4 ++ group5 ++ group6 ++ group7 ++ group8 ++ group9 ++ group10 ++ group11 ++ group12 ++ group13 ++ group14 ++ group15 ++ group16
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem firsts_complete : firsts = firstTable := by decide
#print axioms firsts_complete
theorem allExcluded : firsts.all verify = true := by
  rw [firsts_complete]
  simp [firstTable, group1_all, group2_all, group3_all, group4_all, group5_all, group6_all, group7_all, group8_all, group9_all, group10_all, group11_all, group12_all, group13_all, group14_all, group15_all, group16_all]
#print axioms allExcluded
end MinDArm90Budget7
