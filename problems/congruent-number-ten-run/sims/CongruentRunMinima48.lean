import Std
namespace CongruentRunMinima48
abbrev valid (D d1 d2 d3 d4 u1 u2 u3 u4 : Nat) : Prop :=
  0 < d1 ∧ 0 < d2 ∧ 0 < d3 ∧ 0 < d4 ∧
  0 < u1 ∧ 0 < u2 ∧ 0 < u3 ∧ 0 < u4 ∧
  d1*d2*d3*d4 = D ∧
  d1*u1^2+d2*u2^2 = d3*u3^2 ∧
  d2*u2^2+d4*u4^2 = d1*u1^2

theorem c34 : valid 34 1 2 17 1 3 2 1 1 := by decide
theorem c137 : valid 137 137 1 1 1 5 56 81 17 := by decide
theorem c138 : valid 138 6 1 1 23 2 1 5 1 := by decide
theorem c219 : valid 219 73 3 1 1 1 4 11 5 := by decide
theorem c866 : valid 866 1 2 433 1 19 6 1 17 := by decide
theorem c889 : valid 889 1 7 127 1 8 3 1 1 := by decide
theorem c890 : valid 890 1 10 89 1 7 2 1 3 := by decide
theorem c1131 : valid 1131 1 13 29 3 4 1 1 1 := by decide
theorem c1154 : valid 1154 1 2 577 1 17 12 1 1 := by decide
theorem c1155 : valid 1155 11 1 15 7 1 2 1 1 := by decide
theorem c1794 : valid 1794 26 23 1 3 1 1 7 1 := by decide
theorem c2257 : valid 2257 1 1 37 61 343 282 73 25 := by decide
theorem c5195 : valid 5195 1 5 1 1039 38 9 43 1 := by decide
theorem c5466 : valid 5466 1 2 3 911 73 47 57 1 := by decide
theorem c5467 : valid 5467 11 1 71 7 29 82 15 19 := by decide
theorem c5473 : valid 5473 1 1 421 13 47179 43422 3125 5117 := by decide
theorem c5474 : valid 5474 161 2 1 17 1 2 13 3 := by decide
theorem c7793 : valid 7793 7793 1 1 1 5954825 200760896 562711521 485833697 := by decide
theorem c7795 : valid 7795 5 1 1 1559 96 211 301 1 := by decide
theorem c7995 : valid 7995 5 41 1 39 4 1 11 1 := by decide
theorem c8002 : valid 8002 1 2 4001 1 17889 2660 289 17489 := by decide
theorem c16147 : valid 16147 1 67 1 241 503 60 703 7 := by decide
theorem c16151 : valid 16151 1 1 521 31 20 11 1 3 := by decide
theorem c16153 : valid 16153 557 29 1 1 65 238 1999 843 := by decide
theorem c16154 : valid 16154 1 394 1 41 165 8 229 7 := by decide
theorem c20314 : valid 20314 1 2 1451 7 27 19 1 1 := by decide
theorem c20315 : valid 20315 85 1 1 239 12 23 113 7 := by decide
theorem c21958 : valid 21958 2 1 10979 1 326300781886295885 207719870250449273 4829660094998001 412064140665446161 := by decide
theorem c60119 : valid 60119 1 1 1 60119 420 341 541 1 := by decide
theorem c106369 : valid 106369 1 17 1 6257 32071 2552 33753 383 := by decide
theorem c113099 : valid 113099 1 749 1 151 10186 345 13889 311 := by decide
theorem c113105 : valid 113105 5 22621 1 1 24793 358 77283 13201 := by decide
theorem c113106 : valid 113106 2693 2 7 3 5 89 109 131 := by decide
theorem c113107 : valid 113107 1 19 1 5953 3532327 790128 4933465 10169 := by decide
theorem c113113 : valid 113113 1 1001 113 1 129 4 17 25 := by decide
theorem c129881 : valid 129881 5647 1 1 23 708 8741 53917 10943 := by decide
theorem c129882 : valid 129882 6 1 1 21647 66 67 175 1 := by decide
theorem c129883 : valid 129883 1261 103 1 1 13 30 553 347 := by decide
theorem c179249 : valid 179249 29 6181 1 1 1385 46 8289 6523 := by decide
theorem c239330 : valid 239330 1 26 35 263 17 1 3 1 := by decide
theorem c239331 : valid 239331 79777 3 1 1 2949973 139182444 867387971 797578445 := by decide
theorem c957322 : valid 957322 1 2 6059 79 783 245 11 79 := by decide
theorem c957323 : valid 957323 1 443 2161 1 70579360151017471 2608535634041100 1923552965695391 44351675470916279 := by decide
theorem c1623246 : valid 1623246 491 58 3 19 11 32 199 1 := by decide
theorem c5144919 : valid 5144919 13 4549 29 3 52 1 37 101 := by decide
theorem c8477399 : valid 8477399 1 7 1211057 1 189536873 69932368 240689 41115369 := by decide
theorem c8783194 : valid 8783194 1 54554 161 1 621441 2540 67711 185009 := by decide
theorem c8783195 : valid 8783195 5 1 1 1756639 224577960892768 215339028900041 546394729075401 342284417351 := by decide
theorem c8783202 : valid 8783202 1 642 1 13681 159453226670807 257654907100 159586814432057 1362103430273 := by decide
theorem c8783203 : valid 8783203 1 3613 13 187 1420 3 397 103 := by decide
theorem c5465 : (-114508668 : Int)^2 = (-15376 : Int)^3 - (5465 : Int)^2*(-15376)*13^4 := by decide
#print axioms c34
#print axioms c137
#print axioms c138
#print axioms c219
#print axioms c866
#print axioms c889
#print axioms c890
#print axioms c1131
#print axioms c1154
#print axioms c1155
#print axioms c1794
#print axioms c2257
#print axioms c5195
#print axioms c5465
#print axioms c5466
#print axioms c5467
#print axioms c5473
#print axioms c5474
#print axioms c7793
#print axioms c7795
#print axioms c7995
#print axioms c8002
#print axioms c16147
#print axioms c16151
#print axioms c16153
#print axioms c16154
#print axioms c20314
#print axioms c20315
#print axioms c21958
#print axioms c60119
#print axioms c106369
#print axioms c113099
#print axioms c113105
#print axioms c113106
#print axioms c113107
#print axioms c113113
#print axioms c129881
#print axioms c129882
#print axioms c129883
#print axioms c179249
#print axioms c239330
#print axioms c239331
#print axioms c957322
#print axioms c957323
#print axioms c1623246
#print axioms c5144919
#print axioms c8477399
#print axioms c8783194
#print axioms c8783195
#print axioms c8783202
#print axioms c8783203
end CongruentRunMinima48
