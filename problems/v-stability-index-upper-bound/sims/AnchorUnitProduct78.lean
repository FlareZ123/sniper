import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def profiles : List (Nat × Nat) :=
  ((List.range 7).map (·+1)).flatMap fun i =>
    ((List.range 7).map (·+1)).filterMap fun j => if i<j then some (i,j) else none

def stair (ij : Nat × Nat) (s : Nat) : Int :=
  (if ij.1<=s then 1 else 0)+(if ij.2<=s then 1 else 0)+(if 9<=s then 1 else 0)
def star (s : Nat) : Int := (10+3*(s+1)+1)/20 + (if s>=8 then 1 else 0)
def sumStair (ij : Nat × Nat) : Int := 10-(ij.1:Int)+10-(ij.2:Int)+1
def sumStar : Int := ((List.range 10).map star).foldl (· + ·) 0
def ceil20 (n : Int) : Int := -((-n)/20)
def gain (x y : Int) (f g : Nat × Nat) (e s t : Nat) : Int :=
  stair f s+stair g t-ceil20 ((s:Int)+3*(t:Int)-(16-x)+10*(e:Int))
                  -ceil20 (3*(s:Int)+(t:Int)-(16-y)+10*(e:Int))+(e:Int)
def bound (e s t : Nat) : Int :=
  if e==1 && s==9 && t==9 then 3
  else if (e==0 && ((s==0 && t==9)||(s==9 && t==0))) ||
          (e==1 && ((s==8 && t==9)||(s==9 && t==8))) then 2
  else if s==0 || s==8 || t==0 || t==8 then 1 else 2
def compatible (x y : Int) (f g : Nat × Nat) : Bool :=
  (List.range 2).all (fun e => (List.range 10).all (fun s =>
    (List.range 10).all (fun t => gain x y f g e s t <= bound e s t))) &&
  (List.range 9).all (fun i =>
    let s := i+1
    stair f s > stair f i || (List.range 2).any (fun e =>
      (List.range 10).any (fun t => gain x y f g e s t == 2))) &&
  (List.range 9).all (fun i =>
    let t := i+1
    stair g t > stair g i || (List.range 2).any (fun e =>
      (List.range 10).any (fun s => gain x y f g e s t == 2)))
def check (x y : Int) : Bool := profiles.all fun f => profiles.all fun g =>
  2*(sumStair f+sumStair g-2*sumStar)-(x+y-4)>=0 || !compatible x y f g
#eval [(4,7),(6,7),(7,4),(7,6),(7,7)].map (fun (x,y) => check x y)
theorem tiny47 : check 4 7 = true := by decide
theorem tiny67 : check 6 7 = true := by decide
theorem tiny77 : check 7 7 = true := by decide
def dcount (x y : Nat) : Nat := ((List.range 10).map (·+1)).countP fun j =>
  let r := 3*j%20
  5<=r && r<=10 && (j<=x || r<3+y)
def negativeRects : List (Nat × Nat) :=
  ((List.range 4).map (·+4)).flatMap fun x =>
    ((List.range 4).map (·+4)).filterMap fun y =>
      if 2*(dcount x y+dcount y x)<x+y then some (x,y) else none
theorem exact_rectangles : negativeRects = [(4,7),(6,7),(7,4),(7,6),(7,7)] := by decide
#print axioms tiny47
#print axioms tiny67
#print axioms tiny77
#print axioms exact_rectangles
