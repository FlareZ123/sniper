import ChainFirst129Base

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ChainFirst129

theorem block_1000 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1001 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1002 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1003 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1010 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1011 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1012 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1013 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1013

theorem block_1020 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1021 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1022 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1023 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1030 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1031 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1032 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1033 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1033

theorem block_1100 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1101 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1102 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1103 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1110 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1111 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1112 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1113 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1113

theorem block_1120 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1121 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1122 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1123 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1130 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1131 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1132 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1133 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1133

theorem block_1200 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1201 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1202 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1203 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1210 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1211 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1212 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1213 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1213

theorem block_1220 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1221 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1222 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1223 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1230 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1231 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1232 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1233 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1233

theorem block_1300 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1301 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1302 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1303 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1310 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1311 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1312 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1313 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1313

theorem block_1320 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1321 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1322 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1323 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1330 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1331 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1332 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1333 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 3 s4 s5 s6 s7 s8 s9 := by decide

#check block_1333

end ChainFirst129
