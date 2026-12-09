import Std
namespace Agent9DirectLattice
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def center (n : Nat) : List Int := (List.range n).map (fun (i : Nat) => Int.ofNat i - Int.ofNat (n/2))
def addOK (n : Nat) (p : List Int) : Bool :=
  p.length == n && (center n).all (fun x => p.count x == 1) &&
    (center n).all (fun x => (List.zipWith (· + ·) (center n) p).count x == 1)

def triple (i : Nat) (p : List Int) : List Int :=
  let a := p.getD i 0
  ((p.set i (a+1)).set (i+1) (a-1)).set (i+2) a

def tvec (n i : Nat) : List Int := (List.range n).map (fun j => if j == i || j == i+2 then 1 else if j == i+1 then -2 else 0)
def checkDirect (t : Nat × Nat × List Int) : Bool :=
  let (n,i,p) := t
  let q := triple i p
  addOK n p && addOK n q && List.zipWith (· - ·) q p == tvec n i

def witnesses : List (Nat × Nat × List Int) := [
  (9, 1, [4, -1, 0, -2, 2, 3, 1, -4, -3]),
  (9, 2, [3, 4, -2, -1, -3, 1, 2, 0, -4]),
  (11, 2, [3, 4, -2, -1, -3, 5, 1, 2, 0, -5, -4]),
  (13, 1, [3, -1, 0, -2, 6, 4, 2, 5, -3, -5, 1, -4, -6]),
  (13, 4, [3, 4, 2, 6, -4, -3, -5, 5, -1, 1, -2, 0, -6]),
  (15, 1, [3, -1, 0, -2, 2, 5, 6, 7, -4, 4, 1, -6, -3, -5, -7]),
  (15, 2, [3, 4, -2, -1, -3, 1, 6, 7, 5, 2, 0, -7, -5, -4, -6]),
  (15, 4, [3, 4, 2, 6, -4, -3, -5, 7, 5, 1, -2, 0, -6, -1, -7]),
  (15, 5, [3, 4, 2, 5, 7, -5, -4, -6, 6, 0, -3, -1, 1, -7, -2]),
  (17, 2, [3, 4, -2, -1, -3, 1, 5, 7, 8, 6, 2, -7, -5, 0, -4, -6, -8]),
  (19, 1, [3, -1, 0, -2, 4, 1, 7, 9, 6, -5, 8, -6, 5, 2, -3, -8, -4, -7, -9]),
  (19, 4, [3, 4, 2, 5, -4, -3, -5, 6, 8, 9, 7, 1, -6, -2, 0, -8, -1, -7, -9]),
  (21, 1, [3, -1, 0, -2, 1, 2, 6, 8, 9, -5, 10, 5, 7, -7, 4, -6, -3, -9, -4, -8, -10]),
  (21, 2, [3, 4, -2, -1, -3, 1, 2, 7, 9, 6, 10, 8, 0, 5, -10, -8, -7, -6, -5, -9, -4]),
  (21, 4, [3, 4, 2, 5, -4, -3, -5, -1, 9, 7, 10, 8, 6, 1, -2, 0, -9, -6, -8, -10, -7]),
  (21, 5, [3, 4, 2, 5, 6, -5, -4, -6, 8, 9, 10, -2, 7, 1, -8, 0, -3, -10, -1, -7, -9]),
  (21, 7, [3, 4, 2, 5, 6, 1, 10, -7, -6, -8, 8, 9, 7, -4, 0, -3, -1, -10, -5, -2, -9]),
  (21, 8, [3, 4, 2, 5, 6, 1, 8, 10, -8, -7, -9, 9, 7, -2, -5, 0, -3, -10, -6, -1, -4]),
  (23, 2, [3, 4, -2, -1, -3, 1, 2, 0, 8, 9, 10, 11, 5, 6, 7, -11, -7, -6, -5, -4, -10, -9, -8]),
  (25, 1, [3, -1, 0, -2, 1, 2, 5, -3, 9, 11, 8, 12, -6, 6, 10, 7, -8, 4, -9, -5, -4, -11, -7, -10, -12]),
  (25, 4, [3, 4, 2, 5, -4, -3, -5, -1, 1, 9, 10, 12, 7, 11, 8, 6, -9, 0, -2, -8, -7, -6, -12, -11, -10]),
  (27, 7, [3, 4, 2, 5, 6, 1, 7, -7, -6, -8, 8, 11, 12, 13, 9, 10, -2, -5, -11, -3, -1, 0, -13, -12, -4, -10, -9]),
  (27, 8, [3, 4, 2, 5, 6, 1, 7, 8, -8, -7, -9, 11, 12, 13, 9, 10, -5, -10, -1, -3, 0, -2, -13, -11, -6, -4, -12])
]

