import CongruentTriangles135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentAllPoints135

open CongruentRun135

/-- Actual positive rational right triangles for all 50 descent rows in
run_minima_points48.json, exact Git blob 5c5f807a64e91822c967fcca551c7faa365c24b5.
The extra point at D=5465 is converted separately below. Each proof checks
the rational Pythagorean and area equations, not just descent identities. -/
def witness34 : Rat × Rat × Rat := sides 1 1 2 3 2 1 1
theorem congruent34 : Congruent 34 := by
  refine ⟨witness34.1, witness34.2.1, witness34.2.2, ?_⟩
  decide +kernel

def witness137 : Rat × Rat × Rat := sides 1 137 1 5 56 81 17
theorem congruent137 : Congruent 137 := by
  refine ⟨witness137.1, witness137.2.1, witness137.2.2, ?_⟩
  decide +kernel

def witness138 : Rat × Rat × Rat := sides 1 6 1 2 1 5 1
theorem congruent138 : Congruent 138 := by
  refine ⟨witness138.1, witness138.2.1, witness138.2.2, ?_⟩
  decide +kernel

def witness219 : Rat × Rat × Rat := sides 1 73 3 1 4 11 5
theorem congruent219 : Congruent 219 := by
  refine ⟨witness219.1, witness219.2.1, witness219.2.2, ?_⟩
  decide +kernel

def witness866 : Rat × Rat × Rat := sides 1 1 2 19 6 1 17
theorem congruent866 : Congruent 866 := by
  refine ⟨witness866.1, witness866.2.1, witness866.2.2, ?_⟩
  decide +kernel

def witness889 : Rat × Rat × Rat := sides 1 1 7 8 3 1 1
theorem congruent889 : Congruent 889 := by
  refine ⟨witness889.1, witness889.2.1, witness889.2.2, ?_⟩
  decide +kernel

def witness890 : Rat × Rat × Rat := sides 1 1 10 7 2 1 3
theorem congruent890 : Congruent 890 := by
  refine ⟨witness890.1, witness890.2.1, witness890.2.2, ?_⟩
  decide +kernel

def witness1131 : Rat × Rat × Rat := sides 1 1 13 4 1 1 1
theorem congruent1131 : Congruent 1131 := by
  refine ⟨witness1131.1, witness1131.2.1, witness1131.2.2, ?_⟩
  decide +kernel

def witness1154 : Rat × Rat × Rat := sides 1 1 2 17 12 1 1
theorem congruent1154 : Congruent 1154 := by
  refine ⟨witness1154.1, witness1154.2.1, witness1154.2.2, ?_⟩
  decide +kernel

def witness1155 : Rat × Rat × Rat := sides 1 11 1 1 2 1 1
theorem congruent1155 : Congruent 1155 := by
  refine ⟨witness1155.1, witness1155.2.1, witness1155.2.2, ?_⟩
  decide +kernel

def witness1794 : Rat × Rat × Rat := sides 1 26 23 1 1 7 1
theorem congruent1794 : Congruent 1794 := by
  refine ⟨witness1794.1, witness1794.2.1, witness1794.2.2, ?_⟩
  decide +kernel

def witness2257 : Rat × Rat × Rat := sides 1 1 1 343 282 73 25
theorem congruent2257 : Congruent 2257 := by
  refine ⟨witness2257.1, witness2257.2.1, witness2257.2.2, ?_⟩
  decide +kernel

def witness5195 : Rat × Rat × Rat := sides 1 1 5 38 9 43 1
theorem congruent5195 : Congruent 5195 := by
  refine ⟨witness5195.1, witness5195.2.1, witness5195.2.2, ?_⟩
  decide +kernel

def witness5466 : Rat × Rat × Rat := sides 1 1 2 73 47 57 1
theorem congruent5466 : Congruent 5466 := by
  refine ⟨witness5466.1, witness5466.2.1, witness5466.2.2, ?_⟩
  decide +kernel

def witness5467 : Rat × Rat × Rat := sides 1 11 1 29 82 15 19
theorem congruent5467 : Congruent 5467 := by
  refine ⟨witness5467.1, witness5467.2.1, witness5467.2.2, ?_⟩
  decide +kernel

def witness5473 : Rat × Rat × Rat := sides 1 1 1 47179 43422 3125 5117
theorem congruent5473 : Congruent 5473 := by
  refine ⟨witness5473.1, witness5473.2.1, witness5473.2.2, ?_⟩
  decide +kernel

def witness5474 : Rat × Rat × Rat := sides 1 161 2 1 2 13 3
theorem congruent5474 : Congruent 5474 := by
  refine ⟨witness5474.1, witness5474.2.1, witness5474.2.2, ?_⟩
  decide +kernel

