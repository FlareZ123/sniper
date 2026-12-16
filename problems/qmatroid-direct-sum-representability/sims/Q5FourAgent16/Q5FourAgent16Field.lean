import Q5FourAgent16Data
namespace Q5FourAgent16
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem frob0 : pow5 5 = 3125 := by decide

theorem frob1 : pow5 3125 = 47410505 := by decide

theorem frob2 : pow5 47410505 = 36846398 := by decide

theorem frob3 : pow5 36846398 = 29301665 := by decide

theorem frob4 : pow5 29301665 = 32593336 := by decide

theorem frob5 : pow5 32593336 = 44529977 := by decide

theorem frob6 : pow5 44529977 = 32027003 := by decide

theorem frob7 : pow5 32027003 = 29165107 := by decide

theorem frob8 : pow5 29165107 = 45494749 := by decide

theorem frob9 : pow5 45494749 = 44428123 := by decide

theorem frob10 : pow5 44428123 = 5 := by decide

theorem no_roots : (List.range 5).all (fun x => polyEval x != 0) = true := by decide

theorem prod0_0 : mul 1 5 = 5 := by decide

theorem prod1_0 : mul 1 25 = 25 := by decide

theorem prod1_1 : mul 5 25 = 125 := by decide

theorem prod2_0 : mul 1 12991405 = 12991405 := by decide

theorem prod2_1 : mul 5 12991405 = 47217831 := by decide

theorem prod2_2 : mul 25 12991405 = 17812854 := by decide

theorem prod2_3 : mul 125 12991405 = 22574426 := by decide

theorem prod3_0 : mul 1 30769766 = 30769766 := by decide

theorem prod3_1 : mul 5 30769766 = 41299873 := by decide

theorem prod3_2 : mul 25 30769766 = 38691689 := by decide

theorem prod3_3 : mul 125 30769766 = 34033838 := by decide

theorem prod3_4 : mul 12991405 30769766 = 11746555 := by decide

theorem prod3_5 : mul 47217831 30769766 = 42931081 := by decide

theorem prod3_6 : mul 17812854 30769766 = 35519729 := by decide

theorem prod3_7 : mul 22574426 30769766 = 25986538 := by decide

theorem kernel_data : invOK = true ∧ kernelOK = true := by decide

theorem rational_specialization :
  (List.zipWith (fun (dn : Nat × Nat) r => dn.1 != 0 && mul dn.1 r == dn.2) denNums ratios).all id = true := by decide

#print axioms frob0
#print axioms frob1
#print axioms frob2
#print axioms frob3
#print axioms frob4
#print axioms frob5
#print axioms frob6
#print axioms frob7
#print axioms frob8
#print axioms frob9
#print axioms frob10
#print axioms no_roots
#print axioms prod0_0
#print axioms prod1_0
#print axioms prod1_1
#print axioms prod2_0
#print axioms prod2_1
#print axioms prod2_2
#print axioms prod2_3
#print axioms prod3_0
#print axioms prod3_1
#print axioms prod3_2
#print axioms prod3_3
#print axioms prod3_4
#print axioms prod3_5
#print axioms prod3_6
#print axioms prod3_7
#print axioms kernel_data
#print axioms rational_specialization
end Q5FourAgent16
