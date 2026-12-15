import Lean

def kDen (b h bp hp : Nat) : Int :=
  ((bp : Int) - b) * h * (hp - 1) - (b : Int) * (bp + 1) * (h - hp)

def endpointRow (b h bp hp : Nat) : Option (Nat × Nat × Nat × Nat × Nat) := Id.run do
  if !(0 < b && 2 <= h && b < bp && b + 2 <= hp && hp < h && bp + 2 <= h && b + h <= 11 && bp + hp <= 11) then
    return none
  let k := kDen b h bp hp
  if k <= 0 then return none
  let den := k.toNat
  let num := 2 * h * hp * (bp - b)
  if num % den != 0 then return none
  let t := num / den
  if t < 5 then return none
  return some (b,h,bp,hp,t)

def endpointCandidates : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 10).flatMap fun b =>
  (List.range 11).flatMap fun h =>
  (List.range 9).flatMap fun bp =>
  (List.range 10).filterMap fun hp => endpointRow b h bp hp

theorem endpoint_candidates_exact : endpointCandidates = [
  (1,5,3,3,5),
  (1,6,2,3,12),
  (1,6,3,3,6),
  (1,7,2,3,21),
  (1,7,3,3,7),
  (1,8,2,3,48),
  (1,8,3,3,8),
  (1,9,2,4,6),
  (1,9,3,3,9),
  (1,9,5,3,6),
  (1,10,3,3,10),
  (2,6,3,4,24),
  (2,6,4,4,6),
  (2,8,3,5,10),
  (2,8,4,4,16),
  (2,8,5,4,8),
  (2,9,4,4,36),
  (3,7,5,5,7),
  (3,8,5,5,16)
] := by decide

def zDen (b hp t : Nat) : Int :=
  (t : Int) * (b + 1) - (hp : Int) * ((t : Int) - 2 - 4*b)

def tNum (b hp t : Nat) : Nat := 2*b*hp*27^2*(t+2)

def rowTData (r : Nat × Nat × Nat × Nat × Nat) : Option (Nat × Nat × Nat × Nat × Nat × Nat) := Id.run do
  let (b,h,bp,hp,t) := r
  let z := zDen b hp t
  if z <= 0 then return none
  let zn := z.toNat
  let n := tNum b hp t
  if n % zn != 0 then return none
  return some (b,h,bp,hp,t,n/zn)

def positiveIntegralRows : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  endpointCandidates.filterMap rowTData

theorem positive_integral_T_exact : positiveIntegralRows = [
  (1,6,2,3,12,10206),
  (1,6,3,3,6,2916),
  (1,8,3,3,8,4374),
  (1,9,2,4,6,3888),
  (1,9,3,3,9,5346),
  (1,9,5,3,6,2916),
  (1,10,3,3,10,6561),
  (2,6,3,4,24,18954),
  (2,8,3,5,10,5832),
  (2,8,4,4,16,8748),
  (2,8,5,4,8,3645),
  (2,9,4,4,36,110808),
  (3,8,5,5,16,7290)
] := by decide

def q (t z : Nat) : Nat := 8*z^2 + t*(4*z-1)

theorem hard_01 (x y z : Nat)
    (h : 1716*x + 716*y + 564*z = 5292) : False := by omega

theorem hard_02 (x y z : Nat)
    (h : 1716*x + 884*y + 564*z = 5292) : False := by omega

theorem hard_03 (x y z : Nat)
    (h : 1716*x + 1068*y + 564*z = 5292) : False := by
  have hx : x < 4 := by omega
  have hy : y < 5 := by omega
  have hz : z < 10 := by omega
  have hfinite : ∀ a : Fin 4, ∀ b : Fin 5, ∀ c : Fin 10,
      1716*a.val + 1068*b.val + 564*c.val ≠ 5292 := by decide
  exact (hfinite ⟨x,hx⟩ ⟨y,hy⟩ ⟨z,hz⟩) h

theorem hard_04 (x y z : Nat)
    (h : 1716*x + 1268*y + 564*z = 5292) : False := by omega

theorem hard_05 (x y z : Nat)
    (h : 1716*x + 1484*y + 564*z = 5292) : False := by
  have hx : x < 4 := by omega
  have hy : y < 4 := by omega
  have hz : z < 10 := by omega
  have hfinite : ∀ a : Fin 4, ∀ b : Fin 4, ∀ c : Fin 10,
      1716*a.val + 1484*b.val + 564*c.val ≠ 5292 := by decide
  exact (hfinite ⟨x,hx⟩ ⟨y,hy⟩ ⟨z,hz⟩) h

theorem hard_06 (x y z : Nat)
    (h : 2000*x + 1040*y + 840*z = 9828) : False := by omega

theorem hard_07 (x y z : Nat)
    (h : 2000*x + 1256*y + 840*z = 9828) : False := by omega

