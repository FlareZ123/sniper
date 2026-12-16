import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace LadderShell4Local11

-- Connection of a four-set is equivalent to crossing every 1+3 and 2+2 cut.
theorem blocked_iff_square_singleton (e01 e02 e03 e04 e12 e13 e14 e23 e24 e34 : Bool)
  (htri : (!((e01 && e02 && e12)) && !((e01 && e03 && e13)) && !((e01 && e04 && e14)) && !((e02 && e03 && e23)) && !((e02 && e04 && e24)) && !((e03 && e04 && e34)) && !((e12 && e13 && e23)) && !((e12 && e14 && e24)) && !((e13 && e14 && e34)) && !((e23 && e24 && e34))) = true)
  (hdeg : !((e01 && e02 && e03 && e04)) = true) :
  (!(((e12 || e13 || e14) && (e12 || e23 || e24) && (e13 || e23 || e34) && (e14 || e24 || e34) && (e13 || e14 || e23 || e24) && (e12 || e14 || e23 || e34) && (e12 || e13 || e24 || e34))) && ((e02 || e03 || e04) && (e02 || e23 || e24) && (e03 || e23 || e34) && (e04 || e24 || e34) && (e03 || e04 || e23 || e24) && (e02 || e04 || e23 || e34) && (e02 || e03 || e24 || e34)) && ((e01 || e03 || e04) && (e01 || e13 || e14) && (e03 || e13 || e34) && (e04 || e14 || e34) && (e03 || e04 || e13 || e14) && (e01 || e04 || e13 || e34) && (e01 || e03 || e14 || e34)) && ((e01 || e02 || e04) && (e01 || e12 || e14) && (e02 || e12 || e24) && (e04 || e14 || e24) && (e02 || e04 || e12 || e14) && (e01 || e04 || e12 || e24) && (e01 || e02 || e14 || e24)) && ((e01 || e02 || e03) && (e01 || e12 || e13) && (e02 || e12 || e23) && (e03 || e13 || e23) && (e02 || e03 || e12 || e13) && (e01 || e03 || e12 || e23) && (e01 || e02 || e13 || e23))) = ((e03 && e04 && e02 && !e01 && e13 && e14 && !e34 && !e23 && !e24 && !e12) || (e02 && e04 && e03 && !e01 && e12 && e14 && !e24 && !e23 && !e34 && !e13) || (e02 && e03 && e04 && !e01 && e12 && e13 && !e23 && !e24 && !e34 && !e14) || (e03 && e04 && e01 && !e02 && e23 && e24 && !e34 && !e13 && !e14 && !e12) || (e01 && e04 && e03 && !e02 && e12 && e24 && !e14 && !e13 && !e34 && !e23) || (e01 && e03 && e04 && !e02 && e12 && e23 && !e13 && !e14 && !e34 && !e24) || (e02 && e04 && e01 && !e03 && e23 && e34 && !e24 && !e12 && !e14 && !e13) || (e01 && e04 && e02 && !e03 && e13 && e34 && !e14 && !e12 && !e24 && !e23) || (e01 && e02 && e04 && !e03 && e13 && e23 && !e12 && !e14 && !e24 && !e34) || (e02 && e03 && e01 && !e04 && e24 && e34 && !e23 && !e12 && !e13 && !e14) || (e01 && e03 && e02 && !e04 && e14 && e34 && !e13 && !e12 && !e23 && !e24) || (e01 && e02 && e03 && !e04 && e14 && e24 && !e12 && !e13 && !e23 && !e34)) := by
  cases e01 <;> cases e02 <;> cases e03 <;> cases e04 <;> cases e12 <;> cases e13 <;> cases e14 <;> cases e23 <;> cases e24 <;> cases e34 <;> simp_all

-- Root 0, later neighbors 1,2, old nonneighbor 3, incoming nonneighbor 4.
theorem rooted_two_swap (e01 e02 e03 e04 e12 e13 e14 e23 e24 e34 : Bool) (h : (e01 && e02 && !e03 && !e04 && !e13 && !e23) = true) :
  (((e01 || e03 || e04) && (e01 || e13 || e14) && (e03 || e13 || e34) && (e04 || e14 || e34) && (e03 || e04 || e13 || e14) && (e01 || e04 || e13 || e34) && (e01 || e03 || e14 || e34)) && ((e02 || e03 || e04) && (e02 || e23 || e24) && (e03 || e23 || e34) && (e04 || e24 || e34) && (e03 || e04 || e23 || e24) && (e02 || e04 || e23 || e34) && (e02 || e03 || e24 || e34))) = (e14 && e24 && e34) := by
  cases e01 <;> cases e02 <;> cases e03 <;> cases e04 <;> cases e12 <;> cases e13 <;> cases e14 <;> cases e23 <;> cases e24 <;> cases e34 <;> simp_all

theorem rooted_one_split (e01 e02 e03 e12 e13 e23 : Bool) (h : (e01 && !e02 && !e03) = true) :
  ((e01 || e02 || e03) && (e01 || e12 || e13) && (e02 || e12 || e23) && (e03 || e13 || e23) && (e02 || e03 || e12 || e13) && (e01 || e03 || e12 || e23) && (e01 || e02 || e13 || e23)) = ((e12 && e13) || ((e12 || e13) && e23)) := by
  cases e01 <;> cases e02 <;> cases e03 <;> cases e12 <;> cases e13 <;> cases e23 <;> simp_all

#print axioms blocked_iff_square_singleton
#print axioms rooted_two_swap
#print axioms rooted_one_split
end LadderShell4Local11
