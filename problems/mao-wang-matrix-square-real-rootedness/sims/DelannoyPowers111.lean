import Std.Tactic

-- Endpoint recurrence and ordinary matrix multiplication on finite rows.
def extendD (rows : List (List Nat)) (n : Nat) : List Nat :=
  (List.range (n+1)).map fun k =>
    if k=0 then 1 else
      (rows[n-1]!).getD (k-1) 0 + (rows[n-1]!).getD k 0 +
      (if n ≤ 1 then 0 else (rows[n-2]!).getD (k-1) 0)

def tableD (n : Nat) : List (List Nat) :=
  (List.range n).foldl (fun rows i => rows ++ [extendD rows (i+1)]) [[1]]

def rowPowerFast (n r : Nat) : List Nat :=
  let table := tableD n
  (List.range r).foldl (fun row _ => (List.range (n+1)).map fun k =>
    ((List.range (n+1)).map fun j => row[j]! * table[j]!.getD k 0).sum)
    ((List.range (n+1)).map fun j => if n=j then 1 else 0)

def homogeneousFast (n r : Nat) (a b : Int) (order : Nat) : Int :=
  let row := rowPowerFast n r
  ((List.range (n+1)).map fun j =>
    if order ≤ j then
      (row[j]! : Int) * (if order = 0 then 1 else if order = 1 then (j : Int) else (j : Int) * ((j : Int)-1)) * a^(j-order) * b^(n-j)
    else 0).sum

def witnessFast (n r : Nat) (a b : Int) : Int :=
  homogeneousFast n r a b 1 ^ 2 - homogeneousFast n r a b 0 * homogeneousFast n r a b 2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cube21 : witnessFast 21 3 (-33) 4 = -1721918932301271849636801899965777547 := by decide

theorem fourth7 : witnessFast 7 4 (-21) 2 = -88150217 := by decide

theorem fifth5 : witnessFast 5 5 (-12) 1 = -17640 := by decide

theorem sixth5 : witnessFast 5 6 (-14) 1 = -36860 := by decide

theorem seventh5 : witnessFast 5 7 (-18) 1 = -96240 := by decide

-- Cubic row of D^r, scaled by two. The recurrence is the literal D[0..3,0..3].
structure Row3 where
  a0 : Int
  a1 : Int
  a2 : Int
  a3 : Int
  deriving DecidableEq

def step3 (v : Row3) : Row3 :=
  ⟨v.a0+v.a1+v.a2+v.a3,v.a1+3*v.a2+5*v.a3,v.a2+5*v.a3,v.a3⟩

def power3 : Nat → Row3
  | 0 => ⟨0,0,0,2⟩
  | n+1 => step3 (power3 n)

def closed3 (r : Int) : Row3 := ⟨5*r^3-5*r^2+2*r,15*r^2-5*r,10*r,2⟩

theorem closed_step3 (r : Int) : step3 (closed3 r) = closed3 (r+1) := by
  unfold step3 closed3
  congr 1 <;> grind

theorem all_powers3 (r : Nat) : power3 r = closed3 (r : Int) := by
  induction r with
  | zero => decide
  | succ r ih => simp only [power3, ih, Int.natCast_succ]; exact closed_step3 r

theorem actual_table3 : tableD 3 = [[1],[1,1],[1,3,1],[1,5,5,1]] := by decide

def cubicDisc (a b c d : Int) := b^2*c^2 - 4*a*c^3 - 4*b^3*d - 27*a^2*d^2 + 18*a*b*c*d

theorem disc_factor (r : Int) :
  cubicDisc 2 (10*r) (15*r^2-5*r) (5*r^3-5*r^2+2*r) =
    -8*r^2*(5*r^2-40*r+27)*(5*r^2+5*r+2) := by
  unfold cubicDisc
  grind

theorem disc_negative_tail (z : Int) (hz : 0 ≤ z) :
  cubicDisc 2 (10*(z+8)) (15*(z+8)^2-5*(z+8)) (5*(z+8)^3-5*(z+8)^2+2*(z+8)) < 0 := by
  rw [disc_factor]
  have hzz : 0 ≤ z*z := Int.mul_nonneg hz hz
  have h1 : 0 < (z+8)^2 := by grind
  have h2 : 5*(z+8)^2-40*(z+8)+27 = 5*z*z+40*z+27 := by grind
  have h3 : 0 < 5*z*z+40*z+27 := by grind
  have h4 : 0 < 5*(z+8)^2+5*(z+8)+2 := by grind
  rw [h2]
  have h5 : 0 < 8*(z+8)^2 := by grind
  have h6 := Int.mul_pos h5 h3
  have h7 := Int.mul_pos h6 h4
  grind