def witness7793 : Rat × Rat × Rat := sides 1 7793 1 5954825 200760896 562711521 485833697
theorem congruent7793 : Congruent 7793 := by
  refine ⟨witness7793.1, witness7793.2.1, witness7793.2.2, ?_⟩
  decide +kernel

def witness7795 : Rat × Rat × Rat := sides 1 5 1 96 211 301 1
theorem congruent7795 : Congruent 7795 := by
  refine ⟨witness7795.1, witness7795.2.1, witness7795.2.2, ?_⟩
  decide +kernel

def witness7995 : Rat × Rat × Rat := sides 1 5 41 4 1 11 1
theorem congruent7995 : Congruent 7995 := by
  refine ⟨witness7995.1, witness7995.2.1, witness7995.2.2, ?_⟩
  decide +kernel

def witness8002 : Rat × Rat × Rat := sides 1 1 2 17889 2660 289 17489
theorem congruent8002 : Congruent 8002 := by
  refine ⟨witness8002.1, witness8002.2.1, witness8002.2.2, ?_⟩
  decide +kernel

def witness16147 : Rat × Rat × Rat := sides 1 1 67 503 60 703 7
theorem congruent16147 : Congruent 16147 := by
  refine ⟨witness16147.1, witness16147.2.1, witness16147.2.2, ?_⟩
  decide +kernel

def witness16151 : Rat × Rat × Rat := sides 1 1 1 20 11 1 3
theorem congruent16151 : Congruent 16151 := by
  refine ⟨witness16151.1, witness16151.2.1, witness16151.2.2, ?_⟩
  decide +kernel

def witness16153 : Rat × Rat × Rat := sides 1 557 29 65 238 1999 843
theorem congruent16153 : Congruent 16153 := by
  refine ⟨witness16153.1, witness16153.2.1, witness16153.2.2, ?_⟩
  decide +kernel

def witness16154 : Rat × Rat × Rat := sides 1 1 394 165 8 229 7
theorem congruent16154 : Congruent 16154 := by
  refine ⟨witness16154.1, witness16154.2.1, witness16154.2.2, ?_⟩
  decide +kernel

def witness20314 : Rat × Rat × Rat := sides 1 1 2 27 19 1 1
theorem congruent20314 : Congruent 20314 := by
  refine ⟨witness20314.1, witness20314.2.1, witness20314.2.2, ?_⟩
  decide +kernel

def witness20315 : Rat × Rat × Rat := sides 1 85 1 12 23 113 7
theorem congruent20315 : Congruent 20315 := by
  refine ⟨witness20315.1, witness20315.2.1, witness20315.2.2, ?_⟩
  decide +kernel

def witness21958 : Rat × Rat × Rat := sides 1 2 1 326300781886295885 207719870250449273 4829660094998001 412064140665446161
theorem congruent21958 : Congruent 21958 := by
  refine ⟨witness21958.1, witness21958.2.1, witness21958.2.2, ?_⟩
  decide +kernel

def witness60119 : Rat × Rat × Rat := sides 1 1 1 420 341 541 1
theorem congruent60119 : Congruent 60119 := by
  refine ⟨witness60119.1, witness60119.2.1, witness60119.2.2, ?_⟩
  decide +kernel

def witness106369 : Rat × Rat × Rat := sides 1 1 17 32071 2552 33753 383
theorem congruent106369 : Congruent 106369 := by
  refine ⟨witness106369.1, witness106369.2.1, witness106369.2.2, ?_⟩
  decide +kernel

def witness113099 : Rat × Rat × Rat := sides 1 1 749 10186 345 13889 311
theorem congruent113099 : Congruent 113099 := by
  refine ⟨witness113099.1, witness113099.2.1, witness113099.2.2, ?_⟩
  decide +kernel

def witness113105 : Rat × Rat × Rat := sides 1 5 22621 24793 358 77283 13201
theorem congruent113105 : Congruent 113105 := by
  refine ⟨witness113105.1, witness113105.2.1, witness113105.2.2, ?_⟩
  decide +kernel

def witness113106 : Rat × Rat × Rat := sides 1 2693 2 5 89 109 131
theorem congruent113106 : Congruent 113106 := by
  refine ⟨witness113106.1, witness113106.2.1, witness113106.2.2, ?_⟩
  decide +kernel

def witness113107 : Rat × Rat × Rat := sides 1 1 19 3532327 790128 4933465 10169
theorem congruent113107 : Congruent 113107 := by
  refine ⟨witness113107.1, witness113107.2.1, witness113107.2.2, ?_⟩
  decide +kernel

