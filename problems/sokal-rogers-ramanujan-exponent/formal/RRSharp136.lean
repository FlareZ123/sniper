import Std

namespace RRSharp136
set_option maxRecDepth 100000
set_option maxHeartbeats 2000000

-- Exact positive-denominator scalar comparisons for the analytic proof.
-- 16209796869/3906250000000 < 1
theorem tail_ratio_0 : (16209796869 : Nat)*1 < 1*3906250000000 := by decide
-- 251504213298683259908769797617073541/185491571575689315795898437500000000000000 < 1/100000
theorem tail_bound_0 : (251504213298683259908769797617073541 : Nat)*100000 < 1*185491571575689315795898437500000000000000 := by decide
-- 145888171821/31250000000000 < 1
theorem tail_ratio_1 : (145888171821 : Nat)*1 < 1*31250000000000 := by decide
-- 27944912588742584434307755290785949/4634873841431587934494018554687500000000 < 1/100000
theorem tail_bound_1 : (27944912588742584434307755290785949 : Nat)*100000 < 1*4634873841431587934494018554687500000000 := by decide
-- 8957055075436083925014006031669/2384185791015625000000000000000 < 126/25
theorem negative_u_rouche : (8957055075436083925014006031669 : Nat)*25 < 126*2384185791015625000000000000000 := by decide
-- 159683654234254791334201682301/500000000000000000000000000000 < 21/50
theorem outer_small_u : (159683654234254791334201682301 : Nat)*50 < 21*500000000000000000000000000000 := by decide
-- 74088/15625 < 5
theorem outer_power : (74088 : Nat)*1 < 5*15625 := by decide
-- 502125137994361119/389257555468750000 < 36/25
theorem endpoint_roots : (502125137994361119 : Nat)*25 < 36*389257555468750000 := by decide
-- 575907380207198109/388984066562500000 < 13/5
theorem endpoint_crit : (575907380207198109 : Nat)*5 < 13*388984066562500000 := by decide
-- 18267484650390266109/99848304820000000000 < 3/10
theorem endpoint_crit_small : (18267484650390266109 : Nat)*10 < 3*99848304820000000000 := by decide
-- 24704387812056954283/399494349400000000000 < 17/100
theorem endpoint_H : (24704387812056954283 : Nat)*100 < 17*399494349400000000000 := by decide
-- 184254704111786563017/1599291116755000000000 < 1/5
theorem endpoint_crit_tight : (184254704111786563017 : Nat)*5 < 1*1599291116755000000000 := by decide
-- 105405031169916424223/3198818527925000000000 < 13/200
theorem endpoint_H_positive : (105405031169916424223 : Nat)*200 < 13*3198818527925000000000 := by decide
-- 50/179 < 1/2
theorem ray_small : (50 : Nat)*2 < 1*179 := by decide
-- 1874999999980780095721/625000000000000000000 < 3
theorem sqrt3_lower : (1874999999980780095721 : Nat)*1 < 3*625000000000000000000 := by decide
-- 3 < 30000000000038891693049/10000000000000000000000
theorem sqrt3_upper : (3 : Nat)*10000000000000000000000 < 30000000000038891693049*1 := by decide
-- 73/100 < 81/100
theorem cut_modulus : (73 : Nat)*100 < 81*100 := by decide
-- 1/5 < 1440/6481
theorem sin2_lower_0 : (1 : Nat)*6481 < 1440*5 := by decide
-- 1/25 < 29608429041/272223782641
theorem sin3_squared_lower_0 : (1 : Nat)*272223782641 < 29608429041*25 := by decide
-- 1/5 < 15/17
theorem sin2_lower_1 : (1 : Nat)*17 < 15*5 := by decide
-- 1/25 < 9801/9826
theorem sin3_squared_lower_1 : (1 : Nat)*9826 < 9801*25 := by decide
-- 1/16000 < 343/5200000
theorem mass_lower : (1 : Nat)*5200000 < 343*16000 := by decide

theorem cutoff_45 : (84 : Nat)^45 > 80000*65^45 := by decide
theorem growth : (84 : Nat) > 65 := by decide
#print axioms tail_ratio_0
#print axioms tail_bound_0
#print axioms tail_ratio_1
#print axioms tail_bound_1
#print axioms negative_u_rouche
#print axioms outer_small_u
#print axioms outer_power
#print axioms endpoint_roots
#print axioms endpoint_crit
#print axioms endpoint_crit_small
#print axioms endpoint_H
#print axioms endpoint_crit_tight
#print axioms endpoint_H_positive
#print axioms ray_small
#print axioms sqrt3_lower
#print axioms sqrt3_upper
#print axioms cut_modulus
#print axioms sin2_lower_0
#print axioms sin3_squared_lower_0
#print axioms sin2_lower_1
#print axioms sin3_squared_lower_1
#print axioms mass_lower
#print axioms cutoff_45
#print axioms growth
end RRSharp136
