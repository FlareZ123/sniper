import Std

namespace CongruentTen48

abbrev valid (D d1 d2 d3 d4 u1 u2 u3 u4 : Nat) : Prop :=
  0 < d1 ∧ 0 < d2 ∧ 0 < d3 ∧ 0 < d4 ∧
  0 < u1 ∧ 0 < u2 ∧ 0 < u3 ∧ 0 < u4 ∧
  d1*d2*d3*d4 = D ∧
  d1*u1^2+d2*u2^2 = d3*u3^2 ∧
  d2*u2^2+d4*u4^2 = d1*u1^2

theorem c8783194 : valid 8783194 1 54554 161 1 621441 2540 67711 185009 := by decide
theorem c179249 : valid 179249 29 6181 1 1 1385 46 8289 6523 := by decide
theorem c8783203 : valid 8783203 1 3613 13 187 1420 3 397 103 := by decide
theorem c8783195 : valid 8783195 5 1 1 1756639 224577960892768 215339028900041 546394729075401 342284417351 := by decide
theorem c21958 : valid 21958 2 1 10979 1 326300781886295885 207719870250449273 4829660094998001 412064140665446161 := by decide
theorem c8783202 : valid 8783202 1 642 1 13681 159453226670807 257654907100 159586814432057 1362103430273 := by decide

theorem scales : 2195799*2^2 = 8783196 ∧ 975911*3^2 = 8783199 ∧
    21958*20^2 = 8783200 ∧ 179249*7^2 = 8783201 ∧ 2195801*2^2 = 8783204 := by decide

theorem boundary_counts : (6048 : Nat) ≠ 2*2888 ∧ (8528 : Nat) ≠ 2*4204 := by decide

#print axioms c8783194
#print axioms c179249
#print axioms c8783203
#print axioms c8783195
#print axioms c21958
#print axioms c8783202
#print axioms scales
#print axioms boundary_counts
end CongruentTen48
