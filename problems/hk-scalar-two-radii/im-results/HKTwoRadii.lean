import Std

/-- Integer-scaled exact certificate for reflected unweighted HK clusters.
Each type is repeated w[i] times at each sign; all coordinates have scale D.
The check uses squared Euclidean distances, so it also covers the scalar case.
No division is used in the update check. -/
abbrev Point := Int × Int
abbrev State := Array Point
abbrev Radius := Nat × Nat

def sqdist (u v : Point) (sgn : Int) : Int :=
  let x := u.1 - sgn * v.1
  let y := u.2 - sgn * v.2
  x*x + y*y

def cmp (D : Int) (r : Radius) (u v : Point) (sgn : Int) : Int :=
  (Int.ofNat r.2)^2 * sqdist u v sgn - (D * Int.ofNat r.1)^2

def trust (D : Int) (r : Radius) (u v : Point) (sgn : Int) : Bool :=
  cmp D r u v sgn < 0

def strictAll (D : Int) (rs : Array Radius) (s : State) : Bool :=
  (List.range s.size).all fun i => (List.range s.size).all fun j =>
    (cmp D rs[i]! s[i]! s[j]! 1 != 0) && (cmp D rs[i]! s[i]! s[j]! (-1) != 0)

def totals (D : Int) (ws : Array Nat) (rs : Array Radius)
    (s : State) (i : Nat) : Int × Int × Int :=
  let u := s[i]!
  (List.range s.size).foldl (fun (acc : Int × Int × Int) j =>
    let v := s[j]!
    let w := Int.ofNat ws[j]!
    let p : Int := if trust D rs[i]! u v 1 then 1 else 0
    let n : Int := if trust D rs[i]! u v (-1) then 1 else 0
    (acc.1 + (p+n)*w, acc.2.1 + (p-n)*w*v.1, acc.2.2 + (p-n)*w*v.2)) (0,0,0)

def checkAgent (D : Int) (ws : Array Nat) (rs : Array Radius)
    (s t : State) (i : Nat) : Bool :=
  let acc := totals D ws rs s i
  acc.1 > 0 && acc.1*t[i]!.1 == acc.2.1 && acc.1*t[i]!.2 == acc.2.2

def next (D : Int) (ws : Array Nat) (rs : Array Radius) (s : State) : State :=
  ((List.range ws.size).map (fun i =>
    let a := totals D ws rs s i
    (a.2.1 / a.1, a.2.2 / a.1))).toArray

def trace (D : Int) (ws : Array Nat) (rs : Array Radius) : Nat → State → List State
  | 0, _ => []
  | n+1, s => s :: trace D ws rs n (next D ws rs s)

def checkStep (D : Int) (ws : Array Nat) (rs : Array Radius) (s t : State) : Bool :=
  strictAll D rs s && (List.range s.size).all (checkAgent D ws rs s t)

def checkCycle (D : Int) (ws : Array Nat) (rs : Array Radius) (ss : Array State) : Bool :=
  D > 0 && (List.range ws.size).all (fun i => ws[i]! > 0) && (List.range rs.size).all (fun i => rs[i]!.1 > 0 && rs[i]!.2 > 0) &&
  ws.size == rs.size && ss.size > 1 && (List.range ss.size).all (fun i => ss[i]!.size == ws.size) &&
  (List.range ss.size).all (fun i =>
    checkStep D ws rs ss[i]! ss[(i+1)%ss.size]! &&
    (List.range i).all (fun j => (List.range ws.size).any (fun k => ss[i]![k]!.1 != ss[j]![k]!.1 || ss[i]![k]!.2 != ss[j]![k]!.2)))

def area (u v w : Point) : Int :=
  (v.1-u.1)*(w.2-u.2) - (v.2-u.2)*(w.1-u.1)

def scalarD : Int := 324221756631201727658066432
def scalarW : Array Nat := #[2, 3, 1, 3]
def scalarR : Array Radius := #[(8,15), (13,50), (8,15), (13,50)]
def scalarInitial : State := #[(82064851574655499220261376,0), (164129703149310998440522752,0), (184632439851831340997317632,0), (324221756631201727658066432,0)]
def scalarTrace : Array State := (trace scalarD scalarW scalarR 14 scalarInitial).toArray

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalarCycle : checkCycle scalarD scalarW scalarR scalarTrace = true := by decide

def planeD : Int := 4961780431333526908693334017251840
def planeW : Array Nat := #[28, 42, 14, 42, 1]
def planeR : Array Radius := #[(8,15), (13,50), (8,15), (13,50), (13,50)]
def planeInitial : State := #[(1256796335275791449175664048217856,621005254455025263724284460032), (2513592670551582898351328096435712,1242010508910050527448568920064), (2826378061020199412484978852784128,567354616341673079787366445056), (4961780431333526908693334017251840,0), (5085824942116865081410667367683136,1488534129400058072608000205175552)]
def planeTrace : Array State := (trace planeD planeW planeR 14 planeInitial).toArray

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem planeCycle : checkCycle planeD planeW planeR planeTrace = true := by decide

theorem movingNoncollinear : area planeTrace[0]![2]! planeTrace[1]![2]! planeTrace[2]![2]! ≠ 0 := by decide

#print axioms scalarCycle
#print axioms planeCycle
#print axioms movingNoncollinear