def witness113113 : Rat × Rat × Rat := sides 1 1 1001 129 4 17 25
theorem congruent113113 : Congruent 113113 := by
  refine ⟨witness113113.1, witness113113.2.1, witness113113.2.2, ?_⟩
  decide +kernel

def witness129881 : Rat × Rat × Rat := sides 1 5647 1 708 8741 53917 10943
theorem congruent129881 : Congruent 129881 := by
  refine ⟨witness129881.1, witness129881.2.1, witness129881.2.2, ?_⟩
  decide +kernel

def witness129882 : Rat × Rat × Rat := sides 1 6 1 66 67 175 1
theorem congruent129882 : Congruent 129882 := by
  refine ⟨witness129882.1, witness129882.2.1, witness129882.2.2, ?_⟩
  decide +kernel

def witness129883 : Rat × Rat × Rat := sides 1 1261 103 13 30 553 347
theorem congruent129883 : Congruent 129883 := by
  refine ⟨witness129883.1, witness129883.2.1, witness129883.2.2, ?_⟩
  decide +kernel

def witness179249 : Rat × Rat × Rat := sides 1 29 6181 1385 46 8289 6523
theorem congruent179249 : Congruent 179249 := by
  refine ⟨witness179249.1, witness179249.2.1, witness179249.2.2, ?_⟩
  decide +kernel

def witness239330 : Rat × Rat × Rat := sides 1 1 26 17 1 3 1
theorem congruent239330 : Congruent 239330 := by
  refine ⟨witness239330.1, witness239330.2.1, witness239330.2.2, ?_⟩
  decide +kernel

def witness239331 : Rat × Rat × Rat := sides 1 79777 3 2949973 139182444 867387971 797578445
theorem congruent239331 : Congruent 239331 := by
  refine ⟨witness239331.1, witness239331.2.1, witness239331.2.2, ?_⟩
  decide +kernel

def witness957322 : Rat × Rat × Rat := sides 1 1 2 783 245 11 79
theorem congruent957322 : Congruent 957322 := by
  refine ⟨witness957322.1, witness957322.2.1, witness957322.2.2, ?_⟩
  decide +kernel

def witness957323 : Rat × Rat × Rat := sides 1 1 443 70579360151017471 2608535634041100 1923552965695391 44351675470916279
theorem congruent957323 : Congruent 957323 := by
  refine ⟨witness957323.1, witness957323.2.1, witness957323.2.2, ?_⟩
  decide +kernel

def witness1623246 : Rat × Rat × Rat := sides 1 491 58 11 32 199 1
theorem congruent1623246 : Congruent 1623246 := by
  refine ⟨witness1623246.1, witness1623246.2.1, witness1623246.2.2, ?_⟩
  decide +kernel

def witness5144919 : Rat × Rat × Rat := sides 1 13 4549 52 1 37 101
theorem congruent5144919 : Congruent 5144919 := by
  refine ⟨witness5144919.1, witness5144919.2.1, witness5144919.2.2, ?_⟩
  decide +kernel

def witness8477399 : Rat × Rat × Rat := sides 1 1 7 189536873 69932368 240689 41115369
theorem congruent8477399 : Congruent 8477399 := by
  refine ⟨witness8477399.1, witness8477399.2.1, witness8477399.2.2, ?_⟩
  decide +kernel

def witness8783194 : Rat × Rat × Rat := sides 1 1 54554 621441 2540 67711 185009
theorem congruent8783194 : Congruent 8783194 := by
  refine ⟨witness8783194.1, witness8783194.2.1, witness8783194.2.2, ?_⟩
  decide +kernel

def witness8783195 : Rat × Rat × Rat := sides 1 5 1 224577960892768 215339028900041 546394729075401 342284417351
theorem congruent8783195 : Congruent 8783195 := by
  refine ⟨witness8783195.1, witness8783195.2.1, witness8783195.2.2, ?_⟩
  decide +kernel

def witness8783202 : Rat × Rat × Rat := sides 1 1 642 159453226670807 257654907100 159586814432057 1362103430273
theorem congruent8783202 : Congruent 8783202 := by
  refine ⟨witness8783202.1, witness8783202.2.1, witness8783202.2.2, ?_⟩
  decide +kernel

def witness8783203 : Rat × Rat × Rat := sides 1 1 3613 1420 3 397 103
theorem congruent8783203 : Congruent 8783203 := by
  refine ⟨witness8783203.1, witness8783203.2.1, witness8783203.2.2, ?_⟩
  decide +kernel

