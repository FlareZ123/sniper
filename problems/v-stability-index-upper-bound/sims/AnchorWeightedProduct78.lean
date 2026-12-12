import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def ceildiv (x w : Nat) : Nat := (x+w-1)/w

def cells (lo hi u v : Nat) : List Nat :=
  if lo > hi then [] else
  hi :: ((List.range (hi/u+1)).map (fun i => i*u)).filter (· >= lo) ++
        ((List.range (hi/v+1)).map (fun i => i*v)).filter (· >= lo)

def hcount (m c x : Nat) : Nat :=
  ((List.range ((c+1)/2)).map (fun k =>
    min x ((2*m*k+m)/c)+1-ceildiv (2*m*k+c+2) c)).foldl (· + ·) 0

def vcount (m c y : Nat) : Nat :=
  ((List.range ((c-1)/2)).map (fun i =>
    let k := i+1
    (2*m*k+c+y-1)/c+1-ceildiv (2*m*k+c+2) c)).foldl (· + ·) 0

def imin (xs : List Int) : Int := xs.foldl min 1000000000

def check (p q a b : Nat) : Bool := Id.run do
  let g := Nat.gcd p q
  let u := q/g; let v := p/g; let m := p*u
  let A : Int := a; let B : Int := b; let U : Int := u; let V : Int := v
  let P : Int := p; let Q : Int := q; let M : Int := m
  let la := A*B*(U*(A-5)-V*(B+3)+2)+V*(Q*(B-1)+A)
  let lb := A*B*(V*(B-5)-U*(A+3)+2)+U*(P*(A-1)+B)
  let lc := M*(A+B)-A*B*(U*(A+4)+V*(B+4)-2)+B*U+A*V
  if la>=0 && lb>=0 && lc>0 then return true
  let fa := p/a-1
  let fb := q/b-1
  let xx := cells (b*v+1) (m-b*v) u v
  let yy := cells (a*u+1) (m-a*u) u v
  let (x0,x1) := xx.partition (fun x => a*ceildiv x u <= p)
  let (y0,y1) := yy.partition (fun y => b*ceildiv y v <= q)
  let xh (x : Nat) : Int := 2*U*(hcount p a (ceildiv x u):Int)
  let yh (y : Nat) : Int := 2*V*(hcount q b (ceildiv y v):Int)
  let xv (x : Nat) : Int := 2*V*(vcount q b (ceildiv x v):Int)
  let yv (y : Nat) : Int := 2*U*(vcount p a (ceildiv y u):Int)
  let xfirst (x : Nat) : Int := 2*U*((ceildiv x u:Int)-1)-(x:Int)
  let yfirst (y : Nat) : Int := 2*V*((ceildiv y v:Int)-1)-(y:Int)
  let ca := la>=0 || x1.isEmpty || y0.isEmpty ||
    imin (x1.map (fun x => xh x+xv x-(x:Int)))+imin (y0.map yfirst)-U-V+2>0
  let cb := lb>=0 || x0.isEmpty || y1.isEmpty ||
    imin (x0.map xfirst)+imin (y1.map (fun y => yh y+yv y-(y:Int)))-U-V+2>0
  let cc := lc>0 || x1.isEmpty || y1.isEmpty ||
    imin (x1.map (fun x => xv x-(x:Int)))+imin (y1.map (fun y => yv y-(y:Int)))+
      2*U*(fa:Int)+2*V*(fb:Int)-U-V+2>0
  return ca && cb && cc

def checkArms (a b : Nat) : Bool :=
  ((List.range (4*a*b-(3*a*b+1)/2)).map (fun i => i+(3*a*b+1)/2)).all fun q =>
    ((List.range (q-1)).map (fun i => i+q+1)).all fun p => check p q a b

def arms : List (Nat × Nat) := [(3,3),(3,5),(3,7),(3,9),(3,11),(5,3),(5,5),(5,7),(5,9),(7,3),(7,5),(7,7),(9,3),(9,5),(11,3)]

#eval arms.map (fun (a,b) => (a,b,checkArms a b))
theorem tight_case : check 16 14 3 3 = true := by decide
#print axioms tight_case
