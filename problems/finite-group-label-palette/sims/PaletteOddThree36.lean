import Std

namespace PaletteOddThree36

def splits (n : Nat) : List (Int × Int) :=
  (List.range (n+1)).flatMap fun x => (List.range (n-x+1)).map fun y => (Int.ofNat x,Int.ofNat y)

def centerPositions : List (Int × Int) := [(0,0),(1,0),(0,1)]

def extraValues (d : Nat) (k : Nat) (a hx hy lx ly : Int) : List Int :=
  if d == 3 && a == -3 && k == 1 then [2*(hx+hy)]
  else if d == 3 && a == -3 && k == 0 then
    (if lx+ly > 0 then [4] else []) ++ (if lx+ly < 3 then [0] else [])
  else [0]

def Q (d a cx cy hx hy lx ly fx fy fxa fya extra : Int) : Int :=
  let pin := hx+hy+lx+ly
  let center := cx+cy
  let z := center+pin+fx+fy
  let za := center+fxa+fya
  let zb := z-za
  let dz := d*z+extra
  let delta := max 3 (max (dz-2*((za-center)*zb+center*pin)) (if center==0 then pin else d-pin))
  let e0 := cx*(hy+ly)+cy*(hx+lx)
  let same := fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)
  let b0 := dz-2*same
  let cor := a*(cx-cy)+3*(hx-hy)-(lx-ly)+3*fx+fy
  max (delta+2*e0) b0 + 4*e0 + 3*cor

def allProfiles (d k : Nat) (a : Int) : Bool :=
  centerPositions.all fun (cx,cy) =>
  (splits k).all fun (hx,hy) =>
  (splits (d-k)).all fun (lx,ly) =>
    let cp := a*(cx-cy)+3*(hx-hy)-(lx-ly)
    if cp >= -3 then true else
      let budget := (-4-cp).toNat
      (List.range (budget/3+1)).all fun fx =>
      (List.range (budget-3*fx+1)).all fun fy =>
      (List.range (fx+1)).all fun fxa =>
      (List.range (fy+1)).all fun fya =>
      (extraValues d k a hx hy lx ly).all fun extra =>
        Q d a cx cy hx hy lx ly fx fy fxa fya extra > -12

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem min3_profiles :
  allProfiles 3 0 1 = true ∧ allProfiles 3 1 1 = true ∧
  allProfiles 3 0 (-3) = true ∧ allProfiles 3 1 (-3) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem min5_profiles :
  (List.range 3).all (fun k => allProfiles 5 k 1 && allProfiles 5 k (-3)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem min7_profiles :
  (List.range 4).all (fun k => allProfiles 7 k 1 && allProfiles 7 k (-3)) = true := by decide

theorem parity_rounding (eta q : Int) (h : eta % 2 = 0) (hq : q > -12) (hb : 6*eta >= q) : eta >= 0 := by omega

theorem complement_slack (delta tau : Int) (h : 3*tau <= delta) : 3*(delta-2*tau) >= delta := by omega

theorem bound_Q (e delta tau cor em dm bm : Int)
  (hc : 3*tau <= delta) (he : e >= em) (hd : delta >= dm) (hb : 2*e+delta >= bm) :
  3*(2*e+delta-2*tau+cor) >= max (dm+2*em) bm + 4*em + 3*cor := by
  simp [Int.max_def]
  split <;> omega

theorem star_mixed (d e a : Int) (h : (d-e)%4=2) : (2*d+a)%8 ≠ (2*e+a)%8 := by omega
theorem star_equal_one (d e : Int) (h : (d-e)%4=0) : (2*d+1)%8 ≠ (2*e-3)%8 := by omega
theorem star_equal_minus_three (d e : Int) (h : (d-e)%4=0) : (2*d-3)%8 ≠ (2*e+1)%8 := by omega
theorem odd_spin_middle (d r c s : Int) (hd : d%2=1) (hr : r%2=(c-d/2)%2) (hs : s=2*r-d) : s%4=(2*c-1)%4 := by omega

#print axioms min3_profiles
#print axioms min5_profiles
#print axioms min7_profiles
#print axioms parity_rounding
#print axioms complement_slack
#print axioms bound_Q
#print axioms star_mixed
#print axioms star_equal_one
#print axioms star_equal_minus_three
#print axioms odd_spin_middle

end PaletteOddThree36
