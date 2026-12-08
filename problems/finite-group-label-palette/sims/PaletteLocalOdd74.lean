import Std
namespace PaletteLocalOdd74

def splits (n : Nat) : List (Int × Int) :=
  (List.range (n+1)).flatMap fun x => (List.range (n-x+1)).map fun y => (Int.ofNat x,Int.ofNat y)
def centerPositions : List (Int × Int) := [(0,0),(1,0),(0,1)]
def tauCap (d c p : Int) : Int :=
  if c==1 then d/3 else min (d/3) (1+(d-max 3 p)/3)
def slack (d c p : Int) : Int := d-2*tauCap d c p

def check (h a cx cy hx hy lx ly fx fy fxa fya extra : Int) : Bool :=
  let c := cx+cy
  let p := hx+hy+lx+ly
  let z := c+p+fx+fy
  let za := c+fxa+fya
  let zb := z-za
  let dz := h*z + (if p==h then extra else 0)
  let m := (za-c)*zb+c*p
  let e0 := cx*(hy+ly)+cy*(hx+lx)
  let same := fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)
  let b0 := dz-2*same
  let delta := max 3 (max (dz-2*m) (if c==1 then h-p else p))
  let b := max delta (b0-2*e0)
  let cor := a*(cx-cy)+3*(hx-hy)-(lx-ly)+3*fx+fy
  let q := cor+2*e0+min (slack b c p) (min (slack (b+1) c p) (slack (b+2) c p))
  -- Only surviving proper profile: all three vertices of a degree-two
  -- closed star on side X, no free vertices, no high pins.
  let properOK := q > -4 ||
    (h==2 && a== -3 && cx==1 && cy==0 && hx==0 && hy==0 && lx==2 && ly==0 && fx==0 && fy==0 && q== -4)
  let fullOK := if c==1 && p==h && z%2==0 && za>=h && zb>=h then
    let both := cx+hx+lx+fx>0 && cy+hy+ly+fy>0
    let qf := cor+max b0 (max (2*e0) (if both then 2 else 0))
    qf > -4 || (h==1 && a== -3 && cx==1 && cy==0 && hx==0 && hy==0 && lx==1 && ly==0 && fx==0 && fy==0 && qf== -4)
  else true
  properOK && fullOK

def allProfiles (h k : Nat) (a extra : Int) : Bool :=
  centerPositions.all fun (cx,cy) =>
  (splits k).all fun (hx,hy) =>
  (splits (h-k)).all fun (lx,ly) =>
    let cp := a*(cx-cy)+3*(hx-hy)-(lx-ly)
    if cp >= -3 then true else
      let budget := (-4-cp).toNat
      (List.range (budget/3+1)).all fun fx =>
      (List.range (budget-3*fx+1)).all fun fy =>
      (List.range (fx+1)).all fun fxa =>
      (List.range (fy+1)).all fun fya =>
        check h a cx cy hx hy lx ly fx fy fxa fya extra

def chosen (h m : Nat) : Int :=
  if 2*m <= h && !((h==4 || h==6) && 2*m==h) then 1 else -3

def checkDegree (h : Nat) : Bool :=
  (List.range (h+1)).all fun m =>
    let a := chosen h m
    let k := if a==1 then m else h-m
    allProfiles h k a (if h==3 then 1 else 0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem degree1 : checkDegree 1 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem degree2 : checkDegree 2 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem degree3 : checkDegree 3 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem degree4 : checkDegree 4 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem degree5 : checkDegree 5 = true := by decide

-- At a cubic-regular component a center with at least two mixed
-- neighbors can be solved without a higher-degree neighbor.
theorem cubic_two_mixed : allProfiles 3 0 1 0 = true ∧ allProfiles 3 1 1 0 = true := by decide

theorem tau_period (d c p : Int) : tauCap (d+3) c p = tauCap d c p+1 := by
  unfold tauCap
  split <;> omega

theorem slack_period (d c p : Int) : slack (d+3) c p = slack d c p+1 := by
  unfold slack
  rw [tau_period]
  omega

theorem parity_rounding (eta q : Int) (he : eta%2=0) (hq : q > -4) (hb : 2*eta>=q) : eta>=0 := by omega

theorem correction_range (d p : Int) (hd : d%2=0) (hp : 0<=p ∧ p<=1) (h2 : d>=2) :
  2*(d-p)-d>=0 ∧ d-2*p>=0 := by omega

theorem odd_star_pin (d e a : Int) (hd : d%2=1) (he : e%2=1)
    (ha : a=1 ∨ a= -3) (same : Bool) (hs : same=true ↔ d%4=e%4) :
  let b := if (same && a==1) || (!same && a== -3) then 3 else -1
  (2*d+a)%8 ≠ (2*e-b)%8 := by
  rcases ha with h | h <;> subst a <;> cases same <;> simp_all <;> omega

theorem mixed_half (d e r : Int) (h : (d-e)%4=2) : (2*(d-e)+2*r*4)%8=4 := by omega

#print axioms degree1
#print axioms degree2
#print axioms degree3
#print axioms degree4
#print axioms degree5
#print axioms cubic_two_mixed
#print axioms tau_period
#print axioms slack_period
#print axioms parity_rounding
#print axioms correction_range
#print axioms odd_star_pin
#print axioms mixed_half
end PaletteLocalOdd74