theorem direct_witnesses : witnesses.all checkDirect = true := by decide

def coversOne (n b i : Nat) : Bool :=
  let L := b*((n-b)/(2*b))
  let s := (n-b)/2-L
  (i < 2*L && i % b <= b-3) ||
  (L+s <= i && i < 2*L+s && (i-(L+s)) % b <= b-3) ||
  (L+b+s <= i && i < 2*L+b+s && (i-(L+b+s)) % b <= b-3)
def covers (n i : Nat) : Bool := [3,9,11,13].any (fun b => 3*b <= n && (coversOne n b i || coversOne n b (n-3-i)))
def smallCheck (n : Nat) : Bool := (List.range ((n-1)/2)).all (fun i => covers n i || witnesses.any (fun (m,j,_) => n == m && i == j))
theorem small_cover : ((List.range 10).map (fun j => 9+2*j)).all smallCheck = true := by decide

def bridgeCheck (n : Nat) : Bool := (List.range ((n-1)/2)).all (covers n)
-- Split the finite bridge into blocks to keep each kernel reduction small.
theorem bridge_29 : ((List.range 20).map (fun j => 29+2*j)).all bridgeCheck = true := by decide
theorem bridge_69 : ((List.range 20).map (fun j => 69+2*j)).all bridgeCheck = true := by decide
theorem bridge_109 : ((List.range 20).map (fun j => 109+2*j)).all bridgeCheck = true := by decide
theorem bridge_149 : ((List.range 20).map (fun j => 149+2*j)).all bridgeCheck = true := by decide
theorem bridge_189 : ((List.range 20).map (fun j => 189+2*j)).all bridgeCheck = true := by decide
theorem bridge_229 : ((List.range 20).map (fun j => 229+2*j)).all bridgeCheck = true := by decide
theorem bridge_269 : ((List.range 20).map (fun j => 269+2*j)).all bridgeCheck = true := by decide
theorem bridge_309 : ((List.range 20).map (fun j => 309+2*j)).all bridgeCheck = true := by decide
theorem bridge_349 : ((List.range 20).map (fun j => 349+2*j)).all bridgeCheck = true := by decide
theorem bridge_389 : ((List.range 20).map (fun j => 389+2*j)).all bridgeCheck = true := by decide
theorem bridge_429 : ((List.range 20).map (fun j => 429+2*j)).all bridgeCheck = true := by decide
theorem bridge_469 : ((List.range 20).map (fun j => 469+2*j)).all bridgeCheck = true := by decide
theorem bridge_509 : ((List.range 20).map (fun j => 509+2*j)).all bridgeCheck = true := by decide
theorem bridge_549 : ((List.range 20).map (fun j => 549+2*j)).all bridgeCheck = true := by decide
theorem bridge_589 : ((List.range 6).map (fun j => 589+2*j)).all bridgeCheck = true := by decide

def sevenP : List (List Int) := [[0,1,2,3,-3,-2,-1], [1,3,0,-3,2,-2,-1], [2,0,3,-3,-1,1,-2], [1,2,-2,3,0,-3,-1], [2,-1,3,-2,0,1,-3], [1,3,-2,0,2,-3,-1]]
def sevenC : List (List Int) := [[16,-6,16,3,-25],[-10,4,-9,-2,15],[5,-2,4,1,-7],[-9,4,-8,-2,13],[18,-7,17,3,-27]]
def sevenDiff : List (List Int) := sevenP.tail.map (fun p => List.zipWith (· - ·) p (sevenP.headD []))
def combine (coef : List Int) (vs : List (List Int)) : List Int := (List.range 7).map (fun j => (List.zipWith (fun c v => c * v.getD j 0) coef vs).sum)
theorem seven_add : sevenP.all (addOK 7) = true := by decide
theorem seven_basis : sevenC.map (fun c => combine c sevenDiff) = (List.range 5).map (tvec 7) := by decide
#print axioms direct_witnesses
#print axioms small_cover
#print axioms bridge_29
#print axioms bridge_589
#print axioms seven_add
#print axioms seven_basis
end Agent9DirectLattice
