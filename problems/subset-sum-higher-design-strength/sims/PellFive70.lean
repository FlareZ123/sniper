import Std

theorem pell_unit : (29718 : Int)^2 - 61*3805^2 = -1 := by decide

theorem pell_identity (h y : Int) (hy : y*y=61*h*h-84*h+24) : (61*h-42)^2-61*y*y=300 := by grind

theorem reduction_bound : (300 : Nat)*(16*3805+2) < 4*61*300^2 := by decide

theorem unit_x_residue (x y : Int) : (29718*x+61*3805*y)%305=(133*x)%305 := by omega

def goodX (x : Nat) : Bool := [19,26,35,80,87,103,202,218,225,270,279,286].contains (x%305)

def bsqrt (n : Nat) : Nat → Nat → Nat → Nat
  | 0,lo,_ => lo
  | fuel+1,lo,hi =>
    let mid := (lo+hi+1)/2
    if mid*mid <= n then bsqrt n fuel mid hi else bsqrt n fuel lo (mid-1)

def checkSquare (t : Nat) : Bool :=
  let x := bsqrt t 13 0 2500
  x*x <= t && t < (x+1)*(x+1) && (x*x != t || goodX x)

def seedCheck (y : Nat) : Bool := checkSquare (300+61*y*y) && (61*y*y<300 || checkSquare (61*y*y-300))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed_check : (List.range 301).all seedCheck = true := by decide

theorem residue_closed : ([19,26,35,80,87,103,202,218,225,270,279,286] : List Nat).all (fun x => goodX (133*x) && goodX (305-x) && x != 263) = true := by decide

#print axioms pell_unit
#print axioms pell_identity
#print axioms reduction_bound
#print axioms unit_x_residue
#print axioms seed_check
#print axioms residue_closed