theorem hard_08 (x y z : Nat)
    (h : 2000*x + 1488*y + 840*z = 9828) : False := by omega

theorem hard_09 (x y z : Nat)
    (h : 2000*x + 1736*y + 840*z = 9828) : False := by omega

theorem hard_10 (x y z : Nat)
    (h : 2516*x + 2204*y + 1908*z = 97470) : False := by omega

theorem easy_01 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1434*x + 554*y + 426*z = 108) : False := by
  have hlow : 2414 ≤ 1434*x + 554*y + 426*z := by omega
  omega

theorem easy_02 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1528*x + 928*y + 760*z = 864) : False := by
  have hlow : 3216 ≤ 1528*x + 928*y + 760*z := by omega
  omega

theorem easy_03 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1434*x + 1034*y + 858*z = 1080) : False := by
  have hlow : 3326 ≤ 1434*x + 1034*y + 858*z := by omega
  omega

theorem easy_04 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1575*x + 1151*y + 963*z = 1485) : False := by
  have hlow : 3689 ≤ 1575*x + 1151*y + 963*z := by omega
  omega

theorem easy_05 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1434*x + 1034*y + 858*z = 108) : False := by
  have hlow : 3326 ≤ 1434*x + 1034*y + 858*z := by omega
  omega

theorem easy_06 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1622*x + 1398*y + 1190*z = 2349) : False := by
  have hlow : 4210 ≤ 1622*x + 1398*y + 1190*z := by omega
  omega

theorem easy_07 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1398*x + 998*y + 822*z = 1620) : False := by
  have hlow : 3218 ≤ 1398*x + 998*y + 822*z := by omega
  omega

theorem easy_08 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1656*x + 1208*y + 1008*z = 2430) : False := by
  have hlow : 3872 ≤ 1656*x + 1208*y + 1008*z := by omega
  omega

theorem easy_09 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1312*x + 928*y + 760*z = 135) : False := by
  have hlow : 3000 ≤ 1312*x + 928*y + 760*z := by omega
  omega

theorem easy_10 (x y z : Nat) (_hx : 0 < x) (_hy : 0 < y) (_hz : 0 < z)
    (h : 1424*x + 1208*y + 1008*z = 972) : False := by
  have hlow : 3640 ≤ 1424*x + 1208*y + 1008*z := by omega
  omega

theorem all_coefficients_exact :
    q 6 6 = 426 ∧
    q 6 7 = 554 ∧
    q 6 8 = 698 ∧
    q 6 9 = 858 ∧
    q 6 10 = 1034 ∧
    q 6 11 = 1226 ∧
    q 6 12 = 1434 ∧
    q 8 8 = 760 ∧
    q 8 9 = 928 ∧
    q 8 10 = 1112 ∧
    q 8 11 = 1312 ∧
    q 8 12 = 1528 ∧
    q 9 9 = 963 ∧
    q 9 10 = 1151 ∧
    q 9 11 = 1355 ∧
    q 9 12 = 1575 ∧
    q 10 8 = 822 ∧
    q 10 9 = 998 ∧
    q 10 10 = 1190 ∧
    q 10 11 = 1398 ∧
    q 10 12 = 1622 ∧
    q 12 6 = 564 ∧
    q 12 7 = 716 ∧
    q 12 8 = 884 ∧
    q 12 9 = 1068 ∧
    q 12 10 = 1268 ∧
    q 12 11 = 1484 ∧
    q 12 12 = 1716 ∧
    q 16 8 = 1008 ∧
    q 16 9 = 1208 ∧
    q 16 10 = 1424 ∧
    q 16 11 = 1656 ∧
    q 24 6 = 840 ∧
    q 24 7 = 1040 ∧
    q 24 8 = 1256 ∧
    q 24 9 = 1488 ∧
    q 24 10 = 1736 ∧
    q 24 11 = 2000 ∧
    q 36 9 = 1908 ∧
    q 36 10 = 2204 ∧
    q 36 11 = 2516 := by decide

theorem d14_scalar_obstruction : 2844*2 + 2204*6 + 1908*49 = 112404 := by decide

#print axioms endpoint_candidates_exact
#print axioms positive_integral_T_exact
#print axioms hard_01
#print axioms hard_02
#print axioms hard_03
#print axioms hard_04
#print axioms hard_05
#print axioms hard_06
#print axioms hard_07
#print axioms hard_08
#print axioms hard_09
#print axioms hard_10
#print axioms easy_01
#print axioms easy_02
#print axioms easy_03
#print axioms easy_04
#print axioms easy_05
#print axioms easy_06
#print axioms easy_07
#print axioms easy_08
#print axioms easy_09
#print axioms easy_10
#print axioms all_coefficients_exact
#print axioms d14_scalar_obstruction
