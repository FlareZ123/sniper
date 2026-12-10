import Std

def floorCount (h l u v c : Int) : Int :=
  (u*h-1-v*c)/(6*v) - (l*h-1-v*c)/(6*v)

theorem floor_count_step (h l u v c t : Int) (hv : v ≠ 0) :
  floorCount (h+6*v*t) l u v c = floorCount h l u v c + (u-l)*t := by
  have hv6 : 6*v ≠ 0 := by omega
  unfold floorCount
  have hu : u*(h+6*v*t)-1-v*c = (u*h-1-v*c)+(u*t)*(6*v) := by grind
  have hl : l*(h+6*v*t)-1-v*c = (l*h-1-v*c)+(l*t)*(6*v) := by grind
  rw [hu,hl,Int.add_mul_ediv_right _ _ hv6,Int.add_mul_ediv_right _ _ hv6]
  grind

theorem half_lift_congruence (h i j c ell z : Int) :
  2*j+i+c*h*i-((2*ell+1+6*z)*h-1) =
    (2*j+i+1) + (c*i-(2*ell+1+6*z))*h := by grind
theorem half_lift_count_difference (h : Int) (hh : h%6=3) :
  (h+3)/6-(h-3)/6 = 1 := by omega
theorem half_lift_large_signal (h : Int) (hh : h≥9) : 9*(h-3)≥6*h := by omega
theorem large_quotient_threshold : (256 : Nat)^4 > 54*2^6*720 := by decide
theorem small_quotient_threshold : (4096 : Nat)*9 > 54*8*50 := by decide

def countRaw (h r t e : Nat) : Nat :=
  ((List.range r).filter (fun j =>
    let i:=j+1
    i%3!=0 && (t+3*h-(i*e)%(3*h))%(3*h)≤r-i)).length

def fullRaw (h r t e : Nat) : Nat :=
  ((List.range (3*h-1)).filter (fun j =>
    let i:=j+1
    i%3!=0 && (t+3*h-(i*e)%(3*h))%(3*h)≤(r+3*h-i)%(3*h))).length

def diffP (h r t c : Nat) : Int :=
  Int.ofNat (countRaw h r t ((c*h+1)/2))-Int.ofNat (countRaw h r t ((5*h+1)/2))

def checkLift (h c ell : Nat) : Bool :=
  let r:=c*h-1
  let t:=(h-1)/2+ell*h
  let e2:=(5*h+1)/2
  let e0:=(h+1)/2
  let e1:=(3*h+1)/2
  fullRaw h r t e0==fullRaw h r t e2 &&
  fullRaw h r t e1==fullRaw h r t e2 &&
  9*max (diffP h r t 1).natAbs (diffP h r t 3).natAbs≥h

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem half_lift_small_instances :
  ([3,9,27,81,243] : List Nat).all (fun h =>
    ([1,2] : List Nat).all (fun c => ([0,1,2] : List Nat).all (fun ell => checkLift h c ell)))=true := by decide