/-- For x=X/Z² and y=Y/Z³ on E_D, the absolute point-to-triangle
formulas give positive sides. The literal rational identities are checked
below, including the area D. -/
def witness5465 : Rat × Rat × Rat :=
  let D : Int := 5465
  let X : Int := -15376
  let Y : Int := -114508668
  let Z : Nat := 13
  let den : Nat := Y.natAbs*Z
  (mkRat (Int.ofNat ((X*X-D*D*(Z : Int)^4).natAbs)) den,
   mkRat (Int.ofNat ((2*D*X*(Z : Int)^2).natAbs)) den,
   mkRat (X*X+D*D*(Z : Int)^4) den)

theorem congruent5465 : Congruent 5465 := by
  refine ⟨witness5465.1, witness5465.2.1, witness5465.2.2, ?_⟩
  decide +kernel

/-- The exact set of 51 explicit squarefree parts used by the full
first-run table. -/
def explicitParts : List Nat := [34, 137, 138, 219, 866, 889, 890, 1131, 1154, 1155, 1794, 2257, 5195, 5465, 5466, 5467, 5473, 5474, 7793, 7795, 7995, 8002, 16147, 16151, 16153, 16154, 20314, 20315, 21958, 60119, 106369, 113099, 113105, 113106, 113107, 113113, 129881, 129882, 129883, 179249, 239330, 239331, 957322, 957323, 1623246, 5144919, 8477399, 8783194, 8783195, 8783202, 8783203]

theorem explicitParts_length : explicitParts.length=51 := by decide +kernel
theorem explicitParts_nodup : explicitParts.Nodup := by decide +kernel

/-- Every listed part has an actual rational right triangle of that area.
Membership is eliminated constructively, without a new axiom. -/
theorem explicitParts_congruent (D : Nat) (h : D ∈ explicitParts) : Congruent D := by
  change D ∈ [34, 137, 138, 219, 866, 889, 890, 1131, 1154, 1155, 1794, 2257, 5195, 5465, 5466, 5467, 5473, 5474, 7793, 7795, 7995, 8002, 16147, 16151, 16153, 16154, 20314, 20315, 21958, 60119, 106369, 113099, 113105, 113106, 113107, 113113, 129881, 129882, 129883, 179249, 239330, 239331, 957322, 957323, 1623246, 5144919, 8477399, 8783194, 8783195, 8783202, 8783203] at h
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent34
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent137
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent138
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent219
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent866
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent889
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent890
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent1131
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent1154
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent1155
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent1794
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent2257
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent5195
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent5465
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent5466
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent5467
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent5473
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent5474
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent7793
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent7795
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent7995
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent8002
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent16147
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent16151
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent16153
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent16154
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent20314
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent20315
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent21958
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent60119
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent106369
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent113099
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent113105
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent113106
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent113107
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent113113
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent129881
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent129882
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent129883
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent179249
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent239330
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent239331
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent957322
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent957323
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent1623246
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent5144919
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent8477399
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent8783194
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent8783195
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent8783202
  rcases List.mem_cons.mp h with h | h
  · subst D
    exact congruent8783203
  cases h

#print axioms congruent34
#print axioms congruent137
#print axioms congruent138
#print axioms congruent219
#print axioms congruent866
#print axioms congruent889
#print axioms congruent890
#print axioms congruent1131
#print axioms congruent1154
#print axioms congruent1155
#print axioms congruent1794
#print axioms congruent2257
#print axioms congruent5195
#print axioms congruent5465
#print axioms congruent5466
#print axioms congruent5467
#print axioms congruent5473
#print axioms congruent5474
#print axioms congruent7793
#print axioms congruent7795
#print axioms congruent7995
#print axioms congruent8002
#print axioms congruent16147
#print axioms congruent16151
#print axioms congruent16153
#print axioms congruent16154
#print axioms congruent20314
#print axioms congruent20315
#print axioms congruent21958
#print axioms congruent60119
#print axioms congruent106369
#print axioms congruent113099
#print axioms congruent113105
#print axioms congruent113106
#print axioms congruent113107
#print axioms congruent113113
#print axioms congruent129881
#print axioms congruent129882
#print axioms congruent129883
#print axioms congruent179249
#print axioms congruent239330
#print axioms congruent239331
#print axioms congruent957322
#print axioms congruent957323
#print axioms congruent1623246
#print axioms congruent5144919
#print axioms congruent8477399
#print axioms congruent8783194
#print axioms congruent8783195
#print axioms congruent8783202
#print axioms congruent8783203
#print axioms explicitParts_length
#print axioms explicitParts_nodup
#print axioms explicitParts_congruent

end CongruentAllPoints135
