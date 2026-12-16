import ChainFirst129Block0
import ChainFirst129Block1
import ChainFirst129Block2
import ChainFirst129Block3

namespace ChainFirst129

theorem local_certificate : ∀ s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4, Claim s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 :=
  (forall_fin4 (forall_fin4 (forall_fin4 (forall_fin4 block_0000 block_0001 block_0002 block_0003) (forall_fin4 block_0010 block_0011 block_0012 block_0013) (forall_fin4 block_0020 block_0021 block_0022 block_0023) (forall_fin4 block_0030 block_0031 block_0032 block_0033)) (forall_fin4 (forall_fin4 block_0100 block_0101 block_0102 block_0103) (forall_fin4 block_0110 block_0111 block_0112 block_0113) (forall_fin4 block_0120 block_0121 block_0122 block_0123) (forall_fin4 block_0130 block_0131 block_0132 block_0133)) (forall_fin4 (forall_fin4 block_0200 block_0201 block_0202 block_0203) (forall_fin4 block_0210 block_0211 block_0212 block_0213) (forall_fin4 block_0220 block_0221 block_0222 block_0223) (forall_fin4 block_0230 block_0231 block_0232 block_0233)) (forall_fin4 (forall_fin4 block_0300 block_0301 block_0302 block_0303) (forall_fin4 block_0310 block_0311 block_0312 block_0313) (forall_fin4 block_0320 block_0321 block_0322 block_0323) (forall_fin4 block_0330 block_0331 block_0332 block_0333))) (forall_fin4 (forall_fin4 (forall_fin4 block_1000 block_1001 block_1002 block_1003) (forall_fin4 block_1010 block_1011 block_1012 block_1013) (forall_fin4 block_1020 block_1021 block_1022 block_1023) (forall_fin4 block_1030 block_1031 block_1032 block_1033)) (forall_fin4 (forall_fin4 block_1100 block_1101 block_1102 block_1103) (forall_fin4 block_1110 block_1111 block_1112 block_1113) (forall_fin4 block_1120 block_1121 block_1122 block_1123) (forall_fin4 block_1130 block_1131 block_1132 block_1133)) (forall_fin4 (forall_fin4 block_1200 block_1201 block_1202 block_1203) (forall_fin4 block_1210 block_1211 block_1212 block_1213) (forall_fin4 block_1220 block_1221 block_1222 block_1223) (forall_fin4 block_1230 block_1231 block_1232 block_1233)) (forall_fin4 (forall_fin4 block_1300 block_1301 block_1302 block_1303) (forall_fin4 block_1310 block_1311 block_1312 block_1313) (forall_fin4 block_1320 block_1321 block_1322 block_1323) (forall_fin4 block_1330 block_1331 block_1332 block_1333))) (forall_fin4 (forall_fin4 (forall_fin4 block_2000 block_2001 block_2002 block_2003) (forall_fin4 block_2010 block_2011 block_2012 block_2013) (forall_fin4 block_2020 block_2021 block_2022 block_2023) (forall_fin4 block_2030 block_2031 block_2032 block_2033)) (forall_fin4 (forall_fin4 block_2100 block_2101 block_2102 block_2103) (forall_fin4 block_2110 block_2111 block_2112 block_2113) (forall_fin4 block_2120 block_2121 block_2122 block_2123) (forall_fin4 block_2130 block_2131 block_2132 block_2133)) (forall_fin4 (forall_fin4 block_2200 block_2201 block_2202 block_2203) (forall_fin4 block_2210 block_2211 block_2212 block_2213) (forall_fin4 block_2220 block_2221 block_2222 block_2223) (forall_fin4 block_2230 block_2231 block_2232 block_2233)) (forall_fin4 (forall_fin4 block_2300 block_2301 block_2302 block_2303) (forall_fin4 block_2310 block_2311 block_2312 block_2313) (forall_fin4 block_2320 block_2321 block_2322 block_2323) (forall_fin4 block_2330 block_2331 block_2332 block_2333))) (forall_fin4 (forall_fin4 (forall_fin4 block_3000 block_3001 block_3002 block_3003) (forall_fin4 block_3010 block_3011 block_3012 block_3013) (forall_fin4 block_3020 block_3021 block_3022 block_3023) (forall_fin4 block_3030 block_3031 block_3032 block_3033)) (forall_fin4 (forall_fin4 block_3100 block_3101 block_3102 block_3103) (forall_fin4 block_3110 block_3111 block_3112 block_3113) (forall_fin4 block_3120 block_3121 block_3122 block_3123) (forall_fin4 block_3130 block_3131 block_3132 block_3133)) (forall_fin4 (forall_fin4 block_3200 block_3201 block_3202 block_3203) (forall_fin4 block_3210 block_3211 block_3212 block_3213) (forall_fin4 block_3220 block_3221 block_3222 block_3223) (forall_fin4 block_3230 block_3231 block_3232 block_3233)) (forall_fin4 (forall_fin4 block_3300 block_3301 block_3302 block_3303) (forall_fin4 block_3310 block_3311 block_3312 block_3313) (forall_fin4 block_3320 block_3321 block_3322 block_3323) (forall_fin4 block_3330 block_3331 block_3332 block_3333))))

theorem first_certificate (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4)
    (h : Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :
    9 * (aBit s9 + dBit s9 - 1) - aBit s9 * dBit s8
      + firstPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= firstPotential s1 s2 s3 s4 s5 s6 s7 s8 s9 :=
  (local_certificate s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 h).1

theorem density_certificate (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4)
    (h : Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :
    27 * (aBit s9 + dBit s9 - 1) - 1
      + densityPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= densityPotential s1 s2 s3 s4 s5 s6 s7 s8 s9 :=
  (local_certificate s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 h).2

#print axioms local_certificate
#print axioms first_certificate
#print axioms density_certificate

end ChainFirst129
