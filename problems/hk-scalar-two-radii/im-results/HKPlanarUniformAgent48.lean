import Std

/-- Integer-scaled squared-distance conditions for the planar cofinite-period
    certificate. State coordinates are flattened pairs, common denominator d. -/
structure S where
  d : Int
  x : Array Int
  deriving Inhabited

def fix : S := ⟨2950, #[600,0,1000,0,1600,0,2950,0,3186,767]⟩

-- A=0, B=1, C=2, E=3, F=4 (F=A with h receiving +e).
def step (m : Nat) (s : S) : S :=
  let den : Int := match m with
    | 0 => 468 | 1 => 936 | 2 => 312 | 3 => 78 | _ => 54
  let coordNext := fun i k =>
    let b := s.x[k]!
    let g := s.x[2+k]!
    let h := s.x[4+k]!
    let a := s.x[6+k]!
    let e := s.x[8+k]!
    match m,i with
    | 0,0 => 156*g+78*h
    | 0,1 => 156*b+208*g+104*h
    | 0,2 => 108*b+144*g+72*h+144*a
    | 1,0 => 117*h
    | 1,1 => 312*b+416*g+208*h
    | 1,2 => 216*b+288*g+144*h+288*a
    | 2,0 => 39*h
    | 2,1 => 208*g+104*h
    | 2,2 => 72*b+96*g+48*h+96*a
    | 3,0 => 26*g+13*h
    | 3,1 => 52*g+26*h
    | 3,2 => 18*b+24*g+12*h+24*a
    | 4,0 => 18*g+9*h
    | 4,1 => 18*b+24*g+12*h
    | 4,2 => 12*b+16*g+8*h+16*a+2*e
    | _,3 => den*a
    | _,_ => den*e
  ⟨den*s.d, ((List.range 10).map fun t => coordNext (t/2) (t%2)).toArray⟩

def masks (m : Nat) : Array Nat :=
  match m with
  | 0 => #[23,21,85,64,256]
  | 1 => #[31,21,85,64,256]
  | 2 => #[31,20,85,64,256]
  | 3 => #[23,20,85,64,256]
  | _ => #[23,21,341,64,256]

def dist2 (s : S) (i j k : Nat) : Int :=
  let sg : Int := if k == 0 then 1 else -1
  let x := s.x[2*i]! - sg*s.x[2*j]!
  let y := s.x[2*i+1]! - sg*s.x[2*j+1]!
  x*x+y*y

def marginOK (s : S) (m i j k : Nat) (md : Int) : Bool :=
  if i == 0 && j == 1 && k == 1 then true else
  let (num,den) : Int × Int := if i == 0 || i == 2 then (32,59) else (13,50)
  let v := (den*md)^2 * dist2 s i j k
  if (masks m)[i]!.testBit (2*j+k) then
    num*md > den && v < ((num*md-den)*s.d)^2
  else v > ((num*md+den)*s.d)^2

def allMargins (s : S) (m : Nat) (md : Int) : Bool :=
  (List.range 5).all fun i => (List.range 5).all fun j =>
    (List.range 2).all fun k => marginOK s m i j k md

def word : List Nat := [1,2,2,2,2,3,0,4,4,4,4,0]

def phases : List Nat → S → List (Nat × S)
  | [], _ => []
  | m::ms,s => (m,s) :: phases ms (step m s)

def afterWord : S := word.foldl (fun s m => step m s) fix

def switchGap (m : Nat) (s : S) : Bool :=
  let v := (59*200)^2*dist2 s 0 1 1
  if m == 2 then v < ((32*200-59)*s.d)^2
  else if m == 1 then true else v > ((32*200+59)*s.d)^2

def greaterBy (s t : S) (i : Nat) (den : Int) : Bool :=
  den*(s.x[i]!*t.d-t.x[i]!*s.d) > s.d*t.d

def same (s t : S) : Bool :=
  (List.range 10).all fun i => s.x[i]!*t.d == t.x[i]!*s.d

def closeTo (s t : S) (den : Int) : Bool :=
  (List.range 10).all fun i =>
    den*Int.ofNat (s.x[i]!*t.d-t.x[i]!*s.d).natAbs < s.d*t.d

def detLarge (u v w : S) : Bool :=
  let dx := v.x[4]!*u.d-u.x[4]!*v.d
  let dy := v.x[5]!*u.d-u.x[5]!*v.d
  let ex := w.x[4]!*u.d-u.x[4]!*w.d
  let ey := w.x[5]!*u.d-u.x[5]!*w.d
  3000*(dx*ey-dy*ex)>u.d*u.d*v.d*w.d

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fixedAndRadius : same (step 0 fix) fix = true ∧
  (59:Int)^2*dist2 fix 0 1 1 == (32*fix.d)^2 ∧ 2*13*59 < 50*32 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteSwitchMargins :
  (phases word fix).all (fun (m,s) => allMargins s m 1000 && switchGap m s) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem entryMonotonicity :
  ((List.range 6).all (fun i => greaterBy afterWord fix i 1000 &&
    greaterBy afterWord (step 0 afterWord) i 2000)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noncollinearLimit :
  (let ps := (phases word fix).toArray
   detLarge ps[6]!.2 ps[7]!.2 ps[8]!.2) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteAMargins :
  (phases (List.replicate 24 0) afterWord).all (fun (_,s) => allMargins s 0 1000) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tailMargins :
  closeTo ((List.replicate 24 0).foldl (fun s m => step m s) afterWord) fix 1000 = true ∧
  allMargins fix 0 100 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem contractionPower : (2000000 : Nat)*179^59 < 234^59 := by decide

#print axioms fixedAndRadius
#print axioms finiteSwitchMargins
#print axioms entryMonotonicity
#print axioms noncollinearLimit
#print axioms finiteAMargins
#print axioms tailMargins
#print axioms contractionPower