#print axioms cube21
#print axioms fourth7
#print axioms fifth5
#print axioms sixth5
#print axioms seventh5
#print axioms closed_step3
#print axioms all_powers3
#print axioms actual_table3
#print axioms disc_factor
#print axioms disc_negative_tail

-- Degree-complete alternating real sign samples, denominator 256.
def decreasing : List Int → Bool
  | [] => true
  | [_] => true
  | a::b::t => decide (a>b) && decreasing (b::t)

def checkSigns (n r : Nat) (xs : List Int) : Bool :=
  decide (xs.length = n+1) && decreasing xs &&
  (xs.zipIdx.all fun (u,j) => decide (((-1 : Int)^j)*homogeneousFast n r u 256 0 > 0))

def goodSamples : List (Nat × Nat × List Int) := [
(3, 1, [0, -769]),
(3, 2, [0, -417, -1888]),
(3, 3, [0, -272, -1315, -2254]),
(3, 4, [0, -199, -946, -1852, -2381]),
(3, 5, [0, -157, -700, -1538, -2051, -2469]),
(3, 6, [0, -130, -535, -1255, -1840, -2167, -2523]),
(3, 7, [0, -112, -423, -1021, -1641, -1963, -2269, -2558]),
(3, 8, [0, -100, -343, -835, -1436, -1807, -2088, -2328, -2586]),
(3, 9, [0, -90, -286, -691, -1238, -1677, -1926, -2162, -2384, -2606]),
(3, 10, [0, -83, -244, -580, -1062, -1542, -1779, -2052, -2202, -2432, -2620]),
(3, 11, [0, -78, -212, -493, -913, -1387, -1677, -1918, -2094, -2265, -2466, -2632]),
(3, 12, [0, -74, -187, -424, -789, -1230, -1592, -1774, -2012, -2142, -2308, -2497, -2640]),
(3, 13, [0, -70, -167, -370, -687, -1088, -1486, -1670, -1908, -2052, -2192, -2347, -2522, -2648]),
(3, 14, [0, -67, -151, -326, -602, -963, -1356, -1606, -1786, -1968, -2120, -2216, -2386, -2542, -2653]),
(3, 15, [0, -65, -138, -290, -532, -856, -1225, -1543, -1675, -1883, -2038, -2138, -2262, -2416, -2559, -2658]),
(3, 16, [0, -63, -128, -261, -474, -764, -1106, -1447, -1607, -1793, -1940, -2100, -2157, -2298, -2443, -2574, -2662]),
(3, 17, [0, -61, -119, -236, -425, -684, -999, -1333, -1564, -1694, -1857, -2034, -2092, -2208, -2327, -2468, -2586, -2665]),
(3, 18, [0, -59, -111, -215, -383, -617, -904, -1222, -1508, -1613, -1785, -1934, -2057, -2142, -2227, -2359, -2488, -2596, -2668]),
(3, 19, [0, -58, -105, -198, -348, -558, -821, -1119, -1418, -1570, -1710, -1843, -2008, -2079, -2165, -2260, -2385, -2506, -2605, -2671]),
(3, 20, [0, -57, -99, -183, -318, -507, -747, -1025, -1317, -1537, -1631, -1772, -1932, -2021, -2145, -2162, -2292, -2408, -2522, -2613, -2673]),
(4, 1, [0, -1025]),
(4, 2, [0, -579, -2494]),
(4, 3, [0, -387, -1895, -2839]),
(4, 4, [0, -286, -1447, -2502, -2935]),
(4, 5, [0, -225, -1117, -2279, -2537, -3059]),
(4, 6, [0, -186, -879, -2005, -2300, -2828, -3070]),
(5, 1, [0, -1281]),
(5, 2, [0, -740, -3101]),
(5, 3, [0, -504, -2511, -3387]),
(5, 4, [0, -376, -2004, -3094, -3488]),
(6, 1, [0, -1537]),
(6, 2, [0, -902, -3707]),
(6, 3, [0, -621, -3173, -3887]),
(6, 4, [0, -467, -2633, -3567, -4087]),
(7, 1, [0, -1793]),
(7, 2, [0, -1064, -4313]),
(7, 3, [0, -738, -3938, -4285]),
(7, 4, [0, -558, -3437, -3819, -4732])]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_smaller_rows : goodSamples.all (fun (r,n,xs) => checkSigns n r xs) = true := by decide

#print axioms all_smaller_rows
