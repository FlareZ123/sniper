import Std
namespace PaletteTwoCut36

def splits (n : Nat) : List (Int × Int) :=
  (List.range (n+1)).flatMap fun x => (List.range (n-x+1)).map fun y => (Int.ofNat x,Int.ofNat y)

def centerPositions : List (Int × Int) := [(0,0),(1,0),(0,1)]

def aPorts (d aCount : Int) : List Int :=
  if aCount == 0 then [d] else d :: ((List.range ((d-3).toNat/2)).map (fun i => 3+2*(Int.ofNat i)))

def bPort (d a h l fb : Int) : Int :=
  if h+l+fb == 0 then d else
  let can3 := fb > 0 || (if a == 1 then
    (d%4 == 3 && h > 0) || (d%4 == 1 && l > 0)
    else (d%4 == 1 && h > 0) || (d%4 == 3 && l > 0))
  min d (if can3 then 3 else 5)

def extra3 (d a k h p : Int) : Int :=
  if d == 3 && a == -3 then
    if k == 1 then 2*h else if k == 0 && p == 3 then 4 else 0
  else 0

def qProper (d a k cx cy hx hy lx ly fx fy fxa fya da : Int) : Int :=
  let c := cx+cy
  let p := hx+hy+lx+ly
  let z := c+p+fx+fy
  let za := c+fxa+fya
  let zb := z-za
  let db := bPort d a (hx+hy) (lx+ly) (fx-fxa+fy-fya)
  let dz := d*z-(d-da)-(d-db)+extra3 d a k (hx+hy) p
  let virt := if za>c && zb>0 then 1 else 0
  let m := (za-c)*zb+c*p+virt-(if da<d then max 0 (zb-(da-1)) else 0)
  let dl := max 3 (max (dz-2*m) (if c==0 then p else d-p))
  let delta := dl+(z-dl)%2
  let e0 := cx*(hy+ly)+cy*(hx+lx)
  let same := fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)+virt
  let b0 := dz-2*same
  let b := max delta (b0-2*e0)
  let t := if c==0 then min (b/3) (1+(b-max 3 p)/3) else b/3
  let cor := a*(cx-cy)+3*(hx-hy)-(lx-ly)+3*fx+fy
  cor+max b0 (b+2*e0)-2*t

def proper (d k : Nat) (a : Int) : Bool :=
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
      (aPorts d (fxa+fya)).all fun da =>
        qProper d a k cx cy hx hy lx ly fx fy fxa fya da > -4

def qFull (d a cx cy hx hy lx ly fx fy fxa fya : Int) : Int :=
  let z := 1+d+fx+fy
  let za := 1+fxa+fya
  let zb := z-za
  if z<2*d+2 || z%2 != 0 || za<d || zb<d then 0 else
    let dz := d*z-2*(d-3)
    let e0 := cx*(hy+ly)+cy*(hx+lx)
    let same := fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)+1
    let b0 := dz-2*same
    let nx := cx+hx+lx+fx
    let ny := cy+hy+ly+fy
    let cor := a*(cx-cy)+3*(hx-hy)-(lx-ly)+3*fx+fy
    cor+max b0 (max (2*e0) (if nx>0 && ny>0 then 4 else 0))

def full (d k : Nat) (a : Int) : Bool :=
  ([(1,0),(0,1)] : List (Int × Int)).all fun (cx,cy) =>
  (List.range (k+1)).all fun hx =>
  (List.range (d-k+1)).all fun lx =>
    let hy := k-hx
    let ly := d-k-lx
    let cp := a*(cx-cy)+3*((hx:Int)-hy)-((lx:Int)-ly)
    if cp >= -3 then true else
      let budget := (-4-cp).toNat
      (List.range (budget/3+1)).all fun fx =>
      (List.range (budget-3*fx+1)).all fun fy =>
      (List.range (fx+1)).all fun fxa =>
      (List.range (fy+1)).all fun fya =>
        qFull d a cx cy hx hy lx ly fx fy fxa fya > -4

def both (d k : Nat) (a : Int) : Bool := proper d k a && full d k a

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem d3 : both 3 0 1 = true ∧ both 3 1 1 = true ∧ both 3 0 (-3) = true ∧ both 3 1 (-3) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem d5 : (List.range 3).all (fun k => both 5 k 1 && both 5 k (-3)) = true := by decide

theorem floor_two (b : Int) : (b+2)/3 <= b/3+1 := by omega
theorem min_floor_two (b p : Int) :
  min ((b+2)/3) (1+(b+2-max 3 p)/3) <= min (b/3) (1+(b-max 3 p)/3)+1 := by
  simp [Int.min_def]
  split <;> split <;> omega
theorem rounding (eta : Int) (h : eta%2=0) (hb : 2*eta > -4) : eta>=0 := by omega
theorem odd_spin_middle (d r c s : Int) (hd : d%2=1) (hr : r%2=(c-d/2)%2) (hs : s=2*r-d) : s%4=(2*c-1)%4 := by omega
theorem star_mixed (d e a : Int) (h : (d-e)%4=2) : (2*d+a)%8 ≠ (2*e+a)%8 := by omega
theorem star_equal_one (d e : Int) (h : (d-e)%4=0) : (2*d+1)%8 ≠ (2*e-3)%8 := by omega
theorem star_equal_minus_three (d e : Int) (h : (d-e)%4=0) : (2*d-3)%8 ≠ (2*e+1)%8 := by omega

#print axioms d3
#print axioms d5
#print axioms floor_two
#print axioms min_floor_two
#print axioms rounding
#print axioms odd_spin_middle
#print axioms star_mixed
#print axioms star_equal_one
#print axioms star_equal_minus_three
end PaletteTwoCut36
