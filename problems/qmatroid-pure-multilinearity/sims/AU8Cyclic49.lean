import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace AU8Cyclic49

-- Literal polynomial-basis arithmetic in GF(16), modulus X^4+X+1.
def gstep (a : Nat) : Nat :=
  let b := a <<< 1
  if b.testBit 4 then b ^^^ 19 else b

def mul (a b : Nat) : Nat :=
  (List.range 4).foldl (fun (z,p) i =>
    (if b.testBit i then z ^^^ p else z, gstep p)) (0,a) |>.1

def gp (a : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => mul a (gp a k)

def inv (a : Nat) : Nat := ([0, 1, 9, 14, 13, 11, 7, 6, 15, 2, 12, 5, 10, 4, 3, 8] : List Nat)[a]!

def frob (a : Nat) : Nat → Nat
  | 0 => a
  | i+1 => let x := frob a i; mul x x

def mob (a : Nat) : List Nat :=
  [a, a ^^^ 1, inv a, inv a ^^^ 1, inv (a ^^^ 1), inv (a ^^^ 1) ^^^ 1]

def alphaOrbit := (List.range 4).flatMap (fun i => mob (frob 2 i))

theorem fieldInverses : (List.range 15).all (fun i => mul (i+1) (inv (i+1)) == 1) = true := by decide

theorem alphaOrbitComplete : (List.range 16).all (fun a =>
    (alphaOrbit.contains a) == (frob a 2 != a)) = true := by decide

theorem betaOrbitsComplete : (List.range 14).all (fun i =>
    ((mob 2 ++ mob 4 ++ mob 6).contains (i+2))) = true := by decide

-- The cyclic m=2 trace equations after scalar extension and Frobenius descent:
-- L2(x0)=0, L1(x0)=L2(x1), where x0=tr(C), x1=tr(N C).
def lk (beta k x : Nat) : Nat :=
  [1,2,3].foldl (fun z i =>
    let c := mul (frob beta i ^^^ beta) (gp (inv (frob 2 i ^^^ 2)) k)
    z ^^^ mul c (frob x i)) 0

def traceEq (beta x y : Nat) : Bool :=
  (lk beta 2 x == 0) && (lk beta 1 x == lk beta 2 y)

def lin (c : Nat) : Nat :=
  (if c.testBit 1 then 1 else 0) ^^^ (if c.testBit 3 then 4 else 0)

def allPairs (f : Nat → Nat → Bool) : Bool :=
  (List.range 16).all (fun x => (List.range 16).all (fun y => f x y))

theorem traceBeta2 : allPairs (fun x y => traceEq 2 x y == (x == lin y)) = true := by decide

theorem traceBeta4 : allPairs (fun x y => traceEq 4 x y == ((x == 0) && (y == 0))) = true := by decide

theorem traceBeta6 : allPairs (fun x y => traceEq 6 x y == ((x == 0) && (y == 0))) = true := by decide

-- Each 12-bit word represents [[a,b],[c,a+L(c)]]. The independent checker
-- uses the explicit adjugate formula, rather than the C++ inverse lookup.
def a (v : Nat) := v &&& 15
def b (v : Nat) := (v >>> 4) &&& 15
def c (v : Nat) := v >>> 8
def d (v : Nat) := a v ^^^ lin (c v)
def det (v : Nat) := mul (a v) (d v) ^^^ mul (b v) (c v)

def invAct (v s : Nat) : Nat :=
  let x := s &&& 15
  let y := s >>> 4
  let i := inv (det v)
  (mul i (mul (d v) x ^^^ mul (b v) y)) |||
    ((mul i (mul (c v) x ^^^ mul (a v) y)) <<< 4)

def head (s : Nat) : Nat := (mul 2 (s &&& 15) ^^^ (s >>> 4)) ||| ((mul 2 (s >>> 4)) <<< 4)
def slope (s : Nat) : Nat := mul 2 (s &&& 15) ||| ((mul 2 (s >>> 4)) <<< 4)

def span : List Nat → List Nat
  | [] => [0]
  | v :: vs => let t := span vs; t ++ t.map (fun x => v ^^^ x)

def coordinates : List (Nat × Nat) :=
  (List.range 8).flatMap (fun i => ((List.range 8).filter (fun j => i<j)).map (fun j => (i,j)))

def wedgeBit (a b : Nat) (ij : Nat × Nat) : Bool :=
  Bool.xor (a.testBit ij.1 && b.testBit ij.2) (a.testBit ij.2 && b.testBit ij.1)

def check (bs : List Nat) (s k : Nat) : Bool :=
  let vs := (span bs).filter (fun v => v != 0)
  let ij := coordinates[k]!
  (bs.length == 6) && (vs.length == 63) &&
  (vs.all (fun v => det v != 0)) &&
  ((vs.foldl (fun z v => Bool.xor z (wedgeBit (invAct v s) (invAct v (head s)) ij)) false) !=
    wedgeBit s (slope s) ij)

theorem cert000 : check [257, 1026, 2628, 1808, 1632, 1408] 1 0 = true := by decide
theorem cert001 : check [385, 3202, 8, 2320, 672, 2624] 1 0 = true := by decide
theorem cert002 : check [3105, 2818, 1836, 3600, 576, 384] 1 0 = true := by decide
theorem cert003 : check [3713, 4, 2696, 1296, 1184, 2496] 1 0 = true := by decide
theorem cert004 : check [1665, 906, 1668, 1040, 3744, 1472] 1 0 = true := by decide
theorem cert005 : check [2945, 2694, 1288, 1808, 2080, 2368] 1 5 = true := by decide
theorem cert006 : check [1, 18, 276, 536, 928, 704] 1 7 = true := by decide
theorem cert007 : check [1, 770, 580, 968, 784, 288] 1 7 = true := by decide
theorem cert008 : check [1, 514, 324, 712, 528, 800] 1 7 = true := by decide
theorem cert009 : check [1, 898, 260, 840, 912, 736] 1 7 = true := by decide
theorem cert010 : check [1, 642, 260, 328, 400, 992] 1 0 = true := by decide
theorem cert011 : check [1, 130, 260, 584, 656, 480] 1 1 = true := by decide
theorem cert012 : check [1, 258, 548, 264, 656, 832] 1 0 = true := by decide
theorem cert013 : check [1, 258, 644, 648, 592, 992] 1 0 = true := by decide
theorem cert014 : check [1, 834, 388, 392, 336, 672] 1 0 = true := by decide
theorem cert015 : check [1, 962, 516, 520, 720, 416] 1 0 = true := by decide
theorem cert016 : check [1, 674, 772, 680, 944, 448] 1 0 = true := by decide
theorem cert017 : check [1, 786, 564, 792, 320, 640] 1 0 = true := by decide
theorem cert018 : check [1, 130, 708, 776, 976, 544] 1 1 = true := by decide
theorem cert019 : check [1, 130, 452, 520, 720, 288] 1 1 = true := by decide
theorem cert020 : check [1, 578, 548, 616, 816, 384] 1 0 = true := by decide
theorem cert021 : check [1, 834, 804, 872, 304, 640] 1 0 = true := by decide
theorem cert022 : check [1, 914, 148, 664, 288, 576] 1 0 = true := by decide
theorem cert023 : check [1, 658, 404, 408, 544, 320] 1 0 = true := by decide
theorem cert024 : check [1, 386, 900, 392, 336, 608] 1 0 = true := by decide
theorem cert025 : check [1, 130, 644, 904, 848, 608] 1 1 = true := by decide
theorem cert026 : check [2305, 2434, 3588, 2376, 3728, 2016] 1 1 = true := by decide
theorem cert027 : check [3585, 3714, 1796, 3656, 1936, 2528] 1 1 = true := by decide
theorem cert028 : check [1857, 194, 2500, 8, 3664, 2400] 1 2 = true := by decide
theorem cert029 : check [3601, 2450, 1940, 24, 1824, 2368] 1 2 = true := by decide
theorem cert030 : check [1809, 1938, 148, 2456, 2464, 3776] 1 1 = true := by decide
theorem cert031 : check [2369, 2498, 1924, 2312, 1808, 3616] 1 1 = true := by decide
theorem cert032 : check [1953, 2466, 1924, 1832, 2448, 3648] 1 0 = true := by decide
theorem cert033 : check [1985, 2306, 1924, 2504, 2384, 3808] 1 1 = true := by decide
theorem cert034 : check [3681, 2370, 2340, 3592, 3600, 1920] 1 2 = true := by decide
theorem cert035 : check [1841, 2306, 3620, 8, 1856, 3712] 1 2 = true := by decide
theorem cert036 : check [2321, 1938, 3732, 152, 3744, 1984] 1 1 = true := by decide
theorem cert037 : check [3681, 3650, 3620, 1800, 3600, 2432] 1 1 = true := by decide
theorem cert038 : check [3649, 1858, 1828, 8, 3632, 1920] 1 2 = true := by decide
theorem cert039 : check [3745, 1954, 3716, 3624, 1936, 2368] 1 0 = true := by decide
theorem cert040 : check [3601, 1938, 2452, 3736, 1952, 2496] 1 0 = true := by decide
theorem cert041 : check [3713, 3778, 2372, 3592, 2320, 2016] 1 0 = true := by decide
theorem cert042 : check [1921, 3586, 1860, 3784, 3792, 2336] 1 2 = true := by decide
theorem cert043 : check [2497, 3586, 2436, 3784, 3664, 2016] 1 1 = true := by decide
theorem cert044 : check [2433, 1922, 2372, 1864, 1872, 3744] 1 2 = true := by decide
theorem cert045 : check [1921, 194, 3652, 8, 2320, 3808] 1 2 = true := by decide
theorem cert046 : check [1, 1538, 4, 72, 1552, 3104] 1 0 = true := by decide
theorem cert047 : check [1, 2562, 4, 3144, 2576, 1568] 1 1 = true := by decide
theorem cert048 : check [1, 3074, 4, 2632, 3088, 2592] 1 0 = true := by decide
theorem cert049 : check [1, 3202, 4, 1544, 3216, 2624] 1 0 = true := by decide
theorem cert050 : check [1, 3138, 4, 2632, 3152, 2784] 1 0 = true := by decide
theorem cert051 : check [1, 2562, 4, 1608, 2576, 3200] 1 0 = true := by decide
theorem cert052 : check [1, 3074, 4, 1608, 3088, 1760] 1 0 = true := by decide
theorem cert053 : check [1, 2690, 4, 72, 2704, 3296] 1 0 = true := by decide
theorem cert054 : check [1, 18, 4, 1672, 3232, 1728] 1 0 = true := by decide
theorem cert055 : check [1, 18, 4, 2696, 1696, 2752] 1 0 = true := by decide
theorem cert056 : check [1, 3266, 4, 3080, 3280, 2592] 1 0 = true := by decide
theorem cert057 : check [1, 1730, 4, 2568, 1744, 2720] 1 0 = true := by decide
theorem cert058 : check [1, 2754, 4, 3080, 2768, 1696] 1 1 = true := by decide
theorem cert059 : check [1, 18, 4, 1592, 1600, 2688] 1 1 = true := by decide
theorem cert060 : check [1, 18, 4, 2616, 2624, 3200] 1 1 = true := by decide
theorem cert061 : check [1, 1698, 4, 2728, 1712, 3264] 1 0 = true := by decide
theorem cert062 : check [1, 3234, 4, 1704, 3248, 1728] 1 0 = true := by decide
theorem cert063 : check [1, 1602, 4, 2760, 1616, 2720] 1 0 = true := by decide
theorem cert064 : check [1, 3138, 4, 1736, 3152, 1696] 1 0 = true := by decide
theorem cert065 : check [1, 3106, 4, 1576, 3120, 1664] 1 0 = true := by decide
theorem cert066 : check [1, 1026, 548, 1032, 1040, 1664] 1 1 = true := by decide
theorem cert067 : check [1, 1602, 516, 1608, 1616, 1248] 1 1 = true := by decide
theorem cert068 : check [1, 18, 20, 1560, 1696, 1216] 1 0 = true := by decide
theorem cert069 : check [1, 18, 532, 24, 672, 1216] 1 1 = true := by decide
theorem cert070 : check [1, 1026, 1028, 584, 1040, 1760] 1 0 = true := by decide
theorem cert071 : check [1, 514, 1540, 584, 528, 1248] 1 8 = true := by decide
theorem cert072 : check [1, 1538, 4, 584, 1552, 736] 1 1 = true := by decide
theorem cert073 : check [1, 1666, 1668, 1576, 1680, 1088] 1 0 = true := by decide
theorem cert074 : check [1, 1154, 1156, 1064, 1168, 576] 1 0 = true := by decide
theorem cert075 : check [1, 1154, 516, 1096, 1168, 1760] 1 1 = true := by decide
theorem cert076 : check [1, 18, 4, 1160, 1056, 1600] 1 1 = true := by decide
theorem cert077 : check [1, 18, 4, 1672, 1568, 576] 1 1 = true := by decide
theorem cert078 : check [1, 578, 1668, 648, 592, 1184] 1 1 = true := by decide
theorem cert079 : check [1, 1730, 1028, 1544, 1744, 672] 1 1 = true := by decide
theorem cert080 : check [1, 1090, 708, 1032, 1104, 1632] 1 8 = true := by decide
theorem cert081 : check [1, 1602, 1220, 1544, 1616, 608] 1 8 = true := by decide
theorem cert082 : check [1, 1186, 4, 168, 1200, 704] 1 1 = true := by decide
theorem cert083 : check [1, 18, 1076, 1560, 1088, 640] 1 1 = true := by decide
theorem cert084 : check [1, 18, 1588, 536, 576, 1152] 1 8 = true := by decide
theorem cert085 : check [1, 1058, 1540, 1064, 1072, 640] 1 1 = true := by decide
theorem cert086 : check [2561, 130, 2564, 1288, 2704, 3904] 1 0 = true := by decide
theorem cert087 : check [1, 3842, 4, 1352, 3856, 2688] 1 1 = true := by decide
theorem cert088 : check [1, 3970, 4, 3912, 3984, 2784] 1 1 = true := by decide
theorem cert089 : check [1, 2754, 4, 2568, 2768, 1312] 1 1 = true := by decide
theorem cert090 : check [3841, 1474, 3844, 2568, 2768, 3872] 1 0 = true := by decide
theorem cert091 : check [3841, 194, 3844, 3848, 4048, 2720] 1 1 = true := by decide
theorem cert092 : check [1281, 2754, 1284, 3848, 4048, 1440] 1 0 = true := by decide
theorem cert093 : check [1, 2722, 4, 4008, 2736, 1472] 1 1 = true := by decide
theorem cert094 : check [2705, 2690, 2708, 2712, 1312, 2624] 1 1 = true := by decide
theorem cert095 : check [2577, 2562, 2580, 2584, 1344, 3968] 1 1 = true := by decide
theorem cert096 : check [4033, 130, 4036, 3976, 3920, 1440] 1 0 = true := by decide
theorem cert097 : check [2753, 130, 2756, 2696, 2640, 4000] 1 0 = true := by decide
theorem cert098 : check [3873, 1282, 3876, 3944, 2608, 1408] 1 0 = true := by decide
theorem cert099 : check [33, 1282, 36, 2664, 1328, 3968] 1 0 = true := by decide
theorem cert100 : check [2593, 1282, 2596, 1384, 3888, 2688] 1 0 = true := by decide
theorem cert101 : check [1473, 194, 1476, 1480, 1296, 2592] 1 1 = true := by decide
theorem cert102 : check [1345, 3906, 1348, 2760, 2576, 1504] 1 0 = true := by decide
theorem cert103 : check [2625, 1346, 2628, 4040, 3856, 2784] 1 0 = true := by decide
theorem cert104 : check [2689, 2706, 2692, 3864, 2720, 4032] 1 0 = true := by decide
theorem cert105 : check [1409, 1426, 1412, 2584, 1440, 2752] 1 0 = true := by decide
theorem cert106 : check [3073, 2114, 4, 72, 2128, 3296] 1 0 = true := by decide
theorem cert107 : check [1, 2050, 4, 1096, 2064, 1248] 1 2 = true := by decide
theorem cert108 : check [1, 3202, 4, 2120, 3216, 2272] 1 2 = true := by decide
theorem cert109 : check [1, 3266, 4, 1032, 3280, 1184] 1 2 = true := by decide
theorem cert110 : check [2049, 2210, 4, 2216, 2224, 3264] 1 2 = true := by decide
theorem cert111 : check [1025, 2210, 4, 1192, 2224, 1216] 1 8 = true := by decide
theorem cert112 : check [1, 1058, 4, 2088, 1072, 2176] 1 2 = true := by decide
theorem cert113 : check [2049, 2082, 4, 3112, 2096, 1152] 1 0 = true := by decide
theorem cert114 : check [2113, 3074, 4, 104, 3088, 2176] 1 8 = true := by decide
theorem cert115 : check [1089, 2050, 4, 104, 2064, 1152] 1 8 = true := by decide
theorem cert116 : check [2193, 18, 4, 152, 2208, 3264] 1 0 = true := by decide
theorem cert117 : check [3217, 18, 4, 152, 3232, 1216] 1 0 = true := by decide
theorem cert118 : check [3201, 1026, 4, 1032, 1040, 2080] 1 2 = true := by decide
theorem cert119 : check [2113, 1090, 4, 1096, 1104, 3232] 1 2 = true := by decide
theorem cert120 : check [1153, 3138, 4, 3144, 3152, 2144] 1 2 = true := by decide
theorem cert121 : check [3265, 2242, 4, 72, 2256, 3104] 1 0 = true := by decide
theorem cert122 : check [193, 1218, 4, 2120, 1232, 2080] 1 8 = true := by decide
theorem cert123 : check [2241, 3266, 4, 3144, 3280, 1056] 1 0 = true := by decide
theorem cert124 : check [1057, 18, 4, 2056, 2112, 3200] 1 0 = true := by decide
theorem cert125 : check [2081, 18, 4, 3080, 3136, 1152] 1 0 = true := by decide
theorem cert126 : check [1, 1282, 1476, 1480, 1296, 992] 1 0 = true := by decide
theorem cert127 : check [1, 1410, 772, 776, 1424, 1600] 1 0 = true := by decide
theorem cert128 : check [1, 18, 20, 1560, 1440, 1728] 1 1 = true := by decide
theorem cert129 : check [1, 18, 788, 792, 1440, 960] 1 0 = true := by decide
theorem cert130 : check [1, 1282, 1284, 1608, 1296, 896] 1 1 = true := by decide
theorem cert131 : check [1, 1538, 4, 840, 1552, 1408] 1 1 = true := by decide
theorem cert132 : check [1, 770, 1540, 1352, 784, 1664] 1 0 = true := by decide
theorem cert133 : check [1, 1346, 1348, 1416, 1360, 1760] 1 1 = true := by decide
theorem cert134 : check [1, 834, 836, 904, 848, 1504] 1 1 = true := by decide
theorem cert135 : check [1, 1666, 772, 1608, 1680, 1504] 1 0 = true := by decide
theorem cert136 : check [1, 1730, 1540, 1544, 1744, 1312] 1 0 = true := by decide
theorem cert137 : check [1, 834, 132, 904, 848, 1696] 1 0 = true := by decide
theorem cert138 : check [1, 1346, 900, 1416, 1360, 1696] 1 0 = true := by decide
theorem cert139 : check [1, 1474, 4, 1288, 1488, 928] 1 1 = true := by decide
theorem cert140 : check [1, 18, 132, 1432, 800, 1344] 1 0 = true := by decide
theorem cert141 : check [1, 18, 132, 1688, 1312, 1600] 1 0 = true := by decide
theorem cert142 : check [1, 1698, 1284, 1448, 1712, 960] 1 0 = true := by decide
theorem cert143 : check [1, 18, 820, 1304, 832, 1664] 1 0 = true := by decide
theorem cert144 : check [1, 1602, 4, 1672, 1616, 864] 1 1 = true := by decide
theorem cert145 : check [1, 834, 4, 904, 848, 1376] 1 1 = true := by decide

#print axioms fieldInverses
#print axioms alphaOrbitComplete
#print axioms betaOrbitsComplete
#print axioms traceBeta2
#print axioms traceBeta4
#print axioms traceBeta6
#print axioms cert000
#print axioms cert001
#print axioms cert002
#print axioms cert003
#print axioms cert004
#print axioms cert005
#print axioms cert006
#print axioms cert007
#print axioms cert008
#print axioms cert009
#print axioms cert010
#print axioms cert011
#print axioms cert012
#print axioms cert013
#print axioms cert014
#print axioms cert015
#print axioms cert016
#print axioms cert017
#print axioms cert018
#print axioms cert019
#print axioms cert020
#print axioms cert021
#print axioms cert022
#print axioms cert023
#print axioms cert024
#print axioms cert025
#print axioms cert026
#print axioms cert027
#print axioms cert028
#print axioms cert029
#print axioms cert030
#print axioms cert031
#print axioms cert032
#print axioms cert033
#print axioms cert034
#print axioms cert035
#print axioms cert036
#print axioms cert037
#print axioms cert038
#print axioms cert039
#print axioms cert040
#print axioms cert041
#print axioms cert042
#print axioms cert043
#print axioms cert044
#print axioms cert045
#print axioms cert046
#print axioms cert047
#print axioms cert048
#print axioms cert049
#print axioms cert050
#print axioms cert051
#print axioms cert052
#print axioms cert053
#print axioms cert054
#print axioms cert055
#print axioms cert056
#print axioms cert057
#print axioms cert058
#print axioms cert059
#print axioms cert060
#print axioms cert061
#print axioms cert062
#print axioms cert063
#print axioms cert064
#print axioms cert065
#print axioms cert066
#print axioms cert067
#print axioms cert068
#print axioms cert069
#print axioms cert070
#print axioms cert071
#print axioms cert072
#print axioms cert073
#print axioms cert074
#print axioms cert075
#print axioms cert076
#print axioms cert077
#print axioms cert078
#print axioms cert079
#print axioms cert080
#print axioms cert081
#print axioms cert082
#print axioms cert083
#print axioms cert084
#print axioms cert085
#print axioms cert086
#print axioms cert087
#print axioms cert088
#print axioms cert089
#print axioms cert090
#print axioms cert091
#print axioms cert092
#print axioms cert093
#print axioms cert094
#print axioms cert095
#print axioms cert096
#print axioms cert097
#print axioms cert098
#print axioms cert099
#print axioms cert100
#print axioms cert101
#print axioms cert102
#print axioms cert103
#print axioms cert104
#print axioms cert105
#print axioms cert106
#print axioms cert107
#print axioms cert108
#print axioms cert109
#print axioms cert110
#print axioms cert111
#print axioms cert112
#print axioms cert113
#print axioms cert114
#print axioms cert115
#print axioms cert116
#print axioms cert117
#print axioms cert118
#print axioms cert119
#print axioms cert120
#print axioms cert121
#print axioms cert122
#print axioms cert123
#print axioms cert124
#print axioms cert125
#print axioms cert126
#print axioms cert127
#print axioms cert128
#print axioms cert129
#print axioms cert130
#print axioms cert131
#print axioms cert132
#print axioms cert133
#print axioms cert134
#print axioms cert135
#print axioms cert136
#print axioms cert137
#print axioms cert138
#print axioms cert139
#print axioms cert140
#print axioms cert141
#print axioms cert142
#print axioms cert143
#print axioms cert144
#print axioms cert145
end AU8Cyclic49
