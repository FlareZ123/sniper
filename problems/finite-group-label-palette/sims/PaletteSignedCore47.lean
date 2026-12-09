import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SignedCore47

def allN (n : Nat) (p : Nat → Bool) : Bool := (List.range (n+1)).all p

def checkInner (d lam extra h ca lp ln hp hn ilp iln ihp ihn c f fa : Nat) : Bool :=
  let l := ilp+iln+ihp+ihn
  let ih := ihp+ihn
  let z := f+l+c
  let C : Int := (f : Int)-l-2*ih-c*ca
  let E := if c=1 then 2*min (ilp+ihp) (iln+ihn+ca) else 0
  if z=0 || C+(E:Int) ≥ -2 then true else
  let a := fa+c
  let b := z-a
  let emax := (a-c)*b+c*(l+min (d-h) (b-l))+(if z≥2 then extra else 0)
  let exdeg := if d=3 && h=3 && l=3 then 2 else 0
  let D0 := max lam (max (d*z+exdeg-2*emax) (if c=1 then h-l else l))
  let D := D0+(z+D0)%2
  let t := if c=1 then D/lam else 1+(D-max lam l)/lam
  C+(E:Int)+(D:Int)-2*t > -4

def checkIncluded (d lam extra h ca lp ln hp hn ilp iln ihp ihn : Nat) : Bool :=
  let l := ilp+iln+ihp+ihn
  allN 1 fun c =>
    let P := l+c
    let maxz := 2*d-2+c
    let A := l+2*(ihp+ihn)+c*ca
    let E := if c=1 then 2*min (ilp+ihp) (iln+ihn+ca) else 0
    if P>maxz || A<E+3 then true else
    allN (min (maxz-P) (A-E-3)) fun f =>
      allN f fun fa => checkInner d lam extra h ca lp ln hp hn ilp iln ihp ihn c f fa

def checkPins (d lam extra h ca lp ln hp hn : Nat) : Bool :=
  let Hpos := hp+(if ca=3 then 1 else 0)
  let Hneg := hn
  let H := Hpos+Hneg
  if (Hpos>0 && Hneg>0) || Hpos>ln || Hneg>lp+(if ca=1 then 1 else 0) || (ca=1 && 2*H=h+1) then true else
  allN lp fun ilp => allN ln fun iln => allN hp fun ihp => allN hn fun ihn =>
    checkIncluded d lam extra h ca lp ln hp hn ilp iln ihp ihn

def checkH (d lam extra h : Nat) : Bool :=
  allN 1 fun high =>
    let ca := 1+2*high
    allN h fun lp => allN (h-lp) fun ln => allN (h-lp-ln) fun hp =>
      let hn := h-lp-ln-hp
      checkPins d lam extra h ca lp ln hp hn

def checkAll (d lam extra : Nat) : Bool := allN d fun h => checkH d lam extra h

theorem small3 : checkAll 3 3 0 = true := by decide
theorem small5 : checkAll 5 3 0 = true := by decide
theorem small7 : checkAll 7 3 0 = true := by decide
theorem regular5 : checkAll 5 4 1 = true := by decide

theorem even_round (eta : Int) (h : eta % 2 = 0) (b : 2*eta > -4) : eta ≥ 0 := by omega

theorem spin_residues (d : Nat) (hd : d≥3) (ho : d%2=1) (r : Nat) (hr : r<4) :
    ∃ k : Nat, k≤d ∧ k%4=r ∧ (-3 : Int) ≤ 2*(k:Int)-d ∧ 2*(k:Int)-d ≤ 3 := by
  let k := (d-3)/2 + (r+4-(d-3)/2%4)%4
  have hk : k%4=r := by dsimp [k]; omega
  have h0 : (d-3)/2 ≤ k := by dsimp [k]; omega
  have h1 : k ≤ (d-3)/2+3 := by dsimp [k]; omega
  exact ⟨k, by omega, hk, by omega, by omega⟩

theorem same_side_cost (a : Int) (h : a≥1) : min (-a+2) a = -a+2 := by omega

theorem star_lower (z p P H : Int) (hP : P≤p) (he : H≥0) :
    z-2*P-2*H+2*max 0 (H-(p-P)-1) ≥ z-2*p-2 := by omega

#print axioms small3
#print axioms small5
#print axioms small7
#print axioms regular5
#print axioms even_round
#print axioms spin_residues
#print axioms same_side_cost
#print axioms star_lower
end SignedCore47
